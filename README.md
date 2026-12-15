# A C∞-Closing Lemma and Equidistribution for Geodesic Flows on Surfaces

[Manuscript PDF](overleaf/main.pdf) · [LaTeX source](overleaf/main.tex) · [Lean project](formalization/README.md) · [Archive](archive/README.md)

The paper studies the distribution of closed geodesics and their tangent directions on closed connected surfaces, including nonorientable surfaces.

## Manuscript

Edit the paper in [overleaf/](overleaf/). The main file is [main.tex](overleaf/main.tex).

## Lean formalization

The [four statements](formalization/Grassmannian/Paper/Definitions/) and their [public entry point](formalization/Grassmannian/Paper/Main.lean) are in the `Grassmannian` library. On this research branch their proofs reach [seven distinct external inputs](research/EXTERNAL_DEPENDENCIES.md). Two further inputs remain in independent results. See the [research report](research/PROOF_OPTIMIZATION.md) and the [proposed manuscript changes](research/PAPER_SIMPLIFICATIONS.pdf).

From the repository root, with the pinned dependencies installed, run

~~~sh
cd formalization
lake build
python3 tools/verify.py --no-build
~~~

Earlier manuscripts, notes, and mathematical reviews are collected in the [archive](archive/README.md).
