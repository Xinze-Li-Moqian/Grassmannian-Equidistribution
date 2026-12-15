---
id: GE-X-morse-ProjectionBounds
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, dist_along_quasiconvex and both proj_along_quasiconvex_contraction lemmas"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Quasiconvex, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.projectionBounds
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds
lean_fingerprint: n1:00000000adb520ae
---

# GE-X-morse-ProjectionBounds: Additive bounds for quasiconvex projections

## Statement

Morse_Gromov_Theorem.thy, dist_along_quasiconvex and both proj_along_quasiconvex_contraction lemmas. Additive and max bounds. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L139).

```lean
theorem projectionBounds {X : Type*} [MetricSpace X] {δ K : ℝ}
    (hδ : ProductBound X δ) {G : Set X} (hG : IsQuasiconvex K G)
    {x y px py : X} (hx : IsProjection G x px) (hy : IsProjection G y py) :
    (∀ q : X, q ∈ G → dist x px + dist px q ≤ dist x q + 4 * δ + 2 * K) ∧
    (dist px py ≤ dist x y + 4 * δ + 2 * K) ∧
    (dist px py ≤ max (5 * δ + 2 * K)
      (dist x y - dist x px - dist y py + 10 * δ + 4 * K))
```

## Conventions

The set G can be arbitrary. Only the listed nearest points are assumed to exist. The two projections are taken to the same quasiconvex set.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 175 Lean lines. Planned dependencies are [Quasiconvex](GE-X-morse-Quasiconvex.md), [TriangleSide](GE-X-morse-TriangleSide.md), [SegmentGeometry](GE-X-morse-SegmentGeometry.md), [FourPoint](GE-X-morse-FourPoint.md), [Projection](GE-X-morse-Projection.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
