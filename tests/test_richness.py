#!/usr/bin/env python3
"""Unit tests for tools.query.richness."""

import unittest

from tools.mark.marking import MarkedInstruction
from tools.query.richness import (
    conditional_entropy_by_tag,
    mean_segmental_ttr,
    richness_metrics,
    type_token_ratio,
)


class TestTypeTokenRatio(unittest.TestCase):
    def test_empty_tokens(self):
        self.assertEqual(type_token_ratio([]), 0.0)

    def test_all_unique(self):
        self.assertEqual(type_token_ratio(["a", "b", "c"]), 1.0)

    def test_all_same(self):
        self.assertEqual(type_token_ratio(["a", "a", "a"]), 1 / 3)


class TestMeanSegmentalTtr(unittest.TestCase):
    def test_empty(self):
        self.assertEqual(mean_segmental_ttr([], window_size=2), 0.0)

    def test_invalid_window(self):
        with self.assertRaises(ValueError):
            mean_segmental_ttr(["a"], window_size=0)

    def test_non_overlapping_windows(self):
        # [a,b,c,a] with window=2 -> [1.0, 1.0] -> avg 1.0
        self.assertEqual(mean_segmental_ttr(["a", "b", "c", "a"], window_size=2), 1.0)

    def test_partial_window(self):
        # [a,a,b] with window=2 -> [0.5, 1.0] -> avg 0.75
        self.assertEqual(mean_segmental_ttr(["a", "a", "b"], window_size=2), 0.75)


class TestRichnessMetrics(unittest.TestCase):
    def _sample_corpus(self):
        return {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1004, "add", "ARITH.SCALAR.INT", "ARITH", "x0, x1, x2"),
                        MarkedInstruction(0x1008, "fmla", "ARITH.VEC.FP", "ARITH", "v0.4s, v1.4s, v2.4s"),
                    ],
                    "_bar": [
                        MarkedInstruction(0x1010, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1014, "ret", "CTRL.INDIRECT", "CTRL", ""),
                    ],
                },
            }
        }

    def test_richness_per_segment(self):
        corpus = self._sample_corpus()
        rows = richness_metrics(corpus, fields=("opcode", "fine_tag"), msttr_window=2)
        self.assertEqual(len(rows), 2)
        foo = [r for r in rows if r["function"] == "_foo"][0]
        self.assertEqual(foo["tokens"], 3)
        self.assertEqual(foo["opcode_types"], 3)
        self.assertEqual(foo["opcode_ttr"], 1.0)
        self.assertEqual(foo["fine_tag_types"], 3)
        self.assertEqual(foo["fine_tag_ttr"], 1.0)

    def test_msttr_column(self):
        corpus = self._sample_corpus()
        rows = richness_metrics(corpus, msttr_window=2)
        bar = [r for r in rows if r["function"] == "_bar"][0]
        self.assertEqual(bar["msttr_window"], 2)
        # [nop, ret] -> TTR 1.0
        self.assertEqual(bar["msttr"], 1.0)

    def test_empty_segment_ignored(self):
        corpus = {"empty.dis.s": {"labels": {}, "functions": {"_empty": []}}}
        rows = richness_metrics(corpus)
        self.assertEqual(rows, [])


class TestConditionalEntropy(unittest.TestCase):
    def test_single_opcode_per_tag(self):
        corpus = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1004, "add", "ARITH.SCALAR.INT", "ARITH", ""),
                    ]
                }
            }
        }
        rows = conditional_entropy_by_tag(corpus)
        for row in rows:
            self.assertEqual(row["conditional_entropy"], 0.0)

    def test_entropy_with_multiple_opcodes(self):
        corpus = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "add", "ARITH.SCALAR.INT", "ARITH", ""),
                        MarkedInstruction(0x1004, "sub", "ARITH.SCALAR.INT", "ARITH", ""),
                    ]
                }
            }
        }
        rows = conditional_entropy_by_tag(corpus)
        arith = [r for r in rows if r["tag"] == "ARITH.SCALAR.INT"][0]
        # two opcodes each with p=0.5 -> H = 1.0
        self.assertAlmostEqual(arith["conditional_entropy"], 1.0)

    def test_sorted_by_entropy_descending(self):
        corpus = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1004, "add", "ARITH.SCALAR.INT", "ARITH", ""),
                        MarkedInstruction(0x1008, "sub", "ARITH.SCALAR.INT", "ARITH", ""),
                    ]
                }
            }
        }
        rows = conditional_entropy_by_tag(corpus)
        entropies = [r["conditional_entropy"] for r in rows]
        for i in range(len(entropies) - 1):
            self.assertGreaterEqual(entropies[i], entropies[i + 1])


if __name__ == "__main__":
    unittest.main()
