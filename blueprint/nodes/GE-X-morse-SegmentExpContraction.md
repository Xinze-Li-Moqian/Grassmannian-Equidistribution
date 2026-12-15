---
id: GE-X-morse-SegmentExpContraction
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.segmentExpContraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.SegmentExpContraction
lean_fingerprint: n1:0000000097dc49ed
---

# GE-X-morse-SegmentExpContraction: Exponential contraction of segment projections

## Statement

Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting. Partition into equal subintervals and use dyadic blocks, retaining the sharp 5δ branch. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L629).

```lean
theorem segmentExpContraction {X : Type*} [MetricSpace X] {δ η a b L C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hab : a ≤ b) (hL : 0 ≤ L) (hC : 0 ≤ C) (hD : 15 * η / 2 + C / 2 ≤ D)
    {G : Set X} {g₀ g₁ pa pb : X} (hG : SegmentBetween G g₀ g₁)
    {f : ℝ → X} (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s-t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G) :
    dist pa pb ≤ max (5 * δ)
      (4 * Real.exp (Real.log 2 / 2) * L * (b-a) *
        Real.exp (-(D - C / 2) * Real.log 2 / (5 * η)))
```

## Conventions

The path hypothesis is only an upper quasi-geodesic estimate. The lower distance to the specified segment holds everywhere on the interval.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 275 Lean lines. Planned dependencies are [DyadicContraction](GE-X-morse-DyadicContraction.md), [SegmentGeometry](GE-X-morse-SegmentGeometry.md), [Projection](GE-X-morse-Projection.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
