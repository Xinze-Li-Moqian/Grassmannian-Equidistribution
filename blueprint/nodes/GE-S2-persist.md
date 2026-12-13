---
id: GE-S2-persist
kind: step
status: statement-frozen
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/02-preliminaries.tex:56-60"
package: jacobi
statement_inputs: [GE-D2-index, GE-D2-radial, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-reverse]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.normalIndexPersistence
lean_module: GrassmannianYangyang.Frozen.Paper.NormalIndexPersistence
lean_fingerprint: n1:00000000c5eabb9e
---

# GE-S2-persist: Fixed-test persistence and transport

## Statement

For each z ∈ S_gM and b ∈ C_c^∞(ℝ) with Iγ_z(b,b)<0, there are neighborhoods U of z and W of g (C²) such that for w ∈ U and h ∈ W the same test is negative on the h-geodesic issued from w/|w|_h. Negative-test existence is invariant under all time shifts and reversal.

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit. Reversal is an additional consequence of the same substitution.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. On a compact interval containing supp b, C² convergence gives C¹ convergence of sprays and uniform curvature convergence. Continuous dependence gives uniform convergence along orbits, hence the integral changes by at most the supremum curvature error along them times ∫b². For γ(a+εt) take b(a+εt), ε = ±1, and substitute in the integral.

The source argument is located at paper/sections/02-preliminaries.tex:56-60. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.continuous_normalIndex_C2` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.normalIndex_persists` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean:58` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.negativeIndex_flow` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Invariance.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.negativeIndex_reverse` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Invariance.lean:48` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_757a333626db | scope: statement | verdict: pass | campaign/reviews/jacobi-index-children-statements.md
