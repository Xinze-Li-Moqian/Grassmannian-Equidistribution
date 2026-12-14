---
id: GE-D2-ref
kind: definition
status: audited
source: "§2 sec:measures (overleaf/sections/02-preliminaries.tex:3) · overleaf/sections/02-preliminaries.tex:18-21 · overleaf/sections/05-selection.tex:21-28 · paper/sections/05-selection.tex:118-125"
package: geometry
statement_inputs: [GE-D2-radial, GE-D1-sym, GE-D1-orbit, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.referenceOrbit
lean_module: GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
lean_fingerprint: n1:00000000b35a782d:0000000051cf00fd
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D2-ref: Orbital law on a fixed unit bundle

## Statement

For each reference r, send the symmetrized law of a g-trajectory to the r-unit bundle by g.radial r. Both sides of any varying-metric limit use this same r.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-radial](GE-D2-radial.md), [GE-D1-sym](GE-D1-sym.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.referenceOrbit` in `GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit`. Reused by a transparent abbreviation. Symmetrized probability transported to a fixed reference sphere.

- Import `GrassmannianEquidistribution.SmoothMetric.referenceOrbit` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/ReferenceOrbit.lean:24` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (r g : SmoothMetric B M) (a : MarkedOrbit g) (H : C(UnitSphere r, ℝ)) : ℝ :=
  ∫ z, H z ∂(referenceOrbit r g a : Measure (UnitSphere r))
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
