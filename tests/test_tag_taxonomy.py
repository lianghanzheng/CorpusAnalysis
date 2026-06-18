#!/usr/bin/env python3
"""Unit tests for mark_corpus.TagTaxonomy, FINE_MAP and query utilities."""

import sys
from pathlib import Path
import unittest

sys.path.insert(0, str(Path(__file__).parent.parent / "tools"))

from tag_taxonomy import (
    TagNode,
    TagTaxonomy,
    TAXONOMY,
    FINE_MAP,
    coarse_tag,
    second_level_tag,
    tag_info,
    is_under,
    leaves_of,
    subtree_of,
)


class TestTagTaxonomy(unittest.TestCase):
    """Tests for TagTaxonomy registration and global queries."""

    def test_find_existing(self):
        """find() should return existing nodes."""
        node = TAXONOMY.find("SHIFT.SCALAR")
        self.assertIsInstance(node, TagNode)
        self.assertEqual(node.name, "SHIFT.SCALAR")

    def test_find_missing_raises(self):
        """find() should raise KeyError for unknown tags."""
        with self.assertRaises(KeyError):
            TAXONOMY.find("NONEXISTENT.TAG")

    def test_leaves_under_arith(self):
        """leaves_under('ARITH') should return all leaf ARITH subtypes."""
        leaves = TAXONOMY.leaves_under("ARITH")
        leaf_names = {n.name for n in leaves}
        self.assertIn("ARITH.VEC.FP", leaf_names)
        self.assertIn("ARITH.VEC.INT", leaf_names)
        self.assertIn("ARITH.SCALAR.FP", leaf_names)
        self.assertIn("ARITH.SCALAR.INT", leaf_names)
        # Non-leaves should not appear
        self.assertNotIn("ARITH.VEC", leaf_names)
        self.assertNotIn("ARITH", leaf_names)

    def test_leaves_under_ctrl(self):
        """leaves_under('CTRL') should return four control-flow leaves."""
        leaves = TAXONOMY.leaves_under("CTRL")
        leaf_names = {n.name for n in leaves}
        expected = {"CTRL.DIRECT", "CTRL.INDIRECT", "CTRL.CONDITIONAL", "CTRL.SELECT"}
        self.assertEqual(leaf_names, expected)

    def test_all_tags_contains_expected(self):
        """all_tags should cover major categories."""
        tags = TAXONOMY.all_tags()
        for name in ["ARITH", "MEM", "CTRL", "LOGIC", "SHIFT", "CMP", "MOVE", "PREF", "NOP", "UNK"]:
            self.assertIn(name, tags)
        for name in ["ARITH.VEC.FP", "MEM.LD.VEC", "CMP.FP"]:
            self.assertIn(name, tags)

    def test_all_coarse(self):
        """all_coarse should return only depth-0 tags."""
        coarse = set(TAXONOMY.all_coarse)
        self.assertIn("ARITH", coarse)
        self.assertIn("MEM", coarse)
        self.assertIn("UNK", coarse)
        self.assertNotIn("ARITH.VEC", coarse)
        self.assertNotIn("MEM.LD.SCALAR", coarse)

    def test_subtree_tags(self):
        """subtree_tags should include root and all descendants."""
        sub = set(TAXONOMY.subtree_tags("MEM"))
        self.assertIn("MEM", sub)
        self.assertIn("MEM.LD", sub)
        self.assertIn("MEM.LD.SCALAR", sub)
        self.assertIn("MEM.LD.VEC", sub)
        self.assertIn("MEM.ST", sub)
        self.assertIn("MEM.ST.SCALAR", sub)
        self.assertIn("MEM.ST.VEC", sub)
        self.assertNotIn("ARITH", sub)

    # ---------- Negative / Edge cases ----------

    def test_register_overwrite_existing(self):
        """Registering the same name twice should silently overwrite the node entry."""
        tax = TagTaxonomy()
        tax.register("FOO")
        tax.register("BAR", parent_name="FOO")
        # Re-register BAR without parent: previous BAR node is orphaned in the old tree,
        # but the _nodes dict should now point to the new BAR.
        tax.register("BAR")
        node = tax.find("BAR")
        self.assertIsNone(node.parent)

    def test_register_with_missing_parent_raises(self):
        """Registering with a non-existent parent_name should raise KeyError."""
        tax = TagTaxonomy()
        with self.assertRaises(KeyError):
            tax.register("CHILD", parent_name="NONEXISTENT")

    def test_leaves_under_leaf(self):
        """leaves_under on a leaf node should return [self]."""
        leaves = TAXONOMY.leaves_under("UNK")
        self.assertEqual(len(leaves), 1)
        self.assertEqual(leaves[0].name, "UNK")

    def test_subtree_tags_for_leaf(self):
        """subtree_tags on a leaf should return [self]."""
        sub = TAXONOMY.subtree_tags("UNK")
        self.assertEqual(sub, ["UNK"])

    def test_empty_taxonomy(self):
        """An empty taxonomy should have no tags, no coarse roots, and find() raises."""
        tax = TagTaxonomy()
        self.assertEqual(tax.all_tags(), [])
        self.assertEqual(tax.all_coarse, [])
        with self.assertRaises(KeyError):
            tax.find("ANYTHING")


