---
id: GE-X-morse-TightFunction
kind: definition
status: audited
source: "Lang §3, (3.1), and the alternate route for Bonk_Schramm_Extension.thy, Bonk_Schramm_extension_hyperbolic"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.IsTightFunction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TightFunction
layer: library
lean_fingerprint: n1:00000000292a05ee:000000006d174cb3
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-TightFunction: Tight functions on a metric space

## Statement

Lang §3, (3.1), and the alternate route for Bonk_Schramm_Extension.thy, Bonk_Schramm_extension_hyperbolic. Pairwise domination and fixed dual.

```lean
def IsTightFunction {X : Type*} [MetricSpace X] (f : X → ℝ) : Prop :=
  (∀ x y : X, dist x y ≤ f x + f y) ∧
    ∀ x : X, (⨆ y : X, dist x y - f y) = f x
```

## Conventions

Use unnormalized real functions, which can be unbounded. The supremum in the fixed-point equality is finite for every x on a nonempty space under the pairwise domination conjunct. This is Lang’s fixed-function presentation of the tight span.

## Proof

Outline. This definition is given by the displayed expression.

## Lean correspondence

IsTightFunction combines the pairwise distance bound with a supremum identity at each point.

```lean consumer-uses
open GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] {f : X → ℝ} (h : IsTightFunction f) (x y : X) :
    dist x y ≤ f x + f y := h.1 x y
```

## Open issues

- [note] The statement review and Lean consumer checks passed.

## Review log

- 2026-12-14 | reviewer: ctx_d7389f80c139 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave1-review.md
