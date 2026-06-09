#!/usr/bin/env python3
"""
cli.py
======
命令行入口（整合层）。

职责：解析 CLI 参数，协调 asm_parser、corpus_marking、corpus_query、corpus_io 完成用户请求。

计划支持的命令：
    python -m tools.cli corpus/expert/ --output tagged_corpus.json
    python -m tools.cli corpus/expert/ --query "arith_vec_density > 0.6"
    python -m tools.cli file.dis.s --show-tags
"""

# import argparse
# import sys
# from pathlib import Path

# 未来导入（当前仅声明）
# from corpus_marking import mark_corpus
# from corpus_query import query_by_tag, compute_function_stats
# from corpus_io import export_json, load_json


# ============================================================
# 框架入口（未实现）
# ============================================================

# def main() -> None:
#     parser = argparse.ArgumentParser(description="AArch64 Corpus Multi-Granularity Tagger")
#     parser.add_argument("input", help="Input .dis.s file or corpus directory")
#     parser.add_argument("--output", help="Output path for serialized corpus")
#     parser.add_argument("--query", help="Query predicate (e.g. 'arith_vec_density > 0.5')")
#     parser.add_argument("--show-tags", action="store_true", help="Print tag sequence")
#     args = parser.parse_args()
#     ...

# if __name__ == "__main__":
#     main()
