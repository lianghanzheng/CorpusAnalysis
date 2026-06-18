#!/usr/bin/env python3
"""
tools/query/cli.py
==================
语料库查询命令行入口。

示例：
    python -m tools.query.cli tagged.json --summary
    python -m tools.query.cli tagged.json --filter "arith_vec_ratio > 0.5"
    python -m tools.query.cli tagged.json --top-k arith_density --limit 10
    python -m tools.query.cli tagged.json --vector-ratio
    python -m tools.query.cli tagged.json --kwic "ARITH.VEC.FP" --kwic-window 3
    python -m tools.query.cli tagged.json --ngram 3 --ngram-top 20
    python -m tools.query.cli tagged.json --keywords --keywords-top 15
    python -m tools.query.cli tagged.json --keywords --keywords-output tags.csv
    python -m tools.query.cli tagged.json --keywords --keywords-plot tags.png
"""

import argparse
import csv
import sys
from pathlib import Path
from typing import Dict, List, Optional, Tuple

from ..corpus_io import load_json
from .query import (
    corpus_summary,
    compute_function_stats,
    parse_predicate,
    query_by_predicate,
    rank_functions,
    scalar_vector_distribution,
)
from .kwic import kwic, format_kwic_match
from .ngram import top_ngrams, format_ngram
from .keywords import (
    frequency_counts,
    keyness_scores,
    tag_distribution,
    tfidf_scores,
)
from .dispersion import dispersion_metrics
from .plotting import plot_tag_distribution
from .richness import conditional_entropy_by_tag, richness_metrics


def _build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="AArch64 corpus query tool",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
examples:
  python -m tools.query.cli tagged.json --summary
  python -m tools.query.cli tagged.json --filter "arith_vec_ratio > 0.5"
  python -m tools.query.cli tagged.json --top-k arith_density --limit 10
  python -m tools.query.cli tagged.json --vector-ratio
  python -m tools.query.cli tagged.json --kwic "ARITH.VEC.FP" --kwic-window 3
  python -m tools.query.cli tagged.json --ngram 3 --ngram-top 20
  python -m tools.query.cli tagged.json --keywords --keywords-top 15
  python -m tools.query.cli tagged.json --keywords --keywords-vs other_tagged.json --keywords-top 15
  python -m tools.query.cli tagged.json --keywords --keywords-output tags.csv --keywords-format csv
  python -m tools.query.cli tagged.json --keywords --keywords-plot tags.png
  python -m tools.query.cli tagged.json --richness -o results/
  python -m tools.query.cli tagged.json --dispersion -o results/
