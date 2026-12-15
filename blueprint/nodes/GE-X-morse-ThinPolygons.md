---
id: GE-X-morse-ThinPolygons
kind: lemma
status: statement-frozen
source: "Gromov_Hyperbolicity.thy, thin_triangles1, thin_triangles and thin_quadrilaterals"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-SegmentBetween, GE-X-morse-Geodesic]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.thinPolygons
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ThinPolygons
lean_fingerprint: n1:00000000e5722b0f
---

# GE-X-morse-ThinPolygons: Thin triangles and quadrilaterals

## Statement

Gromov_Hyperbolicity.thy, thin_triangles1, thin_triangles and thin_quadrilaterals. Two or three covering sides at radii 4δ and 8δ. [AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L248).

```lean
theorem thinPolygons {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y z u : X, ∀ A B C : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C x z → u ∈ C →
      Metric.infDist u (A ∪ B) ≤ 4 * δ) ∧
    (∀ x y z t u : X, ∀ A B C D : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C z t →
      SegmentBetween D x t → u ∈ D → Metric.infDist u (A ∪ B ∪ C) ≤ 8 * δ)
```

## Conventions

Each side is a specified segment. The diagonal needed for the quadrilateral is arbitrary, supplied by ambient geodesicity.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 220 Lean lines. Planned dependencies are [SegmentGeometry](GE-X-morse-SegmentGeometry.md), [FourPoint](GE-X-morse-FourPoint.md), [Geodesic](GE-X-morse-Geodesic.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
