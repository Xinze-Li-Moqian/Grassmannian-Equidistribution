---
id: GE-X-morse-Hyperbolic
kind: definition
status: audited
source: "Gromov_Hyperbolicity.thy, Gromov_hyperbolic_subsetI2 and hyperb_ineq"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.ProductBound
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
layer: library
lean_fingerprint: n1:000000001081bd81:000000002bde851e
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-Hyperbolic: The four-point Gromov product bound

## Statement

Gromov_Hyperbolicity.thy, Gromov_hyperbolic_subsetI2 and hyperb_ineq. Product parameter with nonnegativity.

```lean
def ProductBound (X : Type*) [MetricSpace X] (δ : ℝ) : Prop :=
  0 ≤ δ ∧ ∀ x y z w : X,
    min (Metric.gromovProduct w x y) (Metric.gromovProduct w y z) - δ ≤
      Metric.gromovProduct w x z
```

## Conventions

The basepoint is the first argument of the Mathlib Gromov product. The parameter δ is nonnegative and has the normalization of the frozen Morse theorem.

## Proof

Outline. This definition is given by the displayed expression.

## Lean correspondence

ProductBound records nonnegativity of δ together with the Gromov product inequality for all four points.

```lean consumer-uses
open GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] {δ : ℝ} (h : ProductBound X δ) :
    0 ≤ δ := h.1
```

## Open issues

- [note] The statement review and Lean consumer checks passed.

## Review log

- 2026-12-14 | reviewer: ctx_d7389f80c139 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave1-review.md
