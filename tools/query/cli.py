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
"""

import argparse
import sys
from pathlib import Path

from ..corpus_io import load_json
from .query import (
    corpus_summary,
    compute_function_stats,
    parse_predicate,
    query_by_predicate,
    rank_functions,
    scalar_vector_distribution,
)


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
""",
    )
    parser.add_argument("input", help="Input tagged corpus JSON file")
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
    else:
        _print_summary(corpus_data)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
