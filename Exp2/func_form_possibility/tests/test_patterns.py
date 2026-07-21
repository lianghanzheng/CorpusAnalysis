"""Tests for pattern predicates."""

import pytest

from Exp2.func_form_possibility.patterns import NGRAM_CONFIGS


def test_compute_burst_n3():
    config = NGRAM_CONFIGS[3]
    pat = next(p for p in config["patterns"] if p["name"] == "COMPUTE_BURST")
    assert pat["pred"](("ARITH.VEC.FP", "ARITH.VEC.FP", "ARITH.VEC.FP"))
    assert not pat["pred"](("MEM.LD.VEC", "ARITH.VEC.FP", "ARITH.VEC.FP"))


def test_load_compute_n3():
    config = NGRAM_CONFIGS[3]
    pat = next(p for p in config["patterns"] if p["name"] == "LOAD_COMPUTE")
    assert pat["pred"](("MEM.LD.VEC", "ARITH.VEC.FP", "ARITH.VEC.FP"))
    assert not pat["pred"](("ARITH.VEC.FP", "ARITH.VEC.FP", "ARITH.VEC.FP"))


def test_spill_reload_n3():
    config = NGRAM_CONFIGS[3]
    pat = next(p for p in config["patterns"] if p["name"] == "SPILL_RELOAD")
    assert pat["pred"](("MEM.ST.SCALAR", "MEM.LD.SCALAR", "MEM.LD.SCALAR"))
    assert not pat["pred"](("MEM.ST.SCALAR", "MEM.LD.SCALAR", "ARITH.VEC.FP"))


def test_full_pipeline_long_n11():
    config = NGRAM_CONFIGS[11]
    pat = next(p for p in config["patterns"] if p["name"] == "FULL_PIPELINE_LONG")
    # LD in left 5, VFP at center (position 5), ST in right 5
    ngram = ("MEM.LD.VEC",) + ("ARITH.VEC.FP",) * 5 + ("MEM.ST.VEC",) * 5
    assert pat["pred"](ngram)


def test_double_buffer_wide_n11():
    config = NGRAM_CONFIGS[11]
    pat = next(p for p in config["patterns"] if p["name"] == "DOUBLE_BUFFER_WIDE")
    ngram = ("ARITH.VEC.FP",) * 5 + ("MEM.LD.VEC",) + ("ARITH.VEC.FP",) * 5
    assert pat["pred"](ngram)
    # Missing VFP on right side
    ngram_bad = ("ARITH.VEC.FP",) * 5 + ("MEM.LD.VEC",) + ("MEM.ST.VEC",) * 5
    assert not pat["pred"](ngram_bad)


def test_compute_burst_n9_threshold():
    config = NGRAM_CONFIGS[9]
    pat = next(p for p in config["patterns"] if p["name"] == "COMPUTE_BURST")
    # 6 VFPs including center
    ngram = ("ARITH.VEC.FP",) * 9
    assert pat["pred"](ngram)
    # 5 VFPs should fail
    ngram = ("MEM.LD.VEC",) + ("ARITH.VEC.FP",) * 5 + ("MEM.ST.VEC",) * 3
    assert not pat["pred"](ngram)
