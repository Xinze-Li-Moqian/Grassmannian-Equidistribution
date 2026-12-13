---
id: GE-D1-flow
kind: definition
status: statement-specified
source: "§1 sec:jacobi (overleaf/sections/02-preliminaries.tex:62) · overleaf/sections/01-introduction.tex:45-46 · overleaf/sections/02-preliminaries.tex:64-73 · paper/sections/01-introduction.tex:139-140"
package: geometry
statement_inputs: [GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D1-flow: Geodesic flow

## Statement

Use the complete real geodesic flow of g restricted to unit vectors. At time t the point is the velocity lift of the unit-speed geodesic with the given initial data.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

Existing definition and its local context, proposed for reuse.

```lean
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty
namespace GrassmannianEquidistribution
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
local notation "I" => 𝓘(ℝ, B)
namespace SmoothMetric
variable (g : SmoothMetric B M)
variable [FiniteDimensional ℝ B]
variable [T2Space M] [CompactSpace M]
def flow : Flow ℝ g.Sphere :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  UnitTangent.flow I M
```

- Import `GrassmannianEquidistribution.SmoothMetric.flow` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.flow` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:75` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.sprayFlow` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:44` at `836d63c`.

## Open issues



## Review log
