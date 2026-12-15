---
id: GE-X-morse-Quasi
kind: definition
status: audited
source: "Isometries.thy, quasi_isometry_onD and quasi_geodesic_made_lipschitz"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.QuasiGeodesicOn
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.Quasi
layer: library
lean_fingerprint: n1:000000005aa7e77c:00000000d6fb8b89
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-Quasi: Interval-local quasi-geodesic inequalities

## Statement

Isometries.thy, quasi_isometry_onD and quasi_geodesic_made_lipschitz. Both interval-local estimates and parameter signs.

```lean
def QuasiGeodesicOn {X : Type*} [MetricSpace X] (a b L C : ℝ)
    (f : ℝ → X) : Prop :=
  a ≤ b ∧ 1 ≤ L ∧ 0 ≤ C ∧
    ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b →
      |s - t| / L - C ≤ dist (f s) (f t) ∧ dist (f s) (f t) ≤ L * |s - t| + C
```

## Conventions

Use real parameters a≤b, λ≥1, C≥0, and a total map. Continuity appears separately in later statements.

## Proof

Outline. This definition is given by the displayed expression.

## Lean correspondence

QuasiGeodesicOn includes the order of the endpoints, the restrictions on L and C, and both distance bounds on the interval.

```lean consumer-uses
open GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] {a b L C : ℝ} {f : ℝ → X}
    (h : QuasiGeodesicOn a b L C f) : a ≤ b := h.1
```

## Open issues

- [note] The statement review and Lean consumer checks passed.

## Review log

- 2026-12-14 | reviewer: ctx_d7389f80c139 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave1-review.md
