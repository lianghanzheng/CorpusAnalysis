#!/usr/bin/env python3
"""Unit tests for tools.query.plotting."""

import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import MagicMock, patch

from tools.mark.marking import MarkedInstruction
from tools.query.plotting import plot_tag_distribution


class TestPlotting(unittest.TestCase):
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

    def _mock_pyplot(self):
        mock_plt = MagicMock()
        mock_fig = MagicMock()
        mock_axes = MagicMock()
        mock_plt.subplots.return_value = (mock_fig, mock_axes)
        return mock_plt

    @patch.dict(sys.modules, {"matplotlib.pyplot": MagicMock()})
    def test_plot_tag_distribution(self):
        mock_plt = sys.modules["matplotlib.pyplot"]
        mock_axes = [MagicMock(), MagicMock(), MagicMock()]
        mock_plt.subplots.return_value = (MagicMock(), mock_axes)
        corpus = self._sample_corpus()
        with tempfile.TemporaryDirectory() as tmpdir:
            output = Path(tmpdir) / "out.png"
            plot_tag_distribution(corpus, output)

            mock_plt.subplots.assert_called_once_with(1, 3, figsize=(18, 6))
            mock_plt.savefig.assert_called_once()
            mock_plt.close.assert_called_once()

            args, kwargs = mock_plt.savefig.call_args
            self.assertEqual(Path(args[0]), output)

    @patch.dict(sys.modules, {"matplotlib.pyplot": MagicMock()})
    def test_plot_tag_distribution_creates_parent_dirs(self):
        sys.modules["matplotlib.pyplot"].subplots.return_value = (MagicMock(), [MagicMock(), MagicMock(), MagicMock()])
        corpus = self._sample_corpus()
        with tempfile.TemporaryDirectory() as tmpdir:
            output = Path(tmpdir) / "subdir" / "out.png"
            plot_tag_distribution(corpus, output)
            self.assertTrue(output.parent.exists())


if __name__ == "__main__":
    unittest.main()
