---
id: GE-D1-law
kind: definition
status: statement-specified
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:12-23 · paper/sections/01-introduction.tex:17-28"
package: geometry
statement_inputs: [GE-D1-liouville, GE-D1-line, GE-D1-lines]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D1-law: Grassmannian probability

## Statement

Push Liouville probability forward by the tangent-line map. The resulting conditional angle modulo π is dθ/π.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-line](GE-D1-line.md), [GE-D1-lines](GE-D1-lines.md).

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
def grassmannianProbability : ProbabilityMeasure g.Grassmannian := g.liouville.map g.line
```

- Import `GrassmannianEquidistribution.SmoothMetric.grassmannianProbability` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:42` at `836d63c`.

## Open issues



## Review log
