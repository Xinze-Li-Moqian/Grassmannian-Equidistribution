---
id: GE-D1-sym
kind: definition
status: audited
source: "§1 eq:orbital (overleaf/sections/01-introduction.tex:106) · overleaf/sections/01-introduction.tex:104-111 · paper/sections/01-introduction.tex:154-161"
package: geometry
statement_inputs: [GE-D1-reverse, GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.symmetrizedOrbit
lean_module: GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
lean_fingerprint: n1:00000000a95d3449:0000000013073ac3
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D1-sym: Symmetrized orbital probability

## Statement

Average the oriented probability and its image by velocity reversal with weights 1/2, giving η_γ. The unnormalized orbital measure ν_γ is ℓ times η_γ.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-reverse](GE-D1-reverse.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.symmetrizedOrbit` in `GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit`. Reused by a transparent abbreviation. Equal mixture of a full-period probability and its reversal.

- Import `GrassmannianEquidistribution.symmetrizedOrbit` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.midpointProbability` from `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/WeightedProbability.lean:66` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianYangyang
universe u v
example {Y : Type u} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {φ : Flow ℝ Y} (R : C(Y, Y)) (γ : φ.PeriodicTrajectory) (H : C(Y, ℝ)) : ℝ :=
  γ.period * (∫ y, H y ∂(symmetrizedOrbit R γ : Measure Y))
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
