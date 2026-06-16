#!/usr/bin/env python3
"""Unit tests for asm_parser.py."""

import sys
import tempfile
import os
from pathlib import Path
import unittest

sys.path.insert(0, str(Path(__file__).parent.parent / "tools"))

from asm_parser import (
    Instruction,
    parse_disassembly,
    get_function_boundaries,
    parse_operands,
    extract_registers,
    infer_vector_vs_scalar,
)


class TestParseDisassembly(unittest.TestCase):
    """Tests for parse_disassembly."""

    SAMPLE_OBJDUMP = """\
0000000000001040 <_foo>:
    1040: d503201f 	nop
    1044: 910043ff 	add	sp, sp, #0x10
    1048: 94000000 	bl	1040 <_foo>
    104c: d65f03c0 	ret

0000000000001050 <_bar>:
    1050: b9000fe0 	str	w0, [sp, #12]
    1054: 14000002 	b	105c <_bar+0xc>
    1058: d503201f 	nop
    105c: d65f03c0 	ret
"""

    def _write_temp(self, content: str) -> str:
        with tempfile.NamedTemporaryFile(mode='w', suffix='.dis.s', delete=False) as f:
            f.write(content)
            return f.name

    def test_parse_basic(self):
        path = self._write_temp(self.SAMPLE_OBJDUMP)
        try:
            insts, labels = parse_disassembly(path)
            self.assertEqual(len(insts), 8)
            self.assertEqual(insts[0].opcode, 'nop')
            self.assertEqual(insts[0].operands, '')
            self.assertEqual(insts[1].opcode, 'add')
            self.assertEqual(insts[1].operands, 'sp, sp, #0x10')
            self.assertEqual(insts[2].opcode, 'bl')
            self.assertEqual(insts[3].opcode, 'ret')
            self.assertEqual(len(labels), 2)
            self.assertIn(0x1040, labels)
            self.assertEqual(labels[0x1040], '_foo')
            self.assertEqual(labels[0x1050], '_bar')
        finally:
            os.unlink(path)

    def test_parse_empty(self):
        path = self._write_temp('')
        try:
            insts, labels = parse_disassembly(path)
            self.assertEqual(insts, [])
            self.assertEqual(labels, {})
        finally:
            os.unlink(path)

    def test_parse_local_labels(self):
        """Labels with +offset should be captured but not treated as function entries."""
        text = """\
    105c <_bar+0xc>:
    105c: d503201f 	nop
"""
        path = self._write_temp(text)
        try:
            insts, labels = parse_disassembly(path)
            self.assertEqual(len(insts), 1)
            self.assertEqual(len(labels), 1)
            self.assertEqual(labels[0x105c], '_bar+0xc')
        finally:
            os.unlink(path)


class TestGetFunctionBoundaries(unittest.TestCase):
    def test_boundaries(self):
        insts = [
            Instruction(0x1040, 'nop', '', ''),
            Instruction(0x1044, 'add', 'sp, sp, #0x10', ''),
            Instruction(0x1048, 'bl', '1040 <_foo>', ''),
            Instruction(0x104c, 'ret', '', ''),
            Instruction(0x1050, 'str', 'w0, [sp, #12]', ''),
            Instruction(0x1054, 'b', '105c <_bar+0xc>', ''),
        ]
        labels = {0x1040: '_foo', 0x1050: '_bar'}
        bounds = get_function_boundaries(insts, labels)
        self.assertEqual(len(bounds), 2)
        self.assertEqual(bounds[0], ('_foo', 0x1040, 0x1050))
        self.assertEqual(bounds[1], ('_bar', 0x1050, 0x1055))

    def test_no_labels(self):
        insts = [Instruction(0x1000, 'nop', '', '')]
        self.assertEqual(get_function_boundaries(insts, {}), [])

    def test_only_local_labels(self):
        """Labels with +offset should not be treated as function entries."""
        insts = [
            Instruction(0x1040, 'nop', '', ''),
            Instruction(0x1044, 'ret', '', ''),
        ]
        labels = {0x1040: '_foo+0x10'}
        self.assertEqual(get_function_boundaries(insts, labels), [])

    def test_single_function(self):
        """Only one function entry: end should be max_addr + 1."""
        insts = [
            Instruction(0x1040, 'nop', '', ''),
            Instruction(0x1044, 'ret', '', ''),
        ]
        labels = {0x1040: '_foo'}
        bounds = get_function_boundaries(insts, labels)
        self.assertEqual(len(bounds), 1)
        self.assertEqual(bounds[0], ('_foo', 0x1040, 0x1045))


