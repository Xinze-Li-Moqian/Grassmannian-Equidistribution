---
id: GE-S4-sine
kind: step
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:342-346"
package: angular
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.sineSeries
lean_module: GrassmannianYangyang.Frozen.Paper.SineSeries
lean_fingerprint: n1:000000009ab4d5de
provider_target: GrassmannianYangyang.Provider.sineSeries
provider_module: GrassmannianYangyang.Provider.Paper.SineSeries
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-sine: Absolutely summable sine series

## Statement

For every real t, abs(sin t)=2/π−(4/π)Σ_{n≥1}cos(2nt)/(4n²−1), with absolute summability uniform in t.

The series converges absolutely and uniformly on ℝ.

## Conventions

For the normalized angular Haar measure the coefficients at ±2n, n≥1, are each −2/(π(4n²−1)). Pair them by absolute convergence to obtain the cosine coefficient −4/(π(4n²−1)) (paper/sections/04-currents.tex:342–346).

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

Use real angles in radians and ordinary real absolute value.

## Proof

Outline. Lift `t ↦ |sin t|` to a continuous `ℂ`-valued function on `AddCircle π`, compute its two-sided complex Fourier coefficients explicitly by the fundamental theorem of calculus on `[0, π]`, verify summability by comparison with `1/n²`, apply pointwise Fourier inversion on `AddCircle π`, take real parts, and pair opposite nonzero frequencies `±(n+1)` to obtain the cosine series with uniform summable majorant `(4/π)/(4(n+1)² - 1)`.

### Step 1: Lift `|sin t|` to `AddCircle π` and compute its Fourier coefficients

Justification: Since `sin (t + π) = -sin t`, the function `t ↦ ((|sin t| : ℝ) : ℂ)` is `π`-periodic and continuous, hence descends to `absSinCircle : C(AddCircle π, ℂ)`. For each `n : ℤ`, set `c = -2 n i` and `absSinCoeff n = (2 / π) / (1 - 4 n²)`. Using `AddCircle.fourierCoeff_eq_intervalIntegral` on `[0, π]` where `sin x ≥ 0` so `|sin x| = sin x`, the antiderivative `t ↦ (c sin t - cos t) exp(c t)` has derivative `(1 + c²) exp(c t) sin t = (1 - 4 n²) exp(c t) sin t`. Since `exp(c π) = 1` and `1 - 4 n² ≠ 0` for all `n : ℤ`, evaluating at `0` and `π` yields `(1 - 4 n²) ∫_0^π exp(c x) sin x dx = 2`, hence `AddCircle.fourierCoeff absSinCircle n = absSinCoeff n`.

### Step 2: Summability of the two-sided Fourier coefficients and pointwise inversion

Justification: For `n ≠ 0`, `n² ≥ 1` gives `4 n² - 1 ≥ n² > 0`, so `|absSinCoeff n| = (2 / π) / (4 n² - 1) ≤ (2 / π) / n²`. By `Real.summable_one_div_int_pow` with exponent `2 > 1`, `absSinCoeff` is summable on `ℤ`, so `AddCircle.fourierCoeff absSinCircle` is summable. By `AddCircle.hasSum_fourier_series_apply_of_summable`, for every `t : ℝ`, `HasSum (fun n : ℤ ↦ (absSinCoeff n : ℂ) * AddCircle.fourier n (t : AddCircle π)) ((|sin t| : ℝ) : ℂ)`.

### Step 3: Take real parts and pair opposite nonzero modes

Justification: Since `AddCircle.fourier n (t : AddCircle π) = exp(2 n t i)` has real part `cos(2 n t)`, applying `Complex.reCLM.hasSum` gives `HasSum (fun n : ℤ ↦ absSinCoeff n * cos(2 n t)) |sin t|`. Splitting `ℤ` into `{0}`, `{n + 1 | n : ℕ}`, and `{-(n + 1) | n : ℕ}` via indicator decomposition and `Function.Injective.hasSum_iff`, and noting `absSinCoeff 0 * cos 0 = 2 / π`, `absSinCoeff (-(n+1)) = absSinCoeff (n+1) = -(2/π)/(4(n+1)² - 1)`, and `cos(-2(n+1)t) = cos(2(n+1)t)`, yields `HasSum (fun n : ℕ ↦ -((4/π) cos(2(n+1)t) / (4(n+1)² - 1))) (|sin t| - 2/π)`. Negating gives `HasSum (fun n : ℕ ↦ a n t) (2/π - |sin t|)`.

### Step 4: Uniform summable majorant

Justification: Define `b n = (4 / π) / (4 (n + 1)² - 1)`. For every `n : ℕ`, `(n + 1)² ≥ 1` implies `0 < (n + 1)² ≤ 4 (n + 1)² - 1`, so `0 ≤ b n ≤ (4 / π) / (n + 1)²`, which is summable by `Real.summable_nat_pow_inv`. For every `n : ℕ` and `t : ℝ`, `|cos(2(n+1)t)| ≤ 1` gives `|a n t| ≤ b n`.

## Lean correspondence

Standalone rewritten provider `GrassmannianYangyang.Provider.sineSeries` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SineSeries.lean`, proving the frozen statement `GrassmannianYangyang.sineSeries` (`GrassmannianYangyang.Frozen.Paper.SineSeries`, fingerprint `n1:000000009ab4d5de`) directly from Mathlib without importing any `GrassmannianEquidistribution` module.

Adapted from the Fourier-series route of `GrassmannianEquidistribution.hasSum_absoluteSine` (`formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/AbsoluteSine.lean:111`, read-only source reference at `836d63c`), rewritten directly to the frozen cosine-series and uniform-majorant statement.

## Open issues

- [note] Rewritten standalone in `GrassmannianYangyang.Provider.Paper.SineSeries` using Mathlib only (no imports from `formalization/`), per owner rule `msg_54c1f3f45341` and `msg_79fae0527d77`.



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v1.md
- 2026-12-13 | reviewer: ctx_7328e0897388 | scope: acceptance | verdict: pass | campaign/reviews/angular-acceptance-v1.md
