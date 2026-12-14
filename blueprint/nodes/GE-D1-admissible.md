---
id: GE-D1-admissible
kind: definition
status: audited
source: "§1 def:admissible (overleaf/sections/01-introduction.tex:79) · overleaf/sections/01-introduction.tex:79-95 · paper/sections/01-introduction.tex:142-152"
package: geometry
statement_inputs: [GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D1-normal, GE-D1-sphere, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.admissible
lean_module: GrassmannianYangyang.Frozen.Geometry.Admissible
lean_fingerprint: n1:00000000e7affd7a:0000000073c0c23f
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-admissible: Definition 1.1 · Admissible probabilities

## Statement

For a Borel probability μ on the unit bundle require simultaneously μ.map(φₜ)=μ for every real t, μ.map(R)=μ and μ.map(π)=dA_g/A_g. There is no absolute continuity assumption on the conditional probabilities.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse](GE-D1-reverse.md), [GE-D1-base](GE-D1-base.md), [GE-D1-normal](GE-D1-normal.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.admissible` in `GrassmannianYangyang.Frozen.Geometry.Admissible`. Reused by a transparent abbreviation. Flow and reversal invariant probabilities with normalized area marginal.

- Import `GrassmannianEquidistribution.SmoothMetric.admissible` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:44` at `836d63c`.
- Import `GrassmannianEquidistribution.IsAdmissible` from `formalization/GrassmannianEquidistribution/Paper/Admissible.lean:24` at `836d63c`.
- Import `GrassmannianEquidistribution.admissibleProbabilities` from `formalization/GrassmannianEquidistribution/Paper/Admissible.lean:35` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (μ : ProbabilityMeasure (UnitSphere g))
    (hμ : μ ∈ admissible g) (t : ℝ) :
    μ.map (geodesicFlow g t) = μ ∧ μ.map (reversal g) = μ ∧
      μ.map (baseProjection g) = areaProbability g :=
  ⟨hμ.flowInvariant t, hμ.reversalInvariant, hμ.areaProjection⟩
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
