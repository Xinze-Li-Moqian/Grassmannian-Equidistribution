# Grassmannian

Lean formalization of [A C∞-closing lemma and equidistribution of closed geodesics on surfaces](../overleaf/main.tex), at manuscript revision `ab7f7a40f`. The two main statements are independent of the external inputs.

| Manuscript | Lean |
|---|---|
| Theorem 1.1 | [Target11](Grassmannian/Paper/Definitions/Theorem_1_1.lean) uses one dense Gδ for all conformal classes and length-weighted prefixes of oriented primitive closed geodesics. |
| Theorem 1.2 | [Target12](Grassmannian/Paper/Definitions/Theorem_1_2.lean) prescribes the original unit vector and includes a dense Gδ of closable positive rays for each conformal class. |
| §2 | [Preliminaries](Grassmannian/Paper/Preliminaries/) contains the return-map and perturbation infrastructure. |
| §3 and Appendix A | [Selection](Grassmannian/Paper/Selection/) contains the common conformal perturbation with a defining function, the critical-value selection principle and the spectral reduction. |
| §4 | [Conjugate](Grassmannian/Paper/Conjugate/) contains the support argument, one-sided Fourier continuation and identification of the supported admissible measure. |
| §5 | [NoConjugate](Grassmannian/Paper/NoConjugate/) contains the Euler-characteristic, crossing and current results, including weighted closed-curve density through the orientation double cover. |
| §6 | [Closing](Grassmannian/Paper/Closing/) proves the unrestricted closing implication from equidistribution. |

[Paper/Main.lean](Grassmannian/Paper/Main.lean) imports the statements and completed manuscript results. The full proofs of Theorems 1.1 and 1.2 are open. The [obligation guide](../archive/lean/OBLIGATIONS.md) tracks the remaining external inputs.

## Verify

Run from `formalization/` against the pinned Lean toolchain and dependencies.

~~~sh
lake build
python3 tools/verify.py --checkpoint --no-build
~~~

The checkpoint mode checks source imports, exact statement equivalences, and the compiled dependencies of the completed results. Use `--sources-only --checkpoint` for the source checks without Lean. The full mode requires both main proofs and all five registered external declarations. Use `--out DIR` to retain the compiled graph and the verification logs.
