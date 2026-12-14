---
id: GE-D1-jacobi
kind: definition
status: audited
source: "§1 sec:jacobi (overleaf/sections/02-preliminaries.tex:62) · overleaf/sections/02-preliminaries.tex:64-80 · paper/sections/02-preliminaries.tex:40-55"
package: geometry
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: false
lean_target: GrassmannianYangyang.HasConjugatePoints
lean_module: GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
lean_fingerprint: n1:00000000e50658e8:00000000ee197974
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-jacobi: Conjugacy along a complete geodesic

## Statement

Along the full parameter line there exist distinct real times and a Jacobi field, nonzero somewhere, which vanishes at both times. Neither endpoint is prescribed.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

The metric determines the bundle instance and hence the Levi-Civita connection. The full-line `HasConjugatePoints` library predicate quantifies over both real endpoints and uses `IsConjugateOn` on `Set.univ`. The Jacobi-field predicate includes the geodesic equation for the base curve. Unit speed is supplied by the ambient geodesic in the paper and is not part of the conjugacy test.

Existing definition and its local context, proposed for reuse.

```lean
open Bundle
open scoped ContDiff Manifold
namespace GrassmannianEquidistribution
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
  [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
def HasConjugatePoints (γ : ℝ → M) : Prop :=
  ∃ a b : ℝ, TauCeti.Manifold.IsConjugateOn I γ Set.univ a b
```

- Import `GrassmannianEquidistribution.HasConjugatePoints` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ConjugatePoints.lean:27` at `836d63c`.

```lean consumer-uses
noncomputable section
open Bundle
open scoped ContDiff Manifold
open GrassmannianYangyang
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [T2Space M] [IsManifold 𝓘(ℝ, B) ∞ M] (g : SmoothMetric B M) (γ : ℝ → M)
example (h : HasConjugatePoints g γ) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨g.toRiemannianMetric⟩
    ∃ a b : ℝ, TauCeti.Manifold.IsConjugateOn 𝓘(ℝ, B) γ Set.univ a b :=
  h
example [CompactSpace M] (z : g.Sphere) : Prop :=
  ¬ HasConjugatePoints g (fun t ↦ g.base (g.flow t z))
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_a7ed88c6ef20 | scope: statement | verdict: pass | campaign/reviews/geometry-statement-v1-batch1.md
