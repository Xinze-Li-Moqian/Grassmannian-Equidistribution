---
id: GE-D1-orbit
kind: definition
status: statement-specified
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:25-43 · overleaf/sections/02-preliminaries.tex:64-69 · paper/sections/01-introduction.tex:47-49"
package: geometry
statement_inputs: [GE-D1-flow, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D1-orbit: Marked periodic trajectory

## Statement

A nonstationary initial unit vector with positive real return time, counting all traversals and allowing repeats and self-intersections. The base curve is parametrized by arclength.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Upstream trajectory type specialized to the metric flow.

Import Flow.PeriodicTrajectory from TauCeti/Dynamics/Flow/ClosedOrbit.lean:320–327 at c7c4564a2d2b. Its fields are point, period, positivity, return and nonstationarity.

Proposed interface with the common surface context in [the packet](../DRAFT.md).

```lean
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
abbrev MarkedOrbit (g : SmoothMetric B M) : Type (max u v) :=
  g.flow.PeriodicTrajectory
```

- Import `GrassmannianEquidistribution.SmoothMetric.trajectory_isClosedGeodesic` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:38` at `836d63c`.

## Open issues

- [note] Tau Ceti supplies the general trajectory structure. Its concrete unit-flow specialization retains the positive marked period and excludes stationary points.

## Review log
