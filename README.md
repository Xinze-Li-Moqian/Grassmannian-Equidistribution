# A C∞-Closing Lemma and Equidistribution of Closed Geodesics on Surfaces

[Manuscript PDF (29 pages)](overleaf/main.pdf) · [LaTeX](overleaf/main.tex) · [Source ZIP](overleaf/overleaf-source.zip) · [Lean project](formalization/README.md) · [Archive](archive/README.md)

The paper studies the distribution of closed geodesics and their tangent directions on closed connected surfaces, including nonorientable surfaces.

## Manuscript

Edit the paper in [overleaf/](overleaf/). The main file is [main.tex](overleaf/main.tex). The proof begins with a conformal variation of the widths and treats equidistribution in each prescribed conformal class.

To build locally, run `cd overleaf && latexmk -pdf -halt-on-error main.tex`. The [previous 47-page manuscript](archive/overleaf/2026-12-19-pre-compact/main.pdf) and its [sources](archive/overleaf/2026-12-19-pre-compact/overleaf-source.zip) are archived together.

## Lean formalization

The Lean project in this repository targets an earlier formulation of the results. The stronger conformal-class statements in the current manuscript require a separate verification.

The [four statements](formalization/Grassmannian/Paper/Definitions/) and their [public entry point](formalization/Grassmannian/Paper/Main.lean) are in the `Grassmannian` library. All four proofs remain conditional on subsets of [nine open mathematical inputs](archive/lean/OBLIGATIONS.md).

From the repository root, with the pinned dependencies installed, run

~~~sh
cd formalization
lake build
python3 tools/verify.py --no-build
~~~

Earlier manuscripts, notes, and mathematical reviews are collected in the [archive](archive/README.md).
