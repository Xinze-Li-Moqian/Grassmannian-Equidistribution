---
id: GE-S4-max
kind: step
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:359-370"
package: angular
statement_inputs: [GE-D1-angle, GE-D1-area, GE-D4-mass, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse, GE-D1-region, GE-D4-chi]
proof_inputs: [GE-S4-sine, GE-S2-disint, GE-D1-admissible, GE-D1-liouville, GE-D1-normal]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularMaximum
lean_module: GrassmannianYangyang.Frozen.Paper.AngularMaximum
lean_fingerprint: n1:00000000b3503e8a
provider_target: GrassmannianYangyang.Provider.angularMaximum
provider_module: GrassmannianYangyang.Provider.Paper.AngularMaximum
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-max: Sharp fibre inequality and equality

## Statement

For reversal-invariant probability conditionals the even Fourier squared moduli give the deficit from 2/π. Equality forces Haar by vanishing odd modes and Fourier uniqueness. Integrate over unnormalized area and conclude equality of measures in the maximal case.

For every such family J≤2A_g/π, with equality iff ν_x is angularly uniform almost everywhere, equivalently ν=L_g.

## Conventions

For the same fibre the two conditional factors give |ν̂_x(2n)|². A change of orthonormal frame introduces a phase and possibly conjugation, preserving this square. Take a common full-area set for the countably many modes in finitely many charts (paper/sections/04-currents.tex:332–370).

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-angle](GE-D1-angle.md), [GE-D1-area](GE-D1-area.md), [GE-D4-mass](GE-D4-mass.md).

## Proof

Outline. Fix `ν`, `κ`, `A₀ := (area g : Measure M)` with `IsMarkovKernel κ`, `A₀.bind κ = ν`, `∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x`, flow invariance, and reversal invariance `ν.map (reversal g) = ν`. (1) Prove `A₀`-a.e. uniqueness of Markov fibre disintegrations of `ν` directly via `Measure.compProd` and `ProbabilityTheory.condKernel_compProd`, then normalize `ν` by `(area g).mass > 0` and apply `GE-S2-disint` (`GrassmannianYangyang.disintegrationAdmissible`) to transfer `A₀`-a.e. reversal invariance `(κ x).map (reversal g) = κ x` from its existential kernel `κ₀` to `κ`. (2) At every `x` in the full-`A₀` fibre-support set and any orthonormal frame `(e, f)` at `x`, apply `GE-S4-sine` (`GrassmannianYangyang.sineSeries`) to `√(1 - dot z w ^ 2) = |sin(θ - φ)|` and integrate termwise in `w` and `z` by dominated convergence to prove the even-Fourier deficit `HasSum`. (3) Nonnegativity of every term gives `0 ≤ energy x ≤ 2 / π` a.e., hence `J ≤ (2 / π) * A₀.real univ = bound`. (4) Equality `J = bound` holds iff `energy x = 2 / π` a.e., which forces all nonzero even modes to vanish, while reversal invariance kills all odd modes; Fourier uniqueness on `AddCircle (2 * π)` identifies `κ x = angularLaw g x` a.e. (5) By definition of `unnormalizedLiouville g` and `liouville g` (`mixture areaProbability angular`), `(unnormalizedLiouville g : Measure S) = A₀.bind (fun x ↦ (angularLaw g x : Measure S))`, and Step 1 uniqueness gives `J = bound ↔ ν = unnormalizedLiouville g`.

### Step 1: Disintegration uniqueness via `condKernel_compProd` and `A₀`-a.e. reversal invariance

