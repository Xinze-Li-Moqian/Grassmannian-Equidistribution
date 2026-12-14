---
id: GE-D1-projected
kind: definition
status: audited
source: "§1 eq:grassmannian (overleaf/sections/01-introduction.tex:33) · overleaf/sections/01-introduction.tex:28-43 · overleaf/sections/01-introduction.tex:61-64 · paper/sections/01-introduction.tex:30-45 · paper/sections/01-introduction.tex:55-59"
package: geometry
statement_inputs: [GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.ProjectedEquidistributed
lean_module: GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
lean_fingerprint: n1:00000000237a9a16:00000000b7126051
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-projected: Cumulative projected equidistribution

## Statement

For a real flow φ, sequence γ of periodic trajectories, continuous projection q and Borel probability m, require for every continuous real H that the sum of integrals of H(q(φₜ(γⱼ.point))) from 0 to the marked period, divided by the sum of the same periods, tends to ∫H dm. Both sums use j=0,…,n. Specialize q to the footpoint or line map and m to normalized area or the line law.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.ProjectedEquidistributed` in `GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed`. Reused by a transparent abbreviation. Cumulative projected integrals divided by the sum of all marked periods.

- Import `GrassmannianEquidistribution.ProjectedEquidistributed` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Projected.lean:23` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology BigOperators
open GrassmannianYangyang
universe u v
example {Y : Type u} {Z : Type v} [TopologicalSpace Y] [TopologicalSpace Z]
    [MeasurableSpace Z] [BorelSpace Z] {φ : Flow ℝ Y} (γ : ℕ → φ.PeriodicTrajectory)
    (q : C(Y, Z)) (target : ProbabilityMeasure Z) (h : ProjectedEquidistributed γ q target)
    (H : C(Z, ℝ)) : Tendsto (fun n ↦
      (∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(γ j).period, H (q (φ t (γ j).point))) /
        (∑ j ∈ Finset.range (n + 1), (γ j).period)) atTop
      (𝓝 (∫ z, H z ∂(target : Measure Z))) :=
  h H
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
