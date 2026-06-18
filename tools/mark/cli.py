#!/usr/bin/env python3
"""
tools/mark/cli.py
=================
语料库标注命令行入口。

示例：
    python -m tools.mark.cli corpus/expert/
    python -m tools.mark.cli corpus/compiler/ -o tagged.json
    python -m tools.mark.cli file.dis.s --show-tags
"""

import argparse
import sys
from collections import Counter
from pathlib import Path
from typing import Dict

from ..corpus_io import export_json, export_jsonl, export_csv
from .marking import mark_corpus, mark_file, MarkedInstruction


def _build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="AArch64 corpus tagger",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
examples:
  python -m tools.mark.cli corpus/expert/              # print summary
  python -m tools.mark.cli corpus/compiler/ --summary  # print summary
  python -m tools.mark.cli corpus/expert/ -o tagged.json
  python -m tools.mark.cli corpus/compiler/ -f csv -o tagged.csv
  python -m tools.mark.cli corpus/expert/ --show-tags  # inspect tag sequences
""",
    )
    parser.add_argument("input", help="Input .dis.s file or corpus directory")
    parser.add_argument(
        "-o", "--output",
        help="Output file path (default: print to stdout)",
    )
    parser.add_argument(
        "-f", "--format",
        choices=["json", "jsonl", "csv"],
        default="json",
        help="Output format (default: json)",
    )
    parser.add_argument(
        "--summary",
        action="store_true",
        help="Print summary statistics instead of exporting",
    )
    parser.add_argument(
        "--show-tags",
        action="store_true",
        help="Print per-function tag sequences for inspection",
    )
    parser.add_argument(
        "--taxonomy-version",
        default="ARMv8",
        help="Taxonomy version written to export metadata",
    )
    parser.add_argument(
        "--max-funcs",
        type=int,
        default=20,
        help="Maximum functions to show with --show-tags (default: 20)",
    )
    parser.add_argument(
        "--max-len",
        type=int,
        default=40,
        help="Maximum tag sequence length per function with --show-tags (default: 40)",
    )
    return parser


def _collect_corpus_data(input_path: Path) -> Dict[str, Dict]:
    """根据输入路径类型调用 mark_file 或 mark_corpus。"""
    if input_path.is_dir():
        return mark_corpus(input_path)

    functions = mark_file(input_path)
    return {input_path.name: {"functions": functions, "labels": {}}}


def _print_summary(data: Dict[str, Dict]) -> None:
    """打印语料库级统计摘要。"""
    total_files = len(data)
    total_funcs = sum(len(fd["functions"]) for fd in data.values())
    total_insts = sum(
        len(seq) for fd in data.values() for seq in fd["functions"].values()
    )

    print(f"Files:        {total_files}")
    print(f"Functions:    {total_funcs}")
    print(f"Instructions: {total_insts}")

    if total_insts == 0:
        return

    coarse_counts = Counter()
    fine_counts = Counter()
    vec_count = 0
    scalar_count = 0

    for fd in data.values():
        for seq in fd["functions"].values():
            for mi in seq:
                coarse_counts[mi.coarse_tag] += 1
                fine_counts[mi.fine_tag] += 1
                if (
                    mi.fine_tag.startswith("ARITH.VEC")
                    or mi.fine_tag.startswith("MEM.LD.VEC")
                    or mi.fine_tag.startswith("MEM.ST.VEC")
                    or mi.fine_tag.startswith("LOGIC.VEC")
                ):
                    vec_count += 1
                else:
                    scalar_count += 1

    print("\nCoarse tag distribution:")
    for tag, count in coarse_counts.most_common():
        pct = count / total_insts * 100
        print(f"  {tag:12s} {count:6d} ({pct:5.1f}%)")

    print("\nTop fine tags:")
    for tag, count in fine_counts.most_common(15):
        pct = count / total_insts * 100
        print(f"  {tag:20s} {count:6d} ({pct:5.1f}%)")

    if vec_count + scalar_count > 0:
        print("\nVector vs Scalar ratio:")
        print(f"  Vector:  {vec_count} ({vec_count / total_insts * 100:.1f}%)")
        print(f"  Scalar:  {scalar_count} ({scalar_count / total_insts * 100:.1f}%)")


def _print_tag_sequences(data: Dict[str, Dict], max_funcs: int, max_len: int) -> None:
    """打印每个函数的标签序列，便于人工查看。"""
    for filename, fd in data.items():
        functions = fd["functions"]
        print(f"\n== {filename} ({len(functions)} functions) ==")

        for i, (func_name, seq) in enumerate(functions.items()):
            if i >= max_funcs:
                remaining = len(functions) - max_funcs
                print(f"  ... ({remaining} more function(s))")
                break

            tags = [mi.fine_tag for mi in seq]
            sample = ",".join(tags[:max_len])
            suffix = "..." if len(tags) > max_len else ""
            print(f"  {func_name}: {len(seq):4d} ops | {sample}{suffix}")


def _export(
    data: Dict[str, Dict],
    output_path: Path,
    fmt: str,
    source: str,
    taxonomy_version: str,
) -> None:
    """按指定格式导出到文件。"""
    output_path.parent.mkdir(parents=True, exist_ok=True)

    if fmt == "json":
        export_json(data, output_path, source=source, taxonomy_version=taxonomy_version)
    elif fmt == "jsonl":
        export_jsonl(data, output_path, source=source, taxonomy_version=taxonomy_version)
    elif fmt == "csv":
        export_csv(data, output_path)
    else:
        raise ValueError(f"Unsupported format: {fmt}")

    print(f"Wrote {output_path}")


def main(argv: list[str] | None = None) -> int:
    parser = _build_parser()
    args = parser.parse_args(argv)

    input_path = Path(args.input)
    if not input_path.exists():
        print(f"Error: input path does not exist: {input_path}", file=sys.stderr)
        return 1

    data = _collect_corpus_data(input_path)

    if args.summary:
        _print_summary(data)
    elif args.show_tags:
        _print_tag_sequences(data, args.max_funcs, args.max_len)
    elif args.output:
        _export(
            data,
            Path(args.output),
            args.format,
            str(input_path),
            args.taxonomy_version,
        )
    else:
        _print_summary(data)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
