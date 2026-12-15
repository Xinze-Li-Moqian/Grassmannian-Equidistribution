---
id: GE-X-morse-TriangleSide
kind: lemma
status: statement-frozen
source: "Gromov_Hyperbolicity.thy, dist_triangle_side_middle, infdist_triangle_side, dist_le_max_dist_triangle"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-SegmentMap]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.triangleSideBounds
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TriangleSide
lean_fingerprint: n1:0000000000f470f7
---

# GE-X-morse-TriangleSide: Distance bounds for points on a triangle side

## Statement

Gromov_Hyperbolicity.thy, dist_triangle_side_middle, infdist_triangle_side, dist_le_max_dist_triangle. Upper/lower product comparison and max bound with δ. [AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L377).

```lean
theorem triangleSideBounds {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z : X} {c : ℝ → X} (hc : SegmentMap c x y) :
    let G : Set X := c '' Icc 0 (dist x y)
    (dist z (c (Metric.gromovProduct x z y)) ≤ Metric.gromovProduct z x y + 2 * δ) ∧
    (Metric.gromovProduct z x y ≤ Metric.infDist z G ∧
      Metric.infDist z G ≤ Metric.gromovProduct z x y + 2 * δ) ∧
    (∀ m : X, m ∈ G → dist m z ≤ max (dist x z) (dist y z) + δ)
```

## Conventions

The center lies at product distance from the segment’s initial endpoint. The comparison with infimum distance covers the whole specified segment, with no ambient geodesicity assumption.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 160 Lean lines. Planned dependencies are [SegmentGeometry](GE-X-morse-SegmentGeometry.md), [FourPoint](GE-X-morse-FourPoint.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
