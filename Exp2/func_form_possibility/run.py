"""Orchestration entry point for the form-function experiment."""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent.parent))

from Exp2.func_form_possibility.analysis import run_all as run_analysis
from Exp2.func_form_possibility.figures import generate_all_figures


def main():
    print("=" * 60)
    print("Exp2 Form-Function Conditional Probability Analysis")
    print("=" * 60)

    print("\n[1/2] Running analysis...")
    paths = run_analysis()
    for name, path in paths.items():
        print(f"  {name}: {path}")

    print("\n[2/2] Generating figures...")
    generate_all_figures()

    print("\nDone.")


if __name__ == "__main__":
    main()
