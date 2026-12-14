---
id: GE-S4-jac
kind: step
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:288-315"
package: angular
statement_inputs: [GE-D1-flow, GE-D1-base, GE-D1-metric, GE-D1-sphere, GE-D1-region, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.crossingJacobian
lean_module: GrassmannianYangyang.Frozen.Paper.CrossingJacobian
lean_fingerprint: n1:00000000fd8ec0a8
provider_target: GrassmannianYangyang.Provider.crossingJacobian
provider_module: GrassmannianYangyang.Provider.Paper.CrossingJacobian
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-jac: Crossing Jacobian estimate

## Statement

Normalize the ε-ball kernel by πε². In the two segment times the exponential displacement has columns −v,w at a crossing. Its absolute Jacobian equals the absolute sine, giving an indicator bound by the lower limit of the integrated kernel times transported absolute sine.

For every pair v,w the indicator of an interior transverse crossing is at most liminf_{ε↓0} I_ε(v,w), with the kernel times transported absolute sine integrated over (0,s)².

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Fix `Short s`, `Transport T`, and `z, w : S`. If `(hits s z w).Nonempty` is false, the indicator is `0 ≤ liminf ...` trivially in `ℝ≥0∞`. Otherwise choose one interior transverse crossing `h = (a, b) ∈ hits s z w`, with common footpoint `x := p (Φ a z) = p (Φ b w)`, crossing unit velocities `u := Φ a z`, `v := Φ b w`, and `J := sine u v = √(1 - dot u v ^ 2) > 0`. Rather than invoking a nonlinear change-of-variables formula, we construct a localized linear ellipse `E_ε := h + A⁻¹(disk(ε / C)) ⊆ (0, s)²` around `h` of area `π (ε / C)² / J` on which the first-order displacement bound keeps `d(γ_z(t₁), γ_w(t₂)) < ε` and continuity of `T` at the diagonal keeps `sine ≥ λ J`, giving an elementary minorant of integral `λ / C² → 1` as `λ ↑ 1` and `C ↓ 1`.

### Step 1: Local smooth variable-base exponential inverse and upper bound on `d`

Justification: Install the Riemannian bundle instance from `g` on `M`. By `TauCeti.Manifold.isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection x`, the map `Ψ : TangentBundle 𝓘(ℝ, B) M → M × M`, `Ψ(q) = (q.proj, riemannianExp 𝓘(ℝ, B) M q.proj q.snd)` is a smooth local diffeomorphism at `zeroSection B (TangentSpace 𝓘(ℝ, B)) x`. Let `L := Ψ.localInverse` on the open neighborhood `W := Ψ.localInverse.source ∋ (x, x)`, so `L (x, x) = zeroSection ... x`, `L` is smooth on `W` (`contMDiffOn_localInverse`), and for `(y₁, y₂) ∈ W`, `(L (y₁, y₂)).proj = y₁` and `riemannianExp 𝓘(ℝ, B) M y₁ (L (y₁, y₂)).snd = y₂` (`localInverse_right_inv`). We prove `0 ≤ d y₁ y₂ ≤ ‖(L (y₁, y₂)).snd‖` for all `(y₁, y₂) ∈ W`: if `L(y₁, y₂).snd = 0` then `y₁ = y₂` and any unit vector over `y₁` witnesses `t = 0` in the defining set of `d y₁ y₂`, giving `d y₁ y₂ = 0`; if `w₀ := (L (y₁, y₂)).snd ≠ 0`, then normalizing `ŵ := ‖w₀‖⁻¹ • w₀ ∈ UnitSphere g` gives `p (Φ ‖w₀‖ ŵ) = maximalGeodesic y₁ ŵ ‖w₀‖ = riemannianExp y₁ w₀ = y₂` by `UnitTangent.velocity_lift` and `riemannianExp_smul`, so `‖w₀‖` lies in the defining set of `d y₁ y₂` (which is bounded below by `0`), yielding `0 ≤ d y₁ y₂ ≤ ‖w₀‖`. In particular `d y₁ y₂ → 0` and `d y₂ y₁ → 0` as `(y₁, y₂) → (x, x)`.

### Step 2: Continuity of `T` at the diagonal `(p w₀, w₀)`

Justification: Fix `w₀ : S` and let `r_T > 0` be the witness radius in `Transport T`. We show `(x', w') ↦ T x' w'` is continuous at `(p w₀, w₀)` and `p (T x' w') = x'` near `(p w₀, w₀)`. For `(x', w')` near `(p w₀, w₀)`, Step 1 gives `d (p w') x' < r_T`, so `Transport T` immediately gives `p (T x' w') = x'` (both when `p w' = x'` and when `p w' ≠ x'`). For continuity at `(p w₀, w₀)`, note that `M` and `S` are first-countable (compact metrizable / second-countable manifold and sphere bundle). Suppose for contradiction there is a sequence `(xₙ, wₙ) → (p w₀, w₀)` with `T xₙ wₙ ∉ U` for a fixed open neighborhood `U ∋ w₀`. Discard indices with `p wₙ = xₙ` (where `T xₙ wₙ = wₙ → w₀`), so `p wₙ ≠ xₙ` for all `n`. By Step 1, `ℓₙ := d (p wₙ) xₙ → 0`. Choose `Transport T` witnesses `zₙ : S` and continuous `Vₙ : ℝ → S` with `p zₙ = p wₙ`, `p (Φ ℓₙ zₙ) = xₙ`, `Vₙ 0 = wₙ`, `Vₙ ℓₙ = T xₙ wₙ`, and `∀ t, p (Vₙ t) = p (Φ t zₙ) ∧ dot (Vₙ t) (Φ t zₙ) = dot wₙ zₙ`. By compactness of `S` (`SmoothMetric.sphere_compact`), pass to a subsequence with `zₙ → z₀ ∈ S` (hence `p z₀ = p w₀`). For any sequence `tₙ ∈ [0, ℓₙ]`, `tₙ → 0` implies `Φ tₙ zₙ → z₀`, so every cluster point `U₀` of `Vₙ tₙ` satisfies `p U₀ = p w₀` and `dot U₀ z₀ = dot w₀ z₀` (by same-base continuity of `g.inner` via `ContinuousAt.inner_bundle`). On the unit circle of the 2-dimensional inner-product space `T_{p w₀} M`, the level set `{ξ : S | p ξ = p w₀ ∧ dot ξ z₀ = dot w₀ z₀}` has at most 2 elements: decomposing along `z₀` and a unit orthogonal vector `z₀⊥`, the orthogonal component is `±√(1 - (dot w₀ z₀)²)`. Separate `w₀` from the at most one other element `w₁` (if distinct) by disjoint open sets `U₁ ⊆ U` around `w₀` and `U₂` around `w₁`. By compactness of `S`, for all sufficiently large `n` the entire connected image `Vₙ '' Icc 0 ℓₙ` lies in `U₁ ∪ U₂` (otherwise pick `tₙ ∈ Icc 0 ℓₙ` with `Vₙ tₙ ∉ U₁ ∪ U₂` and extract a cluster point outside `U₁ ∪ U₂`, contradiction). Since `Vₙ 0 = wₙ ∈ U₁` eventually and `Icc 0 ℓₙ` is connected, `Vₙ ℓₙ = T xₙ wₙ ∈ U₁ ⊆ U`, contradiction.

### Step 3: First-order linear displacement bound at the crossing `h = (a, b)`

Justification: Recenter the two geodesics at the crossing via `Flow.map_add`: `γ₁ k₁ := p (Φ (a + k₁) z) = p (Φ k₁ u)` and `γ₂ k₂ := p (Φ (b + k₂) w) = p (Φ k₂ v)`, which are smooth curves through `x` at `k = 0` with velocities `u.val.snd` and `v.val.snd` (`contMDiffAt_riemannianExp_smul_zero`, `curveVelocity_riemannianExp_smul_zero`). Consider the smooth map `F : ℝ × ℝ → TangentBundle 𝓘(ℝ, B) M`, `F(k₁, k₂) := L (γ₁ k₁, γ₂ k₂)` near `(0, 0)`. By `mfderiv_prodMk_proj_riemannianExp_zeroSection_apply`, the differential of `Ψ` at `zeroSection ... x` in the `zeroSectionTangentEquiv x` splitting is `(ξ, η) ↦ (ξ, ξ + η)`, whose inverse is `(ξ₁, ξ₂) ↦ (ξ₁, ξ₂ - ξ₁)`. Composing with `k ↦ (γ₁ k₁, γ₂ k₂)` shows that the vertical differential of `F` at `(0, 0)` (read in the preferred bundle trivialization via `zeroSectionTangentEquiv_symm_apply`) maps `(k₁, k₂)` to `-k₁ • u.val.snd + k₂ • v.val.snd ∈ T_x M`. Let `A : ℝ × ℝ →ₗ[ℝ] ℝ × ℝ` represent `(k₁, k₂) ↦ -k₁ • u.val.snd + k₂ • v.val.snd` in the orthonormal basis `(e₁, e₂) := (u.val.snd, J⁻¹ • (v.val.snd - (dot u v) • u.val.snd))` of `T_x M`, so `A (k₁, k₂) = (-k₁ + (dot u v) * k₂, J * k₂)`, `|det A| = J > 0`, and the Euclidean norm `‖A k‖₂` (implemented via `Complex.norm` of `(A k).1 + (A k).2 * I`) equals `‖-k₁ • u.val.snd + k₂ • v.val.snd‖_{g_x}`. Pull the bundle norm `g` back to `B` via the bundle trivialization at `x`; by continuity of `g` on the compact unit circle of `T_x M` and homogeneity, for any `C₁ > 1`, the varying fibre norm `‖(F k).snd‖_{g_{γ₁ k₁}}` is bounded by `C₁` times the fixed `g_x`-norm of the trivialized vector for `k` sufficiently near `0`. Combining this with the first-order Taylor expansion `trivialized(F k) = A k + o(‖k‖)` and invertibility of `A` (`‖k‖ ≤ ‖A⁻¹‖ * ‖A k‖₂`), for every `C > 1` (choosing `C₁, C₂ > 1` with `C₁ * C₂ ≤ C`) there exists `δ_C > 0` such that `‖k‖ < δ_C → d (γ₁ k₁) (γ₂ k₂) ≤ C * ‖A k‖₂` (using Step 1).

### Step 4: Localized linear ellipse `E_ε` and its exact Lebesgue measure

Justification: Fix `C > 1` and for `ε > 0` define the open ellipse `E_ε := {h + k | ‖(A k).1 + (A k).2 * Complex.I‖ < ε / C} ⊆ ℝ × ℝ`. Since `A` is a continuous linear equivalence with `|LinearMap.det A| = J > 0`, `E_ε` is open (hence measurable), and for any neighborhood `V` of `h` there exists `ε_V > 0` such that `0 < ε < ε_V → E_ε ⊆ V` (by continuity of `A⁻¹`). By translation invariance of Lebesgue measure on `ℝ × ℝ`, `Measure.addHaar_preimage_linearMap` (with `|det A| = J ≠ 0`), `Complex.volume_preserving_equiv_real_prod`, and `Complex.volume_ball`, we obtain `volume E_ε = ENNReal.ofReal (|J⁻¹|) * (ENNReal.ofReal (ε / C) ^ 2 * NNReal.pi) = ENNReal.ofReal (π * (ε / C) ^ 2 / J)` for all `ε > 0`.

### Step 5: Pointwise minorant, Tonelli integration, and `liminf` lower bound

Justification: Fix arbitrary `0 < λ < 1` and `C > 1`. By Step 2 and same-base continuity of `g.inner` (`ContinuousAt.inner_bundle`), the map `(t₁, t₂) ↦ sine (Φ t₁ z) (T (p (Φ t₁ z)) (Φ t₂ w))` is continuous at `h = (a, b)` with value `sine u (T x v) = sine u v = J > 0`. Choose an open neighborhood `V` of `h` contained in `Ioo 0 s ×ˢ Ioo 0 s` (using `a, b ∈ Ioo 0 s`) such that on `V`: (i) `k := q - h` satisfies `‖k‖ < δ_C` from Step 3, and (ii) `sine (Φ q.1 z) (T (p (Φ q.1 z)) (Φ q.2 w)) ≥ λ * J`. Choose `ε_V > 0` from Step 4 so that `0 < ε < ε_V → E_ε ⊆ V`. Then for every `0 < ε < ε_V` and every `(t₁, t₂) ∈ E_ε`, Step 3 gives `d (p (Φ t₁ z)) (p (Φ t₂ w)) ≤ C * ‖A (t - h)‖₂ < C * (ε / C) = ε`, so `ball ε (p (Φ t₁ z)) (p (Φ t₂ w)) = 1 / (π * ε ^ 2)` and `ENNReal.ofReal (kernel T ε (Φ t₁ z) (Φ t₂ w)) ≥ E_ε.indicator (fun _ ↦ ENNReal.ofReal (λ * J / (π * ε ^ 2))) (t₁, t₂)`. By monotonicity of `lintegral`, `Measure.prod_restrict`, `lintegral_prod`, `lintegral_indicator_const`, and Step 4:
`∫⁻ t₁ in Ioo 0 s, ∫⁻ t₂ in Ioo 0 s, ENNReal.ofReal (kernel T ε (Φ t₁ z) (Φ t₂ w)) ≥ ENNReal.ofReal (λ * J / (π * ε ^ 2)) * volume E_ε = ENNReal.ofReal (λ / C ^ 2)` for all `0 < ε < ε_V`.
Since this holds for all `0 < λ < 1` and `C > 1`, every `y < (1 : ℝ≥0∞)` satisfies `y < ENNReal.ofReal (λ / C ^ 2)` for suitable `λ ↑ 1, C ↓ 1`, so `Filter.le_liminf_iff'` on `ℝ≥0∞` yields `1 ≤ liminf ... (𝓝[>] 0)`.

## Lean correspondence

Frozen target `GrassmannianYangyang.crossingJacobian` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean` (fingerprint `n1:00000000fd8ec0a8`). Provider `GrassmannianYangyang.Provider.crossingJacobian` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/CrossingJacobian.lean` (`layer: paper`, proved at commit `a28f3bc2e039a3e96c3510ff481f24fce92a2a4c`, sha256 `664a2145b581cbc9ddcb6fb74ef6d615f3fe70473771d74a88cd53c91f043073`) proves the crossing Jacobian estimate directly via `TauCeti.Manifold.isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection`, compactness/connectedness diagonal continuity of `T`, and a localized linear-ellipse minorant.

## Open issues

- [filled] `Transport T` assumes continuity (not differentiability) of the witness curve `v`; Step 2 proves continuity of `T` at the diagonal via compactness of `UnitSphere g` and connectedness of `[0, L]` on the 2-element fibre level set.
- [filled] Step 4–5 use a localized linear-ellipse minorant via the zero-section differential of `(proj, riemannianExp)` instead of a nonlinear change-of-variables formula, avoiding measurability hypotheses on the full `sInf`-defined kernel integrand.



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v1.md
- 2026-12-13 | reviewer: ctx_703328e9863c | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v1.md
- 2026-12-13 | reviewer: ctx_7328e0897388 | scope: acceptance | verdict: pass | campaign/reviews/angular-acceptance-v1.md
