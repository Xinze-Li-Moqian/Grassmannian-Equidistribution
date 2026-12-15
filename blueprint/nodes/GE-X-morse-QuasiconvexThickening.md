---
id: GE-X-morse-QuasiconvexThickening
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, quasiconvex_of_geodesic and quasiconvex_thickening"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Quasiconvex]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.quasiconvexThickening
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexThickening
lean_fingerprint: n1:00000000fc440042
---

# GE-X-morse-QuasiconvexThickening: Quasiconvexity of segments and their thickenings

## Statement

Morse_Gromov_Theorem.thy, quasiconvex_of_geodesic and quasiconvex_thickening. Zero for a segment, loss 8δ for the union of closed balls. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L41).

```lean
theorem quasiconvexThickening {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y : X, ∀ G : Set X, SegmentBetween G x y → IsQuasiconvex 0 G) ∧
    (∀ K r : ℝ, ∀ G : Set X, IsQuasiconvex K G → 0 ≤ r →
      IsQuasiconvex (K + 8 * δ) (⋃ g ∈ G, Metric.closedBall g r))
```

## Conventions

Use exactly the union of closed balls, including radius zero. The first conclusion holds for a segment with the supplied endpoints.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 170 Lean lines. Planned dependencies are [Quasiconvex](GE-X-morse-Quasiconvex.md), [ThinPolygons](GE-X-morse-ThinPolygons.md), [SegmentGeometry](GE-X-morse-SegmentGeometry.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
