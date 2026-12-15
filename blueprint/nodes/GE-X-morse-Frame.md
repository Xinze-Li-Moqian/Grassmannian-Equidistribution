---
id: GE-X-morse-Frame
kind: definition
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, geometric setup"
package: literature
statement_inputs: [GE-X-morse-SegmentBetween, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.MorseFrame
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.Frame
lean_fingerprint: n1:0000000080c512b2:000000000ca7aa52
---

# GE-X-morse-Frame: Connector and outer intervals for the Morse induction

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, geometric setup. The connector, proximal projected tails, and Gromov product comparison. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1268).

```lean
def MorseFrame {X : Type*} [MetricSpace X] (η u l z r v : ℝ)
    (f p : ℝ → X) (H : Set X) (m : X) : Prop :=
  l ∈ Icc u z ∧ r ∈ Icc z v ∧ SegmentBetween H (f z) m ∧
    (∀ t : ℝ, t ∈ Icc u v → IsProjection H (f t) (p t)) ∧
    14 * η ≤ dist (p u) (p l) ∧ 14 * η ≤ dist (p v) (p r) ∧
    (∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc r v → dist (p s) (p t) ≤ 20 * η) ∧
    ∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc r v →
      Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η
```

## Conventions

The connector starts at f(z). The outer intervals are [u,l] and [r,v]. The last conjunct records the product comparison for any replacement pair from the outer intervals. FrameExists must prove every conjunct.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 35 Lean lines. Planned dependencies are [SegmentBetween](GE-X-morse-SegmentBetween.md), [Projection](GE-X-morse-Projection.md).

```lean consumer-uses
open Set GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] {η u l z r v : ℝ} {f p : ℝ → X}
    {H : Set X} {m : X} (h : MorseFrame η u l z r v f p H m) : l ∈ Icc u z := h.1
```

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
