#!/usr/bin/env python3
"""Unit tests for mark_corpus.TagNode hierarchy queries."""

import sys
from pathlib import Path
import unittest

sys.path.insert(0, str(Path(__file__).parent.parent / "tools"))

from tag_taxonomy import TagNode, TAXONOMY


class TestTagNode(unittest.TestCase):
    """Tests for TagNode level relationship and metadata queries."""

    def test_is_a_with_ancestor(self):
        """is_a() should return True for ancestors."""
        tag = TAXONOMY.find("ARITH.VEC.FP")
        self.assertTrue(tag.is_a("ARITH"))
        self.assertTrue(tag.is_a("ARITH.VEC"))
        self.assertTrue(tag.is_a("ARITH.VEC.FP"))

    def test_is_a_with_non_ancestor(self):
        """is_a() should return False for unrelated tags."""
        tag = TAXONOMY.find("ARITH.VEC.FP")
        self.assertFalse(tag.is_a("MEM"))
        self.assertFalse(tag.is_a("CTRL"))
        self.assertFalse(tag.is_a("ARITH.SCALAR"))

    def test_ancestors_path(self):
        """ancestors should return root-to-self path."""
        tag = TAXONOMY.find("ARITH.VEC.FP")
        names = [n.name for n in tag.ancestors]
        self.assertEqual(names, ["ARITH", "ARITH.VEC", "ARITH.VEC.FP"])

    def test_ancestors_for_root(self):
        """Root node ancestors should be [self]."""
        tag = TAXONOMY.find("ARITH")
        self.assertEqual(tag.ancestors, [tag])

    def test_coarse(self):
        """coarse should return the top-level root."""
        self.assertEqual(TAXONOMY.find("ARITH.VEC.FP").coarse.name, "ARITH")
        self.assertEqual(TAXONOMY.find("MEM.LD.SCALAR").coarse.name, "MEM")
        self.assertEqual(TAXONOMY.find("NOP.ALL").coarse.name, "NOP")

    def test_depth(self):
        """depth should count levels from root (0)."""
        self.assertEqual(TAXONOMY.find("ARITH").depth, 0)
        self.assertEqual(TAXONOMY.find("ARITH.VEC").depth, 1)
        self.assertEqual(TAXONOMY.find("ARITH.VEC.FP").depth, 2)

    def test_is_leaf(self):
        """is_leaf should be True only for nodes without children."""
        self.assertFalse(TAXONOMY.find("ARITH").is_leaf)
        self.assertFalse(TAXONOMY.find("ARITH.VEC").is_leaf)
        self.assertTrue(TAXONOMY.find("ARITH.VEC.FP").is_leaf)
        self.assertTrue(TAXONOMY.find("UNK").is_leaf)

    def test_eq_with_string(self):
        """TagNode should be comparable to string by name."""
        tag = TAXONOMY.find("ARITH.VEC.FP")
        self.assertEqual(tag, "ARITH.VEC.FP")
        self.assertNotEqual(tag, "ARITH")

    def test_eq_with_tagnode(self):
        """TagNode should be comparable to another TagNode by name."""
        t1 = TAXONOMY.find("ARITH.VEC.FP")
        t2 = TAXONOMY.find("ARITH.VEC.FP")
        self.assertEqual(t1, t2)

    def test_hash_consistency(self):
        """Nodes with the same name should have the same hash."""
        t1 = TAXONOMY.find("ARITH.VEC.FP")
        t2 = TAXONOMY.find("ARITH.VEC.FP")
        self.assertEqual(hash(t1), hash(t2))
        self.assertIn(t1, {t2})

    # ---------- Negative / Edge cases ----------

    def test_is_a_with_empty_string(self):
        """is_a('') should return False for any real tag."""
        tag = TAXONOMY.find("ARITH.VEC.FP")
        self.assertFalse(tag.is_a(""))

    def test_eq_with_none(self):
        """TagNode compared to None should be False."""
        tag = TAXONOMY.find("ARITH")
        self.assertFalse(tag == None)
        self.assertTrue(tag != None)

    def test_eq_with_unrelated_type(self):
        """TagNode compared to an unrelated type should be False."""
        tag = TAXONOMY.find("ARITH")
        self.assertFalse(tag == 42)
        self.assertFalse(tag == ["ARITH"])

    def test_standalone_node_ancestors(self):
        """A node with no parent should have ancestors [self], depth 0, and be a leaf."""
        standalone = TagNode(name="STANDALONE", parent=None)
        self.assertEqual(standalone.ancestors, [standalone])
        self.assertEqual(standalone.depth, 0)
        self.assertTrue(standalone.is_leaf)
        self.assertEqual(standalone.coarse, standalone)

    def test_standalone_node_is_a(self):
        """A standalone node is only an ancestor of itself."""
        standalone = TagNode(name="STANDALONE", parent=None)
        self.assertTrue(standalone.is_a("STANDALONE"))
        self.assertFalse(standalone.is_a("ARITH"))
        self.assertFalse(standalone.is_a(""))

    def test_intermediate_node_is_not_leaf(self):
        """Intermediate nodes with children should not be leaves."""
        self.assertFalse(TAXONOMY.find("MEM").is_leaf)
        self.assertFalse(TAXONOMY.find("CMP").is_leaf)


if __name__ == "__main__":
    unittest.main()
