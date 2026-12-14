---
id: GE-D2-jet
kind: definition
status: audited
source: "§2 thm:generic-dynamics (overleaf/sections/02-preliminaries.tex:318) · overleaf/sections/02-preliminaries.tex:318-329 · paper/sections/02-preliminaries.tex:148-159 · paper/sections/02-preliminaries.tex:183-188"
package: dynamics
statement_inputs: [GE-D2-return, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.GenericJets
lean_module: GrassmannianYangyang.Frozen.Paper.GenericJets
lean_fingerprint: n1:0000000046e56692:00000000e7438777
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D2-jet: Elliptic twist and simple spectra

## Statement

Require simple spectra for all iterates, and in the elliptic case a nonzero cubic Birkhoff twist coefficient in a symplectic disk chart with the order-four nonresonance.

For each elliptic germ the normal form is Φ(z)=exp(i(α+b|z|²/2))z+E(z), b real nonzero, E=O(|z|⁴), DE=O(|z|³), exp(ikα)≠1 for 1≤k≤4.

## Conventions

For each elliptic marked return choose one smooth disk and its actual time germ as in GE-D2-return. Require preservation of the disk area form on a neighborhood, beyond the determinant at the origin. In a symplectic complex coordinate the remainder has zero real 3-jet. Contreras (3)–(4), p. 768, uses turns a+β|z|². Set α=2πa, b=4πβ in radians, consistently with paper/sections/02-preliminaries.tex:148–159,183–197. Changing the overall sign of the area form leaves preservation unchanged. Keep the signed b in the cycle argument. The cubic condition alone is on the jet. Smoothness supplies the displayed Taylor rates.

All return conditions refer to the prime orbit and every positive iterate. Use local symplectic coordinates on a transverse disk.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen statement candidate `GrassmannianYangyang.GenericJets` in `GrassmannianYangyang.Frozen.Paper.GenericJets` (revision 2, resolving Codex statement review `ctx_fcb2a0432fd8`). Refines `GrassmannianEquidistribution.SmoothMetric.GenericJets` by explicitly requiring on the elliptic disk witness: (1) `C^∞` smoothness of `e.slice` on a neighborhood of `0`, and (2) exact symplectic pullback of the canonical contact area form `dλ` (`|∂_x sB - ∂_y sA| = 1`, invariant under overall sign flip), while preserving direct extraction of `g.SimpleReturns`, `g.SymplecticDiskReturn`, and `g.TwistJet`.

Definition available in the existing library (strengthened in `GrassmannianYangyang.GenericJets` to require smooth slice and contact-area pullback).

- Import `GrassmannianEquidistribution.SmoothMetric.GenericJets` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:55` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.TwistJet` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:37` at `836d63c`.

```lean consumer-uses
noncomputable section
open GrassmannianYangyang
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (h : GenericJets g) (γ : g.flow.PeriodicTrajectory) :
    ∃ a b : ℂ, HasMultiplier g γ.point γ.period a ∧
      HasMultiplier g γ.point γ.period b ∧ a ≠ b :=
  h.1 γ

example (g : SmoothMetric B M) (h : GenericJets g) : g.GenericJets :=
  ⟨h.1, fun γ he ↦
    let ⟨h4, e, F, δ, a, β, hsymp, _, _, hβ, hflat⟩ := h.2 γ he
    ⟨h4, e, F, δ, a, β, hsymp, hβ, hflat⟩⟩

example (g : SmoothMetric B M) (h : GenericJets g) (γ : g.flow.PeriodicTrajectory)
    (he : ∀ z : ℂ, HasMultiplier g γ.point γ.period z → z.im ≠ 0 ∧ ‖z‖ = 1) :
    (∀ z : ℂ, HasMultiplier g γ.point γ.period z →
      ∀ k : ℕ, 1 ≤ k → k ≤ 4 → z ^ k ≠ 1) ∧
    g.TwistJet γ :=
  let ⟨h4, e, F, δ, a, β, hsymp, _, _, hβ, hflat⟩ := h.2 γ he
  ⟨h4, e, F, δ, a, β, hsymp, hβ, hflat⟩
end
```

## Open issues

- [note] Carries GE-D2-return advisories A1/A2: quantifies over genuine `MarkedOrbit g` periods (A2), and `SimpleReturns` supplies explicit distinct `HasMultiplier` witnesses (excluding vacuity, A1). Contreras p. 768 normalization (`α = 2πa`, `b = 4πβ`, turns vs radians) to be checked by the independent statement reviewer.



## Review log
- 2026-12-13 | reviewer: ctx_fcb2a0432fd8 | scope: statement | verdict: fail | campaign/reviews/dynamics-ks-jet-statement-v1.md
- 2026-12-13 | reviewer: ctx_07e88afaa711 | scope: statement | verdict: pass | campaign/reviews/dynamics-wave3-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
