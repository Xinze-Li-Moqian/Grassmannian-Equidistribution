---
id: GE-D2-mode
kind: definition
status: audited
source: "§2 eq:fourier (overleaf/sections/02-preliminaries.tex:158) · overleaf/sections/02-preliminaries.tex:141-158 · overleaf/sections/02-preliminaries.tex:242-243 · paper/sections/02-preliminaries.tex:89-104"
package: fourier
statement_inputs: [GE-D1-liouville, GE-D1-flow, GE-D1-angle, GE-D1-admissible, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.verticalModes
lean_module: GrassmannianYangyang.Frozen.Paper.VerticalModes
lean_fingerprint: n1:00000000373db576:00000000a5750fb2
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D2-mode: Vertical modes and scalar distributions

## Statement

Use scalar distributions relative to Liouville probability. Modes satisfy Vuₖ=ik uₖ. Bilinear pairing sends k to −k on tests. Singular support is the complement of the largest smooth locus.

For each k∈ℤ project a smooth f by (2π)⁻¹∫₀²π f(R_θ z)e^(−ikθ)dθ. For distributions set ⟨u_k,φ⟩=⟨u,φ_{−k}⟩. Relative to m_g a measure ν acts by φ↦∫φ dν.

## Conventions

A scalar distribution is a continuous complex-linear functional on smooth complex tests with the C∞ topology. Equality is tested on all such functions. A smooth f acts by ∫fφ dm_g, conjugation by ⟨ū,φ⟩=overline(⟨u,φ̄⟩), and X and V act by negative transpose since they preserve m_g. Thus the dual test for k uses e^(+ikθ). When θ′=θ−α(x), the local coefficient becomes e^(ikα(x))a_k. Disintegrate admissible μ over dA_g/A_g, with angular reference dθ/(2π). Write p=∑_{k>0}μ_k for the strictly positive projection of μ−m_g. Then p+conj(p)=μ−1 and F=1+2p. Use p for analytic rigidity and F for the support gap. See paper/sections/02-preliminaries.tex:89–137 and overleaf/sections/02-preliminaries.tex:146–176,210–219.

In the angular setting M is oriented and V generates positive rotation. In analytic charts take covectors in the punctured real cotangent bundle.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-angle](GE-D1-angle.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.Surface.HasMode` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.IsDistribution` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:52` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.WeakFirstIntegral` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.dualMode` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.singularSupport` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:78` at `836d63c`.

```lean consumer-uses
open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open GrassmannianEquidistribution.Surface Bundle
variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ

noncomputable example (u : D) : Prop := (verticalModes g o u).1
noncomputable example (u : D) (k : ℤ) (f : S → ℂ) : ℂ := (verticalModes g o u).2.1 k f
noncomputable example (u : D) (k : ℤ) (f : S → ℂ) (z : S) : ℂ := (verticalModes g o u).2.2.1 k f z
noncomputable example (u : D) (z : S) : Prop := z ∈ (verticalModes g o u).2.2.2
end GrassmannianYangyang
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_a87d63136a35 | scope: statement | verdict: pass | campaign/reviews/fourier-definitions-statement-v1.md
- 2026-12-14 | reviewer: ctx_130eb58ebffe | scope: acceptance | verdict: pass | campaign/reviews/fourier-mode-acceptance-v1.md
