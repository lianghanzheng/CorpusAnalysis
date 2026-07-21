"""Functional n-gram pattern predicates for P(function | form) analysis."""

# Each configuration specifies:
#   - center_idx: index of the "form" in the n-gram tuple
#   - patterns: list of dicts with name, form, expected direction, description,
#               and a predicate function on the n-gram tuple.

NGRAM_CONFIGS = {
    3: {
        "center_idx": 1,
        "patterns": [
            {
                "name": "COMPUTE_BURST",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "VFP → VFP → VFP: three consecutive vector FP arithmetic instructions",
                "pred": lambda t: t == ("ARITH.VEC.FP", "ARITH.VEC.FP", "ARITH.VEC.FP"),
            },
            {
                "name": "LOAD_COMPUTE",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "LD-V → VFP → VFP: vector load transitions into compute burst",
                "pred": lambda t: t == ("MEM.LD.VEC", "ARITH.VEC.FP", "ARITH.VEC.FP"),
            },
            {
                "name": "COMPUTE_STORE",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "VFP → VFP → ST-V: compute burst ends with vector store",
                "pred": lambda t: t == ("ARITH.VEC.FP", "ARITH.VEC.FP", "MEM.ST.VEC"),
            },
            {
                "name": "FULL_PIPELINE_SHORT",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "LD-V → VFP → ST-V: exactly one VFP between load and store",
                "pred": lambda t: t == ("MEM.LD.VEC", "ARITH.VEC.FP", "MEM.ST.VEC"),
            },
            {
                "name": "DOUBLE_BUFFER_SLICE",
                "form": "MEM.LD.VEC",
                "expected": "expert_higher",
                "desc": "VFP → LD-V → VFP: load for next iteration between VFPs",
                "pred": lambda t: t == ("ARITH.VEC.FP", "MEM.LD.VEC", "ARITH.VEC.FP"),
            },
            {
                "name": "SPILL_RELOAD",
                "form": "MEM.LD.SCALAR",
                "expected": "compiler_higher",
                "desc": "ST-S → LD-S → LD-S: scalar register spill-reload chain",
                "pred": lambda t: t == ("MEM.ST.SCALAR", "MEM.LD.SCALAR", "MEM.LD.SCALAR"),
            },
            {
                "name": "LOOP_INC",
                "form": "CMP.INT",
                "expected": "compiler_higher",
                "desc": "INT → CMP → BR: loop-index update followed by compare and branch",
                "pred": lambda t: t == ("ARITH.SCALAR.INT", "CMP.INT", "CTRL.CONDITIONAL"),
            },
        ],
    },
    9: {
        "center_idx": 4,
        "patterns": [
            {
                "name": "COMPUTE_BURST",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "≥6 of 9 instructions are ARITH.VEC.FP (captures extended VFP chain)",
                "pred": lambda t: (t[4] == "ARITH.VEC.FP"
                                   and sum(1 for x in t if x == "ARITH.VEC.FP") >= 6),
            },
            {
                "name": "FULL_PIPELINE",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "LD-V in left half, ST-V in right half, VFP at center",
                "pred": lambda t: (t[4] == "ARITH.VEC.FP"
                                   and any(x == "MEM.LD.VEC" for x in t[0:4])
                                   and any(x == "MEM.ST.VEC" for x in t[5:9])),
            },
            {
                "name": "LOAD_COMPUTE_WIDE",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "LD-V in left half and ≥3 VFPs in right half",
                "pred": lambda t: (t[4] == "ARITH.VEC.FP"
                                   and any(x == "MEM.LD.VEC" for x in t[0:4])
                                   and sum(1 for i in range(4, 9) if t[i] == "ARITH.VEC.FP") >= 3),
            },
            {
                "name": "COMPUTE_STORE_WIDE",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "≥3 VFPs in left half and ST-V in right half",
                "pred": lambda t: (t[4] == "ARITH.VEC.FP"
                                   and sum(1 for i in range(0, 5) if t[i] == "ARITH.VEC.FP") >= 3
                                   and any(x == "MEM.ST.VEC" for x in t[5:9])),
            },
        ],
    },
    11: {
        "center_idx": 5,
        "patterns": [
            {
                "name": "COMPUTE_BURST",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "≥8 of 11 instructions are ARITH.VEC.FP (captures long VFP chain)",
                "pred": lambda t: (t[5] == "ARITH.VEC.FP"
                                   and sum(1 for x in t if x == "ARITH.VEC.FP") >= 8),
            },
            {
                "name": "FULL_PIPELINE_LONG",
                "form": "ARITH.VEC.FP",
                "expected": "expert_higher",
                "desc": "LD-V in left 5, ST-V in right 5, VFP at center (covers P50 LD→ST span)",
                "pred": lambda t: (t[5] == "ARITH.VEC.FP"
                                   and any(x == "MEM.LD.VEC" for x in t[0:5])
                                   and any(x == "MEM.ST.VEC" for x in t[6:11])),
            },
            {
                "name": "DOUBLE_BUFFER_WIDE",
                "form": "MEM.LD.VEC",
                "expected": "expert_higher",
                "desc": "VFP on both sides of LD-V center (load inside compute burst)",
                "pred": lambda t: (t[5] == "MEM.LD.VEC"
                                   and any(x == "ARITH.VEC.FP" for x in t[0:5])
                                   and any(x == "ARITH.VEC.FP" for x in t[6:11])),
            },
        ],
    },
}


def get_pattern_key(pattern):
    """Return a stable key for grouping the same pattern across n-gram sizes."""
    return pattern["name"].split(" (")[0]