""",
    )
    parser.add_argument("input", help="Input tagged corpus JSON file")
    parser.add_argument(
        "-o",
        "--output",
        metavar="PATH",
        default=None,
        help="Output directory or CSV prefix for export modes (default: current directory)",
    )
    parser.add_argument(
        "--summary",
        action="store_true",
        help="Print corpus-level summary",
    )
    parser.add_argument(
        "--filter",
        metavar="PREDICATE",
        help="Filter functions by predicate, e.g. 'arith_vec_ratio > 0.5'",
    )
    parser.add_argument(
        "--top-k",
        dest="top_k_metric",
        metavar="METRIC",
        help="Rank functions by metric, e.g. 'arith_density'",
    )
    parser.add_argument(
        "--limit",
        type=int,
        default=10,
        help="Number of results for --top-k (default: 10)",
    )
    parser.add_argument(
        "--vector-ratio",
        dest="vector_ratio",
        action="store_true",
        help="Print scalar/vector instruction distribution",
    )
    parser.add_argument(
        "--show-tags",
        action="store_true",
        help="Print tag sequences for matched/filtered functions",
    )
    parser.add_argument(
        "--max-len",
        type=int,
        default=40,
        help="Maximum tag sequence length with --show-tags (default: 40)",
    )

    # KWIC
    parser.add_argument(
        "--kwic",
        metavar="QUERY",
        help="Run KWIC search for a tag/opcode/operand",
    )
    parser.add_argument(
        "--kwic-field",
        choices=["fine_tag", "coarse_tag", "opcode", "operands"],
        default="fine_tag",
        help="Field to match in KWIC (default: fine_tag)",
    )
    parser.add_argument(
        "--kwic-window",
        type=int,
        default=3,
        help="Context window size for --kwic (default: 3)",
    )
    parser.add_argument(
        "--kwic-regex",
        action="store_true",
        help="Use regex matching for --kwic",
    )
    parser.add_argument(
        "--kwic-max",
        type=int,
        default=50,
        help="Max KWIC results to show (default: 50)",
    )

    # N-Gram
    parser.add_argument(
        "--ngram",
        type=int,
        metavar="N",
        help="Generate N-grams of tag/opcode sequences",
    )
    parser.add_argument(
        "--ngram-field",
        choices=["fine_tag", "coarse_tag", "opcode"],
        default="fine_tag",
        help="Field for N-gram (default: fine_tag)",
    )
    parser.add_argument(
        "--ngram-top",
        type=int,
        default=20,
        help="Number of top N-grams to show (default: 20)",
    )

    # Keywords
    parser.add_argument(
        "--keywords",
        action="store_true",
        help="Compute keyword scores (TF-IDF-like by default)",
    )
    parser.add_argument(
        "--keywords-field",
        choices=["fine_tag", "coarse_tag", "opcode"],
        default="fine_tag",
        help="Field for keyword analysis (default: fine_tag)",
    )
    parser.add_argument(
        "--keywords-top",
        type=int,
        default=20,
        help="Number of top keywords to show (default: 20)",
    )
    parser.add_argument(
        "--keywords-vs",
        metavar="FILE",
        help="Compare against another tagged corpus and compute keyness (LLR)",
    )
    parser.add_argument(
        "--keywords-output",
        metavar="PATH",
        help="Write tag distribution CSV to PATH instead of printing table",
    )
    parser.add_argument(
        "--keywords-format",
        choices=["table", "csv"],
        default="table",
        help="Output format for --keywords (default: table)",
    )
    parser.add_argument(
        "--keywords-plot",
        metavar="PATH",
        help="Plot coarse/fine tag distribution as 2x2 figure to PATH",
    )

    # Richness / Lexical diversity
    parser.add_argument(
        "--richness",
        action="store_true",
        help="Compute richness metrics (TTR, MSTTR, conditional entropy)",
    )
    parser.add_argument(
        "--richness-fields",
        metavar="FIELDS",
        default="opcode,fine_tag,second_level,coarse_tag",
        help="Comma-separated fields for TTR (default: opcode,fine_tag,second_level,coarse_tag)",
    )
    parser.add_argument(
        "--richness-msttr-window",
        type=int,
        default=100,
        help="Window size for MSTTR (default: 100)",
    )

    # Dispersion
    parser.add_argument(
        "--dispersion",
        action="store_true",
        help="Compute dispersion metrics (R, Juilland's D, DP, ARF)",
    )
    parser.add_argument(
        "--dispersion-field",
        choices=["fine_tag", "coarse_tag", "second_level", "opcode"],
        default="fine_tag",
        help="Field for dispersion analysis (default: fine_tag)",
    )
    return parser


def _print_summary(corpus_data: dict) -> None:
    summary = corpus_summary(corpus_data)
    print(f"Files:        {summary['files']}")
    print(f"Functions:    {summary['functions']}")
    print(f"Instructions: {summary['instructions']}")

    print("\nCoarse tag distribution:")
    for tag, count in summary["coarse_counts"].items():
        pct = count / summary["instructions"] * 100
        print(f"  {tag:12s} {count:6d} ({pct:5.1f}%)")

    print("\nTop fine tags:")
    for tag, count in summary["fine_counts"].items():
        pct = count / summary["instructions"] * 100
        print(f"  {tag:20s} {count:6d} ({pct:5.1f}%)")

    print("\nVector vs Scalar ratio:")
    print(f"  Vector: {summary['vector_count']} ({summary['vector_ratio'] * 100:.1f}%)")
    print(f"  Scalar: {summary['scalar_count']} ({summary['scalar_ratio'] * 100:.1f}%)")


def _print_filter_results(corpus_data: dict, predicate_str: str, show_tags: bool, max_len: int) -> None:
    predicate = parse_predicate(predicate_str)
    results = query_by_predicate(corpus_data, predicate)
    print(f"Matched {len(results)} function(s) for predicate: {predicate_str}")
    for filename, func_name, stats in results:
        print(f"\n  {filename} :: {func_name}")
        print(f"    total_ops={stats.total_ops}, arith_density={stats.arith_density}, "
              f"arith_vec_ratio={stats.arith_vec_ratio}, max_arith_chain={stats.max_arith_chain}")
        if show_tags:
            seq = corpus_data[filename]["functions"][func_name]
            tags = [mi.fine_tag for mi in seq]
            sample = ",".join(tags[:max_len])
            suffix = "..." if len(tags) > max_len else ""
            print(f"    tags: {sample}{suffix}")


def _print_top_k(corpus_data: dict, metric: str, limit: int, show_tags: bool, max_len: int) -> None:
    top = rank_functions(corpus_data, metric)
    print(f"Top {limit} functions by {metric}:")
    for i, (filename, func_name, score) in enumerate(top[:limit], 1):
        print(f"  {i:2d}. {filename} :: {func_name}: {metric}={score}")
        if show_tags:
            seq = corpus_data[filename]["functions"][func_name]
            tags = [mi.fine_tag for mi in seq]
            sample = ",".join(tags[:max_len])
            suffix = "..." if len(tags) > max_len else ""
            print(f"      tags: {sample}{suffix}")


def _print_vector_ratio(corpus_data: dict) -> None:
    dist = scalar_vector_distribution(corpus_data)
    print(f"Vector: {dist['vector']} ({dist['vector_ratio'] * 100:.1f}%)")
    print(f"Scalar: {dist['scalar']} ({dist['scalar_ratio'] * 100:.1f}%)")


def _print_kwic(corpus_data: dict, query: str, field: str, window: int, regex: bool, max_results: int) -> None:
    matches = kwic(corpus_data, query, field=field, window=window, regex=regex, max_results=max_results)
    print(f"KWIC matches for {field}={query!r} (window={window}, regex={regex}): {len(matches)}")
    for m in matches:
        print(format_kwic_match(m, tag_field="fine_tag"))


def _print_ngrams(corpus_data: dict, n: int, field: str, top_k: int) -> None:
    top = top_ngrams(corpus_data, n=n, field=field, top_k=top_k)
    print(f"Top {len(top)} {n}-grams by {field}:")
    for ngram, count in top:
        print(f"  {count:6d}  {format_ngram(ngram)}")


def _write_ngrams_csv(
    corpus_data: dict,
    output_path: Path,
    n: int,
    field: str,
    top_k: int,
) -> None:
    """将 top N-gram 写入 CSV。"""
    top = top_ngrams(corpus_data, n=n, field=field, top_k=top_k)
    if output_path.suffix != ".csv":
        output_path = output_path / "ngrams.csv"
    output_path.parent.mkdir(parents=True, exist_ok=True)
    with open(output_path, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=["rank", "ngram", "count"])
        writer.writeheader()
        for rank, (ngram, count) in enumerate(top, start=1):
            writer.writerow({"rank": rank, "ngram": format_ngram(ngram), "count": count})
    print(f"Wrote {len(top)} {n}-grams to {output_path}")


def _write_distribution_csv(
    corpus_data: dict,
    output_path: Path,
    field: str = "fine_tag",
) -> None:
    """将 tag 分布写入 CSV。"""
    rows = tag_distribution(corpus_data, field=field)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    with open(output_path, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(
            f,
            fieldnames=["rank", "tag", "count", "frequency", "cumulative_frequency"],
        )
        writer.writeheader()
        writer.writerows(rows)


def _print_keywords_table(
    corpus_data: dict,
    field: str,
    top_k: int,
    vs_path: Optional[Path] = None,
) -> None:
    """在终端打印 keywords 表格。"""
    if vs_path is not None:
        corpus_b = load_json(vs_path)
        scores = keyness_scores(corpus_data, corpus_b, field=field)
        print(f"Keyness (LLR) for {field}; positive = more characteristic of corpus_a")
    else:
        scores = tfidf_scores(corpus_data, field=field)
        print(f"Top {field} keywords by TF-IDF-like score:")

    for token, score in scores[:top_k]:
        print(f"  {score:10.2f}  {token}")


def _handle_keywords(
    corpus_data: dict,
    args: argparse.Namespace,
) -> None:
    """处理 --keywords 相关的输出、CSV 导出与绘图。"""
    # 绘图不依赖 vs_path，使用完整语料分布
    if args.keywords_plot:
        plot_tag_distribution(corpus_data, args.keywords_plot)
        print(f"Wrote plot to {args.keywords_plot}")

    if args.keywords_format == "csv" or args.keywords_output:
        output_path = Path(args.keywords_output) if args.keywords_output else Path("tag_distribution.csv")
        _write_distribution_csv(corpus_data, output_path, field=args.keywords_field)
        print(f"Wrote {args.keywords_field} distribution CSV to {output_path}")

    if args.keywords_format == "table" and not args.keywords_output and not args.keywords_plot:
        vs_path = Path(args.keywords_vs) if args.keywords_vs else None
        _print_keywords_table(corpus_data, args.keywords_field, args.keywords_top, vs_path)


def _write_richness_csvs(
    corpus_data: dict,
    output_path: Path,
    fields: Tuple[str, ...],
    msttr_window: int,
) -> None:
    """将 richness metrics 与条件熵分别写入两个 CSV 文件。"""
    if output_path.suffix == ".csv":
        richness_csv = output_path.with_name(f"{output_path.stem}_richness.csv")
        entropy_csv = output_path.with_name(f"{output_path.stem}_conditional_entropy.csv")
    else:
        output_path.mkdir(parents=True, exist_ok=True)
        richness_csv = output_path / "richness.csv"
        entropy_csv = output_path / "conditional_entropy.csv"

    metric_rows = richness_metrics(corpus_data, fields=fields, msttr_window=msttr_window)
    richness_csv.parent.mkdir(parents=True, exist_ok=True)
    with open(richness_csv, "w", encoding="utf-8", newline="") as f:
        ttr_cols = [f"{field}_types" for field in fields] + [f"{field}_ttr" for field in fields]
        writer = csv.DictWriter(
            f,
            fieldnames=["file", "function", "tokens"] + ttr_cols + ["msttr_window", "msttr"],
        )
        writer.writeheader()
        writer.writerows(metric_rows)

    entropy_rows = conditional_entropy_by_tag(corpus_data, tag_field="fine_tag", token_field="opcode")
    with open(entropy_csv, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(
            f,
            fieldnames=["tag", "tokens", "types", "conditional_entropy"],
        )
        writer.writeheader()
        writer.writerows(entropy_rows)

    print(f"Wrote richness metrics to {richness_csv}")
    print(f"Wrote conditional entropy to {entropy_csv}")


def _write_dispersion_csv(
    corpus_data: dict,
    output_path: Path,
    field: str,
) -> None:
    """将离散度指标写入 CSV。"""
    rows = dispersion_metrics(corpus_data, field=field)
    if output_path.suffix == ".csv":
        csv_path = output_path.with_name(f"{output_path.stem}_dispersion.csv")
    else:
        output_path.mkdir(parents=True, exist_ok=True)
        csv_path = output_path / "dispersion.csv"

    csv_path.parent.mkdir(parents=True, exist_ok=True)
    with open(csv_path, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(
            f,
            fieldnames=[
                "token",
                "total_freq",
                "range_count",
                "range_ratio",
                "juillands_d",
                "dp",
                "arf",
            ],
        )
        writer.writeheader()
        writer.writerows(rows)
    print(f"Wrote dispersion metrics to {csv_path}")


def _handle_dispersion(corpus_data: dict, args: argparse.Namespace) -> None:
    output_path = Path(args.output) if args.output else Path(".")
    _write_dispersion_csv(corpus_data, output_path, field=args.dispersion_field)


def _handle_richness(corpus_data: dict, args: argparse.Namespace) -> None:
    fields = tuple(f.strip() for f in args.richness_fields.split(",") if f.strip())
    output_path = Path(args.output) if args.output else Path(".")
    _write_richness_csvs(
        corpus_data,
        output_path,
        fields,
        args.richness_msttr_window,
    )


def main(argv: list[str] | None = None) -> int:
    parser = _build_parser()
    args = parser.parse_args(argv)

    input_path = Path(args.input)
    if not input_path.exists():
        print(f"Error: input file does not exist: {input_path}", file=sys.stderr)
        return 1

    corpus_data = load_json(input_path)

    if args.summary:
        _print_summary(corpus_data)
    elif args.filter:
        _print_filter_results(corpus_data, args.filter, args.show_tags, args.max_len)
    elif args.top_k_metric:
        _print_top_k(
            corpus_data, args.top_k_metric, args.limit, args.show_tags, args.max_len
        )
    elif args.vector_ratio:
        _print_vector_ratio(corpus_data)
    elif args.kwic:
        _print_kwic(
            corpus_data,
            args.kwic,
            args.kwic_field,
            args.kwic_window,
            args.kwic_regex,
            args.kwic_max,
        )
    elif args.ngram:
        if args.output:
            _write_ngrams_csv(
                corpus_data,
                Path(args.output),
                args.ngram,
                args.ngram_field,
                args.ngram_top,
            )
        else:
            _print_ngrams(corpus_data, args.ngram, args.ngram_field, args.ngram_top)
    elif args.keywords:
        _handle_keywords(corpus_data, args)
    elif args.richness:
        _handle_richness(corpus_data, args)
    elif args.dispersion:
        _handle_dispersion(corpus_data, args)
    else:
        _print_summary(corpus_data)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
