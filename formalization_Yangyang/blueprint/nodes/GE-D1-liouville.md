---
id: GE-D1-liouville
kind: definition
status: statement-specified
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:9-23 · paper/sections/01-introduction.tex:15-28"
package: geometry
statement_inputs: [GE-D1-angle, GE-D1-normal, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D1-liouville: Liouville probability

## Statement

Take the mixture of the uniform conditional direction over normalized area. In local frames the density is dA_g/A_g times dθ/(2π).

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-angle](GE-D1-angle.md), [GE-D1-normal](GE-D1-normal.md), [GE-D1-sphere](GE-D1-sphere.md).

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
def liouville : ProbabilityMeasure g.Sphere := mixture g.areaProbability g.angular
```

- Import `GrassmannianEquidistribution.SmoothMetric.liouville` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40` at `836d63c`.
- Import `GrassmannianEquidistribution.mixture` from `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Mixture.lean:30` at `836d63c`.

## Open issues



## Review log
