---
id: GE-D1-orbitLaw
kind: definition
status: audited
source: "§1 eq:orbital (overleaf/sections/01-introduction.tex:106) · overleaf/sections/01-introduction.tex:104-111 · paper/sections/01-introduction.tex:154-161"
package: geometry
statement_inputs: [GE-D1-orbit, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: false
lean_target: GrassmannianYangyang.orbitProbability
lean_module: GrassmannianYangyang.Frozen.Geometry.OrbitProbability
lean_fingerprint: n1:0000000085784cdb:0000000061f9a6f3
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-orbitLaw: Oriented orbital probability

## Statement

Push Haar probability on the real parameter circle of length ℓ forward under the periodic trajectory. Each traversal is included.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

The marked-orbit argument fixes the tangent flow and the full marked period. The existing `orbitProbability` pushes normalized Haar probability through `Flow.PeriodicTrajectory.circleMap`. The interval-integral identity below evaluates the full period on this oriented trajectory.

Existing definition and its local context, proposed for reuse.

```lean
open MeasureTheory Set
namespace GrassmannianEquidistribution
variable {Y Z : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  [TopologicalSpace Z] [MeasurableSpace Z] [BorelSpace Z]
  {φ : Flow ℝ Y} (R : C(Y, Y)) (γ : φ.PeriodicTrajectory)
def orbitProbability : ProbabilityMeasure Y :=
  (@AddCircle.haarAddCircle γ.period _).toProbabilityMeasure.map γ.circleMap
```

- Import `GrassmannianEquidistribution.orbitProbability` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:26` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    {g : SmoothMetric B M} (γ : MarkedOrbit g) (F : C(UnitSphere g, ℝ))
example : (∫ z, F z ∂(orbitProbability γ : Measure (UnitSphere g))) =
    (∫ t in (0 : ℝ)..γ.period, F (geodesicFlow g t γ.point)) / γ.period :=
  GrassmannianEquidistribution.integral_orbitProbability γ F
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_a7ed88c6ef20 | scope: statement | verdict: pass | campaign/reviews/geometry-statement-v1-batch1.md
