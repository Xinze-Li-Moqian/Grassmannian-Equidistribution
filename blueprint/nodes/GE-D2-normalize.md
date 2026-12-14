---
id: GE-D2-normalize
kind: definition
status: audited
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
lean_target: GrassmannianYangyang.normalizeVector
lean_module: GrassmannianYangyang.Frozen.Geometry.NormalizeVector
lean_fingerprint: n1:0000000062563948:00000000e30daf8f
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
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

On the nonzero domain the denominator is the positive square root of the destination metric square norm. The upstream total function also gives zero at zero because real inversion is total. The unit-sphere map only supplies vectors certified nonzero by the source metric.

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

```lean consumer-uses
noncomputable section
open scoped ContDiff Manifold
open GrassmannianYangyang
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (h : SmoothMetric B M) (z : TangentBundle 𝓘(ℝ, B) M)
example : (normalizeVector h z).proj = z.proj := rfl
example (hz : z.snd ≠ 0) :
    h.inner z.proj (normalizeVector h z).snd (normalizeVector h z).snd = 1 :=
  h.normalizeVector_unit z hz
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_a7ed88c6ef20 | scope: statement | verdict: pass | campaign/reviews/geometry-statement-v1-batch1.md
