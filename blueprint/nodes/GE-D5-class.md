---
id: GE-D5-class
kind: definition
status: audited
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
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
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

`GrassmannianYangyang.Represents` adapts the oriented predicate in `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:33–44`. For either deck representative, a witness is a continuous lift of the projected flow at time `s * γ.period`, with endpoint equal to that deck representative acting on the initial point. Translating a lift by `a` sends the initial point `x` to `a • x` and the endpoint `δ • x` to `(a * δ * a⁻¹) • (a • x)`. Conversely, two initial points above the same basepoint differ by a deck transformation; uniqueness of the lift with prescribed initial point and freeness of the deck action give precisely that conjugation. Reversing the parameter swaps the endpoint and initial point, so the deck representative is inverted. These operations give the convention of `paper/sections/05-selection.tex:14–24`.

`GrassmannianEquidistribution.SmoothMetric.traversal` uses the full marked period. Concatenating `n` translates of a lifted traversal gives endpoint `δⁿ • x`, as required by the multiplicity convention in `paper/sections/04-currents.tex:24–26`. The separately imported `GrassmannianEquidistribution.SmoothMetric.loopLength` measures the competitor on `[0,1]`, the parameter interval used in `GE-L5.1`.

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

example {o : M} (δ : FundamentalGroup M o) (γ : MarkedOrbit g) :
    Represents g δ γ ↔ Represents g δ⁻¹ γ := by
  change (g.represents δ γ ∨ g.represents δ⁻¹ γ) ↔
    (g.represents δ⁻¹ γ ∨ g.represents (δ⁻¹)⁻¹ γ)
  rw [inv_inv, or_comm]
end GrassmannianYangyang
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_5a844ccc4a16 | scope: statement | verdict: pass | campaign/reviews/geodesics-tracking-statement-v1.md
