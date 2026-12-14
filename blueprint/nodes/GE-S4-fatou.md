---
id: GE-S4-fatou
kind: step
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:316-323"
package: angular
statement_inputs: [GE-D1-flow, GE-D4-push, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-reverse, GE-D1-region, GE-D4-chi]
proof_inputs: [GE-S4-jac]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.crossingFatou
lean_module: GrassmannianYangyang.Frozen.Paper.CrossingFatou
lean_fingerprint: n1:0000000045db94d3
provider_target: GrassmannianYangyang.Provider.crossingFatou
provider_module: GrassmannianYangyang.Provider.Paper.CrossingFatou
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-fatou: Fatou and independent time shifts

## Statement

Apply Fatou to the crossing indicator and invariance to both time variables. Bound P_s by s² times the lower limit of the spatial kernel integral against ν⊗ν.

Thus P_s≤s² liminf_{ε↓0}∬ K_ε(x,y)|sin∠(v,P_{y→x}w)|dν(x,v)dν(y,w), where P_s is the ordered crossing mass.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-flow](GE-D1-flow.md), [GE-D4-push](GE-D4-push.md).

## Proof

Outline. Work in `ℝ≥0∞` throughout, matching `GE-S4-jac` (`GrassmannianYangyang.crossingJacobian`). (1) Show that `{q : S × S | (hits s q.1 q.2).Nonempty}` is open (hence Borel measurable) and that `(a, b, z, w) ↦ ENNReal.ofReal (kernel T ε (Φ a z) (Φ b w))` is jointly Borel measurable. (2) Choose a sequence `ε_n ↓ 0` realizing `liminf G (𝓝[>] 0)` for the integrated kernel functional `G ε`, and apply `GE-S4-jac` pointwise together with Fatou's lemma (`MeasureTheory.lintegral_liminf_le`) against `ν.toMeasure.prod ν.toMeasure`. (3) For each fixed `ε > 0`, apply Tonelli's theorem (`lintegral_prod`, `lintegral_lintegral_swap`) and independent flow invariance `hi a`, `hi b` (`lintegral_map`) to factor out `volume (Ioo 0 s) * volume (Ioo 0 s) = ENNReal.ofReal (s ^ 2)`. (4) Identify the `ℝ≥0∞` double integral with `ENNReal.ofReal` of the Bochner double integral (`ofReal_integral_eq_lintegral_ofReal`) and pull the positive finite constant `ENNReal.ofReal (s ^ 2)` outside `liminf`.

### Step 1: Openness of the interior transverse crossing set and joint measurability of `kernel`

Justification: Install `RiemannianBundle` from `g.toRiemannianMetric` and `MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M`.
- **Openness of `H := {q : S × S | (hits s q.1 q.2).Nonempty}`**: Take any `(z₀, w₀) ∈ H` with interior transverse crossing `(a₀, b₀) ∈ hits s z₀ w₀` (`a₀, b₀ ∈ Ioo 0 s`, `x₀ := p (Φ a₀ z₀) = p (Φ b₀ w₀)`, `0 < sine (Φ a₀ z₀) (Φ b₀ w₀)`). By `TauCeti.Manifold.isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection x₀`, the local inverse `L` of `(proj, riemannianExp)` around `(x₀, x₀)` is smooth, and reading its vertical component in a trivialization at `x₀` gives a smooth map `D(z, w, t₁, t₂) : S × S × ℝ × ℝ → B` defined near `(z₀, w₀, a₀, b₀)` such that `D(z, w, t₁, t₂) = 0 ↔ p (Φ t₁ z) = p (Φ t₂ w)`. As in `GE-S4-jac` Step 3, `∂_{(t₁, t₂)} D(z₀, w₀, a₀, b₀)` has columns `-Φ a₀ z₀` and `Φ b₀ w₀`, which are linearly independent because `0 < sine (Φ a₀ z₀) (Φ b₀ w₀)` (determinant `±sine ≠ 0`). By the Implicit Function Theorem (or applying `HasStrictFDerivAt.toOpenPartialHomeomorph` to the smooth map `(z, w, t₁, t₂) ↦ (z, w, D(z, w, t₁, t₂))` in local bundle charts at `(z₀, w₀, a₀, b₀)`), there exist continuous `(t₁(z, w), t₂(z, w))` near `(z₀, w₀)` with `(t₁(z₀, w₀), t₂(z₀, w₀)) = (a₀, b₀)` and `D(z, w, t₁(z, w), t₂(z, w)) = 0`. By continuity of `t₁, t₂, Φ`, and same-base continuity of `g.inner` (`ContinuousAt.inner_bundle`), for `(z, w)` in a sufficiently small open neighborhood of `(z₀, w₀)` we have `(t₁(z, w), t₂(z, w)) ∈ Ioo 0 s ×ˢ Ioo 0 s`, `p (Φ t₁ z) = p (Φ t₂ w)`, and `0 < sine (Φ t₁ z) (Φ t₂ w)`. Thus `H` is open in `S × S`, hence `MeasurableSet H` (`IsOpen.measurableSet`).
- **Joint Borel measurability of `kernel T ε`**: As in `GE-S4-frame` Step 1, `d x y = dist x y` is continuous on `M × M`, so `(z, w) ↦ ball ε (p z) (p w)` is jointly Borel measurable. Since `Transport T` gives `Measurable (Function.uncurry T)` and `(u, v) ↦ sine u v` is jointly Borel measurable (`UnitTangent.measurable_absoluteSine`), `(z, w) ↦ kernel T ε z w` is jointly Borel measurable on `S × S`. Because `Φ` is jointly continuous (`Flow.continuous`), `(a, b, z, w) ↦ ENNReal.ofReal (kernel T ε (Φ a z) (Φ b w))` is jointly measurable, and by `Measurable.lintegral_prod_right'`, `q ↦ F ε q.1 q.2 := ∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s, ENNReal.ofReal (kernel T ε (Φ a q.1) (Φ b q.2))` is measurable on `S × S` for every `ε > 0`.