class TestUtilityFunctions(unittest.TestCase):
    """Tests for coarse_tag, is_under, leaves_of, subtree_of, tag_info."""

    def test_coarse_tag_vector(self):
        self.assertEqual(coarse_tag("ARITH.VEC.FP"), "ARITH")
        self.assertEqual(coarse_tag("MEM.LD.VEC"), "MEM")

    def test_coarse_tag_scalar(self):
        self.assertEqual(coarse_tag("ARITH.SCALAR.INT"), "ARITH")
        self.assertEqual(coarse_tag("SHIFT.SCALAR"), "SHIFT")

    def test_coarse_tag_root(self):
        """Coarse of a root tag should be itself."""
        self.assertEqual(coarse_tag("NOP"), "NOP")
        self.assertEqual(coarse_tag("UNK"), "UNK")

    def test_second_level_tag_vector(self):
        self.assertEqual(second_level_tag("ARITH.VEC.FP"), "ARITH.VEC")
        self.assertEqual(second_level_tag("MEM.LD.VEC"), "MEM.LD")

    def test_second_level_tag_scalar(self):
        self.assertEqual(second_level_tag("ARITH.SCALAR.INT"), "ARITH.SCALAR")
        self.assertEqual(second_level_tag("SHIFT.SCALAR"), "SHIFT.SCALAR")

    def test_second_level_tag_root(self):
        """Second level of a root tag should be itself."""
        self.assertEqual(second_level_tag("NOP"), "NOP")
        self.assertEqual(second_level_tag("UNK"), "UNK")

    def test_second_level_tag_unknown_raises(self):
        """second_level_tag on an unknown tag should raise KeyError."""
        with self.assertRaises(KeyError):
            second_level_tag("NOT.A.TAG")

    def test_tag_info_returns_node(self):
        node = tag_info("ARITH.VEC.SVE")
        self.assertIsInstance(node, TagNode)
        self.assertEqual(node.name, "ARITH.VEC.SVE")
        self.assertIn("whilelt", node.examples)

    def test_is_under_true(self):
        self.assertTrue(is_under("ARITH.VEC.INT", "ARITH"))
        self.assertTrue(is_under("MEM.ST.SCALAR", "MEM"))
        self.assertTrue(is_under("CMP.FP", "CMP"))

    def test_is_under_false(self):
        self.assertFalse(is_under("ARITH.VEC.INT", "MEM"))
        self.assertFalse(is_under("MOVE.GPR", "ARITH"))

    def test_is_under_self(self):
        self.assertTrue(is_under("CTRL", "CTRL"))

    def test_leaves_of_arith(self):
        leaves = leaves_of("ARITH")
        self.assertIn("ARITH.VEC.FP", leaves)
        self.assertIn("ARITH.SCALAR.INT", leaves)
        self.assertNotIn("ARITH.VEC", leaves)

    def test_subtree_of_mem(self):
        sub = subtree_of("MEM")
        self.assertIn("MEM.LD.SCALAR", sub)
        self.assertIn("MEM.ST.VEC", sub)
        self.assertNotIn("ARITH.SCALAR.INT", sub)

    # ---------- Negative / Edge cases ----------

    def test_coarse_tag_unknown_raises(self):
        """coarse_tag on an unknown tag should raise KeyError."""
        with self.assertRaises(KeyError):
            coarse_tag("NOT.A.TAG")

    def test_tag_info_unknown_raises(self):
        """tag_info on an unknown tag should raise KeyError."""
        with self.assertRaises(KeyError):
            tag_info("NOT.A.TAG")

    def test_is_under_unknown_child_raises(self):
        """is_under with unknown child tag should raise KeyError."""
        with self.assertRaises(KeyError):
            is_under("NOT.A.TAG", "ARITH")

    def test_is_under_unknown_ancestor_raises(self):
        """is_under with unknown ancestor tag should raise KeyError."""
        with self.assertRaises(KeyError):
            is_under("ARITH", "NOT.A.TAG")

    def test_leaves_of_unknown_raises(self):
        """leaves_of on an unknown tag should raise KeyError."""
        with self.assertRaises(KeyError):
            leaves_of("NOT.A.TAG")

    def test_subtree_of_unknown_raises(self):
        """subtree_of on an unknown tag should raise KeyError."""
        with self.assertRaises(KeyError):
            subtree_of("NOT.A.TAG")


