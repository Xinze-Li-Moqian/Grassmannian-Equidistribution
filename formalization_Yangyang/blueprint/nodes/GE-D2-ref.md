---
id: GE-D2-ref
kind: definition
status: statement-specified
source: "§2 sec:measures (overleaf/sections/02-preliminaries.tex:3) · overleaf/sections/02-preliminaries.tex:18-21 · overleaf/sections/05-selection.tex:21-28 · paper/sections/05-selection.tex:118-125"
package: geometry
statement_inputs: [GE-D2-radial, GE-D1-sym, GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D2-ref: Orbital law on a fixed unit bundle

## Statement

For each reference r, send the symmetrized law of a g-trajectory to the r-unit bundle by g.radial r. Both sides of any varying-metric limit use this same r.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-radial](GE-D2-radial.md), [GE-D1-sym](GE-D1-sym.md), [GE-D1-orbit](GE-D1-orbit.md).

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
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
namespace SmoothMetric
def referenceOrbit (r g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) :
    ProbabilityMeasure r.Sphere :=
  (symmetrizedOrbit g.reverse γ).map (g.radial r)
```

- Import `GrassmannianEquidistribution.SmoothMetric.referenceOrbit` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/ReferenceOrbit.lean:24` at `836d63c`.

## Open issues



## Review log
