#!/usr/bin/env python3
"""
Exp1/split_corpus_by_bound.py
=============================
将编译器语料库按文件名前缀拆分为多个子语料库，以便按边界条件做分层对比：

- fixed_constK：fixed_bound_tile_constK_*，K 维度在编译期固定
- fixed_varK：fixed_bound_tile_varK_*，仅 M/N tile 固定，K 运行时可变
- variable：variable_bound_*，典型通用实现，边界完全运行时确定

同时生成每个子语料库的 O3+ 版本（仅保留 `_O3` 与 `_O3_aggressive` 文件），
用于排除低优化级别对编译器能力的稀释。

输出位于 Exp1/data/subcorpora/。
"""

import json
import sys
from pathlib import Path


def classify(filename: str) -> str | None:
    """根据文件名前缀返回子语料库类别，无法分类返回 None。"""
    if filename.startswith("fixed_bound_tile_constK"):
        return "fixed_constK"
    if filename.startswith("fixed_bound_tile_varK"):
        return "fixed_varK"
    if filename.startswith("variable_bound"):
        return "variable"
    return None


def is_o3plus(filename: str) -> bool:
    """判断文件名是否对应 O3 或 O3_aggressive 优化级别。"""
    stem = filename.replace(".dis.s", "")
    return stem.endswith("_O3") or stem.endswith("_O3_aggressive")


def split_corpus(corpus_data: dict) -> dict[str, dict]:
    """将语料拆分为多个子语料库，并附带 O3+ 过滤版本。"""
    groups: dict[str, dict[str, dict]] = {
        "fixed_constK": {},
        "fixed_varK": {},
        "variable": {},
    }

    for filename, file_data in corpus_data.get("files", {}).items():
        category = classify(filename)
        if category is None:
            print(f"Warning: unclassified file '{filename}', skipping.", file=sys.stderr)
            continue
        groups[category][filename] = file_data

    def build(files: dict) -> dict:
        return {
            "meta": corpus_data.get("meta", {}),
            "files": files,
        }

    result: dict[str, dict] = {}
    for name, files in groups.items():
        result[name] = build(files)
        o3plus_files = {f: d for f, d in files.items() if is_o3plus(f)}
        result[f"{name}_o3plus"] = build(o3plus_files)

    return result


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
        groups = split_corpus(corpus_data)

        parts = []
        for category, subcorpus in groups.items():
            out_path = output_dir / f"{compiler}_{category}.json"
            out_path.write_text(json.dumps(subcorpus, ensure_ascii=False), encoding="utf-8")
            n_funcs = sum(len(f.get("functions", {})) for f in subcorpus["files"].values())
            parts.append(f"{category}={len(subcorpus['files'])} files/{n_funcs} funcs")

        print(f"{compiler}: {', '.join(parts)}")

    print(f"Wrote subcorpora to {output_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
