---
id: GE-D1-line
kind: definition
status: statement-specified
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:12-15 · paper/sections/01-introduction.tex:17-20"
package: geometry
statement_inputs: [GE-D1-sphere, GE-D1-lines]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D1-line: Tangent-line map

## Statement

The map (x,v) ↦ (x,ℝv) is continuous and identifies exactly the two representatives v and −v in each unit fibre.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-sphere](GE-D1-sphere.md), [GE-D1-lines](GE-D1-lines.md).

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
def line : C(g.Sphere, g.Grassmannian) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  letI : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  UnitTangent.line I M B
```

- Import `GrassmannianEquidistribution.SmoothMetric.line` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:70` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.line` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Lines.lean:36` at `836d63c`.

## Open issues



## Review log
