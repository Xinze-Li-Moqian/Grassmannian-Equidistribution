---
id: GE-S2-period
kind: step
status: audited
source: "§2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:245-251"
package: dynamics
statement_inputs: [GE-D2-cover, GE-D1-orbit, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.primePeriodsUpstairs
lean_module: GrassmannianYangyang.Frozen.Paper.PrimePeriodsUpstairs
lean_fingerprint: n1:000000001ab20046
provider_target: GrassmannianYangyang.Provider.primePeriodsUpstairs
provider_module: GrassmannianYangyang.Provider.Paper.PrimePeriodsUpstairs
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-period: Prime periods upstairs

## Statement

A prime T downstairs gives two T-orbits or one 2T-orbit by the action on the two lifts. Every lifted orbit projects and returns conjugate locally to the first or second power.

Every upstairs periodic orbit is of this form and its prime return germ is locally conjugate to the corresponding first or second downstairs return.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-cover](GE-D2-cover.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Fix a smooth metric `g` on a compact Hausdorff smooth manifold `M` with orientation double cover `c := orientationCover g` (`ĝ = c.2.2.1`, unit-sphere covering projection `Π = c.2.2.2.1`, and sphere deck involution `τ = c.2.2.2.2.1`). Because `Π` is a two-sheeted covering intertwining the geodesic flows `φ^{ĝ}_t` and `φ^g_t` and `τ` is a free involution commuting with `φ^{ĝ}_t`, every upstairs periodic trajectory projects to a downstairs periodic trajectory of the same period, minimal periods are `τ`-invariant, each downstairs prime period `T > 0` either fixes both lifts (producing two distinct prime `T`-orbits) or swaps them (producing one prime `2T`-orbit), and every regular downstairs return chart lifts locally to an upstairs return chart with identical `T`-germ and squared `2T`-germ.

### Step 1: Project every upstairs periodic trajectory downstairs
For any `γ : MarkedOrbit ĝ`, there exists `δ : MarkedOrbit g` with `δ.point = Π γ.point` and `δ.period = γ.period`.

Justification: By flow equivariance `Π (φ^{ĝ}_t w) = φ^g_t (Π w)` (`OrientationLift.sphereProjection_flow`), `φ^{ĝ}_{γ.period} γ.point = γ.point` implies `φ^g_{γ.period} (Π γ.point) = Π γ.point`. Together with `γ.period > 0` and nonstationarity of the unit-speed geodesic flow `g.exists_flow_ne`, this yields `δ` (`OrientationLift.projected_trajectory`, `formalization/.../Lemma_2_13/Local.lean:56`).

### Step 2: Show minimal periods upstairs are deck-invariant
For every `w : UnitSphere ĝ`, `(geodesicFlow ĝ).minimalPeriod (τ w) = (geodesicFlow ĝ).minimalPeriod w`.

Justification: Since `τ` commutes with `φ^{ĝ}_t` (`OrientationLift.sphereDeck_flow`) and is involutive (hence injective), `φ^{ĝ}_t (τ w) = τ w ↔ φ^{ĝ}_t w = w`, so the period subgroups of `τ w` and `w` coincide. Antisymmetry on the nonnegative minimal periods then gives equality (`OrientationLift.period_deck`, `formalization/.../Lemma_2_13/Periods.lean:50`).

### Step 3: Establish the prime-period dichotomy (`T` vs `2T`)
For any `w : UnitSphere ĝ` and `T > 0` with `(geodesicFlow g).minimalPeriod (Π w) = T`, either `φ^{ĝ}_T w = w`, `(geodesicFlow ĝ).minimalPeriod w = T`, and `∀ s : ℝ, φ^{ĝ}_s w ≠ τ w`, or else `φ^{ĝ}_T w = τ w`, `φ^{ĝ}_T (τ w) = w`, and `(geodesicFlow ĝ).minimalPeriod w = 2 * T`.

Justification: Since `Π (φ^{ĝ}_T w) = φ^g_T (Π w) = Π w`, the two-sheeted fiber property forces `φ^{ĝ}_T w = w` or `φ^{ĝ}_T w = τ w` (`OrientationLift.period_alternative`), and in either case `φ^{ĝ}_{2T} w = w` (`OrientationLift.double_period`), so `0 < minimalPeriod w` and `T ≤ minimalPeriod w` by Step 1. In the fixed branch `φ^{ĝ}_T w = w`, minimality gives `minimalPeriod w = T`; if `φ^{ĝ}_s w = τ w` for some `s`, projecting yields `φ^g_s (Π w) = Π w`, so `s = n • T` for some `n : ℤ`, forcing `φ^{ĝ}_s w = w = τ w`, contradicting freeness of `τ`. In the exchange branch `φ^{ĝ}_T w = τ w`, deck equivariance and involutivity give `φ^{ĝ}_T (τ w) = w`; freeness gives `T < minimalPeriod w`, and projecting the period difference `minimalPeriod w - T > 0` gives `T ≤ minimalPeriod w - T`, hence `minimalPeriod w = 2 * T` (`OrientationLift.prime_period`, `formalization/.../Lemma_2_13/Periods.lean:83`).

### Step 4: Lift regular transverse return charts and match first and second return germs
For every `p : UnitSphere ĝ`, every regular transverse downstairs chart `d` at `Π p` with `g.ReturnChart T d`, there exists `D` at `p` with `ĝ.ReturnChart T D`, `D.poincare T =ᶠ[𝓝 0] d.poincare T`, and `φ^g_T (Π p) = Π p → D.poincare (2 * T) =ᶠ[𝓝 0] d.poincare T ∘ d.poincare T`.

Justification: Since `Π` is a local homeomorphism (`OrientationLift.local_sphereProjection`) whose base projection is a local diffeomorphism, its ambient tangent map admits a smooth local inverse `Q` near `(Π p).val` (`OrientationLift.ambient_inverse`). Applying `FlowCoordinates.liftReturn` lifts `d` to a regular flow box `D` at `p` satisfying `D.poincare t =ᶠ[𝓝 0] d.poincare t` for every `t : ℝ`. Differentiability of `D.poincare T` at `0` transfers from `hd.2`, and when `φ^g_T (Π p) = Π p`, `d.poincare_add` yields `d.poincare (2 * T) =ᶠ[𝓝 0] d.poincare T ∘ d.poincare T`, hence `D.poincare (2 * T) =ᶠ[𝓝 0] d.poincare T ∘ d.poincare T` (`OrientationLift.lifted_return`, `formalization/.../Lemma_2_13/Returns.lean:35`).

## Lean correspondence

Frozen `GrassmannianYangyang.primePeriodsUpstairs` in `GrassmannianYangyang.Frozen.Paper.PrimePeriodsUpstairs`, proved by provider `GrassmannianYangyang.Provider.primePeriodsUpstairs` in `GrassmannianYangyang.Provider.Paper.PrimePeriodsUpstairs` (`layer: paper`, unconditional). Packages projected periodic trajectories, deck invariance of minimal periods, the prime-period dichotomy (`T` vs `2T`), and lifted regular transverse return germs (matching the first and second iterates).

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.OrientationLift.projected_trajectory` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Local.lean:56` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.period_deck` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean:50` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.prime_period` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean:83` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.lifted_return` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Returns.lean:35` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_417ab2f3ab49 | scope: statement | verdict: pass | campaign/reviews/dynamics-period-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
- 2026-12-13 | reviewer: ctx_b12fab379210 | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v2.md
