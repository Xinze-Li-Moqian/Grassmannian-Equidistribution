---
id: GE-X-morse-CylinderSearch
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Ind_k in case 2.2"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.morseCylinderSearch
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.CylinderSearch
lean_fingerprint: n1:00000000fa14ed0a
---

# GE-X-morse-CylinderSearch: Separation at a finite thickening radius

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Ind_k in case 2.2. Return the lower bound on separation at one finite radius. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1624). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem morseCylinderSearch {X : Type*} [MetricSpace X] {δ η L C u l d : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hL : 1 ≤ L) (hC : 0 ≤ C) (hul : u ≤ l) (hd : 55 * η + 4 * C ≤ d)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁) {f p : ℝ → X}
    (hf : ContinuousOn f (Icc u l))
    (hup : ∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc u l → dist (f s) (f t) ≤ L * |s-t| + C)
    (hp : ∀ t : ℝ, t ∈ Icc u l → IsProjection G (f t) (p t))
    (hfar : ∀ t : ℝ, t ∈ Icc u l → d ≤ Metric.infDist (f t) G)
    (hgap : 14 * η ≤ dist (p u) (p l)) :
    ∃ k : ℕ, ∃ s t : ℝ, s ∈ Icc u t ∧ t ∈ Icc u l ∧
      Metric.infDist (f s) G ≤ ((2 : ℝ) ^ (k+2) - 1) * d ∧
      5 * η ≤ 4 * Real.exp (Real.log 2 / 2) * L * (t-s) *
        Real.exp (-((2 : ℝ) ^ k * d - C / 2 - (if k = 0 then 0 else 8 * η)) *
          Real.log 2 / (5 * η))
```

## Conventions

The path is on the oriented outer interval [u,l]. d is its positive minimum distance to H in the application. At radius (2^k−1)d, the constant K is zero for k=0 and 8η for k>0. The returned bound excludes the small-distance branch because η>δ.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 385 Lean lines. Planned dependencies are [ProjectionFirstCrossing](GE-X-morse-ProjectionFirstCrossing.md), [ThickProjection](GE-X-morse-ThickProjection.md), [ProjectionBounds](GE-X-morse-ProjectionBounds.md), [SegmentExpContraction](GE-X-morse-SegmentExpContraction.md), [QuasiconvexExpContraction](GE-X-morse-QuasiconvexExpContraction.md), [QuasiconvexThickening](GE-X-morse-QuasiconvexThickening.md), [Geodesic](GE-X-morse-Geodesic.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
