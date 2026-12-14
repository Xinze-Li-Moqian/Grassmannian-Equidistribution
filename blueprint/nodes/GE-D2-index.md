---
id: GE-D2-index
kind: definition
status: audited
source: "§2 eq:index (overleaf/sections/02-preliminaries.tex:82) · overleaf/sections/02-preliminaries.tex:70-88 · paper/sections/02-preliminaries.tex:40-55"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D1-base, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.normalIndex
lean_module: GrassmannianYangyang.Frozen.Paper.NormalIndex
lean_fingerprint: n1:0000000042ea1da4:000000004f1d4f49
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D2-index: Compact index variation

## Statement

For every complete unit geodesic γ and real b ∈ C_c^∞(ℝ), define Iγ(b,b) = ∫ℝ ((b′(t))² − K_g(γ(t))b(t)²) dt. A negative variation means ∃ b in this space with Iγ(b,b) < 0.

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

`GrassmannianYangyang.normalIndex` in `GrassmannianYangyang.Frozen.Paper.NormalIndex`
uses the frozen flow and base projection to express the pinned diagonal
index formula. Its sign predicates keep the same real test function.

- Import `GrassmannianEquidistribution.SmoothMetric.negativeIndex` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.normalIndex` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:30` at `836d63c`.

```lean consumer-uses
noncomputable section
open GrassmannianYangyang MeasureTheory
open scoped ContDiff Manifold
universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (z : UnitSphere g) : Prop :=
  ∃ (b : ℝ → ℝ), ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0

example (g : SmoothMetric B M) (z : UnitSphere g) (b j : ℝ → ℝ) : Prop :=
  normalIndex g z b = ∫ t : ℝ, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2

example (g : SmoothMetric B M) (z : UnitSphere g) (t : ℝ) (b : ℝ → ℝ) : Prop :=
  normalIndex g (geodesicFlow g t z) (fun s ↦ b (s + t)) = normalIndex g z b

example (g h : SmoothMetric B M) (z : UnitSphere g) (identify : UnitSphere g → UnitSphere h)
    (b : ℝ → ℝ) : Prop :=
  normalIndex g z b < 0 → normalIndex h (identify z) b < 0

end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_44b5648dadaf | scope: statement | verdict: pass | campaign/reviews/GE-D2-index-statement.md
- 2026-12-13 | reviewer: ctx_e2f8c2e83136 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-index-acceptance.md
