---
id: GE-X-morse-SameDeltaExtension
kind: lemma
status: statement-frozen
source: "Lang Prop"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.sameDeltaGeodesicExtension
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.SameDeltaExtension
lean_fingerprint: n1:00000000a898db4e
---

# GE-X-morse-SameDeltaExtension: Geodesic extension with the original hyperbolicity parameter

## Statement

Lang Prop. 1.3 and AFP Bonk_Schramm_Extension.thy, Bonk_Schramm_extension_hyperbolic and to_Bonk_Schramm_extension_isometry. Explicit metric instance, same δ and embedding. [AFP companion theories](https://www.isa-afp.org/entries/Gromov_Hyperbolicity.html).

```lean
theorem sameDeltaGeodesicExtension (X : Type u) [MetricSpace X] [Nonempty X]
    {δ : ℝ} (hδ : ProductBound X δ) :
    ∃ Y : Type u, ∃ m : MetricSpace Y,
      letI : MetricSpace Y := m
      ∃ i : X → Y, Isometry i ∧ ProductBound Y δ ∧ HasSegments Y
```

## Conventions

Nonemptiness is used to form the tight span and is supplied by f(a) in the paper theorem. All distances in Y use the displayed metric. Its product parameter equals the original δ.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 135 Lean lines. Planned dependencies are [TightMetric](GE-X-morse-TightMetric.md), [TightGeodesic](GE-X-morse-TightGeodesic.md), [TightFourPoint](GE-X-morse-TightFourPoint.md), [FourPoint](GE-X-morse-FourPoint.md), [Geodesic](GE-X-morse-Geodesic.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
