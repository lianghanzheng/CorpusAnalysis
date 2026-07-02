#!/usr/bin/env python3
"""
Shared utilities for compiler corpus extraction scripts.

This module centralizes common logic such as loading the optional LLVM
environment, scanning source files, deriving output stems, compiling, and
disassembling with the system objdump.
"""

import os
import subprocess
import sys
from pathlib import Path
from typing import Any, Dict, List, Optional

import yaml


# ============================================================
# Configuration loading
# ============================================================

CONFIG_PATH = Path(__file__).parent / "extract_config.yaml"


def load_config(toolchain_name: str) -> Dict[str, Any]:
    """Load the shared config and merge common defaults with toolchain settings."""
    with open(CONFIG_PATH, "r") as f:
        raw = yaml.safe_load(f)

    common = raw.get("common", {})
    toolchains = raw.get("toolchains", {})
    if toolchain_name not in toolchains:
        raise KeyError(f"Unknown toolchain '{toolchain_name}' in {CONFIG_PATH}")

    cfg = dict(common)
    cfg.update(toolchains[toolchain_name])
    cfg["toolchain_name"] = toolchain_name
    return cfg


# ============================================================
# Environment setup
# ============================================================

def load_llvm_env(env_path: Optional[Path] = None) -> None:
    """Source an optional LLVM environment file and update os.environ."""
    if env_path is None:
        env_path = Path.home() / "envs" / "llvm22.sh"
    env_path = env_path.expanduser()
    if not env_path.exists():
        return

    result = subprocess.run(
        ["bash", "-c", f'source "{env_path}" && env'],
        capture_output=True,
        text=True,
    )
    for line in result.stdout.splitlines():
        if "=" in line:
            key, _, value = line.partition("=")
            os.environ[key] = value


# ============================================================
# Source discovery and output naming
# ============================================================

def collect_sources(src_dir: Path) -> List[Path]:
    """Recursively collect all .c and .cpp files under src_dir, sorted."""
    src_dir = Path(src_dir)
    return sorted(src_dir.rglob("*.c")) + sorted(src_dir.rglob("*.cpp"))


def make_stem(src: Path, src_dir: Path, cfg: Dict[str, Any]) -> str:
    """Derive the output stem from a source file path relative to src_dir."""
    rel = src.relative_to(src_dir)
    stem = str(rel)
    transform = cfg.get("stem_transform", {})
    sep = transform.get("sep_replace", "_")
    stem = stem.replace("/", sep).replace("\\", sep)
    for suffix in transform.get("strip_suffixes", [".c", ".cpp"]):
        if stem.endswith(suffix):
            stem = stem[: -len(suffix)]
    return stem


def make_output_name(stem: str, variant_name: str, cfg: Dict[str, Any]) -> str:
    """Format the output file name using the configured template."""
    template = cfg.get("output_name_template", "{stem}_{variant}.dis.s")
    return template.format(stem=stem, variant=variant_name)


# ============================================================
# Compiler selection
# ============================================================

def _with_cpp_suffix(compiler: str, old_prefix: str, new_prefix: str) -> str:
    """Return the C++ counterpart of a C compiler executable path."""
    p = Path(compiler)
    name = p.name
    if name.startswith(old_prefix):
        name = name.replace(old_prefix, new_prefix, 1)
    return str(p.parent / name) if p.parent != Path(".") else name


def resolve_compiler(compiler: str, src: Path) -> str:
    """Select the C++ compiler when the source is a .cpp file."""
    if src.suffix != ".cpp":
        return compiler
    name = Path(compiler).name
    if name.startswith("clang"):
        return _with_cpp_suffix(compiler, "clang", "clang++")
    if name.startswith("gcc"):
        return _with_cpp_suffix(compiler, "gcc", "g++")
    return compiler


# ============================================================
# Compile / disassemble pipeline
# ============================================================

def clean_stale_outputs(out_dir: Path) -> None:
    """Remove existing .dis.s files so renames/deletions are reflected."""
    out_dir = Path(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    for stale in out_dir.glob("*.dis.s"):
        stale.unlink()


def run_compiler_corpus(cfg: Dict[str, Any], target: Optional[str]) -> None:
    """
    Compile every source under cfg['src_dir'] with each configured variant,
    then disassemble the resulting object with the system objdump.

    Parameters
    ----------
    cfg
        Toolchain configuration loaded by load_config().
    target
        Target triple, passed as ``-target <target>`` when non-None.
        Kept as a script-level argument because target triples are intentionally
        hard-coded per script.
    """
    src_dir = Path(cfg["src_dir"])
    out_dir = Path(cfg["out_dir"])
    # A per-toolchain "cpu" setting takes precedence over the shared "arch"
    # setting and is emitted as -mcpu=... instead of -march=....
    cpu = cfg.get("cpu")
    arch = cfg.get("arch")
    compiler_base = cfg["compiler"]
    tmp_obj = cfg["tmp_obj"]
    objdump_cmd = list(cfg["objdump"])
    variants = cfg["variants"]

    clean_stale_outputs(out_dir)

    sources = collect_sources(src_dir)
    failed: List[str] = []
    tmp_o_path = Path(tmp_obj)

    for src in sources:
        stem = make_stem(src, src_dir, cfg)
        compiler = resolve_compiler(compiler_base, src)

        for variant in variants:
            name = variant["name"]
            flags = list(variant["flags"])
            out_name = make_output_name(stem, name, cfg)
            out_s = out_dir / out_name

            compile_cmd: List[str] = [compiler]
            if target is not None:
                compile_cmd.extend(["-target", target])
            if cpu is not None:
                compile_cmd.extend(["-mcpu=" + cpu, *flags, "-c", str(src), "-o", tmp_obj])
            elif arch is not None:
                compile_cmd.extend(["-march=" + arch, *flags, "-c", str(src), "-o", tmp_obj])
            else:
                compile_cmd.extend([*flags, "-c", str(src), "-o", tmp_obj])

            if subprocess.run(compile_cmd).returncode != 0:
                print(f"FAIL compile {stem} {name}", file=sys.stderr)
                failed.append(f"{stem}_{name}")
                continue

            dump_cmd = objdump_cmd + [tmp_obj]
            with open(out_s, "w") as f:
                if subprocess.run(dump_cmd, stdout=f).returncode != 0:
                    print(f"FAIL objdump {stem} {name}", file=sys.stderr)
                    failed.append(f"{stem}_{name}")
                    continue

        print(f"OK {stem}")

    # Cleanup temp object
    tmp_o_path.unlink(missing_ok=True)

    total = len(sources) * len(variants)
    print(
        f"\nDone: {len(sources)} sources, "
        f"{total - len(failed)} .dis.s files, "
        f"{len(failed)} failures."
    )

    if failed:
        sys.exit(1)
