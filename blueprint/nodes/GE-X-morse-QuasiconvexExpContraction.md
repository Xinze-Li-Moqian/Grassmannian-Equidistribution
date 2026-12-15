---
id: GE-X-morse-QuasiconvexExpContraction
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, quasiconvex_projection_exp_contracting"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-Quasiconvex, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.quasiconvexExpContraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexExpContraction
lean_fingerprint: n1:000000006d0838de
---

# GE-X-morse-QuasiconvexExpContraction: Exponential contraction of quasiconvex projections

## Statement

Morse_Gromov_Theorem.thy, quasiconvex_projection_exp_contracting. Compare to a K-close witness segment at the two projected endpoints. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L960).

```lean
theorem quasiconvexExpContraction {X : Type*} [MetricSpace X] {δ η K a b L C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hab : a ≤ b) (hL : 0 ≤ L) (hC : 0 ≤ C) (hD : 15 * η / 2 + K + C / 2 ≤ D)
    {G : Set X} (hG : IsQuasiconvex K G) {pa pb : X} {f : ℝ → X}
    (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s-t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G) :
    dist pa pb ≤ 2 * K + 8 * η + max (5 * δ)
      (4 * Real.exp (Real.log 2 / 2) * L * (b-a) *
        Real.exp (-(D - K - C / 2) * Real.log 2 / (5 * η)))
```

## Conventions

The endpoint projections are given. The regularity of the path is the interval-local upper distance bound. The loss 2K+8η is outside the maximum.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 160 Lean lines. Planned dependencies are [SegmentExpContraction](GE-X-morse-SegmentExpContraction.md), [ProjectionBounds](GE-X-morse-ProjectionBounds.md), [TriangleSide](GE-X-morse-TriangleSide.md), [SegmentGeometry](GE-X-morse-SegmentGeometry.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
