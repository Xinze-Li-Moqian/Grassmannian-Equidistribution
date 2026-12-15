---
id: GE-X-morse-Geodesic
kind: definition
status: statement-frozen
source: "Isometries.thy, geodesic_space"
package: literature
statement_inputs: [GE-X-morse-SegmentMap]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.HasSegments
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
lean_fingerprint: n1:00000000c13a36a2:00000000c5c88b86
---

# GE-X-morse-Geodesic: Segments between every pair of points

## Statement

Isometries.thy, geodesic_space. Existence of a segment map for every pair. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L1091).

```lean
def HasSegments (X : Type*) [MetricSpace X] : Prop :=
  ∀ x y : X, ∃ c : ℝ → X, SegmentMap c x y
```

## Conventions

Every ordered pair, including a coincident pair, admits a segment parametrization. There is no metric completeness clause.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 10 Lean lines. Planned dependencies are [SegmentMap](GE-X-morse-SegmentMap.md).

```lean consumer-uses
open Set GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] (h : HasSegments X) (x y : X) :
    ∃ c : ℝ → X, SegmentMap c x y := h x y
```

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
