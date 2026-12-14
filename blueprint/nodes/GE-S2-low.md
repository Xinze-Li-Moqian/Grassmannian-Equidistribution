---
id: GE-S2-low
kind: step
status: audited
source: "§2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:178-204 · paper/sections/02-preliminaries.tex:106-123 · paper/sections/01-introduction.tex:114-117"
package: fourier
statement_inputs: [GE-D1-admissible, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville]
proof_inputs: [GE-S2-disint, GE-S2-generator]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.lowModes
lean_module: GrassmannianYangyang.Frozen.Paper.LowModes
provider_target: GrassmannianYangyang.Provider.lowModes
provider_module: GrassmannianYangyang.Provider.Paper.LowModes
layer: paper
lean_fingerprint: n1:00000000d2ef76de
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-low: Low modes of admissible measures

## Statement

Conditional probabilities have zeroth coefficient one, all coefficients bounded by one and all odd ones zero. The associated distribution is real and invariant.

For every μ∈P_g, Xμ=0 distributionally, μ_k=a_k e^{ikθ} with |a_k|≤1 almost everywhere for all k, μ₀=1 and μ_k=0 for odd k.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Use invariance on ambient tests and compute the Fourier pairing by conditional integration (paper/sections/02-preliminaries.tex:106–123 and overleaf/sections/02-preliminaries.tex:178–204). Adapt `SmoothMetric.firstIntegral_admissible`, `SmoothMetric.modeDensity_bound`, `SmoothMetric.zero_admissible` and `SmoothMetric.odd_admissible`.

### Step 1: The measure pairing is a real weak first integral

Justification: The probability integral is complex linear, commutes with conjugation, and is bounded by the uniform norm. In particular it sends test-null sequences to zero. To apply [GE-S2-generator](GE-S2-generator.md) to a smooth bundle test, take its real and imaginary parts. Extend each to the tangent bundle by radial normalization v↦v/‖v‖_g away from zero, multiplying by a smooth cutoff of ‖v‖²_g supported in (1/2,2) and equal to one near 1. Extend by zero near the zero section. These are smooth since the normalization is smooth in angular coordinates away from zero. Along unit trajectories the extensions have exactly the original derivatives. Invariance gives integral zero for each derivative, hence for the complex flow derivative.

### Step 2: The canonical density is bounded everywhere

Justification: Let κₓ be the canonical fibre kernel of μ. It is a Markov kernel at every base point, even where the conditional fibre support statement is only almost everywhere. The character on pairs (w,z) is exp(ikt) when z=Rₜw and zero off common fibres. It is measurable because the turn graph parametrization is a continuous injection from a compact space into a Hausdorff space and has continuous inverse on its closed image. The density bₖ(z)=∫characterₖ(w,z)dκ_{πz}(w) is measurable and bounded in modulus by one for every z. This argument uses no pointwise choice of a disintegration on an exceptional set.

### Step 3: The density represents the distributional mode

Justification: [GE-S2-disint](GE-S2-disint.md) gives the normalized base measure and almost-everywhere support on the corresponding fibre. In an oriented frame bₖ(x,θ)=exp(ikθ)∫exp(−ikφ)dκₓ(φ) there. Integrate bₖf against m_g, interchange the two angular integrals by boundedness, and translate θ to φ+t. The Haar integral in t is the test projection dualMode(k,f) at (x,φ), smooth by [GE-X-blpSmoothProjection](GE-X-blpSmoothProjection.md). Integrating against κₓ and normalized area gives μ(dualMode(k,f)), exactly HasMode with the bilinear pairing. The relative angle expression makes the identity independent of frame.

### Step 4: Read the low modes and all odd modes

Justification: For k=0 the density equals one on almost every fibre. Reversal invariance of the conditional probabilities from [GE-S2-disint](GE-S2-disint.md) makes the kth moment equal to (−1)ᵏ times itself, hence zero for odd k. Taking countable intersections permits all degrees on the same full-measure set. Step 3 gives the zeroth and odd pairing identities. Combine degrees zero and one with Step 1 to obtain Low, retaining the everywhere bound of Step 2.

## Lean correspondence

Unconditional provider `GrassmannianYangyang.Provider.lowModes` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LowModes.lean`, rewriting and adapting the proof directly for `GrassmannianYangyang.lowModes` without importing or wrapping `Paper.Section02.Lemma_2_6.Admissible`, `Paper.Section02.Lemma_2_6.Generator`, or `Paper.Section03.Proposition_3_4.ModePairing`, and without invoking `GE-X-blpSmoothProjection` (depends only on `[propext, Classical.choice, Quot.sound]`).

- Step 1 (`IsDistribution`, `IsRealDistribution`, `WeakFirstIntegral`): `pairing_isDistribution`, `pairing_isReal`, `orbit_hasDerivAt_in_chart`, `flowDerivative_eq_in_chart`, `smoothAtDirection_orbit_hasDerivAt`, `continuous_flowDerivative_of_smooth`, and `weakFirstIntegral_of_admissible` (differentiating smooth angular-frame tests directly along unit geodesic orbits on `UnitSphere g` and applying `GrassmannianEquidistribution.integral_generator_eq_zero`).
- Step 2 (canonical density bound & measurability): `modeDensity_norm_le_one`, `measurable_modeDensity_aux`, and `modeDensity_turn_aux`.
- Step 3 (mode pairing): `integrable_dualMode` (proving integrability of `dualMode o k f` directly from joint continuity on compact `UnitSphere g × AddCircle (2 * π)`, without needing smoothness from `GE-X-blpSmoothProjection`) and `hasMode_modeDensity_of_admissible` (using the canonical fibre kernel disintegration `g.integral_disintegrate_admissible` and `g.conditional_admissible`).
- Step 4 (zeroth and odd modes): `hasMode_zero_of_admissible` (via area-projection marginal and `Measure.integral_bind`), `hasMode_odd_of_admissible` (via reversal invariance, `integrable_dualMode`, and `dualMode_turn_pi`, unconditionally without `GE-X-blpSmoothProjection`), assembled with `odd_one` in `GrassmannianYangyang.Provider.lowModes`.

Original reference declarations adapted/rewritten (not wrapped):
- `GrassmannianEquidistribution.SmoothMetric.zero_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:67` at `836d63c`.
- `GrassmannianEquidistribution.SmoothMetric.odd_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:75` at `836d63c`.
- `GrassmannianEquidistribution.SmoothMetric.firstIntegral_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:94` at `836d63c`.
- `GrassmannianEquidistribution.SmoothMetric.modeDensity_bound` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/ModeDensity.lean:39` at `836d63c`.
- `GrassmannianEquidistribution.SmoothMetric.pairing_modeDensity` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/ModePairing.lean:32` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_5dd555bf6c72 | scope: statement | verdict: pass | campaign/reviews/fourier-positive-statement-v1.md
- 2026-12-14 | reviewer: ctx_5e12bd5a359d | scope: acceptance | verdict: pass | campaign/reviews/fourier-low-acceptance-v1.md
