#!/usr/bin/env python3
"""Unit tests for tools.query.ngram."""

import unittest

from tools.mark.marking import MarkedInstruction
from tools.query.ngram import ngram_counts, top_ngrams, ngram_coverage, format_ngram


class TestNgram(unittest.TestCase):
    def _sample_corpus(self):
        return {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1004, "add", "ARITH.SCALAR.INT", "ARITH", "x0, x1, x2"),
                        MarkedInstruction(0x1008, "fmla", "ARITH.VEC.FP", "ARITH", "v0.4s, v1.4s, v2.4s"),
                        MarkedInstruction(0x100C, "ret", "CTRL.INDIRECT", "CTRL", ""),
                    ]
                },
            }
        }

    def test_bigram_counts(self):
        corpus = self._sample_corpus()
        counts = ngram_counts(corpus, n=2, field="fine_tag")
        self.assertEqual(counts[("NOP.ALL", "ARITH.SCALAR.INT")], 1)
        self.assertEqual(counts[("ARITH.SCALAR.INT", "ARITH.VEC.FP")], 1)
        self.assertEqual(counts[("ARITH.VEC.FP", "CTRL.INDIRECT")], 1)

    def test_trigram_short_segment(self):
        corpus = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1004, "ret", "CTRL.INDIRECT", "CTRL", ""),
                    ]
                },
            }
        }
        counts = ngram_counts(corpus, n=3, field="fine_tag")
        self.assertEqual(len(counts), 0)

    def test_top_ngrams(self):
        corpus = self._sample_corpus()
        top = top_ngrams(corpus, n=2, field="fine_tag", top_k=2)
        self.assertEqual(len(top), 2)
        self.assertTrue(all(isinstance(ngram, tuple) and isinstance(count, int) for ngram, count in top))

    def test_ngram_coverage(self):
        corpus = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1004, "ret", "CTRL.INDIRECT", "CTRL", ""),
                    ]
                },
            },
            "b.dis.s": {
                "labels": {},
                "functions": {
                    "_bar": [
                        MarkedInstruction(0x2000, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x2004, "ret", "CTRL.INDIRECT", "CTRL", ""),
                    ]
                },
            },
        }
        coverage = ngram_coverage(corpus, n=2, field="fine_tag")
        self.assertEqual(coverage[("NOP.ALL", "CTRL.INDIRECT")], 2)

    def test_format_ngram(self):
        self.assertEqual(format_ngram(("A", "B", "C")), "A -> B -> C")

    def test_ngram_by_opcode(self):
        corpus = self._sample_corpus()
        counts = ngram_counts(corpus, n=2, field="opcode")
        self.assertEqual(counts[("nop", "add")], 1)


if __name__ == "__main__":
    unittest.main()
