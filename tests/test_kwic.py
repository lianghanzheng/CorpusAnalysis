#!/usr/bin/env python3
"""Unit tests for tools.query.kwic."""

import unittest

from tools.mark.marking import MarkedInstruction
from tools.query.kwic import kwic, format_kwic_match


class TestKWIC(unittest.TestCase):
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

    def test_kwic_exact_tag(self):
        corpus = self._sample_corpus()
        matches = kwic(corpus, "ARITH.VEC.FP", field="fine_tag", window=1)
        self.assertEqual(len(matches), 1)
        m = matches[0]
        self.assertEqual(m.file, "a.dis.s")
        self.assertEqual(m.func, "_foo")
        self.assertEqual(m.index, 2)
        self.assertEqual(m.target.opcode, "fmla")
        self.assertEqual(len(m.left), 1)
        self.assertEqual(len(m.right), 1)
        self.assertEqual(m.left[0].fine_tag, "ARITH.SCALAR.INT")
        self.assertEqual(m.right[0].fine_tag, "CTRL.INDIRECT")

    def test_kwic_window_clipped_at_start(self):
        corpus = self._sample_corpus()
        matches = kwic(corpus, "NOP.ALL", field="fine_tag", window=2)
        self.assertEqual(len(matches), 1)
        self.assertEqual(len(matches[0].left), 0)
        self.assertEqual(len(matches[0].right), 2)

    def test_kwic_regex(self):
        corpus = self._sample_corpus()
        matches = kwic(corpus, r"ARITH\.VEC", field="fine_tag", regex=True)
        self.assertEqual(len(matches), 1)
        self.assertEqual(matches[0].target.fine_tag, "ARITH.VEC.FP")

    def test_kwic_by_opcode(self):
        corpus = self._sample_corpus()
        matches = kwic(corpus, "fmla", field="opcode", window=0)
        self.assertEqual(len(matches), 1)
        self.assertEqual(len(matches[0].left), 0)
        self.assertEqual(len(matches[0].right), 0)

    def test_kwic_no_match(self):
        corpus = self._sample_corpus()
        matches = kwic(corpus, "NONEXISTENT", field="fine_tag")
        self.assertEqual(matches, [])

    def test_kwic_max_results(self):
        corpus = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(i, "nop", "NOP.ALL", "NOP", "")
                        for i in range(10)
                    ]
                },
            }
        }
        matches = kwic(corpus, "NOP.ALL", field="fine_tag", max_results=3)
        self.assertEqual(len(matches), 3)

    def test_format_kwic_match(self):
        corpus = self._sample_corpus()
        matches = kwic(corpus, "ARITH.VEC.FP", field="fine_tag", window=1)
        text = format_kwic_match(matches[0])
        self.assertIn("a.dis.s", text)
        self.assertIn("ARITH.VEC.FP", text)
        self.assertIn("ARITH.SCALAR.INT", text)


if __name__ == "__main__":
    unittest.main()
