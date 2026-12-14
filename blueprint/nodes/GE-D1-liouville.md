---
id: GE-D1-liouville
kind: definition
status: audited
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:9-23 · paper/sections/01-introduction.tex:15-28"
package: geometry
statement_inputs: [GE-D1-normal, GE-D1-sphere, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.liouville
lean_module: GrassmannianYangyang.Frozen.Geometry.Liouville
lean_fingerprint: n1:0000000013f36306:0000000002d0df2a
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-liouville: Liouville probability

## Statement

Take the mixture of the uniform conditional direction over normalized area. In local frames the density is dA_g/A_g times dθ/(2π).

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-normal](GE-D1-normal.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.liouville` in `GrassmannianYangyang.Frozen.Geometry.Liouville`. Reused by a transparent abbreviation. Normalized area mixed with uniform angular probability.

- Import `GrassmannianEquidistribution.SmoothMetric.liouville` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40` at `836d63c`.
- Import `GrassmannianEquidistribution.mixture` from `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Mixture.lean:30` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (H : C(UnitSphere g, ℝ)) : ℝ :=
  ∫ z, H z ∂(liouville g : Measure (UnitSphere g))
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
