---
id: GE-D1-lines
kind: definition
status: statement-specified
source: "§1 sec:intro (overleaf/sections/01-introduction.tex:1) · overleaf/sections/01-introduction.tex:3-7 · paper/sections/01-introduction.tex:12-15"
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

# GE-D1-lines: Unoriented line bundle

## Statement

The real projective tangent bundle consists of (x,P) with P a one-dimensional unoriented subspace of TₓM, with the bundle topology and Borel sets. The parameter g fixes a model while the line stays unoriented.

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
variable [FiniteDimensional ℝ B]
abbrev Grassmannian : Type (max u v) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  letI : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  UnitTangent.Lines I M B
```

- Import `GrassmannianEquidistribution.SmoothMetric.Grassmannian` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.Lines` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Lines.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.linesMeasurable` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.linesBorel` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:47` at `836d63c`.

## Open issues



## Review log
