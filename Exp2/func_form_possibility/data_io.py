"""Corpus loading and optimization-level splitting utilities."""

import sys
from pathlib import Path
from typing import Dict, Optional

sys.path.insert(0, str(Path(__file__).resolve().parent.parent.parent))

from tools.corpus_io import load_json

from .config import CORPUS_PATHS, OPT_ORDER


def load_corpora() -> Dict[str, Dict]:
    """Load all annotated corpora.

    Returns
    -------
    {corpus_name: corpus_data} where corpus_data is the dict returned by
    tools.corpus_io.load_json.
    """
    corpora = {}
    for name, path in CORPUS_PATHS.items():
        if not path.exists():
            raise FileNotFoundError(f"Corpus not found: {path}")
        corpora[name] = load_json(path)
    return corpora


def split_by_opt_level(corpus_data: Dict, opt_order: Optional[list] = None) -> Dict[str, Dict]:
    """Split a compiler corpus into sub-corpora by optimization-level suffix.

    Longer suffixes are matched first to avoid `_O3_fast` swallowing
    `_O3_fast_novec`.

    Parameters
    ----------
    corpus_data : dict
        Output of tools.corpus_io.load_json.
    opt_order : list, optional
        Ordered list of suffixes. Defaults to config.OPT_ORDER.

    Returns
    -------
    {opt_level: corpus_data_subset}
    """
    if opt_order is None:
        opt_order = OPT_ORDER

    # Sort by descending length so longer suffixes match first.
    ordered = sorted(opt_order, key=len, reverse=True)

    result = {opt: {} for opt in opt_order}
    for fname, file_data in corpus_data.items():
        stem = fname.replace(".dis.s", "")
        matched = False
        for opt in ordered:
            if stem.endswith(f"_{opt}"):
                result[opt][fname] = file_data
                matched = True
                break
        if not matched:
            # If a file does not match any known suffix, keep it in the
            # original corpus under a special key so totals remain consistent.
            result.setdefault("__unmatched__", {})[fname] = file_data

    return result


def load_compiler_by_opt() -> Dict[str, Dict[str, Dict]]:
    """Load compiler corpora and split each by optimization level.

    Returns
    -------
    {compiler_name: {opt_level: corpus_data_subset}}
    """
    corpora = load_corpora()
    result = {}
    for compiler in ["llvm", "apple", "gcc"]:
        result[compiler] = split_by_opt_level(corpora[compiler])
    return result
