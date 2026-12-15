---
id: GE-X-morse-SegmentMap
kind: definition
status: audited
source: "Isometries.thy, geodesic_segment_between"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.SegmentMap
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
layer: library
lean_fingerprint: n1:00000000a38b2283:000000001c9a1356
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-SegmentMap: Unit-speed parametrization of a geodesic segment

## Statement

Isometries.thy, geodesic_segment_between. Parameter domain, endpoint identities, isometry on the interval.

```lean
def SegmentMap {X : Type*} [MetricSpace X] (c : ℝ → X) (x y : X) : Prop :=
  c 0 = x ∧ c (dist x y) = y ∧
    ∀ s t : ℝ, s ∈ Icc 0 (dist x y) → t ∈ Icc 0 (dist x y) →
      dist (c s) (c t) = |s - t|
```

## Conventions

Use a total function with its metric constraints restricted to [0,d(x,y)]. Both endpoint identities are required, including the degenerate case x=y.

## Proof

Outline. This definition is given by the displayed expression.

## Lean correspondence

SegmentMap requires the two endpoint identities and distance preservation on the closed parameter interval.

```lean consumer-uses
open GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X} (h : SegmentMap c x y) :
    c 0 = x := h.1
```

## Open issues

- [note] The statement review and Lean consumer checks passed.

## Review log

- 2026-12-14 | reviewer: ctx_d7389f80c139 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave1-review.md
