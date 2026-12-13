---
id: GE-D1-admissible
kind: definition
status: statement-specified
source: "§1 def:admissible (overleaf/sections/01-introduction.tex:79) · overleaf/sections/01-introduction.tex:79-95 · paper/sections/01-introduction.tex:142-152"
package: geometry
statement_inputs: [GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D1-normal, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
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

Definition available in the existing library.

Existing definition and its local context, proposed for reuse.

```lean
open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
namespace GrassmannianEquidistribution
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]
namespace SmoothMetric
variable (g : SmoothMetric B M)
def admissible : Set (ProbabilityMeasure g.Sphere) :=
  admissibleProbabilities g.flow g.reverse g.base g.areaProbability
```

- Import `GrassmannianEquidistribution.SmoothMetric.admissible` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:44` at `836d63c`.
- Import `GrassmannianEquidistribution.IsAdmissible` from `formalization/GrassmannianEquidistribution/Paper/Admissible.lean:24` at `836d63c`.
- Import `GrassmannianEquidistribution.admissibleProbabilities` from `formalization/GrassmannianEquidistribution/Paper/Admissible.lean:35` at `836d63c`.

## Open issues



## Review log
