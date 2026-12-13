---
id: GE-D1-region
kind: definition
status: statement-specified
source: "§1 eq:regions (overleaf/sections/01-introduction.tex:67) · overleaf/sections/01-introduction.tex:66-73 · overleaf/sections/02-preliminaries.tex:64-73 · paper/sections/01-introduction.tex:131-140"
package: geometry
statement_inputs: [GE-D1-flow, GE-D1-base, GE-D1-jacobi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D1-region: No conjugate points and metric regions

## Statement

N consists of the metrics for which no complete unit-speed geodesic has conjugate points. C is its complement and O its interior in the smooth topology. All relative residual filters use the respective subspace topology.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md), [GE-D1-jacobi](GE-D1-jacobi.md).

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
def noConjugatePoints : Prop :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  ∀ z : g.Sphere, ¬ HasConjugatePoints I (fun t ↦ g.base (g.flow t z))
```

- Import `GrassmannianEquidistribution.SmoothMetric.noConjugatePoints` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:118` at `836d63c`.

## Open issues



## Review log
