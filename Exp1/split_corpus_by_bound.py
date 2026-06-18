#!/usr/bin/env python3
"""
Exp1/split_corpus_by_bound.py
=============================
将编译器语料库按文件名前缀拆分为 fixed_bound 与 variable_bound 两个子语料库，
以便分别导出 bigram 并对比不同边界条件下的 compute-to-load 转换密度。
"""

import json
import sys
from pathlib import Path


def split_by_bound(corpus_data: dict) -> tuple[dict, dict]:
    """将语料拆分为 fixed_bound 与 variable_bound 两部分。"""
    fixed_files = {}
    variable_files = {}

    for filename, file_data in corpus_data.get("files", {}).items():
        if filename.startswith("fixed_bound"):
            fixed_files[filename] = file_data
        elif filename.startswith("variable_bound"):
            variable_files[filename] = file_data
        else:
            print(f"Warning: unclassified file '{filename}', skipping.", file=sys.stderr)

    def build(files: dict) -> dict:
        return {
            "meta": corpus_data.get("meta", {}),
            "files": files,
        }

    return build(fixed_files), build(variable_files)


def main() -> int:
    repo_root = Path(__file__).resolve().parent.parent
    input_dir = repo_root / "annoted_corpus"
    output_dir = Path(__file__).resolve().parent / "data" / "subcorpora"
    output_dir.mkdir(parents=True, exist_ok=True)

    for compiler in ("llvm", "apple"):
        input_path = input_dir / f"{compiler}-tagged.json"
        if not input_path.exists():
            print(f"Error: {input_path} not found.", file=sys.stderr)
            return 1

        corpus_data = json.loads(input_path.read_text(encoding="utf-8"))
        fixed, variable = split_by_bound(corpus_data)

        fixed_path = output_dir / f"{compiler}_fixed_bound.json"
        variable_path = output_dir / f"{compiler}_variable_bound.json"

        fixed_path.write_text(json.dumps(fixed, ensure_ascii=False), encoding="utf-8")
        variable_path.write_text(json.dumps(variable, ensure_ascii=False), encoding="utf-8")

        fixed_n = sum(len(f.get("functions", {})) for f in fixed["files"].values())
        variable_n = sum(len(f.get("functions", {})) for f in variable["files"].values())
        print(
            f"{compiler}: fixed={len(fixed['files'])} files/{fixed_n} funcs, "
            f"variable={len(variable['files'])} files/{variable_n} funcs"
        )

    print(f"Wrote subcorpora to {output_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
