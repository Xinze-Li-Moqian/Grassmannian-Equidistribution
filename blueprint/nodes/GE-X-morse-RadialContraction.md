---
id: GE-X-morse-RadialContraction
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting_aux"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Projection, GE-X-morse-SegmentMap]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.radialContraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.RadialContraction
lean_fingerprint: n1:00000000f0473fc9
---

# GE-X-morse-RadialContraction: Contraction at equal depth along projection segments

## Statement

Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting_aux. Equal-radius points on two projection fibers are at most 5η apart. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L488).

```lean
theorem radialContraction {X : Type*} [MetricSpace X] {δ η C M : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ ≤ η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ x y px py : X} (hG : SegmentBetween G g₀ g₁)
    (hx : IsProjection G x px) (hy : IsProjection G y py)
    {c d : ℝ → X} (hc : SegmentMap c px x) (hd : SegmentMap d py y)
    (hxy : dist x y ≤ 10 * η + C) (hM : 15 * η / 2 ≤ M)
    (hMx : M + 5 * η + C / 2 ≤ dist px x) (hMy : M + 5 * η + C / 2 ≤ dist py y) :
    dist (c M) (d M) ≤ 5 * η
```

## Conventions

G is a specified segment with endpoint witnesses g₀,g₁. Both radial maps are specified; the conclusion holds for any such choices.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 230 Lean lines. Planned dependencies are [ProjectionBounds](GE-X-morse-ProjectionBounds.md), [FourPoint](GE-X-morse-FourPoint.md), [QuasiconvexThickening](GE-X-morse-QuasiconvexThickening.md), [SegmentGeometry](GE-X-morse-SegmentGeometry.md), [ThickProjection](GE-X-morse-ThickProjection.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
