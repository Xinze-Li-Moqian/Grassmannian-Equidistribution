---
id: GE-X-morse-Projection
kind: definition
status: statement-frozen
source: "Isometries.thy, proj_setI and proj_set_geodesic_same_basepoint"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.IsProjection
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.Projection
lean_fingerprint: n1:000000006a9e986e:000000008e74ec2d
---

# GE-X-morse-Projection: An attained nearest point

## Statement

Isometries.thy, proj_setI and proj_set_geodesic_same_basepoint. Membership and least distance.

```lean
def IsProjection {X : Type*} [MetricSpace X] (G : Set X) (x p : X) : Prop :=
  p ∈ G ∧ dist x p = Metric.infDist x G
```

## Conventions

A projection is a point in the specified set whose distance realizes the infimum. No hypothesis of global attainment, and no selection of a unique nearest point, is part of the predicate.

## Proof

Outline. This definition is given by the displayed expression.

## Lean correspondence

The proposed declaration occupies its own frozen statement module. Estimated implementation is 10 Lean lines.

```lean consumer-uses
open GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] {G : Set X} {x p : X}
    (h : IsProjection G x p) : p ∈ G := h.1
```

## Open issues

- [note] Statement candidate for independent review before canonical freeze.

## Review log

- 2026-12-14 | reviewer: ctx_d7389f80c139 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave1-review.md
