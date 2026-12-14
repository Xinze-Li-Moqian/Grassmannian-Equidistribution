---
id: GE-D5-class
kind: definition
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:3-4 · paper/sections/04-currents.tex:24-26 · paper/sections/05-selection.tex:3-7"
package: geodesics
statement_inputs: [GE-D1-orbit, GE-D1-base, GE-D1-metric, GE-D1-sphere, GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.Represents
lean_module: GrassmannianYangyang.Frozen.Paper.Represents
lean_fingerprint: n1:00000000c0bb04ef:00000000d4063490
---

# GE-D5-class: Free classes and multiplicities

## Statement

Represent a class by monodromy δ with arbitrary initial lift. Allow δ or its inverse when comparing. Parametrize one entire marked period over [0,1] without division by its multiplicity.

For a loop c choose a lift c̃ and let c̃(1)=δc̃(0). Its unoriented free class is the conjugacy class of δ modulo inversion. Nontrivial means δ≠1.

## Conventions

Use a fixed universal covering and its deck action. For a mark (z,T) take c(s)=πφ_{sT}(z) on [0,1]. Changing the initial lift by a replaces δ by aδa⁻¹. Reversing gives δ⁻¹. Hence for two representatives in the same unoriented class first reverse one if necessary and then translate its lift so both have the identical monodromy. Repeating n times gives δⁿ and multiplies length by n (paper/sections/05-selection.tex:9–26,97–104).

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.represents` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.traversal` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.loopLength` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:47` at `836d63c`.

```lean consumer-uses
open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
example {o : M} (δ : FundamentalGroup M o) (γ : MarkedOrbit g) :
    Represents g δ γ ↔ g.represents δ γ ∨ g.represents δ⁻¹ γ := Iff.rfl
end GrassmannianYangyang
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_5a844ccc4a16 | scope: statement | verdict: pass | campaign/reviews/geodesics-tracking-statement-v1.md
