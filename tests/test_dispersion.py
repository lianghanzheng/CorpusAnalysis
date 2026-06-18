#!/usr/bin/env python3
"""Unit tests for tools.query.dispersion."""

import unittest

from tools.mark.marking import MarkedInstruction
from tools.query.dispersion import _token_dispersion, dispersion_metrics


class TestTokenDispersion(unittest.TestCase):
    def test_perfectly_even_distribution(self):
        # 4 个段，每段 1 次
        row = _token_dispersion([1, 1, 1, 1], token="even")
        self.assertEqual(row["total_freq"], 4)
        self.assertEqual(row["range_count"], 4)
        self.assertEqual(row["range_ratio"], 1.0)
        self.assertEqual(row["juillands_d"], 1.0)
        self.assertEqual(row["dp"], 0.0)

    def test_all_in_one_segment(self):
        row = _token_dispersion([4, 0, 0, 0], token="concentrated")
        self.assertEqual(row["total_freq"], 4)
        self.assertEqual(row["range_count"], 1)
        self.assertEqual(row["range_ratio"], 0.25)
        self.assertEqual(row["juillands_d"], 0.0)
        self.assertEqual(row["dp"], 0.75)

    def test_mixed_distribution(self):
        row = _token_dispersion([3, 1, 0, 0], token="mixed")
        self.assertEqual(row["total_freq"], 4)
        self.assertEqual(row["range_count"], 2)
        self.assertAlmostEqual(row["dp"], 0.5)
        self.assertGreater(row["juillands_d"], 0.0)
        self.assertLess(row["juillands_d"], 1.0)


class TestDispersionMetrics(unittest.TestCase):
    def _sample_corpus(self):
        return {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1004, "add", "ARITH.SCALAR.INT", "ARITH", ""),
                    ],
                    "_bar": [
                        MarkedInstruction(0x1010, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1014, "ret", "CTRL.INDIRECT", "CTRL", ""),
                    ],
                },
            }
        }

    def test_dispersion_per_token(self):
        corpus = self._sample_corpus()
        rows = dispersion_metrics(corpus, field="opcode")
        by_token = {r["token"]: r for r in rows}
        self.assertIn("nop", by_token)
        self.assertIn("add", by_token)
        # nop 出现在两个段中
        self.assertEqual(by_token["nop"]["range_count"], 2)
        self.assertEqual(by_token["nop"]["range_ratio"], 1.0)

    def test_sorted_by_total_freq(self):
        corpus = self._sample_corpus()
        rows = dispersion_metrics(corpus, field="opcode")
        self.assertEqual(rows[0]["token"], "nop")
        self.assertEqual(rows[0]["total_freq"], 2)

    def test_empty_corpus(self):
        empty = {"empty.dis.s": {"labels": {}, "functions": {"_empty": []}}}
        rows = dispersion_metrics(empty, field="fine_tag")
        self.assertEqual(rows, [])

    def test_invalid_field_raises(self):
        with self.assertRaises(ValueError):
            dispersion_metrics({}, field="invalid")


if __name__ == "__main__":
    unittest.main()
