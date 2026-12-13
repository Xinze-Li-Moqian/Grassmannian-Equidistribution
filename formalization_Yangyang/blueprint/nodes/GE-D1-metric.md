---
id: GE-D1-metric
kind: definition
status: statement-specified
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
---

# GE-D1-metric: Smooth metrics and smooth topology

## Statement

A metric is a smooth positive definite Riemannian inner product on the tangent bundle. Use the compact-open topology of all chart derivatives on the space of these metrics. The model is a real inner product space of dimension two, the manifold is compact, connected, Hausdorff, second-countable, equipped with its Borel σ-algebra and without boundary. No orientation is fixed.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

Existing definition and its local context, proposed for reuse.

```lean
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty
namespace GrassmannianEquidistribution
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
local notation "I" => 𝓘(ℝ, B)
variable (B M) in
abbrev SmoothMetric : Type (max u v) := ContMDiffRiemannianMetric I ∞ B (fun x : M ↦ TangentSpace I x)
```

- Import `GrassmannianEquidistribution.SmoothMetric` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:30` at `836d63c`.

## Open issues



## Review log
