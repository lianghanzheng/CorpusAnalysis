#!/usr/bin/env python3
"""Unit tests for tools.query.query."""

import tempfile
from pathlib import Path
import unittest

from tools.mark.marking import MarkedInstruction
from tools.query.query import (
    FunctionStats,
    compute_function_stats,
    corpus_summary,
    parse_predicate,
    query_by_predicate,
    rank_functions,
    scalar_vector_distribution,
)


class TestComputeFunctionStats(unittest.TestCase):
    def test_basic(self):
        seq = [
            MarkedInstruction(0x1040, "nop", "NOP.ALL", "NOP", ""),
            MarkedInstruction(0x1044, "add", "ARITH.SCALAR.INT", "ARITH", "x0, x1, x2"),
            MarkedInstruction(0x1048, "fmla", "ARITH.VEC.FP", "ARITH", "v0.4s, v1.4s, v2.4s"),
            MarkedInstruction(0x104C, "ret", "CTRL.INDIRECT", "CTRL", ""),
        ]
        stats = compute_function_stats(seq)
        self.assertEqual(stats.total_ops, 4)
        self.assertEqual(stats.arith_density, 0.5)
        self.assertEqual(stats.arith_vec_ratio, 0.5)
        self.assertEqual(stats.arith_scalar_ratio, 0.5)
        self.assertEqual(stats.ctrl_density, 0.25)
        self.assertEqual(stats.max_arith_chain, 2)

    def test_empty(self):
        stats = compute_function_stats([])
        self.assertEqual(stats.total_ops, 0)
        self.assertEqual(stats.max_arith_chain, 0)

    def test_mem_ratios(self):
        seq = [
            MarkedInstruction(0x1040, "ldr", "MEM.LD.SCALAR", "MEM", "x0, [sp]"),
            MarkedInstruction(0x1044, "ld1", "MEM.LD.VEC", "MEM", "v0.16b, [x0]"),
            MarkedInstruction(0x1048, "str", "MEM.ST.SCALAR", "MEM", "x0, [sp]"),
            MarkedInstruction(0x104C, "nop", "NOP.ALL", "NOP", ""),
        ]
        stats = compute_function_stats(seq)
        self.assertEqual(stats.mem_ld_ratio, 0.5)
        self.assertEqual(stats.mem_st_ratio, 0.25)


class TestCorpusSummary(unittest.TestCase):
    def test_summary(self):
        data = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1040, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1044, "fmla", "ARITH.VEC.FP", "ARITH", "v0.4s"),
                    ]
                },
            }
        }
        summary = corpus_summary(data)
        self.assertEqual(summary["files"], 1)
        self.assertEqual(summary["functions"], 1)
        self.assertEqual(summary["instructions"], 2)
        self.assertEqual(summary["coarse_counts"]["NOP"], 1)
        self.assertEqual(summary["coarse_counts"]["ARITH"], 1)
        self.assertEqual(summary["vector_count"], 1)
        self.assertEqual(summary["scalar_count"], 1)


class TestPredicate(unittest.TestCase):
    def test_parse_valid(self):
        pred = parse_predicate("arith_vec_ratio > 0.5")
        stats = FunctionStats(
            total_ops=10,
            arith_density=0.6,
            arith_vec_ratio=0.7,
            arith_scalar_ratio=0.3,
            mem_ld_ratio=0.1,
            mem_st_ratio=0.1,
            ctrl_density=0.1,
            max_arith_chain=3,
            tag_counts={},
        )
        self.assertTrue(pred(stats))

    def test_parse_invalid_field(self):
        with self.assertRaises(ValueError):
            parse_predicate("unknown_field > 0.5")

    def test_parse_invalid_format(self):
        with self.assertRaises(ValueError):
            parse_predicate("arith_vec_ratio")


class TestQueryByPredicate(unittest.TestCase):
    def test_filter(self):
        data = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1040, "fmla", "ARITH.VEC.FP", "ARITH", "v0.4s"),
                    ],
                    "_bar": [
                        MarkedInstruction(0x1050, "add", "ARITH.SCALAR.INT", "ARITH", "x0"),
                    ],
                },
            }
        }
        results = query_by_predicate(data, parse_predicate("arith_vec_ratio > 0.5"))
        self.assertEqual(len(results), 1)
        self.assertEqual(results[0][1], "_foo")


class TestRankFunctions(unittest.TestCase):
    def test_rank(self):
        data = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1040, "add", "ARITH.SCALAR.INT", "ARITH", "x0"),
                        MarkedInstruction(0x1044, "add", "ARITH.SCALAR.INT", "ARITH", "x1"),
                    ],
                    "_bar": [
                        MarkedInstruction(0x1050, "nop", "NOP.ALL", "NOP", ""),
                    ],
                },
            }
        }
        top = rank_functions(data, "total_ops")
        self.assertEqual(top[0][1], "_foo")
        self.assertEqual(top[0][2], 2)


class TestScalarVectorDistribution(unittest.TestCase):
    def test_distribution(self):
        data = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1040, "fmla", "ARITH.VEC.FP", "ARITH", "v0.4s"),
                        MarkedInstruction(0x1044, "add", "ARITH.SCALAR.INT", "ARITH", "x0"),
                    ]
                },
            }
        }
        dist = scalar_vector_distribution(data)
        self.assertEqual(dist["vector"], 1)
        self.assertEqual(dist["scalar"], 1)
        self.assertEqual(dist["vector_ratio"], 0.5)


if __name__ == "__main__":
    unittest.main()