class TestFineMap(unittest.TestCase):
    """Tests for FINE_MAP opcode-to-tag mappings."""

    def test_known_opcodes_present(self):
        """FINE_MAP should contain key AArch64 opcodes."""
        for op in ["fmla", "add", "sub", "ldr", "str", "b", "cmp", "mov", "nop", "prfm"]:
            self.assertIn(op, FINE_MAP)

    def test_all_values_registered_in_taxonomy(self):
        """Every tag referenced by FINE_MAP must exist in TAXONOMY."""
        for op, tag_name in FINE_MAP.items():
            with self.subTest(opcode=op):
                self.assertIn(tag_name, TAXONOMY.all_tags())

    def test_vector_only_opcodes(self):
        """Opcodes that are unambiguously vector should map to ARITH.VEC.*."""
        self.assertEqual(FINE_MAP["sdot"], "ARITH.VEC.INT")
        self.assertEqual(FINE_MAP["zip1"], "ARITH.VEC.PERMUTE")
        self.assertEqual(FINE_MAP["whilelt"], "ARITH.VEC.SVE")
        self.assertEqual(FINE_MAP["faddp"], "ARITH.VEC.FP")
        self.assertEqual(FINE_MAP["uzp1"], "ARITH.VEC.PERMUTE")
        self.assertEqual(FINE_MAP["uzp2"], "ARITH.VEC.PERMUTE")
        self.assertEqual(FINE_MAP["trn1"], "ARITH.VEC.PERMUTE")
        self.assertEqual(FINE_MAP["trn2"], "ARITH.VEC.PERMUTE")
        self.assertEqual(FINE_MAP["ext"], "ARITH.VEC.PERMUTE")

    def test_scalar_only_opcodes(self):
        """Opcodes that are unambiguously scalar should map to ARITH.SCALAR.*."""
        self.assertEqual(FINE_MAP["sdiv"], "ARITH.SCALAR.INT")
        self.assertEqual(FINE_MAP["adr"], "ARITH.SCALAR.INT")
        self.assertEqual(FINE_MAP["fcvtzs"], "ARITH.SCALAR.FP")
        self.assertEqual(FINE_MAP["umaddl"], "ARITH.SCALAR.INT")

    def test_ambiguous_opcodes_map_to_parent(self):
        """Shared mnemonics should map to the parent tag pending runtime disambiguation."""
        for op in ["fmla", "fmul", "fadd", "fsub", "add", "sub", "mul"]:
            with self.subTest(opcode=op):
                self.assertEqual(FINE_MAP[op], "ARITH")

    def test_memory_opcodes(self):
        self.assertEqual(FINE_MAP["ldr"], "MEM.LD.SCALAR")
        self.assertEqual(FINE_MAP["ld1"], "MEM.LD.VEC")
        self.assertEqual(FINE_MAP["str"], "MEM.ST.SCALAR")
        self.assertEqual(FINE_MAP["st1w"], "MEM.ST.VEC")

    def test_control_opcodes(self):
        self.assertEqual(FINE_MAP["b"], "CTRL.DIRECT")
        self.assertEqual(FINE_MAP["ret"], "CTRL.INDIRECT")
        self.assertEqual(FINE_MAP["cbz"], "CTRL.CONDITIONAL")
        self.assertEqual(FINE_MAP["csel"], "CTRL.SELECT")

    # ---------- Negative / Edge cases ----------

    def test_opcode_not_in_fine_map(self):
        """Opcodes absent from FINE_MAP should not have a mapping."""
        self.assertNotIn("nonexistent_opcode", FINE_MAP)
        self.assertNotIn("", FINE_MAP)

    def test_fine_map_values_are_strings(self):
        """All FINE_MAP values should be strings, not TagNode objects."""
        for op, tag in FINE_MAP.items():
            with self.subTest(opcode=op):
                self.assertIsInstance(tag, str)


class TestTaxonomyConstruction(unittest.TestCase):
    """Tests for the global TAXONOMY instance built at import time."""

    def test_arith_subtree_structure(self):
        """ARITH subtree should have exactly the expected shape."""
        arith = TAXONOMY.find("ARITH")
        self.assertEqual(len(arith.children), 2)
        child_names = {c.name for c in arith.children}
        self.assertEqual(child_names, {"ARITH.VEC", "ARITH.SCALAR"})

        vec = TAXONOMY.find("ARITH.VEC")
        vec_leaves = {n.name for n in TAXONOMY.leaves_under("ARITH.VEC")}
        self.assertEqual(vec_leaves, {"ARITH.VEC.FP", "ARITH.VEC.INT", "ARITH.VEC.PERMUTE", "ARITH.VEC.SVE"})

    def test_mem_ld_st_symmetry(self):
        """MEM.LD and MEM.ST should have symmetric scalar/vector leaves."""
        ld_leaves = {n.name for n in TAXONOMY.leaves_under("MEM.LD")}
        st_leaves = {n.name for n in TAXONOMY.leaves_under("MEM.ST")}
        self.assertEqual(ld_leaves, {"MEM.LD.SCALAR", "MEM.LD.VEC"})
        self.assertEqual(st_leaves, {"MEM.ST.SCALAR", "MEM.ST.VEC"})

    def test_unk_is_leaf(self):
        """UNK should be a standalone leaf node."""
        unk = TAXONOMY.find("UNK")
        self.assertTrue(unk.is_leaf)
        self.assertEqual(unk.depth, 0)


if __name__ == "__main__":
    unittest.main()
