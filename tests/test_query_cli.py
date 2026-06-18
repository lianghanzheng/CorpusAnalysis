#!/usr/bin/env python3
"""Unit tests for tools.query.cli."""

import tempfile
import unittest
from pathlib import Path

from tools.mark.marking import MarkedInstruction
from tools.query import cli


class TestQueryCLIKeywords(unittest.TestCase):
    def _sample_corpus(self):
        return {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1000, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1004, "add", "ARITH.SCALAR.INT", "ARITH", "x0, x1, x2"),
                        MarkedInstruction(0x1008, "fmla", "ARITH.VEC.FP", "ARITH", "v0.4s, v1.4s, v2.4s"),
                    ]
                },
            }
        }

    def _write_corpus(self, corpus: dict) -> Path:
        import json
        with tempfile.NamedTemporaryFile(mode="w", suffix=".json", delete=False) as f:
            payload = {
                "meta": {"version": "1.0", "taxonomy_version": "ARMv8"},
                "files": {},
            }
            for filename, file_data in corpus.items():
                payload["files"][filename] = {
                    "labels": file_data["labels"],
                    "functions": {},
                }
                for func_name, seq in file_data["functions"].items():
                    payload["files"][filename]["functions"][func_name] = [
                        {
                            "addr": f"0x{mi.addr:x}",
                            "opcode": mi.opcode,
                            "fine_tag": mi.fine_tag,
                            "coarse_tag": mi.coarse_tag,
                            "operands": mi.operands,
                        }
                        for mi in seq
                    ]
            json.dump(payload, f)
            return Path(f.name)

    def test_keywords_csv_output(self):
        corpus_path = self._write_corpus(self._sample_corpus())
        try:
            with tempfile.TemporaryDirectory() as tmpdir:
                output = Path(tmpdir) / "tags.csv"
                ret = cli.main([
                    str(corpus_path),
                    "--keywords",
                    "--keywords-format", "csv",
                    "--keywords-output", str(output),
                ])
                self.assertEqual(ret, 0)
                self.assertTrue(output.exists())
                text = output.read_text(encoding="utf-8")
                self.assertIn("rank,tag,count,frequency,cumulative_frequency", text)
                self.assertIn("NOP.ALL", text)
        finally:
            corpus_path.unlink(missing_ok=True)


    def test_richness_csv_output(self):
        corpus_path = self._write_corpus(self._sample_corpus())
        try:
            with tempfile.TemporaryDirectory() as tmpdir:
                output = Path(tmpdir) / "out.csv"
                ret = cli.main([
                    str(corpus_path),
                    "--richness",
                    "-o", str(output),
                ])
                self.assertEqual(ret, 0)
                richness_csv = output.with_name("out_richness.csv")
                entropy_csv = output.with_name("out_conditional_entropy.csv")
                self.assertTrue(richness_csv.exists())
                self.assertTrue(entropy_csv.exists())
                self.assertIn("file,function,tokens", richness_csv.read_text(encoding="utf-8"))
                self.assertIn("tag,tokens,types,conditional_entropy", entropy_csv.read_text(encoding="utf-8"))
        finally:
            corpus_path.unlink(missing_ok=True)


    def test_dispersion_csv_output(self):
        corpus_path = self._write_corpus(self._sample_corpus())
        try:
            with tempfile.TemporaryDirectory() as tmpdir:
                output = Path(tmpdir) / "out.csv"
                ret = cli.main([
                    str(corpus_path),
                    "--dispersion",
                    "-o", str(output),
                ])
                self.assertEqual(ret, 0)
                dispersion_csv = output.with_name("out_dispersion.csv")
                self.assertTrue(dispersion_csv.exists())
                text = dispersion_csv.read_text(encoding="utf-8")
                self.assertIn("token,total_freq,range_count,range_ratio,juillands_d,dp,arf", text)
                self.assertIn("NOP.ALL", text)
        finally:
            corpus_path.unlink(missing_ok=True)


    def test_ngram_csv_output(self):
        corpus_path = self._write_corpus(self._sample_corpus())
        try:
            with tempfile.TemporaryDirectory() as tmpdir:
                output = Path(tmpdir) / "out.csv"
                ret = cli.main([
                    str(corpus_path),
                    "--ngram", "2",
                    "-o", str(output),
                ])
                self.assertEqual(ret, 0)
                self.assertTrue(output.exists())
                text = output.read_text(encoding="utf-8")
                self.assertIn("rank,ngram,count", text)
        finally:
            corpus_path.unlink(missing_ok=True)


if __name__ == "__main__":
    unittest.main()
