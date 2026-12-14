---
id: GE-D2-KS
kind: definition
status: audited
source: "§2 sec:dynamics (overleaf/sections/02-preliminaries.tex:297) · overleaf/sections/02-preliminaries.tex:307-316 · paper/sections/02-preliminaries.tex:140-166"
package: dynamics
statement_inputs: [GE-D2-return, GE-D1-flow, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.KupkaSmale
lean_module: GrassmannianYangyang.Frozen.Paper.KupkaSmale
lean_fingerprint: n1:0000000046e56692:00000000a525503e
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D2-KS: Weak branches and Kupka–Smale condition

## Statement

Require nonresonance at every period and transverse intersection of all weak stable and unstable immersed branches for hyperbolic orbits, including the same orbit. Homoclinic points lie off the orbit.

Explicitly no transverse multiplier is a root of unity. At each meeting the two weak tangent planes together span the tangent space to the unit bundle.

## Conventions

Use approach to the orbit as a set. For a periodic Γ, q∈Wˢ(Γ) means that φₜq is eventually in every neighborhood of Γ as t→+∞. Use −∞ for Wᵘ. Asymptotic phases in GE-X-contrerasOliveira imply this condition separately at each end. No common phase is required. For every ordered pair Γ,Δ of hyperbolic periodic orbits, allow Γ=Δ in the transversality clause. Only a homoclinic witness must be outside Γ. See overleaf/sections/02-preliminaries.tex:307–316 and paper/sections/03-conjugate-points.tex:245–265.

All return conditions refer to the prime orbit and every positive iterate. Use local symplectic coordinates on a transverse disk.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-return](GE-D2-return.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Compute tangents using local stable and unstable branches transported a finite time to the meeting, without treating the global immersed image as embedded. A differentiable scalar probe annihilating the stable plane and nonzero on some unstable velocity detects distinct planes. Since both contain X, this is equivalent to independent branch tangents on a transverse disk.

Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen statement candidate `GrassmannianYangyang.KupkaSmale` in `GrassmannianYangyang.Frozen.Paper.KupkaSmale`. Transparent `abbrev` reusing `GrassmannianEquidistribution.SmoothMetric.KupkaSmale` and publicly re-exporting `SimpleReturns`, `Nonresonant`, `TransverseIntersections`, `transverse`, and `HasTransverseHomoclinic`.

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.KupkaSmale` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:48` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.TransverseIntersections` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.HasTransverseHomoclinic` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:33` at `836d63c`.

```lean consumer-uses
noncomputable section
open GrassmannianYangyang
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (h : KupkaSmale g) (γ : MarkedOrbit g) (z : ℂ)
    (hz : HasMultiplier g γ.point γ.period z) (n : ℕ) (hn : 0 < n) : z ^ n ≠ 1 :=
  h.1 γ z hz n hn

example (g : SmoothMetric B M) (h : KupkaSmale g) : g.TransverseIntersections :=
  h.2

example (g : SmoothMetric B M) (h : KupkaSmale g) (γ : MarkedOrbit g)
    (hh : g.HyperbolicReturn γ.point γ.period) (q : UnitSphere g)
    (hs : GrassmannianEquidistribution.Approaches (geodesicFlow g) γ.point q Filter.atTop)
    (hu : GrassmannianEquidistribution.Approaches (geodesicFlow g) γ.point q Filter.atBot) :
    g.transverse γ.point γ.point q :=
  h.2 γ γ hh hh q hs hu

example (g : SmoothMetric B M) (p : UnitSphere g) : Prop :=
  g.HasTransverseHomoclinic p
end
```

## Open issues

- [note] Carries GE-D2-return advisories A1/A2: all orbit clauses quantify over genuine `MarkedOrbit g` periods (A2); consumers concluding non-vacuity on surfaces carry `[Fact (Module.finrank ℝ B = 2)]` and `External.SymplecticReturn` (A1).



## Review log
- 2026-12-13 | reviewer: ctx_fcb2a0432fd8 | scope: statement | verdict: pass | campaign/reviews/dynamics-ks-jet-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
