---
id: GE-X-morse-ReverseTracking
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2, reverse estimate"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-SegmentMap]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.continuousReverseTracking
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReverseTracking
lean_fingerprint: n1:00000000d814d7c7
---

# GE-X-morse-ReverseTracking: Continuous segment-to-path bound

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2, reverse estimate. If the continuous image is within D of the segment, the segment is within D+δ of the image. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L2345). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem continuousReverseTracking {X : Type*} [MetricSpace X] {δ D a b : ℝ}
    (hδ : ProductBound X δ) (hD : 0 ≤ D) (hab : a ≤ b) {f c : ℝ → X}
    (hf : ContinuousOn f (Icc a b)) (hc : SegmentMap c (f a) (f b))
    (hnear : ∀ t : ℝ, t ∈ Icc a b → Metric.infDist (f t) (c '' Icc 0 (dist (f a) (f b))) ≤ D) :
    ∀ x : X, x ∈ c '' Icc 0 (dist (f a) (f b)) → Metric.infDist x (f '' Icc a b) ≤ D + δ
```

## Conventions

A continuous path with the same endpoints need only satisfy the specified one-sided bound. Compactness provides attainment on each half of the segment.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 150 Lean lines. Planned dependencies are [TriangleSide](GE-X-morse-TriangleSide.md), [SegmentGeometry](GE-X-morse-SegmentGeometry.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
