---
id: GE-D1-curve
kind: definition
status: audited
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:25-43 · paper/sections/01-introduction.tex:43-49"
package: geometry
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: false
lean_target: GrassmannianYangyang.IsClosedGeodesic
lean_module: GrassmannianYangyang.Frozen.Geometry.ClosedGeodesic
lean_fingerprint: n1:00000000ddc699f2:000000007e2bb9c5
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-curve: Closed unit-speed geodesic

## Statement

For a metric g, a curve c : ℝ → M and ℓ : ℝ require positive ℓ, periodicity with period ℓ, the geodesic equation on ℝ and unit velocity at every time. The period need not be least.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

The definition uses the same conjunction as the existing library definition, using the real parameter line and `g.toRiemannianMetric` for both the geodesic equation and the velocity norm. It restates that formula with the Tau Ceti operations already available from the pinned metric module.

Existing definition and its local context, proposed for reuse.

```lean
open Bundle Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold
namespace GrassmannianEquidistribution.SmoothMetric
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ, B)
def IsClosedGeodesic (c : ℝ → M) (ℓ : ℝ) : Prop :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  0 < ℓ ∧ Function.Periodic c ℓ ∧ IsGeodesicCurveOn IB c univ ∧
    ∀ t : ℝ, ‖curveVelocity IB c t‖ = 1
```

- Import `GrassmannianEquidistribution.SmoothMetric.IsClosedGeodesic` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/ClosedGeodesic.lean:25` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.IsClosedGeodesic.lift` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/ClosedGeodesic.lean:32` at `836d63c`.

```lean consumer-uses
noncomputable section
open Bundle TauCeti.Manifold
open scoped ContDiff Manifold
open GrassmannianYangyang
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] (g : SmoothMetric B M) (c : ℝ → M) (ℓ : ℝ)
example (hc : IsClosedGeodesic g c ℓ) : 0 < ℓ ∧ Function.Periodic c ℓ :=
  ⟨hc.1, hc.2.1⟩
example (hc : IsClosedGeodesic g c ℓ) (t : ℝ) : g.Sphere :=
  ⟨⟨c t, curveVelocity 𝓘(ℝ, B) c t⟩, hc.2.2.2 t⟩
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_a7ed88c6ef20 | scope: statement | verdict: pass | campaign/reviews/geometry-statement-v1-batch1.md