Justification:
- **Uniqueness of Markov fibre disintegrations over `A₀`**: Let `κ₁, κ₂ : Kernel M S` be any two Markov kernels satisfying `A₀.bind κᵢ = ν` and `∀ᵐ x ∂A₀, ∀ᵐ z ∂κᵢ x, p z = x` (`i = 1, 2`). Since `M` and `S` are compact, T2, second-countable Borel spaces (`SmoothMetric.sphereBorel`, `SmoothMetric.sphereSecondCountable`, `SmoothMetric.sphereMetrizable`), `S` is a `StandardBorelSpace` (`PolishSpace` / compact metrizable), and `A₀` is a finite measure (`IsFiniteMeasure A₀`). For any measurable sets `U ⊆ M` and `V ⊆ S`, `Measure.compProd_apply` gives `(A₀ ⊗ₘ κᵢ) (U ×ˢ V) = ∫⁻ x in U, κᵢ x V ∂A₀`. For `A₀`-a.e. `x`, `∀ᵐ z ∂κᵢ x, p z = x` implies `κᵢ x (V ∩ p ⁻¹' U) = if x ∈ U then κᵢ x V else 0`, so `∫⁻ x in U, κᵢ x V ∂A₀ = ∫⁻ x, κᵢ x (V ∩ p ⁻¹' U) ∂A₀ = (A₀.bind κᵢ) (V ∩ p ⁻¹' U) = ν (V ∩ p ⁻¹' U) = (ν.map (fun z ↦ (p z, z))) (U ×ˢ V)` (by `Measure.bind_apply` and `Measure.map_apply`). By `Measure.ext_prod`, `A₀ ⊗ₘ κ₁ = ν.map (fun z ↦ (p z, z)) = A₀ ⊗ₘ κ₂`. Applying `ProbabilityTheory.condKernel_compProd` (`(A₀ ⊗ₘ κᵢ).condKernel =ᵐ[A₀] κᵢ`) to both `κ₁` and `κ₂` yields `κ₁ =ᵐ[A₀] κ₂`.
- **`A₀`-a.e. reversal invariance of `κ`**: Since `M` is compact, connected (hence nonempty), smooth of dimension 2, `A₀.real univ = ((area g).mass : ℝ) > 0` (`SmoothMetric.area_ne_zero`). Because `ν.map p = A₀`, `ν univ = A₀ univ = (area g).mass ∈ (0, ⊤)`, so `μ := ((area g).mass)⁻¹ • ν` is a probability measure on `S` invariant under `geodesicFlow g` and `reversal g` with `μ.map p = areaProbability g` (`areaProbability g = ((area g).mass)⁻¹ • A₀` has the exact same null sets as `A₀`). Applying `GrassmannianYangyang.disintegrationAdmissible` (`GE-S2-disint`, which is existential) to `μ` yields a Markov kernel `κ₀` supported on fibres `p ⁻¹' {x}` with `(areaProbability g).bind κ₀ = μ` and `∀ᵐ x ∂A₀, (κ₀ x).map (reversal g) = κ₀ x`. Rescaling by `(area g).mass` gives `A₀.bind κ₀ = ν`, so the `condKernel_compProd` uniqueness above gives `κ =ᵐ[A₀] κ₀`, hence `∀ᵐ x ∂A₀, (κ x).map (reversal g) = κ x`.

### Step 2: Fibrewise even-Fourier deficit identity from `GE-S4-sine`

Justification: Work at any `x : M` in the full-`A₀` set where `∀ᵐ z ∂κ x, p z = x` (from `hf`), and take any `e, f : S` with `p e = x`, `p f = x`, `dot e f = 0`. Since `finrank ℝ B = 2` and `e, f ∈ UnitSphere g` are orthogonal unit vectors in `T_x M`, `(e.val.snd, f.val.snd)` is an orthonormal basis of `T_x M`. Define `ζ (z : S) : ℂ := ⟨dot z e, dot z f⟩` and `ψ (z : S) : ℂ := (dot z e : ℂ) - Complex.I * dot z f = star (ζ z)`. For every `z, w : S` with `p z = x` and `p w = x`, `‖ζ z‖ = ‖ψ z‖ = 1`; writing `θ := Complex.arg (ζ z)` and `φ := Complex.arg (ζ w)` gives `ζ z = Complex.exp (θ * Complex.I)`, `ζ w = Complex.exp (φ * Complex.I)`, `dot z w = dot z e * dot w e + dot z f * dot w f = Real.cos (θ - φ)`, hence `√(1 - dot z w ^ 2) = |Real.sin (θ - φ)|`, and `Real.cos (2 * (n + 1) * (θ - φ)) = (ψ z ^ (2 * (n + 1)) * star (ψ w ^ (2 * (n + 1)))).re`. By `GrassmannianYangyang.sineSeries` (`GE-S4-sine`), for all `z, w` over `x`,
`HasSum (fun n : ℕ ↦ (4 / π) * (ψ z ^ (2 * (n + 1)) * star (ψ w ^ (2 * (n + 1)))).re / (4 * (n + 1 : ℝ) ^ 2 - 1)) (2 / π - √(1 - dot z w ^ 2))`
with uniform summable majorant `b : ℕ → ℝ` (`Summable b`). Since `IsMarkovKernel κ` makes `κ x` a probability measure supported on `{z | p z = x}`, and `z ↦ ψ z ^ (2 * (n + 1))` is continuous on the fibre (bounded by `1`, Borel measurable on `S`), applying `hasSum_integral_of_dominated_convergence` first in `w` (`∂κ x`) and then in `z` (`∂κ x`) yields
`HasSum (fun n : ℕ ↦ (4 / π) * (coeff (2 * (n + 1)) * star (coeff (2 * (n + 1)))).re / (4 * (n + 1 : ℝ) ^ 2 - 1)) (2 / π - energy x)`,
where `coeff m := ∫ z, ψ z ^ m ∂κ x`. Using `(c * star c).re = ‖c‖ ^ 2` gives the first conjunct of `angularMaximum`.

