#!/usr/bin/env python3
"""
corpus_io.py
============
语料库持久化模块。

职责：将标注后的语料库序列化为机器可读格式，并支持反序列化加载。
      屏蔽底层格式细节（JSON / JSONL / MessagePack 等）。

设计原则
--------
- 导出的数据应自描述：包含 tag_taxonomy 版本号，便于未来迁移。
- 人类可读优先（JSON），性能瓶颈出现后再引入二进制格式。
"""

import csv
import json
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Dict, Iterable, Optional

from .corpus_marking import MarkedInstruction
from .tag_taxonomy import TAXONOMY


# ============================================================
# 内部辅助：MarkedInstruction <-> dict
# ============================================================

def _marked_to_dict(mi: MarkedInstruction) -> dict:
    """将 MarkedInstruction 序列化为可 JSON 化的字典，地址用 16 进制字符串。"""
    return {
        "addr": f"0x{mi.addr:x}",
        "opcode": mi.opcode,
        "fine_tag": mi.fine_tag,
        "coarse_tag": mi.coarse_tag,
        "operands": mi.operands,
    }


def _dict_to_marked(d: dict) -> MarkedInstruction:
    """从字典恢复 MarkedInstruction。"""
    return MarkedInstruction(
        addr=int(d["addr"], 16),
        opcode=d["opcode"],
        fine_tag=d["fine_tag"],
        coarse_tag=d["coarse_tag"],
        operands=d["operands"],
    )


def _labels_to_json(labels: Dict[int, str]) -> Dict[str, str]:
    """将 label 地址从 int 转为 hex string 作为 JSON key。"""
    return {f"0x{addr:x}": name for addr, name in labels.items()}


def _labels_from_json(raw: Dict[str, str]) -> Dict[int, str]:
    """将 label 地址从 hex string key 转回 int。"""
    return {int(addr, 16): name for addr, name in raw.items()}


# ============================================================
# 元数据
# ============================================================

def _build_meta(source: Optional[str] = None, taxonomy_version: Optional[str] = None) -> dict:
    """构建导出文件的元数据。"""
    return {
        "version": "1.0",
        "taxonomy_version": taxonomy_version or "ARMv8",
        "source": source,
        "generated_at": datetime.now(timezone.utc).isoformat(),
    }


# ============================================================
# JSON 导出/加载
# ============================================================

def export_json(
    corpus_data: Dict[str, Dict],
    output_path: Path,
    source: Optional[str] = None,
    taxonomy_version: Optional[str] = None,
    indent: int = 2,
) -> None:
    """将语料库导出为 JSON 文件。

    corpus_data 格式：{filename: {"functions": {func_name: [MarkedInstruction]}, "labels": {addr: label}}}
    """
    output_path = Path(output_path)
    output_path.parent.mkdir(parents=True, exist_ok=True)

    files: Dict[str, Dict] = {}
    for filename, file_data in corpus_data.items():
        functions: Dict[str, list] = {}
        for func_name, marked_seq in file_data.get("functions", {}).items():
            functions[func_name] = [_marked_to_dict(mi) for mi in marked_seq]
        files[filename] = {
            "labels": _labels_to_json(file_data.get("labels", {})),
            "functions": functions,
        }

    payload = {
        "meta": _build_meta(source, taxonomy_version),
        "files": files,
    }

    with open(output_path, "w", encoding="utf-8") as f:
        json.dump(payload, f, indent=indent, ensure_ascii=False)


def load_json(input_path: Path) -> Dict[str, Dict]:
    """加载由 export_json 生成的语料库文件，恢复 MarkedInstruction 对象。"""
    with open(input_path, "r", encoding="utf-8") as f:
        payload = json.load(f)

    result: Dict[str, Dict] = {}
    for filename, file_data in payload.get("files", {}).items():
        functions: Dict[str, list] = {}
        for func_name, inst_list in file_data.get("functions", {}).items():
            functions[func_name] = [_dict_to_marked(d) for d in inst_list]
        result[filename] = {
            "labels": _labels_from_json(file_data.get("labels", {})),
            "functions": functions,
        }
    return result


# ============================================================
# JSONL 导出/加载（每行一个函数记录）
# ============================================================

def export_jsonl(
    corpus_data: Dict[str, Dict],
    output_path: Path,
    source: Optional[str] = None,
    taxonomy_version: Optional[str] = None,
) -> None:
    """将语料库导出为 JSON Lines，每行一个函数记录。"""
    output_path = Path(output_path)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    meta = _build_meta(source, taxonomy_version)

    with open(output_path, "w", encoding="utf-8") as f:
        f.write(json.dumps({"meta": meta}, ensure_ascii=False) + "\n")
        for filename, file_data in corpus_data.items():
            for func_name, marked_seq in file_data.get("functions", {}).items():
                record = {
                    "file": filename,
                    "func": func_name,
                    "instructions": [_marked_to_dict(mi) for mi in marked_seq],
                }
                f.write(json.dumps(record, ensure_ascii=False) + "\n")


def load_jsonl(input_path: Path) -> Iterable[Dict]:
    """逐行加载 JSONL 语料库，跳过元数据行，每行返回一个函数记录。

    返回的记录中 instructions 仍为 dict 列表，未恢复 MarkedInstruction。
    """
    with open(input_path, "r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            record = json.loads(line)
            # 跳过元数据行
            if set(record.keys()) == {"meta"}:
                continue
            yield record


# ============================================================
# CSV 导出
# ============================================================

def export_csv(corpus_data: Dict[str, Dict], output_path: Path) -> None:
    """将语料库导出为 CSV，每行代表一条指令。"""
    output_path = Path(output_path)
    output_path.parent.mkdir(parents=True, exist_ok=True)

    fieldnames = ["file", "func", "addr", "opcode", "fine_tag", "coarse_tag", "operands"]
    with open(output_path, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        for filename, file_data in corpus_data.items():
            for func_name, marked_seq in file_data.get("functions", {}).items():
                for mi in marked_seq:
                    writer.writerow({
                        "file": filename,
                        "func": func_name,
                        "addr": f"0x{mi.addr:x}",
                        "opcode": mi.opcode,
                        "fine_tag": mi.fine_tag,
                        "coarse_tag": mi.coarse_tag,
                        "operands": mi.operands,
                    })


# ============================================================
# 语料库验证
# ============================================================

def validate_corpus(
    corpus_data: Dict[str, Dict],
    taxonomy_version: Optional[str] = None,
) -> bool:
    """验证语料库数据结构完整性，并可选检查 taxonomy 版本。

    检查项：
      - 顶层包含 "meta" 和 "files"
      - 每个文件包含 "functions" 和 "labels"
      - 每个函数中的指令包含必需字段
      - 所有 fine_tag 都存在于 TAXONOMY 中
    """
    if not isinstance(corpus_data, dict):
        return False
    if "meta" not in corpus_data or "files" not in corpus_data:
        return False

    meta = corpus_data["meta"]
    if taxonomy_version is not None:
        if meta.get("taxonomy_version") != taxonomy_version:
            return False

    for filename, file_data in corpus_data["files"].items():
        if "functions" not in file_data or "labels" not in file_data:
            return False
        for func_name, inst_list in file_data["functions"].items():
            for inst in inst_list:
                required = {"addr", "opcode", "fine_tag", "coarse_tag", "operands"}
                if not required.issubset(inst.keys()):
                    return False
                if inst["fine_tag"] not in TAXONOMY.all_tags():
                    return False
    return True
