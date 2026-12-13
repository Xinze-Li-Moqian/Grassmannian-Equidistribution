---
id: GE-D2-map
kind: definition
status: statement-specified
source: "§2 sec:measures (overleaf/sections/02-preliminaries.tex:3) · overleaf/sections/02-preliminaries.tex:18-21 · paper/sections/02-preliminaries.tex:4-9"
package: geometry
statement_inputs: [GE-D2-normalize, GE-D1-sphere, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: false
---

# GE-D2-map: Radial rescaling on spheres

## Statement

For smooth metrics g and h map a g-unit vector into the h-unit bundle by h-normalization at the same footpoint.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-normalize](GE-D2-normalize.md), [GE-D1-sphere](GE-D1-sphere.md).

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
def radialMap (z : g.Sphere) : h.Sphere :=
  ⟨h.normalizeVector z.val, (h.unit_iff _).mpr (h.normalizeVector_unit _ (g.unit_ne_zero z))⟩
```

- Import `GrassmannianEquidistribution.SmoothMetric.radialMap` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:74` at `836d63c`.

## Open issues



## Review log