### Step 3: Sharp upper bound `J ≤ (2 / π) * A₀.real univ`

Justification: For every `x` in the full-`A₀` set of Step 2, pick one orthonormal pair `e, f : S` over `x` (exists since `finrank ℝ B = 2`). Each term `(4 / π) * ‖coeff (2 * (n + 1))‖ ^ 2 / (4 * (n + 1 : ℝ) ^ 2 - 1)` is nonnegative (`4 * (n + 1 : ℝ) ^ 2 - 1 ≥ 3 > 0`), so `HasSum.nonneg` gives `0 ≤ 2 / π - energy x`, i.e., `energy x ≤ 2 / π`. Also `√(1 - dot z w ^ 2) ≥ 0` implies `0 ≤ energy x`. By symmetry of the inner product (`real_inner_comm`), the frozen integrand `√(1 - dot z w ^ 2)` equals `UnitTangent.absoluteSine` pointwise, so it is jointly Borel measurable on `S × S` (`UnitTangent.measurable_absoluteSine`) and bounded by `1`; hence `StronglyMeasurable.integral_kernel_prod_right` gives `StronglyMeasurable energy`, so `energy` is integrable on the finite measure `A₀` (`Integrable.of_bound`). Applying `integral_mono_ae` against the constant function `2 / π` yields `J = ∫ x, energy x ∂A₀ ≤ ∫ _ : M, 2 / π ∂A₀ = (2 / π) * A₀.real univ = bound`.

### Step 4: Equality iff `κ x = angularLaw g x` almost everywhere

Justification:
- (`←`): Suppose `∀ᵐ x ∂A₀, κ x = (angularLaw g x : Measure S)`. At `A₀`-a.e. `x`, pick an orthonormal frame `(e, f)` at `x`. By definition `angularLaw g x` is the framed Haar law of a chosen orthonormal frame at `x`, and `UnitTangent.framedLaw_eq` equates it with the pushforward of `AddCircle.haarAddCircle` under the `(e, f)` angle parametrization `θ ↦ cos θ • e + sin θ • f : AddCircle (2 * π) → S_x M`. Under this pushforward, `ψ` pulls back to `θ ↦ exp(-i θ)` and `coeff (2 * (n + 1)) = ∫ θ, exp(-2(n+1) i θ) ∂haarAddCircle = 0` for all `n : ℕ`. Thus every term of the Step 2 `HasSum` is `0`, so `2 / π - energy x = 0`, i.e., `energy x = 2 / π` `A₀`-a.e., hence `J = ∫ x, 2 / π ∂A₀ = bound`.
- (`→`): Suppose `J = bound`. Since `energy ≤ᵐ[A₀] (fun _ ↦ 2 / π)` and both are integrable, `integral_eq_iff_of_ae_le` gives `∀ᵐ x ∂A₀, energy x = 2 / π`. Intersect this full-`A₀` set with the full-`A₀` sets from Step 1 (`(κ x).map (reversal g) = κ x`) and Step 2 (`∀ᵐ z ∂κ x, p z = x` and the `HasSum` identity). Fix any `x` in this intersection and pick an orthonormal frame `(e, f)` at `x`. Because the sum of nonnegative terms in Step 2 equals `2 / π - energy x = 0` and `(4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1) > 0`, every term vanishes, forcing `coeff (2 * (n + 1)) = 0` for all `n : ℕ`. For odd indices `2 * m + 1`, `reversal g` negates fibre vectors so `ψ (reversal g z) = -ψ z` and `ψ (reversal g z) ^ (2 * m + 1) = -(ψ z ^ (2 * m + 1))`; integrating against `(κ x).map (reversal g) = κ x` gives `coeff (2 * m + 1) = -coeff (2 * m + 1)`, hence `coeff (2 * m + 1) = 0`. Pulling `κ x` back along the frame angle homeomorphism `S_x M ≃ₜ AddCircle (2 * π)` (`UnitTangent.exists_angleMeasure`) gives a probability measure `ρ_x` on `AddCircle (2 * π)` whose Fourier coefficients vanish for all `k > 0`. By Fourier uniqueness of probability measures on `AddCircle (2 * π)` (`GrassmannianEquidistribution.angularMeasure_eq_haar`), `ρ_x = AddCircle.haarAddCircle`, so `κ x = (angularLaw g x : Measure S)`.

