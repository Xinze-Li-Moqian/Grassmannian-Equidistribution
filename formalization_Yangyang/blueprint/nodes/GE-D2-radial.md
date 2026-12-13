---
id: GE-D2-radial
kind: definition
status: statement-specified
source: "§2 sec:measures (overleaf/sections/02-preliminaries.tex:3) · overleaf/sections/02-preliminaries.tex:18-21 · paper/sections/02-preliminaries.tex:4-9"
package: geometry
statement_inputs: [GE-D2-map, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D2-radial: Reference identification

## Statement

The radial homeomorphism from g to h has inverse obtained by exchanging the metrics. Weak convergence for varying g uses h fixed.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-map](GE-D2-map.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

Existing definition and its local context, proposed for reuse.

```lean
open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
namespace GrassmannianEquidistribution.SmoothMetric
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
local notation "IB" => 𝓘(ℝ, B)
open ContMDiffRiemannianMetric
variable (g h : SmoothMetric B M)
def radial : g.Sphere ≃ₜ h.Sphere where
  toFun := g.radialMap h
  invFun := h.radialMap g
  left_inv := g.radialMap_inverse h
  right_inv := h.radialMap_inverse g
  continuous_toFun := g.continuous_radialMap h
  continuous_invFun := h.continuous_radialMap g
```

- Import `GrassmannianEquidistribution.SmoothMetric.radial` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:94` at `836d63c`.

## Open issues



## Review log
