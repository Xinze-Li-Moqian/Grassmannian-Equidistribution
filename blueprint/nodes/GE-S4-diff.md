---
id: GE-S4-diff
kind: step
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:347-357"
package: angular
statement_inputs: [GE-D1-angle, GE-D1-area, GE-D1-flow, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-region, GE-D4-chi, GE-D1-reverse]
proof_inputs: [GE-S4-frame, GE-S4-sine, GE-S2-disint]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularDifferentiation
lean_module: GrassmannianYangyang.Frozen.Paper.AngularDifferentiation
lean_fingerprint: n1:000000005eb5fcc0
provider_target: GrassmannianYangyang.Provider.angularDifferentiation
provider_module: GrassmannianYangyang.Provider.Paper.AngularDifferentiation
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-diff: Limit for singular fibre laws

## Statement

Apply Lebesgue differentiation to each bounded measurable angular moment in the base variable. Dominated convergence and absolute summability identify the limit with the area integral of the fibre double integral, without densities in angle.

For ε↓0 the integral of K_ε(x,y)|sin∠(v,P_{y→x}w)| against ν⊗ν tends to J, including singular conditional laws.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-angle](GE-D1-angle.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Apply `GE-S4-frame` (`GrassmannianYangyang.angularFrameError`) to replace the transported sine in `total ν T ε` by the finite frame-partition sum `F z w = ∑ i, φ i (p z) * angular i z w` up to `o(1)` error, and also obtain the uniform ball mass expansion `1 + O(ε²)`. For each chart `i : Fin n`, mask the smooth frame coordinates to `U i` for global Borel measurability, disintegrate `ν = A₀.bind κ` via `Measure.integral_bind`, expand `|sin(θ - φ)|` by `GE-S4-sine` (`GrassmannianYangyang.sineSeries`), and integrate termwise by dominated convergence. Apply Lebesgue differentiation directly on `(M, dist_g, A₀)` via Mathlib's `Vitali.vitaliFamily` (using the uniform doubling constant `27` from `GE-S4-frame` and zero measure of geodesic spheres) to each bounded measurable Fourier moment `c i m`, then pass the limit through the `x`-integral and the `m`-series by dominated convergence and Tannery's theorem.

### Step 1: Replace parallel transport by the finite smooth frame sum `F` via `GE-S4-frame`

Justification: Invoke `GrassmannianYangyang.angularFrameError g χ hg T hT` to obtain: (i) `C₀ : ℝ` such that `∀ᶠ ε in 𝓝[>] 0, ∀ x : M, |(∫ y, ball ε x y ∂A₀) - 1| ≤ C₀ * ε ^ 2`, and (ii) a finite smooth orthonormal frame partition `(n, U, φ, e, f, C, r)` with `0 < r` and `F z w := ∑ i : Fin n, φ i (p z) * angular i z w` such that, since `IsFiniteMeasure ν` and `ν.map p = A₀`, `Tendsto (fun ε ↦ total ν T ε - ∫ z, ∫ w, ball ε (p z) (p w) * F z w ∂ν ∂ν) (𝓝[>] 0) (𝓝 0)`. Therefore it suffices to prove `Tendsto (fun ε ↦ ∫ z, ∫ w, ball ε (p z) (p w) * F z w ∂ν ∂ν) (𝓝[>] 0) (𝓝 (energy κ))`. Choose `ε₁ ∈ (0, r)` such that for all `ε ∈ Ioo 0 ε₁` and all `x : M`, `|(∫ y, ball ε x y ∂A₀) - 1| ≤ 1 / 2` (so `1 / 2 ≤ ∫ y, ball ε x y ∂A₀ ≤ 3 / 2`).

### Step 2: Mask frame coordinates on `U i` and split by `i : Fin n`

Justification: For each `i : Fin n`, define the globally Borel-measurable complex coordinate `ζ i (z : S) : ℂ := if p z ∈ U i then ⟨dot z (e i (p z)), dot z (f i (p z))⟩ else 0` and masked determinant `ang i z w := |(ζ i z * star (ζ i w)).im|`. Since `U i` is open and `e i, f i` are continuous on `U i`, `ζ i` is Borel measurable on `S` with `‖ζ i z‖ ≤ 1` everywhere and `‖ζ i z‖ = 1` whenever `p z ∈ U i`. Whenever `p z ∈ U i` and `p w ∈ U i`, `ang i z w = angular i z w`. For `0 < ε < r`, whenever `ball ε (p z) (p w) * φ i (p z) ≠ 0`, we have `p z ∈ tsupport (φ i) ⊆ U i` and `d (p z) (p w) < ε < r`, so `p w ∈ U i` and `φ i (p z) * angular i z w = φ i (p z) * ang i z w`. Similarly, for `A₀`-a.e. `x` and `κ x`-a.e. `z, w` (where `p z = x` and `p w = x`), whenever `φ i x ≠ 0` we have `x ∈ U i` and `ang i z w = sine z w` by Lagrange's identity in the orthonormal basis `(e i x, f i x)`, so summing over `i` gives `energy κ = ∑ i : Fin n, ∫ x, φ i x * (∫ z, ∫ w, ang i z w ∂κ x ∂κ x) ∂A₀`. By `integral_finset_sum` and `tendsto_finset_sum`, it suffices to prove for each fixed `i : Fin n`:
`Tendsto (fun ε ↦ ∫ z, ∫ w, ball ε (p z) (p w) * φ i (p z) * ang i z w ∂ν ∂ν) (𝓝[>] 0) (𝓝 (∫ x, φ i x * (∫ z, ∫ w, ang i z w ∂κ x ∂κ x) ∂A₀))`.

### Step 3: Disintegrate via `A₀.bind κ = ν` and expand each chart term via `GE-S4-sine`

Justification: Fix `i : Fin n`. For each `m : ℕ`, define the bounded Borel-measurable angular Fourier moment `c i m (x : M) : ℂ := ∫ z, (ζ i z) ^ (2 * (m + 1)) ∂κ x`. By `StronglyMeasurable.integral_kernel`, `StronglyMeasurable (c i m)`, and since `IsMarkovKernel κ` and `‖ζ i z‖ ≤ 1`, `‖c i m x‖ ≤ 1` for all `x : M`. Let `coeff m := (4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1)` and let `b : ℕ → ℝ` (`Summable b`) be the uniform majorant from `GrassmannianYangyang.sineSeries` (`GE-S4-sine`). For any `z, w : S` with `p z ∈ U i` and `p w ∈ U i`, writing `ζ i z = exp (θ * I)` and `ζ i w = exp (φ * I)` with `θ := Complex.arg (ζ i z)`, `φ := Complex.arg (ζ i w)`, we have `ang i z w = |Real.sin (θ - φ)|` and `Real.cos (2 * (m + 1) * (θ - φ)) = ((ζ i z) ^ (2 * (m + 1)) * star ((ζ i w) ^ (2 * (m + 1)))).re`, so `sineSeries` gives `HasSum (fun m ↦ coeff m * ((ζ i z) ^ (2 * (m + 1)) * star ((ζ i w) ^ (2 * (m + 1)))).re) (2 / π - ang i z w)` with termwise bound `≤ b m`. Applying `Measure.integral_bind` twice using `A₀.bind κ = ν` and `∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x`, for `0 < ε < ε₁` the `ε`-integral equals `∫ x, ∫ y, ball ε x y * φ i x * (∫ z, ∫ w, ang i z w ∂κ y ∂κ x) ∂A₀ ∂A₀`. Applying `hasSum_integral_of_dominated_convergence` first in `w` (`∂κ y`), then in `z` (`∂κ x`) for every `(x, y)` with `x ∈ tsupport (φ i)` and `d x y < ε < r` (so `x, y ∈ U i`), gives `HasSum (fun m ↦ coeff m * (c i m x * star (c i m y)).re) (2 / π - ∫ z, ∫ w, ang i z w ∂κ y ∂κ x)` with bound `b m`. Integrating in `y` then `x` via `hasSum_integral_of_dominated_convergence` (using `ball ε x y * φ i x * b m`, whose double integral is `≤ 2 * A₀.real univ * b m`, summable in `m`) yields:
`∫ z, ∫ w, ball ε (p z) (p w) * φ i (p z) * ang i z w ∂ν ∂ν = (2 / π) * (∫ x, φ i x * (∫ y, ball ε x y ∂A₀) ∂A₀) - ∑' m : ℕ, coeff m * ∫ x, φ i x * (c i m x * star (∫ y, ball ε x y • c i m y ∂A₀)).re ∂A₀`.
The same fibrewise dominated-convergence expansion at `y = x` integrated in `x` yields:
`∫ x, φ i x * (∫ z, ∫ w, ang i z w ∂κ x ∂κ x) ∂A₀ = (2 / π) * (∫ x, φ i x ∂A₀) - ∑' m : ℕ, coeff m * ∫ x, φ i x * (c i m x * star (c i m x)).re ∂A₀`.

### Step 4: Lebesgue differentiation of `c i m` on `(M, dist_g, A₀)` via `Vitali.vitaliFamily`

Justification: Install `MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M` and identify `d = dist` as in `GE-S4-frame`. Since compact `M` is complete, `TauCeti.riemannianVolume_sphere_eq_zero_of_completeSpace` gives `A₀ (Metric.sphere x ε) = 0` for all `ε > 0`, so `A₀ (Metric.closedBall x ε) = A₀ (Metric.ball x ε)` and `∫ y in Metric.closedBall x ε, c i m y ∂A₀ = ∫ y in Metric.ball x ε, c i m y ∂A₀`. By Step 1, for `0 < 3 * ε < ε₁`, `A₀ (closedBall x (3 * ε)) = A₀ (ball x (3 * ε)) ≤ (3 / 2) * π * (3 * ε) ^ 2 = (27 / 2) * π * ε ^ 2 ≤ 27 * ((1 / 2) * π * ε ^ 2) ≤ 27 * A₀ (closedBall x ε)`. Thus `v := Vitali.vitaliFamily A₀ 27 h_double` is a well-defined Vitali family on `M`, and `Tendsto (fun ε ↦ Metric.closedBall x ε) (𝓝[>] 0) (v.filterAt x)` holds for every `x : M` (`VitaliFamily.tendsto_filterAt_iff`). Since `c i m` is bounded and `StronglyMeasurable`, it is `LocallyIntegrable` against `A₀`, so `VitaliFamily.ae_tendsto_average` yields `∀ᵐ x ∂A₀, Tendsto (fun ε ↦ ⨍ y in Metric.closedBall x ε, c i m y ∂A₀) (𝓝[>] 0) (𝓝 (c i m x))`. Rewriting `∫ y, ball ε x y • c i m y ∂A₀ = (A₀.real (Metric.ball x ε) / (π * ε ^ 2)) • (⨍ y in Metric.closedBall x ε, c i m y ∂A₀)` and multiplying by `A₀.real (Metric.ball x ε) / (π * ε ^ 2) → 1` (Step 1) yields `∀ᵐ x ∂A₀, Tendsto (fun ε ↦ ∫ y, ball ε x y • c i m y ∂A₀) (𝓝[>] 0) (𝓝 (c i m x))`.

### Step 5: Dominated convergence in `x` and Tannery's theorem in `m`

Justification: By Step 1, `∫ y, ball ε x y ∂A₀ → 1` uniformly in `x`, so `∫ x, φ i x * (∫ y, ball ε x y ∂A₀) ∂A₀ → ∫ x, φ i x ∂A₀`. For each fixed `m : ℕ`, Step 4 gives `A₀`-a.e. pointwise convergence `φ i x * (c i m x * star (∫ y, ball ε x y • c i m y ∂A₀)).re → φ i x * (c i m x * star (c i m x)).re` as `ε → 0⁺`, with uniform integrable bound `2` for `ε ∈ Ioo 0 ε₁` (since `0 ≤ φ i x ≤ 1`, `‖c i m‖ ≤ 1`, and `∫ y, ball ε x y ∂A₀ ≤ 2`). Since `(𝓝[>] (0 : ℝ)).IsCountablyGenerated`, `tendsto_integral_filter_of_dominated_convergence` yields convergence of the `x`-integral for each `m : ℕ`. Finally, for `ε ∈ Ioo 0 ε₁`, each `m`-th term in the `tsum` has norm bounded by `2 * A₀.real univ * b m` (summable in `m`), so `tendsto_tsum_of_dominated_convergence` passes `Tendsto _ (𝓝[>] 0)` inside `∑' m : ℕ`. Combining with the constant term and summing over `i : Fin n` concludes `Tendsto (total ν T) (𝓝[>] 0) (𝓝 (energy κ))`.

## Lean correspondence

Frozen target `GrassmannianYangyang.angularDifferentiation` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean` (fingerprint `n1:000000005eb5fcc0`). Provider `GrassmannianYangyang.Provider.angularDifferentiation` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularDifferentiation.lean` (`layer: paper`), supported by general ball-doubling, Vitali differentiation, and local-frame Fourier helpers in `formalization_Yangyang/GrassmannianYangyang/Library/Angular/BallDifferentiation.lean`, implements the full angular differentiation proof using `GrassmannianYangyang.angularFrameError` (`GE-S4-frame`, frozen), `GrassmannianYangyang.sineSeries` (`GE-S4-sine`, formalized), `Measure.lintegral_bind`, `Vitali.vitaliFamily`, dominated convergence, and Tannery's theorem (`tendsto_tsum_of_dominated_convergence`). Once `GE-S4-frame` is linked and formalized, `GE-S4-diff` promotes directly from `sketched` to `formalized`.

## Open issues

- [filled] Lebesgue differentiation on `(M, dist_g, A₀)` is carried out directly via Mathlib's `Vitali.vitaliFamily` using the uniform doubling constant `C = 27` from `GE-S4-frame` and zero measure of geodesic spheres (`TauCeti.riemannianVolume_sphere_eq_zero_of_completeSpace`), without chart pullbacks.
- [filled] Frame coordinates are masked outside open chart domains `U i` (`ζ i`) to guarantee global Borel measurability without constraining values of `e i, f i` outside `U i`.
- [note] The frozen statement `GrassmannianYangyang.angularDifferentiation` already supplies the Markov disintegration `Disintegration ν κ` as a hypothesis, so `GE-S2-disint` is not needed to construct `κ` inside this proof.



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v1.md
- 2026-12-13 | reviewer: ctx_703328e9863c | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v1.md
- 2026-12-13 | reviewer: ctx_7328e0897388 | scope: acceptance | verdict: pass | campaign/reviews/angular-acceptance-v1.md
