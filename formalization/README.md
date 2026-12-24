# Grassmannian

Lean formalization of [A C∞-closing lemma and equidistribution of closed geodesics on surfaces](../overleaf/main.tex), at manuscript revision `ab7f7a40f`. The two main statements are independent of the external inputs.

| Manuscript | Lean |
|---|---|
| Theorem 1.1 | [Target11](Grassmannian/Paper/Definitions/Theorem_1_1.lean) uses one dense Gδ for all conformal classes and length-weighted prefixes of oriented primitive closed geodesics. |
| Theorem 1.2 | [Target12](Grassmannian/Paper/Definitions/Theorem_1_2.lean) prescribes the original unit vector and includes a dense Gδ of closable positive rays for each conformal class. |
| §2 | [Preliminaries](Grassmannian/Paper/Preliminaries/) proves primitive nondegenerate continuation and weak continuity of the orbital probabilities. |
| §3 and Appendix A | [Selection](Grassmannian/Paper/Selection/) proves simultaneous conformal perturbation, residual admissibility and the supported orbital-hull conclusion using the critical-value selection principle. |
| §4 | [Conjugate](Grassmannian/Paper/Conjugate/) contains the support argument, one-sided Fourier continuation and identification of the supported admissible measure. |
| §5 | [NoConjugate](Grassmannian/Paper/NoConjugate/) proves orbital-hull membership on the conformal interior of the locus without conjugate points using geodesic currents. |
| §6 | [Closing](Grassmannian/Paper/Closing/) proves generic equidistribution, unrestricted closing, and conformal closing on a residual set of rays. |

The public entry point exports `Grassmannian.theorem11` and `Grassmannian.corollary12`. Both proofs use the shared volume spectrum and Bonahon density. The library also registers the Bohr–Lefeuvre–Paternain regularity theorem used in the auxiliary regularity proof. [Paper/Main.lean](Grassmannian/Paper/Main.lean) · [External inputs](../archive/lean/OBLIGATIONS.md)

## Verify

Run from `formalization/` against the pinned Lean toolchain and dependencies.

~~~sh
lake build
python3 tools/verify.py --no-build
~~~

The verifier checks the source import hierarchy, exact equivalences for both main statements, and the compiled proof dependencies throughout the library. It permits Lean's standard axioms and exactly three registered external declarations. The volume-spectrum declaration supplies all three cited spectral results on one spectrum. Use `--sources-only` to check sources without Lean or `--out DIR` to retain the graph, summary and verification logs.
