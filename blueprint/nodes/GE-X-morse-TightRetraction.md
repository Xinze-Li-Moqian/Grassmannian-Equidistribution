---
id: GE-X-morse-TightRetraction
kind: lemma
status: statement-frozen
source: "Lang §3, Prop"
package: literature
statement_inputs: [GE-X-morse-TightFunction]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.existsTightRetraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TightRetraction
lean_fingerprint: n1:00000000da319b4f
---

# GE-X-morse-TightRetraction: Nonexpansive retraction onto tight functions

## Statement

The pointwise averaged-dual retraction fixes tight functions and preserves coordinate uniform bounds. This is the tight-span construction used to supply the ambient extension for the AFP's Morse_Gromov_theorem'. [Lang, Proposition 3.1](https://arxiv.org/pdf/1107.5971v2#page=10), [AFP Bonk_Schramm_Extension.thy, Morse_Gromov_theorem'](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Bonk_Schramm_Extension.thy#L1300).

```lean
theorem existsTightRetraction {X : Type*} [MetricSpace X] [Nonempty X] :
    let A : (X → ℝ) → Prop := fun f => ∀ x y : X, dist x y ≤ f x + f y
    ∃ P : (X → ℝ) → (X → ℝ),
      (∀ f : X → ℝ, A f → IsTightFunction (P f)) ∧
      (∀ f : X → ℝ, IsTightFunction f → P f = f) ∧
      ∀ f g : X → ℝ, ∀ r : ℝ, A f → A g →
        (∀ x : X, |f x - g x| ≤ r) → ∀ x : X, |P f x - P g x| ≤ r
```

## Conventions

Admissible means d(x,y)≤f(x)+f(y) for all pairs. The retraction has a single choice on the whole admissible cone and is nonexpansive whenever the input difference admits the stated finite uniform bound.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 270 Lean lines. Planned dependencies are [TightFunction](GE-X-morse-TightFunction.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