### Step 2: Sequence extraction for `liminf` and Fatou's lemma from `GE-S4-jac`

Justification: Set `G (ε : ℝ) : ℝ≥0∞ := ∫⁻ q, F ε q.1 q.2 ∂(ν.toMeasure.prod ν.toMeasure)` and `L := liminf G (𝓝[>] 0)`. Since `𝓝[>] (0 : ℝ)` has countable neighborhood basis `{Ioo 0 (1 / (n + 1 : ℝ)) | n : ℕ}`, choose a sequence `ε : ℕ → ℝ` with `ε n ∈ Ioo 0 (1 / (n + 1 : ℝ))` (hence `Tendsto ε atTop (𝓝[>] 0)`) such that `liminf (fun n ↦ G (ε n)) atTop = L`: if `L = ⊤` any `ε n = 1 / (n + 2)` works (since `L ≤ liminf (G ∘ ε) atTop` always holds by `Tendsto.le_liminf`); if `L < ⊤`, then for each `n : ℕ` the open neighborhood `Iio (L + ENNReal.ofReal (1 / (n + 1 : ℝ)))` meets `{G δ | δ ∈ Ioo 0 (1 / (n + 1 : ℝ))}` (by definition of `liminf`), so picking `ε n ∈ Ioo 0 (1 / (n + 1 : ℝ))` with `G (ε n) < L + ENNReal.ofReal (1 / (n + 1 : ℝ))` gives `liminf (G ∘ ε) atTop ≤ L`, hence equality. For every `q = (z, w) : S × S`, `GrassmannianYangyang.crossingJacobian` (`GE-S4-jac`) gives `H.indicator (fun _ ↦ (1 : ℝ≥0∞)) q ≤ liminf (fun δ ↦ F δ z w) (𝓝[>] 0) ≤ liminf (fun n ↦ F (ε n) z w) atTop` (using `Tendsto ε atTop (𝓝[>] 0)`). Integrating over `ν.toMeasure.prod ν.toMeasure` using `lintegral_indicator_one` (with `MeasurableSet H` from Step 1) and `MeasureTheory.lintegral_liminf_le` (with measurability of `q ↦ F (ε n) q.1 q.2` from Step 1) yields:
`crossing = ∫⁻ q, H.indicator 1 q ∂(ν.toMeasure.prod ν.toMeasure) ≤ ∫⁻ q, liminf (fun n ↦ F (ε n) q.1 q.2) atTop ∂(ν.toMeasure.prod ν.toMeasure) ≤ liminf (fun n ↦ G (ε n)) atTop = liminf G (𝓝[>] 0)`.

### Step 3: Tonelli's theorem and independent flow invariance in both time variables

