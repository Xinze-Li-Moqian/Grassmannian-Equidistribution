---
id: GE-X-morse-ProjectionFirstCrossing
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, both quasi_convex_projection_small_gaps lemmas"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Quasiconvex, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.projectionFirstCrossing
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ProjectionFirstCrossing
lean_fingerprint: n1:00000000cff8aba7
---

# GE-X-morse-ProjectionFirstCrossing: First approximate crossing for nearest-point projections

## Statement

Morse_Gromov_Theorem.thy, both quasi_convex_projection_small_gaps lemmas. First crossing up to 4η+2K, with prefix or suffix control. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L256).

```lean
theorem projectionFirstCrossing {X : Type*} [MetricSpace X] {δ η K a b d : ℝ}
    (hδ : ProductBound X δ) (hη : δ < η) {G : Set X} (hG : IsQuasiconvex K G)
    {f p : ℝ → X} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hp : ∀ t : ℝ, t ∈ Icc a b → IsProjection G (f t) (p t))
    (hd : d ∈ Icc (4 * η + 2 * K) (dist (p a) (p b))) :
    ∃ t : ℝ, t ∈ Icc a b ∧ dist (p a) (p t) ∈ Icc (d - 4 * η - 2 * K) d ∧
      ∀ s : ℝ, s ∈ Icc a t → dist (p a) (p s) ≤ d
```

## Conventions

The nearest-point selection p need not be continuous. η is strictly larger than δ. The reverse assertion is obtained by reflecting the parameter, so the prefix form suffices for freezing.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 155 Lean lines. Planned dependencies are [ProjectionBounds](GE-X-morse-ProjectionBounds.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
