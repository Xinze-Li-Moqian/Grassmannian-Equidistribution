---
id: GE-D1-metric
kind: definition
status: audited
source: "§1 sec:intro (overleaf/sections/01-introduction.tex:1) · overleaf/sections/01-introduction.tex:3-7 · paper/sections/01-introduction.tex:12-15"
package: geometry
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.SmoothMetric
lean_module: GrassmannianYangyang.Frozen.Geometry.SmoothMetric
lean_fingerprint: n1:000000001000e036:00000000174edb8f
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-metric: Smooth metrics and smooth topology

## Statement

A metric is a smooth positive definite Riemannian inner product on the tangent bundle. Use the compact-open topology of all chart derivatives on the space of these metrics. The model is a real inner product space of dimension two, the manifold is compact, connected, Hausdorff, second-countable, equipped with its Borel σ-algebra and without boundary. No orientation is fixed.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.SmoothMetric` in `GrassmannianYangyang.Frozen.Geometry.SmoothMetric`. Reused by a transparent abbreviation. Smooth metrics with the scoped all-orders chart topology.

- Import `GrassmannianEquidistribution.SmoothMetric` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:30` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianYangyang
universe u v
example (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] (s : Set (SmoothMetric B M)) : Set (SmoothMetric B M) :=
  interior s
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
