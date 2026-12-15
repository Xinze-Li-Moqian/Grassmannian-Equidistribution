---
id: GE-X-morse-FrameExists
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local proofs through Rec (1268–1539)"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-Frame]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.existsMorseFrame
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.FrameExists
lean_fingerprint: n1:000000003b55924d
---

# GE-X-morse-FrameExists: Existence of a connector for large Gromov products

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local proofs through Rec (1268–1539). Choose both outer subintervals and compare products. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1268).

```lean
theorem existsMorseFrame {X : Type*} [MetricSpace X] {δ η u z v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f : ℝ → X} (hz : z ∈ Icc u v) (hf : ContinuousOn f (Icc u v))
    (hlarge : 18 * η < Metric.gromovProduct (f z) (f u) (f v)) :
    ∃ l r : ℝ, ∃ p : ℝ → X, ∃ H : Set X, ∃ m : X, MorseFrame η u l z r v f p H m
```

## Conventions

η is the strictly enlarged constant. A large product of f(u), f(v) at f(z) enables the geometric construction on the contained interval [u,v].

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 350 Lean lines. Planned dependencies are [Frame](GE-X-morse-Frame.md), [TriangleSide](GE-X-morse-TriangleSide.md), [SegmentGeometry](GE-X-morse-SegmentGeometry.md), [ProjectionFirstCrossing](GE-X-morse-ProjectionFirstCrossing.md), [ProjectionBounds](GE-X-morse-ProjectionBounds.md), [Geodesic](GE-X-morse-Geodesic.md), [QuasiconvexThickening](GE-X-morse-QuasiconvexThickening.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
