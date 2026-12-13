---
id: GE-D2-normalize
kind: definition
status: statement-specified
source: "§2 sec:measures (overleaf/sections/02-preliminaries.tex:3) · overleaf/sections/02-preliminaries.tex:18-21 · paper/sections/02-preliminaries.tex:4-9"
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

# GE-D2-normalize: Radial vector normalization

## Statement

Keep x and divide each nonzero tangent vector by its norm in the destination metric. Only nonzero vectors arise on a source unit bundle.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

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
def normalizeVector (z : TangentBundle IB M) : TangentBundle IB M :=
  ⟨z.proj, (Real.sqrt (g.inner z.proj z.snd z.snd))⁻¹ • z.snd⟩
```

- Import `GrassmannianEquidistribution.SmoothMetric.normalizeVector` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:49` at `836d63c`.

## Open issues



## Review log
