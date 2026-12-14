---
id: GE-D1-orbit
kind: definition
status: audited
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:25-43 · overleaf/sections/02-preliminaries.tex:64-69 · paper/sections/01-introduction.tex:47-49"
package: geometry
statement_inputs: [GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.MarkedOrbit
lean_module: GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
lean_fingerprint: n1:00000000e12297ac:000000008f2acb68
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D1-orbit: Marked periodic trajectory

## Statement

A nonstationary initial unit vector with positive real return time, counting all traversals and allowing repeats and self-intersections. The base curve is parametrized by arclength.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.MarkedOrbit` in `GrassmannianYangyang.Frozen.Geometry.MarkedOrbit`. Reused by a transparent abbreviation. A nonstationary return with its entire positive period.

Import Flow.PeriodicTrajectory from TauCeti/Dynamics/Flow/ClosedOrbit.lean:320–327 at c7c4564a2d2b. Its fields are point, period, positivity, return and nonstationarity.
- Import `GrassmannianEquidistribution.SmoothMetric.trajectory_isClosedGeodesic` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:38` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (a : MarkedOrbit g) :
    0 < a.period ∧ geodesicFlow g a.period a.point = a.point :=
  ⟨a.period_pos, a.apply_period⟩
end
```

## Open issues

- [note] Tau Ceti supplies the general trajectory structure. Its concrete unit-flow specialization retains the positive marked period and excludes stationary points.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
