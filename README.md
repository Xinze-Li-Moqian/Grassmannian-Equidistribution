# A C∞-Closing Lemma and Equidistribution of Closed Geodesics on Surfaces

[Manuscript PDF (29 pages)](overleaf/main.pdf) · [LaTeX](overleaf/main.tex) · [Source ZIP](overleaf/overleaf-source.zip) · [Lean project](formalization/README.md) · [Archive](archive/README.md)

The paper studies the distribution of closed geodesics and their tangent directions on closed connected surfaces, including nonorientable surfaces.

## Manuscript

Edit the paper in [overleaf/](overleaf/). The main file is [main.tex](overleaf/main.tex). The proof begins with a conformal variation of the widths and treats equidistribution in each prescribed conformal class.

To build locally, run `cd overleaf && latexmk -pdf -halt-on-error main.tex`. The [previous 47-page manuscript](archive/overleaf/2026-12-19-pre-compact/main.pdf) and its [sources](archive/overleaf/2026-12-19-pre-compact/overleaf-source.zip) are archived together.

## Lean formalization

The `Grassmannian` library verifies Theorems 1.1 and 1.2 of the current manuscript, including equidistribution on a common residual set in every conformal class and conformal closing on a residual set of rays. The main proofs use one external declaration for the surface volume spectrum. Density of finite positive combinations of closed-geodesic currents is proved in Lean. [Lean entry point](formalization/Grassmannian/Paper/Main.lean) · [External inputs](archive/lean/OBLIGATIONS.md)

From the repository root, with the pinned dependencies installed, run

~~~sh
cd formalization
lake build
python3 tools/verify.py --no-build
~~~

Earlier manuscripts, notes, and mathematical reviews are collected in the [archive](archive/README.md).
