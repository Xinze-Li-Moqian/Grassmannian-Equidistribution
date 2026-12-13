---
id: GE-S2-segment
kind: step
status: statement-frozen
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/02-preliminaries.tex:50-55"
package: jacobi
statement_inputs: [GE-D2-index, GE-D1-jacobi, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: [GE-X-morseIndex]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.conjugateDirection_iff_negativeIndex
lean_module: GrassmannianYangyang.Frozen.Paper.ConjugateDirectionIffNegativeIndex
lean_fingerprint: n1:000000006b48771d
---

# GE-S2-segment: From segment index to a compact test

## Statement

For every complete unit geodesic γ, two distinct conjugate times exist iff some real b ∈ C_c^∞(ℝ) satisfies Iγ(b,b) < 0.

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md), [GE-D1-jacobi](GE-D1-jacobi.md).

## Proof

Outline. Extend past the later conjugate time. Apply the segment Morse index theorem to get a negative Dirichlet field. The tangential part contributes only a squared derivative, so the normal coefficient has negative form. Approximate it in H¹₀ by interior smooth tests. Bounded curvature on the segment makes the form continuous, so a sufficiently close test remains negative and extends smoothly by zero. Conversely enclose the support strictly inside a segment and apply the theorem to its negative normal field.

Use [GE-X-morseIndex](GE-X-morseIndex.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:50-55.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.interior_conjugate_iff_negative_test` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Segment.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.negative_segment_index_iff` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Normal.lean:36` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.conjugateDirection_iff_negativeIndex` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:34` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_757a333626db | scope: statement | verdict: pass | campaign/reviews/jacobi-index-children-statements.md
