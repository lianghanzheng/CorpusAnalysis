#!/usr/bin/env python3
"""Unit tests for cli.py."""

import sys
import tempfile
import os
from io import StringIO
from pathlib import Path
import unittest

from tools.mark.cli import main


class TestCli(unittest.TestCase):
    SAMPLE = """\
0000000000001040 <_foo>:
    1040: d503201f 	nop
    1044: 910043ff 	add	sp, sp, #0x10
    1048: d65f03c0 	ret
"""

    def _write_temp_file(self, content: str, suffix: str = ".dis.s") -> Path:
        with tempfile.NamedTemporaryFile(mode='w', suffix=suffix, delete=False) as f:
            f.write(content)
            return Path(f.name)

    def _run(self, argv: list[str]) -> str:
        """Run CLI with given args and capture stdout + stderr."""
        old_stdout = sys.stdout
        old_stderr = sys.stderr
        try:
            sys.stdout = StringIO()
            sys.stderr = StringIO()
            main(argv)
            return sys.stdout.getvalue() + sys.stderr.getvalue()
        finally:
            sys.stdout = old_stdout
            sys.stderr = old_stderr

    def test_summary_single_file(self):
        path = self._write_temp_file(self.SAMPLE)
        try:
            out = self._run([str(path), "--summary"])
            self.assertIn("Files:        1", out)
            self.assertIn("Functions:    1", out)
            self.assertIn("Instructions: 3", out)
            self.assertIn("ARITH", out)
            self.assertIn("CTRL", out)
        finally:
            os.unlink(path)

    def test_summary_directory(self):
        with tempfile.TemporaryDirectory() as tmpdir:
            d = Path(tmpdir)
            (d / "a.dis.s").write_text(self.SAMPLE)
            (d / "b.dis.s").write_text(self.SAMPLE)
            (d / "readme.txt").write_text("ignore me")

            out = self._run([str(d), "--summary"])
            self.assertIn("Files:        2", out)
            self.assertIn("Functions:    2", out)
            self.assertIn("Instructions: 6", out)

    def test_show_tags(self):
        path = self._write_temp_file(self.SAMPLE)
        try:
            out = self._run([str(path), "--show-tags"])
            self.assertIn("==", out)
            self.assertIn("_foo", out)
            self.assertIn("NOP.ALL", out)
            self.assertIn("ARITH.SCALAR.INT", out)
        finally:
            os.unlink(path)

    def test_export_json(self):
        path = self._write_temp_file(self.SAMPLE)
        try:
            with tempfile.TemporaryDirectory() as tmpdir:
                out_path = Path(tmpdir) / "tagged.json"
                stdout = self._run([str(path), "-o", str(out_path)])
                self.assertIn("Wrote", stdout)
                self.assertTrue(out_path.exists())
                content = out_path.read_text()
                self.assertIn("_foo", content)
                self.assertIn("NOP.ALL", content)
        finally:
            os.unlink(path)

    def test_export_csv(self):
        path = self._write_temp_file(self.SAMPLE)
        try:
            with tempfile.TemporaryDirectory() as tmpdir:
                out_path = Path(tmpdir) / "tagged.csv"
                stdout = self._run([str(path), "-o", str(out_path), "-f", "csv"])
                self.assertIn("Wrote", stdout)
                self.assertTrue(out_path.exists())
                content = out_path.read_text()
                self.assertIn("fine_tag", content)
                self.assertIn("NOP.ALL", content)
        finally:
            os.unlink(path)

    def test_nonexistent_input(self):
        out = self._run(["/nonexistent/path.dis.s"])
        self.assertIn("Error", out)


if __name__ == "__main__":
    unittest.main()
