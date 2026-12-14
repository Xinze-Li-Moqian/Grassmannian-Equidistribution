---
id: GE-D1-angle
kind: definition
status: audited
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:15-23 · paper/sections/01-introduction.tex:19-28"
package: geometry
statement_inputs: [GE-D1-sphere, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: false
lean_target: GrassmannianYangyang.angularLaw
lean_module: GrassmannianYangyang.Frozen.Geometry.AngularLaw
lean_fingerprint: n1:00000000066c93e2:00000000c4986acb
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-angle: Uniform conditional direction

## Statement

At each x use the law of the unit direction of angle θ in an orthonormal frame, with Haar probability dθ/(2π). A reflected or rotated frame has the same law.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

The continuous angular probability on the frozen unit sphere uses `SmoothMetric.angular`. `UnitTangent.angularLaw_eq` and `UnitTangent.framedLaw_eq` identify its evaluation with the full-circle Haar law in every frame at the point. The proof of descent includes orientation-reversing isometries.

Existing definition and its local context, proposed for reuse.

```lean
open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
namespace GrassmannianEquidistribution
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]
namespace SmoothMetric
variable (g : SmoothMetric B M)
def angular : C(M, ProbabilityMeasure g.Sphere) := by
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  letI : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  have := g.continuous_metric
  exact ⟨UnitTangent.angularLaw, UnitTangent.continuous_angularLaw⟩
```

- Import `GrassmannianEquidistribution.SmoothMetric.angular` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.angularLaw` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:79` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.framedLaw` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:44` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Module
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [SecondCountableTopology M]
    (g : SmoothMetric B M)
example : Continuous (angularLaw g) := (angularLaw g).continuous
example (x : M) (F : C(UnitSphere g, ℝ)) : ℝ :=
  ∫ z, F z ∂(angularLaw g x : Measure (UnitSphere g))
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_a7ed88c6ef20 | scope: statement | verdict: pass | campaign/reviews/geometry-statement-v1-batch1.md
