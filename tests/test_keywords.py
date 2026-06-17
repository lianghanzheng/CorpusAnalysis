#!/usr/bin/env python3
"""Unit tests for tools.query.keywords."""

import math
import unittest

from tools.mark.marking import MarkedInstruction
from tools.query.keywords import (
    frequency_counts,
    document_frequency,
    tfidf_scores,
    keyness_scores,
    tag_distribution,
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
