---
id: GE-D1-jacobi
kind: definition
status: statement-specified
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

Definition available in the existing library.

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

## Open issues



## Review log
