---
id: GE-D1-normal
kind: definition
status: statement-specified
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:17-23 · paper/sections/01-introduction.tex:21-27"
package: geometry
statement_inputs: [GE-D1-area]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D1-normal: Normalized area

## Statement

Divide dA_g by its finite strictly positive mass A_g.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

Existing definition and its local context, proposed for reuse.

```lean
open MeasureTheory TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty
namespace GrassmannianEquidistribution
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
local notation "I" => 𝓘(ℝ, B)
namespace SmoothMetric
variable (g : SmoothMetric B M)
variable [FiniteDimensional ℝ B]
variable [CompactSpace M]
variable [MeasurableSpace M] [BorelSpace M]
variable [Nonempty M]
def areaProbability : ProbabilityMeasure M := g.area.normalize
```

- Import `GrassmannianEquidistribution.SmoothMetric.areaProbability` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:86` at `836d63c`.

## Open issues



## Review log
