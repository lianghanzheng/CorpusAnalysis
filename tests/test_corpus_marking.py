#!/usr/bin/env python3
"""Unit tests for corpus_marking.py."""

import sys
import tempfile
import os
from pathlib import Path
import unittest

sys.path.insert(0, str(Path(__file__).parent.parent / "tools"))

from asm_parser import Instruction
from corpus_marking import (
    MarkedInstruction,
    disambiguate_by_operands,
    mark_instruction,
    mark_instructions,
    mark_file,
    mark_corpus,
)


class TestDisambiguateByOperands(unittest.TestCase):
    """Tests for disambiguate_by_operands."""

    def test_arith_float_vector(self):
        self.assertEqual(
            disambiguate_by_operands("fmla", "ARITH", "v0.4s, v1.4s, v2.4s"),
            "ARITH.VEC.FP",
        )

    def test_arith_float_scalar(self):
        self.assertEqual(
            disambiguate_by_operands("fmla", "ARITH", "s0, s1, s2"),
            "ARITH.SCALAR.FP",
        )

    def test_arith_int_vector(self):
        self.assertEqual(
            disambiguate_by_operands("add", "ARITH", "v0.16b, v1.16b, v2.16b"),
            "ARITH.VEC.INT",
        )

    def test_arith_int_scalar(self):
        self.assertEqual(
            disambiguate_by_operands("add", "ARITH", "x0, x1, x2"),
            "ARITH.SCALAR.INT",
        )

    def test_logic_vector(self):
        self.assertEqual(
            disambiguate_by_operands("and", "LOGIC", "v0.16b, v1.16b, v2.16b"),
            "LOGIC.VEC",
        )

    def test_logic_scalar(self):
        self.assertEqual(
            disambiguate_by_operands("and", "LOGIC", "x0, x1, x2"),
            "LOGIC.SCALAR",
        )

    def test_non_ambiguous_returns_unchanged(self):
        self.assertEqual(
            disambiguate_by_operands("ldr", "MEM-LD.SCALAR", "x0, [sp]"),
            "MEM-LD.SCALAR",
        )

    def test_fmov_scalar(self):
        self.assertEqual(
            disambiguate_by_operands("fmov", "ARITH", "s0, w0"),
            "ARITH.SCALAR.FP",
        )


class TestMarkInstruction(unittest.TestCase):
    def test_explicit_tag(self):
        inst = Instruction(0x1040, "nop", "", "")
        marked = mark_instruction(inst)
        self.assertEqual(marked.fine_tag, "NOP.ALL")
        self.assertEqual(marked.coarse_tag, "NOP")

    def test_ambiguous_float_vector(self):
        inst = Instruction(0x1044, "fmla", "v0.4s, v1.4s, v2.4s", "")
        marked = mark_instruction(inst)
        self.assertEqual(marked.fine_tag, "ARITH.VEC.FP")
        self.assertEqual(marked.coarse_tag, "ARITH")

    def test_ambiguous_int_scalar(self):
        inst = Instruction(0x1048, "add", "x0, x1, x2", "")
        marked = mark_instruction(inst)
        self.assertEqual(marked.fine_tag, "ARITH.SCALAR.INT")
        self.assertEqual(marked.coarse_tag, "ARITH")

    def test_unknown_opcode(self):
        inst = Instruction(0x104C, "xyz123", "x0", "")
        marked = mark_instruction(inst)
        self.assertEqual(marked.fine_tag, "UNK")
        self.assertEqual(marked.coarse_tag, "UNK")

    def test_marked_instruction_fields(self):
        inst = Instruction(0x1050, "ldr", "x0, [sp, #8]", "")
        marked = mark_instruction(inst)
        self.assertEqual(marked.addr, 0x1050)
        self.assertEqual(marked.opcode, "ldr")
        self.assertEqual(marked.operands, "x0, [sp, #8]")


class TestMarkFile(unittest.TestCase):
    SAMPLE = """\
0000000000001040 <_foo>:
    1040: d503201f 	nop
    1044: 910043ff 	add	sp, sp, #0x10
    1048: b9400fe0 	ldr	w0, [sp, #12]
    104c: d65f03c0 	ret

0000000000001050 <_bar>:
    1050: 0e201c00 	add	v0.4s, v1.4s, v2.4s
    1054: d65f03c0 	ret
"""

    def _write_temp(self, content: str, suffix: str = ".dis.s") -> Path:
        with tempfile.NamedTemporaryFile(mode='w', suffix=suffix, delete=False) as f:
            f.write(content)
            return Path(f.name)

    def test_mark_file(self):
        path = self._write_temp(self.SAMPLE)
        try:
            functions = mark_file(path)
            self.assertIn("_foo", functions)
            self.assertIn("_bar", functions)

            foo = functions["_foo"]
            self.assertEqual(len(foo), 4)
            self.assertEqual(foo[0].fine_tag, "NOP.ALL")
            self.assertEqual(foo[1].fine_tag, "ARITH.SCALAR.INT")
            self.assertEqual(foo[2].fine_tag, "MEM-LD.SCALAR")
            self.assertEqual(foo[3].fine_tag, "CTRL.INDIRECT")

            bar = functions["_bar"]
            self.assertEqual(len(bar), 2)
            self.assertEqual(bar[0].fine_tag, "ARITH.VEC.INT")
            self.assertEqual(bar[1].fine_tag, "CTRL.INDIRECT")
        finally:
            os.unlink(path)

    def test_mark_file_no_functions(self):
        """If there are no function-entry labels, return empty dict."""
        path = self._write_temp("    1000: d503201f 	nop\n")
        try:
            functions = mark_file(path)
            self.assertEqual(functions, {})
        finally:
            os.unlink(path)


class TestMarkCorpus(unittest.TestCase):
    def test_mark_corpus(self):
        with tempfile.TemporaryDirectory() as tmpdir:
            corpus_dir = Path(tmpdir)
            (corpus_dir / "a.dis.s").write_text("""\
0000000000001040 <_foo>:
    1040: d503201f 	nop
    1044: d65f03c0 	ret
""")
            (corpus_dir / "b.dis.s").write_text("""\
0000000000001050 <_bar>:
    1050: 0e201c00 	add	v0.4s, v1.4s, v2.4s
    1054: d65f03c0 	ret
""")
            # A non-.dis.s file should be ignored
            (corpus_dir / "readme.txt").write_text("hello")

            result = mark_corpus(corpus_dir)
            self.assertEqual(sorted(result.keys()), ["a.dis.s", "b.dis.s"])
            self.assertIn("functions", result["a.dis.s"])
            self.assertIn("labels", result["a.dis.s"])
            self.assertIn("_foo", result["a.dis.s"]["functions"])
            self.assertIn("_bar", result["b.dis.s"]["functions"])


if __name__ == "__main__":
    unittest.main()
