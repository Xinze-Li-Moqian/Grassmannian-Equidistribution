---
id: GE-X-morse-ThickProjection
kind: lemma
status: statement-frozen
source: "Isometries.thy, proj_set_geodesic_same_basepoint and proj_set_thickening'"
package: literature
statement_inputs: [GE-X-morse-SegmentMap, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.thickProjection
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ThickProjection
lean_fingerprint: n1:000000000c4ce4c8
---

# GE-X-morse-ThickProjection: Projections onto closed-ball thickenings

## Statement

Isometries.thy, proj_set_geodesic_same_basepoint and proj_set_thickening'. Projection from a later point on the same radial segment. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L840).

```lean
theorem thickProjection {X : Type*} [MetricSpace X] {G : Set X} {x p : X}
    (hp : IsProjection G x p) {c : ℝ → X} (hc : SegmentMap c p x)
    {D E : ℝ} (hD : 0 ≤ D) (hDE : D ≤ E) (hE : E ≤ dist p x) :
    IsProjection (⋃ g ∈ G, Metric.closedBall g D) (c E) (c D) ∧
      Metric.infDist (c E) (⋃ g ∈ G, Metric.closedBall g D) = E - D
```

## Conventions

The closed-ball thickening is the union over all centers in G. The width restriction keeps both points on the specified segment. The choice of radial segment is arbitrary.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 100 Lean lines. Planned dependencies are [SegmentMap](GE-X-morse-SegmentMap.md), [Projection](GE-X-morse-Projection.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
