# Grassmannian

Lean formalization of [A C∞-closing lemma and equidistribution of closed geodesics on surfaces](../overleaf/main.tex), at manuscript revision `ab7f7a40f`. The two main statements are independent of the external inputs.

| Manuscript | Lean |
|---|---|
| Theorem 1.1 | [Target11](Grassmannian/Paper/Definitions/Theorem_1_1.lean) uses one dense Gδ for all conformal classes and length-weighted prefixes of oriented primitive closed geodesics. |
| Theorem 1.2 | [Target12](Grassmannian/Paper/Definitions/Theorem_1_2.lean) prescribes the original unit vector and includes a dense Gδ of closable positive rays for each conformal class. |
| §2 | [Preliminaries](Grassmannian/Paper/Preliminaries/) proves primitive nondegenerate continuation and weak continuity of the orbital probabilities. |
| §3 and Appendix A | [WidthModel](Grassmannian/Geometry/Variational/WidthModel.lean) proves chart C⁰ continuity of widths (CM23 Lemma 2.4) and the conformal log-Lipschitz estimate. [Selection](Grassmannian/Paper/Selection/) proves simultaneous conformal perturbation, residual admissibility and the supported orbital-hull conclusion using the critical-value selection principle. |
| §4 | [Conjugate](Grassmannian/Paper/Conjugate/) contains the support argument, one-sided Fourier continuation and identification of the supported admissible measure. |
| §5 | [NoConjugate](Grassmannian/Paper/NoConjugate/) proves orbital-hull membership on the conformal interior of the locus without conjugate points using geodesic currents. |
| §6 | [Closing](Grassmannian/Paper/Closing/) proves generic equidistribution, unrestricted closing, and conformal closing on a residual set of rays. |

The public entry point exports `Grassmannian.theorem11` and `Grassmannian.corollary12`. Their only external declaration supplies realization (CM23 Theorem 1.2) and the Weyl law (LMN18 Theorem 1.1) on a shared min-max model. The formalization proves vague density of finite positive combinations of closed-geodesic currents internally, using closing in the compact hyperbolic frame quotient and descent through the orientation cover. The §5 proofs use only the standard Lean axioms. The auxiliary regularity proof uses the Bohr–Lefeuvre–Paternain result (BLP24 Corollary 4.2). [Paper/Main.lean](Grassmannian/Paper/Main.lean) · [External inputs](../archive/lean/OBLIGATIONS.md)

The proof of width continuity uses the real-valued sweepout calculus ported from Google DeepMind's PaperLib. The port is available under Apache-2.0. [MinMaxWidth.lean](Grassmannian/Analysis/Variational/MinMaxWidth.lean) · [Apache-2.0 license](licenses/Apache-2.0.txt)

## Verify

Run from `formalization/` against the pinned Lean toolchain and dependencies.

~~~sh
lake build
python3 tools/verify.py --no-build
~~~

The verifier checks the source import hierarchy, exact equivalences for both main statements, and the compiled proof dependencies throughout the library. It permits Lean's standard axioms and exactly three registered external declarations. The dependency checks for width continuity and the conformal log-Lipschitz estimate permit only Lean's standard axioms. Use `--sources-only` to check sources without Lean or `--out DIR` to retain the graph, summary and verification logs.
