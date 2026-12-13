---
id: GE-L2.3
kind: lemma
status: statement-frozen
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/02-preliminaries.tex:40-60"
package: jacobi
statement_inputs: [GE-D2-index, GE-D1-jacobi, GE-D1-region, GE-D2-radial, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: [GE-S2-segment, GE-S2-persist, GE-S2-closed]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.indexCriterion
lean_module: GrassmannianYangyang.Frozen.Paper.IndexCriterion
lean_fingerprint: n1:00000000c63872fa
---

# GE-L2.3: Lemma 2.3 · Index criterion

## Statement

The geodesic $\gamma$ has conjugate points if and only if it admits
a negative compactly supported index variation. If
$I_{\gamma_{x,v}}(b,b)<0$, the inequality persists for the same $b$
under small changes of $(x,v)$ and small $C^2$ changes of $g$,
using radial identification. The directions with conjugate points
form an open invariant set, and $\mathcal C$ is open.

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md), [GE-D1-jacobi](GE-D1-jacobi.md), [GE-D1-region](GE-D1-region.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Apply the segment equivalence and fixed-test persistence at each witnessing direction. Take the union of these open sets, invariant by translation of tests. A single witness persists along radial identification for all nearby metrics, giving openness of the complement of N.

Use [GE-S2-segment](GE-S2-segment.md), [GE-S2-persist](GE-S2-persist.md), [GE-S2-closed](GE-S2-closed.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:40-60.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.conjugateDirection_iff_negativeIndex` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.isOpen_conjugateDirection` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:59` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.conjugateDirection_flow` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.normalIndex_persists` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean:58` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_8de5ed8c76db | scope: statement | verdict: pass | campaign/reviews/jacobi-remaining-theorem-statements.md
