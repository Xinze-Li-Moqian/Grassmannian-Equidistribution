---
id: GE-X-morse-SegmentBetween
kind: definition
status: statement-frozen
source: "Isometries.thy, geodesic_segment_between"
package: literature
statement_inputs: [GE-X-morse-SegmentMap]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.SegmentBetween
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
lean_fingerprint: n1:000000006a9e986e:00000000ec4f5ef1
---

# GE-X-morse-SegmentBetween: Geodesic segment as a set

## Statement

Isometries.thy, geodesic_segment_between. Images of the parameterized segments. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L251).

```lean
def SegmentBetween {X : Type*} [MetricSpace X] (G : Set X) (x y : X) : Prop :=
  ∃ c : ℝ → X, SegmentMap c x y ∧ G = c '' Icc 0 (dist x y)
```

## Conventions

Use the exact image of a total segment map on the interval [0,d(x,y)].

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 10 Lean lines. Planned dependencies are [SegmentMap](GE-X-morse-SegmentMap.md).

```lean consumer-uses
open Set GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] {G : Set X} {x y : X}
    (h : SegmentBetween G x y) : ∃ c : ℝ → X, SegmentMap c x y := by
  obtain ⟨c, hc, _⟩ := h
  exact ⟨c, hc⟩
```

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
