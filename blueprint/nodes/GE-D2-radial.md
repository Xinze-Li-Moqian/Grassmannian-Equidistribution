---
id: GE-D2-radial
kind: definition
status: audited
source: "§2 sec:measures (overleaf/sections/02-preliminaries.tex:3) · overleaf/sections/02-preliminaries.tex:18-21 · paper/sections/02-preliminaries.tex:4-9"
package: geometry
statement_inputs: [GE-D1-sphere, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.radial
lean_module: GrassmannianYangyang.Frozen.Geometry.Radial
lean_fingerprint: n1:000000006ca1db71:00000000beeadc95
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D2-radial: Reference identification

## Statement

The radial homeomorphism from g to h has inverse obtained by exchanging the metrics. Weak convergence for varying g uses h fixed.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.radial` in `GrassmannianYangyang.Frozen.Geometry.Radial`. Reused by a transparent abbreviation. Positive radial identification from g to the reference metric.

- Import `GrassmannianEquidistribution.SmoothMetric.radial` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:94` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g r : SmoothMetric B M) (z : UnitSphere g) :
    (radial g r).symm (radial g r z) = z := (radial g r).symm_apply_apply z
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
