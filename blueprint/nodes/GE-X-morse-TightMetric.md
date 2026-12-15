---
id: GE-X-morse-TightMetric
kind: lemma
status: statement-frozen
source: "Lang §3, (3.1)–(3.2)"
package: literature
statement_inputs: [GE-X-morse-TightFunction]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.tightMetricBounds
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TightMetric
lean_fingerprint: n1:0000000080595fc3
---

# GE-X-morse-TightMetric: Sup distance and coordinate bounds for tight functions

## Statement

For tight functions, the sup distance has the evaluation and cross-coordinate formulas below. These identities supply the tight-span analogue of the isometric embedding in the AFP extension. [Lang, §3 (3.1)–(3.2) and proof of Proposition 1.3](https://arxiv.org/pdf/1107.5971v2), [AFP Bonk_Schramm_Extension.thy, to_Bonk_Schramm_extension_isometry](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Bonk_Schramm_Extension.thy#L1000).

```lean
theorem tightMetricBounds {X : Type*} [MetricSpace X] [Nonempty X] :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    (∀ x : X, IsTightFunction (dist x)) ∧
    (∀ f : X → ℝ, IsTightFunction f → ∀ x : X, D f (dist x) = f x) ∧
    (∀ f g : X → ℝ, IsTightFunction f → IsTightFunction g →
      BddAbove (Set.range (fun x : X => |f x - g x|)) ∧
      ∀ r : ℝ, (D f g ≤ r ↔ ∀ x : X, |f x - g x| ≤ r) ∧
        (D f g ≤ r ↔ ∀ x y : X, dist x y - f x - g y ≤ r))
```

## Conventions

D is the sup distance on tight functions, which is finite by the shared basepoint bound. The distance functions are y ↦ d(x,y). The independent cross-coordinate characterization will be used twice in the four-point transfer.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 190 Lean lines. Planned dependencies are [TightFunction](GE-X-morse-TightFunction.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