class TestExtractRegisters(unittest.TestCase):
    def test_scalar_int(self):
        self.assertEqual(extract_registers('x0, x1, #0x10'), ['x0', 'x1'])
        self.assertEqual(extract_registers('w0, wzr, sp'), ['w0', 'wzr', 'sp'])
        self.assertEqual(extract_registers('xzr, sp'), ['xzr', 'sp'])

    def test_scalar_fp(self):
        self.assertEqual(extract_registers('s0, d1'), ['s0', 'd1'])
        self.assertEqual(extract_registers('h2, b3, q4'), ['h2', 'b3', 'q4'])

    def test_neon_vector(self):
        self.assertEqual(extract_registers('v0.4s, v1.4s'), ['v0.4s', 'v1.4s'])
        self.assertEqual(extract_registers('v31.16b'), ['v31.16b'])

    def test_sve_vector(self):
        self.assertEqual(extract_registers('z0.s, p0/m, z1.s'), ['z0.s', 'p0/m', 'z1.s'])
        self.assertEqual(extract_registers('p15/z'), ['p15/z'])

    def test_empty(self):
        self.assertEqual(extract_registers(''), [])
        self.assertEqual(extract_registers('#0x10'), [])

    def test_case_insensitive(self):
        self.assertEqual(extract_registers('X0, V1.4S'), ['X0', 'V1.4S'])

    def test_memory_addressing(self):
        self.assertEqual(extract_registers('[x0, #8]'), ['x0'])
        self.assertEqual(extract_registers('[x0, x1, lsl #3]'), ['x0', 'x1'])

    def test_instruction_registers_method(self):
        inst = Instruction(0x1040, 'fmla', 'v0.4s, v1.4s, v2.4s', '')
        self.assertEqual(inst.registers(), ['v0.4s', 'v1.4s', 'v2.4s'])


class TestInferVectorVsScalar(unittest.TestCase):
    def test_neon_vector(self):
        self.assertTrue(infer_vector_vs_scalar('fmla', 'v0.4s, v1.4s, v2.4s'))

    def test_sve_vector(self):
        self.assertTrue(infer_vector_vs_scalar('fmul', 'z0.s, p0/m, z1.s, z2.s'))

    def test_scalar_fp(self):
        self.assertFalse(infer_vector_vs_scalar('fmla', 's0, s1, s2'))

    def test_scalar_int(self):
        self.assertFalse(infer_vector_vs_scalar('add', 'x0, x1, x2'))

    def test_dup_mixed(self):
        """dup v0.4s, w0 has vector destination despite scalar source."""
        self.assertTrue(infer_vector_vs_scalar('dup', 'v0.4s, w0'))

    def test_no_registers(self):
        self.assertFalse(infer_vector_vs_scalar('b', '#0x1040'))

    def test_empty_operands(self):
        self.assertFalse(infer_vector_vs_scalar('nop', ''))


class TestParseOperands(unittest.TestCase):
    def test_basic(self):
        self.assertEqual(parse_operands('x0, x1, #0x10'), ['x0', 'x1', '#0x10'])

    def test_single(self):
        self.assertEqual(parse_operands('x0'), ['x0'])

    def test_empty(self):
        self.assertEqual(parse_operands(''), [])
        self.assertEqual(parse_operands('   '), [])

    def test_memory(self):
        """Simple comma-split does not preserve bracket structure."""
        self.assertEqual(parse_operands('[x0, #8]'), ['[x0', '#8]'])

    def test_shift_modifier(self):
        self.assertEqual(parse_operands('x0, lsl #3'), ['x0', 'lsl #3'])


if __name__ == '__main__':
    unittest.main()