Justification: Fix any `δ > 0`. Write `μ := ν.toMeasure` (finite, hence `SFinite`) and `λ_s := (volume : Measure ℝ).restrict (Ioo 0 s)` (finite since `0 < s`, hence `SFinite`). Expanding `G δ` via `lintegral_prod` and swapping the `(a, b)` and `(z, w)` integrals via `lintegral_lintegral_swap` (justified by joint measurability of `(a, b, z, w) ↦ ENNReal.ofReal (kernel T δ (Φ a z) (Φ b w))` from Step 1) gives:
`G δ = ∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s, (∫⁻ z, ∫⁻ w, ENNReal.ofReal (kernel T δ (Φ a z) (Φ b w)) ∂μ ∂μ)`.
For each fixed `a, b ∈ Ioo 0 s`, since `Φ b` is continuous (hence measurable) and `hi b : μ.map (Φ b) = μ`, `lintegral_map` gives `∫⁻ w, ENNReal.ofReal (kernel T δ (Φ a z) (Φ b w)) ∂μ = ∫⁻ w, ENNReal.ofReal (kernel T δ (Φ a z) w) ∂μ` for every `z`; then `hi a : μ.map (Φ a) = μ` with `lintegral_map` gives `∫⁻ z, ∫⁻ w, ENNReal.ofReal (kernel T δ (Φ a z) w) ∂μ ∂μ = ∫⁻ z, ∫⁻ w, ENNReal.ofReal (kernel T δ z w) ∂μ ∂μ`. Since the integrand is now independent of `(a, b)` and `volume (Ioo 0 s) = ENNReal.ofReal s` (as `0 < s`), integrating the constant over `(Ioo 0 s)²` yields
`G δ = ENNReal.ofReal (s ^ 2) * (∫⁻ z, ∫⁻ w, ENNReal.ofReal (kernel T δ z w) ∂μ ∂μ)`.

### Step 4: Convert the `ℝ≥0∞` double integral to `ENNReal.ofReal` and factor `s²` out of `liminf`

Justification: Fix `δ > 0`. For all `z, w : S`, `0 ≤ kernel T δ z w ≤ 1 / (π * δ ^ 2)` (since `ball δ ≥ 0`, `0 ≤ √(1 - dot ^ 2) ≤ 1`). Because `μ = ν.toMeasure` is a finite measure and `kernel T δ` is jointly Borel measurable (Step 1), for every `z : S` the function `w ↦ kernel T δ z w` is integrable against `μ`, so `ofReal_integral_eq_lintegral_ofReal` gives `∫⁻ w, ENNReal.ofReal (kernel T δ z w) ∂μ = ENNReal.ofReal (∫ w, kernel T δ z w ∂μ)`. Moreover, `z ↦ ∫ w, kernel T δ z w ∂μ` is nonnegative, measurable (`StronglyMeasurable.integral_prod_right'`), and bounded by `(1 / (π * δ ^ 2)) * μ.real univ`, hence integrable against `μ`, so a second application of `ofReal_integral_eq_lintegral_ofReal` yields `∫⁻ z, ∫⁻ w, ENNReal.ofReal (kernel T δ z w) ∂μ ∂μ = ENNReal.ofReal (∫ z, ∫ w, kernel T δ z w ∂μ ∂μ)`. Therefore `G δ = ENNReal.ofReal (s ^ 2) * H δ` where `H δ := ENNReal.ofReal (∫ z, ∫ w, kernel T δ z w ∂μ ∂μ)`. Since `0 < s`, `c := ENNReal.ofReal (s ^ 2)` satisfies `c ≠ 0` and `c ≠ ⊤`, so `fun x : ℝ≥0∞ ↦ c * x` is a continuous order isomorphism (`OrderIso.mulLeft₀` / `ENNReal.liminf_const_mul`), giving `liminf G (𝓝[>] 0) = ENNReal.ofReal (s ^ 2) * liminf H (𝓝[>] 0)`. Combining with Step 2 completes the proof.

## Lean correspondence

Frozen target `GrassmannianYangyang.crossingFatou` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingFatou.lean` (fingerprint `n1:0000000045db94d3`). Provider `GrassmannianYangyang.Provider.crossingFatou` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/CrossingFatou.lean` (`layer: paper`, proved at commit `9631bf77f0dab1109dcaab45be99428105d47c0b`, sha256 `4cd57034f5b91f62470e0356b2331d7ea026d60a5f340a5ffce86cef5534d7b5`) proves the Fatou and independent time-shift bound using `GrassmannianYangyang.crossingJacobian` (`GE-S4-jac`, formalized at `47eef1d43`), normal coordinates and implicit function theorem for openness of transverse crossings, `lintegral_liminf_le`, Tonelli, and `lintegral_map`.

## Open issues

- [filled] The source applies Fatou's lemma along a sequence `ε ↓ 0`; Step 1 proves openness (hence Borel measurability) of the interior transverse crossing set via the local inverse of `(proj, riemannianExp)` and the implicit function theorem, and Step 2 extracts a sequence realizing `liminf G (𝓝[>] 0)` in `ℝ≥0∞` using the countable basis of `𝓝[>] (0 : ℝ)`.



## Review log
- 2026-12-13 | reviewer: ctx_c3792182e845 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v3.md
- 2026-12-13 | reviewer: ctx_0c63ab00f792 | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v2.md
- 2026-12-13 | reviewer: ctx_7328e0897388 | scope: acceptance | verdict: pass | campaign/reviews/angular-acceptance-v1.md
