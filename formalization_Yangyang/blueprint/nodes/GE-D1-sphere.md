---
id: GE-D1-sphere
kind: definition
status: statement-specified
source: "§1 sec:intro (overleaf/sections/01-introduction.tex:1) · overleaf/sections/01-introduction.tex:9-12 · paper/sections/01-introduction.tex:15-18"
package: geometry
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D1-sphere: Unit tangent bundle

## Statement

For each metric g take the subspace of the tangent bundle consisting of (x,v) with gₓ(v,v)=1, with its Borel σ-algebra.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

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
namespace SmoothMetric
variable (g : SmoothMetric B M)
abbrev Sphere : Type (max u v) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  UnitTangent I M
```

- Import `GrassmannianEquidistribution.SmoothMetric.Sphere` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:28` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.sphereMeasurable` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.sphereBorel` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:36` at `836d63c`.

## Open issues



## Review log
