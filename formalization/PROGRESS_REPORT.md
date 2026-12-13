# Lean formalization progress

**Project:** *Grassmannian Equidistribution of Closed Geodesics for Generic Metrics on Surfaces*  
**Status date:** 13 December 2026

## Purpose and scope

The formalization is organized around the paper's mathematical dependencies. General geometry, dynamics, analysis, Fourier analysis, and measure theory are kept in reusable library modules. Paper-specific definitions and results are organized by section. External literature is recorded separately from results proved in the manuscript.

## Verified results

The existing geometric formalization of Lemma 3.3 is preserved. Its statement starts from a real surface, a distributional transport equation, and the paper's positive-frequency hypotheses; callers need not supply an atlas of motion, propagation of wavefront sets, or additional convergence assumptions.

The Phase 3 Lean development has also formalized substantial proof steps toward the main results, including:

- the reduction of Theorem 1.1 to the paper's phase-space and individual-orbit equidistribution inputs, with the no-conjugate-points case reduced using the established base equidistribution theorem;
- the exact initial-vector correction yielding the proposed (C^\infty) closing corollary, conditional on Theorem 1.1;
- the Fourier and measure-theoretic reductions used for Lemma 3.1 and Corollary 3.2;
- the Proposition 3.4 rigidity argument and the local elliptic-to-hyperbolic step in the repair of Proposition 3.5;
- persistence of a marked hyperbolic orbit and transverse homoclinic under smooth metric changes, followed by the strict-library reduction of Proposition 3.5 and Theorem 1.3 to explicitly declared literature inputs;
- the beginning of Section 5, including a length-minimizing closed-geodesic representative in a nontrivial free homotopy class on a surface without conjugate points, and the equal-length and trace-inclusion steps for representatives.

The precise theorem statements, Lean declaration names, dependencies, external inputs, and completion statuses are indexed in `PHASE3.md` and `INVENTORY.md`.

## External literature boundary

Results attributed to prior literature are represented by individually registered declarations in the separate `ExternalInputs` target, with source locators and explicit hypotheses. The strict library does not import this target and is checked against the project’s allowed axiom list. Application theorems that use literature placeholders are conditional on those named inputs and are reported as such; their dependency on `sorryAx` is audited.

## Current limits

This is an active formalization, not a completed formal proof of the paper. Lemma 5.2 now has a strict proof of existence and uniqueness up to reparametrization, including the passage from trace inclusion to matching unit velocities up to sign. Nondegeneracy for every iterate is conditional on three registered literature inputs covering symplecticity, the invariant Green line and the local perturbation of a prime return. Theorem 1.4 and the remaining Section 5 selection argument are not complete, so the full unconditional Theorem 1.1 and the closing corollary have not been assembled as completed Lean results.

An independent isolated kernel replay was completed for the saved Phase 3m checkpoint. A later isolated replay of Phase 3 results was stopped when work was paused and remains outstanding. The local build/audit workflow and previous checkpoint records are documented under `formalization/`.

## Reproduction

From `formalization/`, run:

```sh
lake build
lake test
lake lean Infrastructure.lean
python3 scripts/inventory.py --write
python3 scripts/inventory.py
lake build ExternalInputs
python3 scripts/external.py
lake env lean scripts/ExternalTypes.lean
lake env lean scripts/AuditExternal.lean
```

The independent isolated rebuild and kernel replay is provided by `scripts/verify_geometric.py`.
