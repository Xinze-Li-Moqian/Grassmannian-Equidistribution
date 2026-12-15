---
id: GE-X-morse-SegmentGeometry
kind: lemma
status: statement-frozen
source: "Isometries.thy, geodesic_segment_dist, geodesic_subsegment_exists, geodesic_segment_topology"
package: literature
statement_inputs: [GE-X-morse-SegmentBetween]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.segmentGeometry
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.SegmentGeometry
lean_fingerprint: n1:0000000090d315ad
---

# GE-X-morse-SegmentGeometry: Compactness, coordinates, and subsegments

## Statement

Isometries.thy, geodesic_segment_dist, geodesic_subsegment_exists, geodesic_segment_topology. Compactness, end-coordinate identities, and subsegments. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L335).

```lean
theorem segmentGeometry {X : Type*} [MetricSpace X] {G : Set X} {x y : X}
    (hG : SegmentBetween G x y) :
    IsCompact G ∧ x ∈ G ∧ y ∈ G ∧
    (∀ u v : X, u ∈ G → v ∈ G →
      dist u v = |dist x u - dist x v| ∧
        ∃ H : Set X, H ⊆ G ∧ SegmentBetween H u v)
```

## Conventions

The subsegment is oriented from the first stated point to the second. The endpoint-coordinate identity uses the original initial endpoint x.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 185 Lean lines. Planned dependencies are [SegmentBetween](GE-X-morse-SegmentBetween.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
