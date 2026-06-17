#!/usr/bin/env python3
"""Unit tests for tools.query.keywords."""

import math
import unittest

from tools.mark.marking import MarkedInstruction
from tools.query.keywords import (
    conditional_entropy_by_tag,
    frequency_counts,
    document_frequency,
    mean_segmental_ttr,
    richness_metrics,
    tfidf_scores,
    keyness_scores,
    tag_distribution,
    type_token_ratio,
)


class TestKeywords(unittest.TestCase):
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

    def test_frequency_counts(self):
        corpus = self._sample_corpus()
        counts = frequency_counts(corpus, field="fine_tag")
        self.assertEqual(counts["NOP.ALL"], 2)
        self.assertEqual(counts["ARITH.SCALAR.INT"], 1)
        self.assertEqual(counts["ARITH.VEC.FP"], 1)
        self.assertEqual(counts["CTRL.INDIRECT"], 1)

    def test_document_frequency(self):
        corpus = self._sample_corpus()
        df = document_frequency(corpus, field="fine_tag")
        self.assertEqual(df["NOP.ALL"], 2)
        self.assertEqual(df["ARITH.SCALAR.INT"], 1)

    def test_tfidf_scores_order(self):
        corpus = self._sample_corpus()
        scores = tfidf_scores(corpus, field="fine_tag")
        self.assertTrue(len(scores) > 0)
        # Scores should be sorted descending
        for i in range(len(scores) - 1):
            self.assertGreaterEqual(scores[i][1], scores[i + 1][1])

    def test_tfidf_scores_unique_tokens(self):
        corpus = self._sample_corpus()
        scores = tfidf_scores(corpus, field="fine_tag")
        tokens = [token for token, _ in scores]
        self.assertEqual(len(tokens), len(set(tokens)))

    def test_keyness_scores(self):
        corpus_a = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "fmla", "ARITH.VEC.FP", "ARITH", "v0.4s"),
                        MarkedInstruction(0x1004, "fmla", "ARITH.VEC.FP", "ARITH", "v0.4s"),
                        MarkedInstruction(0x1008, "nop", "NOP.ALL", "NOP", ""),
                    ]
                },
            }
        }
        corpus_b = {
            "b.dis.s": {
                "labels": {},
                "functions": {
                    "_bar": [
                        MarkedInstruction(0x2000, "add", "ARITH.SCALAR.INT", "ARITH", "x0"),
                        MarkedInstruction(0x2004, "add", "ARITH.SCALAR.INT", "ARITH", "x0"),
                        MarkedInstruction(0x2008, "nop", "NOP.ALL", "NOP", ""),
                    ]
                },
            }
        }
        scores = keyness_scores(corpus_a, corpus_b, field="fine_tag")
        score_dict = dict(scores)
        self.assertGreater(score_dict["ARITH.VEC.FP"], 0)
        self.assertLess(score_dict["ARITH.SCALAR.INT"], 0)

    def test_keyness_empty_corpus_raises(self):
        corpus_empty = {"empty.dis.s": {"labels": {}, "functions": {"_empty": []}}}
        corpus_nonempty = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [MarkedInstruction(0x1000, "nop", "NOP.ALL", "NOP", "")]
                },
            }
        }
        with self.assertRaises(ValueError):
            keyness_scores(corpus_empty, corpus_nonempty, field="fine_tag")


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


class TestTagDistribution(unittest.TestCase):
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

    def test_distribution_sorted_by_count(self):
        corpus = self._sample_corpus()
        rows = tag_distribution(corpus, field="fine_tag")
        self.assertEqual(len(rows), 4)
        # NOP.ALL appears twice, others once
        self.assertEqual(rows[0]["tag"], "NOP.ALL")
        self.assertEqual(rows[0]["count"], 2)
        self.assertEqual(rows[0]["rank"], 1)

    def test_distribution_frequencies(self):
        corpus = self._sample_corpus()
        rows = tag_distribution(corpus, field="fine_tag")
        self.assertEqual(rows[0]["frequency"], 2 / 5)
        self.assertEqual(rows[0]["cumulative_frequency"], 2 / 5)
        # Cumulative should end at 1.0
        self.assertAlmostEqual(rows[-1]["cumulative_frequency"], 1.0)

    def test_distribution_coarse(self):
        corpus = self._sample_corpus()
        rows = tag_distribution(corpus, field="coarse_tag")
        tags = {row["tag"] for row in rows}
        self.assertEqual(tags, {"NOP", "ARITH", "CTRL"})

    def test_distribution_second_level(self):
        corpus = self._sample_corpus()
        rows = tag_distribution(corpus, field="second_level")
        tags = {row["tag"] for row in rows}
        # NOP.ALL is already at depth 1, so it maps to itself
        # ARITH.SCALAR.INT -> ARITH.SCALAR, ARITH.VEC.FP -> ARITH.VEC, CTRL.INDIRECT is already depth 1
        self.assertEqual(tags, {"NOP.ALL", "ARITH.SCALAR", "ARITH.VEC", "CTRL.INDIRECT"})
        # NOP.ALL appears twice, so it should be top
        self.assertEqual(rows[0]["tag"], "NOP.ALL")
        self.assertEqual(rows[0]["count"], 2)

    def test_distribution_empty_corpus(self):
        empty = {"empty.dis.s": {"labels": {}, "functions": {"_empty": []}}}
        rows = tag_distribution(empty, field="fine_tag")
        self.assertEqual(rows, [])


if __name__ == "__main__":
    unittest.main()