### Step 5: Equality iff `ν = unnormalizedLiouville g`

Justification: By definition, `unnormalizedLiouville g = (area g).mass • (liouville g).toFiniteMeasure`, where `liouville g = mixture (areaProbability g) (angularLaw g)` has underlying measure `(areaProbability g : Measure M).bind (fun x ↦ (angularLaw g x : Measure S))` (`angularLaw g` is continuous into `ProbabilityMeasure S`, hence `x ↦ (angularLaw g x : Measure S)` is measurable and defines a Markov kernel `κ_L : Kernel M S`). Since `areaProbability g = (area g).mass⁻¹ • A₀` and `(area g).mass > 0`, scaling by `(area g).mass` gives `(unnormalizedLiouville g : Measure S) = A₀.bind κ_L`. Moreover, for every `x : M`, `UnitTangent.angularLaw_projection` gives `(κ_L x).map p = Measure.dirac x`, hence `∀ᵐ z ∂κ_L x, p z = x` (by evaluating at `{x}ᶜ`, which is measurable in T2 `M`).
- (`→`): If `J = bound`, Step 4 gives `∀ᵐ x ∂A₀, κ x = κ_L x`, so `ν = A₀.bind κ = A₀.bind κ_L = (unnormalizedLiouville g : Measure S)` by `Measure.bind_congr_right`.
- (`←`): If `ν = (unnormalizedLiouville g : Measure S)`, then both `κ` and `κ_L` are Markov kernels supported on fibres `p ⁻¹' {x}` whose bind with `A₀` equals `ν`. By the `compProd` / `condKernel_compProd` uniqueness proved in Step 1, `∀ᵐ x ∂A₀, κ x = κ_L x = (angularLaw g x : Measure S)`, so Step 4 gives `J = bound`.

## Lean correspondence

Frozen target `GrassmannianYangyang.angularMaximum` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularMaximum.lean` (fingerprint `n1:00000000b3503e8a`). Provider `GrassmannianYangyang.Provider.angularMaximum` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularMaximum.lean` (`layer: paper`) proves the even-Fourier deficit identity, sharp upper bound `J ≤ (2 / π) A_g`, and both equality characterizations natively using `GE-S4-sine` (`GrassmannianYangyang.sineSeries`), `GE-S2-disint` (`GrassmannianYangyang.disintegrationAdmissible`), `Measure.compProd`/`condKernel_compProd` uniqueness, and `AddCircle (2 * π)` Fourier uniqueness (no `Section04` wrappers).

Read-only original reference implementations:
- `GrassmannianEquidistribution.hasSum_sineAverage_self` (`formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AngularFourier.lean:80`)
- `GrassmannianEquidistribution.UnitTangent.meanSine_bound_and_rigidity` (`formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/FiberBound.lean:48`)
- `GrassmannianEquidistribution.SmoothMetric.angularEnergy_bound` (`formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:86`)

## Open issues

- [filled] Since frozen `GE-S2-disint` (`GrassmannianYangyang.disintegrationAdmissible`) is existential, Step 1 proves `A₀`-a.e. uniqueness of Markov fibre disintegrations directly via `Measure.compProd` (`Measure.ext_prod`) and `ProbabilityTheory.condKernel_compProd`, then uses it to transfer reversal invariance from the `GE-S2-disint` kernel `κ₀` to `κ` and to identify `κ =ᵐ[A₀] angularLaw g` in Step 5.



## Review log
- 2026-12-13 | reviewer: ctx_c3792182e845 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v3.md
- 2026-12-13 | reviewer: ctx_0c63ab00f792 | scope: expansion | verdict: fail | campaign/reviews/angular-expansion-v2.md
- 2026-12-13 | reviewer: ctx_43bdb77074ad | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v3.md
- 2026-12-13 | reviewer: ctx_7328e0897388 | scope: acceptance | verdict: pass | campaign/reviews/angular-acceptance-v1.md
