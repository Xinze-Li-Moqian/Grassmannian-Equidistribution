---
id: GE-X-morse-TightFourPoint
kind: lemma
status: statement-frozen
source: "Lang Prop"
package: literature
statement_inputs: [GE-X-morse-TightFunction]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.tightFourPoint
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TightFourPoint
lean_fingerprint: n1:00000000325b4289
---

# GE-X-morse-TightFourPoint: Four-point inequality on the tight span

## Statement

The tight span satisfies the four-point sum inequality with the original additive parameter. This is the tight-span version of the AFP's hyperbolicity preservation theorem. [Lang, Proposition 1.3, first assertion](https://arxiv.org/pdf/1107.5971v2#page=4), [AFP Bonk_Schramm_Extension.thy, Bonk_Schramm_extension_hyperbolic](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Bonk_Schramm_Extension.thy#L1238).

```lean
theorem tightFourPoint {X : Type*} [MetricSpace X] [Nonempty X] {K : ℝ}
    (hX : ∀ x y z w : X, dist x z + dist y w ≤
      max (dist x y + dist z w) (dist x w + dist y z) + K)
    {f g h j : X → ℝ}
    (hf : IsTightFunction f) (hg : IsTightFunction g) (hh : IsTightFunction h)
    (hj : IsTightFunction j) :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    D f h + D g j ≤ max (D f g + D h j) (D f j + D g h) + K
```

## Conventions

Transfer the four-point inequality with its additive parameter K unchanged. The ordering with long sum d(x,z)+d(y,w) matches the product normalization in FourPoint.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 95 Lean lines. Planned dependencies are [TightMetric](GE-X-morse-TightMetric.md), [FourPoint](GE-X-morse-FourPoint.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
