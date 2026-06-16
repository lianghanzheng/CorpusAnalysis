#!/usr/bin/env python3
"""Unit tests for corpus_io.py."""

import json
import csv
import tempfile
from pathlib import Path
import unittest

from tools.corpus_marking import MarkedInstruction
from tools.corpus_io import (
    export_json,
    load_json,
    export_jsonl,
    load_jsonl,
    export_csv,
    validate_corpus,
)


class TestJsonRoundTrip(unittest.TestCase):
    """Tests for export_json / load_json round-trip."""

    def setUp(self):
        self.sample = {
            "a.dis.s": {
                "labels": {0x1040: "_foo"},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1040, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1044, "add", "ARITH.SCALAR.INT", "ARITH", "x0, x1, x2"),
                    ]
                },
            }
        }

    def test_round_trip(self):
        with tempfile.TemporaryDirectory() as tmpdir:
            path = Path(tmpdir) / "corpus.json"
            export_json(self.sample, path, source="corpus/test/")
            loaded = load_json(path)

        self.assertIn("a.dis.s", loaded)
        self.assertEqual(loaded["a.dis.s"]["labels"], {0x1040: "_foo"})

        foo = loaded["a.dis.s"]["functions"]["_foo"]
        self.assertEqual(len(foo), 2)
        self.assertIsInstance(foo[0], MarkedInstruction)
        self.assertEqual(foo[0].addr, 0x1040)
        self.assertEqual(foo[0].fine_tag, "NOP.ALL")
        self.assertEqual(foo[1].addr, 0x1044)
        self.assertEqual(foo[1].operands, "x0, x1, x2")

    def test_export_structure(self):
        with tempfile.TemporaryDirectory() as tmpdir:
            path = Path(tmpdir) / "corpus.json"
            export_json(self.sample, path, taxonomy_version="ARMv8-v1")
            with open(path) as f:
                payload = json.load(f)

        self.assertIn("meta", payload)
        self.assertIn("files", payload)
        self.assertEqual(payload["meta"]["taxonomy_version"], "ARMv8-v1")

        file_data = payload["files"]["a.dis.s"]
        self.assertIn("labels", file_data)
        self.assertIn("functions", file_data)
        self.assertEqual(file_data["labels"]["0x1040"], "_foo")

        inst = file_data["functions"]["_foo"][0]
        self.assertEqual(inst["addr"], "0x1040")
        self.assertEqual(inst["fine_tag"], "NOP.ALL")
        self.assertEqual(inst["coarse_tag"], "NOP")


class TestJsonl(unittest.TestCase):
    def test_export_and_load(self):
        sample = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1040, "nop", "NOP.ALL", "NOP", ""),
                    ]
                },
            }
        }
        with tempfile.TemporaryDirectory() as tmpdir:
            path = Path(tmpdir) / "corpus.jsonl"
            export_jsonl(sample, path)
            records = list(load_jsonl(path))

        self.assertEqual(len(records), 1)
        self.assertEqual(records[0]["file"], "a.dis.s")
        self.assertEqual(records[0]["func"], "_foo")
        self.assertEqual(records[0]["instructions"][0]["opcode"], "nop")


class TestCsv(unittest.TestCase):
    def test_export_csv(self):
        sample = {
            "a.dis.s": {
                "labels": {},
                "functions": {
                    "_foo": [
                        MarkedInstruction(0x1040, "nop", "NOP.ALL", "NOP", ""),
                        MarkedInstruction(0x1044, "add", "ARITH.SCALAR.INT", "ARITH", "x0, x1, x2"),
                    ]
                },
            }
        }
        with tempfile.TemporaryDirectory() as tmpdir:
            path = Path(tmpdir) / "corpus.csv"
            export_csv(sample, path)
            with open(path, newline="") as f:
                reader = csv.DictReader(f)
                rows = list(reader)

        self.assertEqual(len(rows), 2)
        self.assertEqual(rows[0]["file"], "a.dis.s")
        self.assertEqual(rows[0]["func"], "_foo")
        self.assertEqual(rows[0]["addr"], "0x1040")
        self.assertEqual(rows[0]["fine_tag"], "NOP.ALL")
        self.assertEqual(rows[1]["operands"], "x0, x1, x2")


class TestValidateCorpus(unittest.TestCase):
    def test_valid(self):
        payload = {
            "meta": {"version": "1.0", "taxonomy_version": "ARMv8"},
            "files": {
                "a.dis.s": {
                    "labels": {},
                    "functions": {
                        "_foo": [
                            {
                                "addr": "0x1040",
                                "opcode": "nop",
                                "fine_tag": "NOP.ALL",
                                "coarse_tag": "NOP",
                                "operands": "",
                            }
                        ]
                    },
                }
            },
        }
        self.assertTrue(validate_corpus(payload))
        self.assertTrue(validate_corpus(payload, taxonomy_version="ARMv8"))

    def test_invalid_version(self):
        payload = {
            "meta": {"taxonomy_version": "ARMv8"},
            "files": {},
        }
        self.assertFalse(validate_corpus(payload, taxonomy_version="Other"))

    def test_missing_meta(self):
        payload = {"files": {}}
        self.assertFalse(validate_corpus(payload))

    def test_invalid_tag(self):
        payload = {
            "meta": {"version": "1.0", "taxonomy_version": "ARMv8"},
            "files": {
                "a.dis.s": {
                    "labels": {},
                    "functions": {
                        "_foo": [
                            {
                                "addr": "0x1040",
                                "opcode": "nop",
                                "fine_tag": "NOT.A.TAG",
                                "coarse_tag": "NOP",
                                "operands": "",
                            }
                        ]
                    },
                }
            },
        }
        self.assertFalse(validate_corpus(payload))

    def test_missing_field(self):
        payload = {
            "meta": {"version": "1.0"},
            "files": {
                "a.dis.s": {
                    "labels": {},
                    "functions": {
                        "_foo": [
                            {
                                "addr": "0x1040",
                                "opcode": "nop",
                                # missing fine_tag
                                "coarse_tag": "NOP",
                                "operands": "",
                            }
                        ]
                    },
                }
            },
        }
        self.assertFalse(validate_corpus(payload))


if __name__ == "__main__":
    unittest.main()
