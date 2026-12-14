# Currents · `GE-S4-densityBox` expansion review v1

## Provenance

- **Reviewer**: `antigravity` / Gemini 4 Neon (Medium), effort `default`
- **Role / Stage**: `reviewer` / `expansion` (independent; authored nothing in `currents`)
- **Task / Dispatch**: `task_ba3a2365dc9c` / `ctx_d8931ecadc97`
- **Orca Session**: `orca_session_id:f1eb9d67-268a-465b-b806-ae7ef1937dcf`
- **Terminal Handle**: `structworker_c21af6f8-c6bb-4106-afb1-f72f9df3d407`
- **Date**: 2026-12-14
- **Candidate Commit**: `5242bfbcab490580e5417a2ae685f92d63cd4171` (`Expand the Liouville crossing flow-box proof` on `formalize-thm11`, contained in main HEAD `a4461fafd937b20e6f42b5bef04859a789c9bf51`)
- **Delivery targets**: assigning lead via Task `task_ba3a2365dc9c`, Lead 6 `dispatch:ctx_e7f43c5d0ffd`, and independent copy to intake `dispatch:ctx_6b3063b291d6` (fallback paper coordinator Run `run:run_cef001381d97`).

## Summary Verdict

| Node | Declaration | Scope | Verdict |
| --- | --- | --- | --- |
| `GE-S4-densityBox` | `GrassmannianYangyang.liouvilleCrossingFlowBox` | `expansion` | **PASS** |

## Candidate and Mechanical Receipts

Candidate file hashes (computed by `campaign_ops.py receipt-hashes --commit 5242bfbcab490580e5417a2ae685f92d63cd4171 blueprint/nodes/GE-S4-densityBox.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingFlowBox.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UnnormalizedLiouville.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean paper/sections/04-currents.tex`; `git diff 5242bfbcab490580e5417a2ae685f92d63cd4171 -- blueprint/nodes/GE-S4-densityBox.md` was empty before appending the verdict line):

```text
commit 5242bfbcab490580e5417a2ae685f92d63cd4171
sha256 9d456eabbc0583dd2c95bc38e1e01c563b1cc310d3905d3cc422d7774975ea3b  blueprint/nodes/GE-S4-densityBox.md
sha256 338f094b7c60167d5751675c5156b479e34bbb93f92647101c0a980549842841  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingFlowBox.lean
sha256 55a618735ee158d2117a3dce81f78f0ab1e206684361077ebcfc213470df91e8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UnnormalizedLiouville.lean
sha256 f477db97732cd66b1548dc0b2c0dc9dfa0ced2880e1467b0b2cf06598e5bd6a3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
```

Mechanical checks run:

1. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S4-densityBox` — exit code `0`:
   `ok GE-S4-densityBox: Proof layout as the sketch gate requires`
2. `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --no-build --check-names ../blueprint/nodes/GE-S4-densityBox.md` — exit code `0`:
   `OK ../blueprint/nodes/GE-S4-densityBox.md: 2 name(s) resolved, 0 unresolved`
   `OK check-names: 1 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved`
3. `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --no-build --review GE-D4-mass` and `--review GE-D4-push` — both exited `0` (`[statement checked]`, consumer-uses elaborated downstream).
4. Inspected frozen Lean modules and underlying reuse definitions in `formalization_Yangyang/GrassmannianYangyang/Frozen/` (`LiouvilleCrossingFlowBox.lean`, `UnnormalizedLiouville.lean`, `EndpointCurrent.lean`, `Area.lean`, `GeodesicFlow.lean`, `UnitSphere.lean`, `BaseProjection.lean`, `SmoothMetric.lean`), `formalization/GrassmannianEquidistribution/` (`Paper/Definitions/Measures/Liouville.lean`, `Paper/Definitions/Measures/Borel.lean`, `Paper/Definitions/Geometry/SmoothMetric.lean`, `Geometry/Manifold/Riemannian/UnitTangent.lean`, `UnitTangent/Circle.lean`, `UnitTangent/AngularLaw.lean`, `MeasureTheory/Measure/Mixture.lean`), and `TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean`.

## Step-by-Step Mathematical and Lean-Interface Review

### Step 1: Construct the section and a smooth local angle coordinate — **PASS**

- On `Q = (a, b) × ((0, 2π) \ {π})`, the hypotheses on `tangent` and `normal` give unit tangent vectors `u, n : TangentSpace 𝓘(ℝ, B) (p (arc s))` with `g.inner (p (arc s)) u n = 0` in a 2-dimensional inner product space (`Fact (finrank ℝ B = 2)`). Thus `cos θ • u + sin θ • n` has unit norm and defines `σ(s, θ) ∈ P`, with `u, n` uniquely determined by `TotalSpace.mk_inj`. Extending `σ` off `Q` by the phase at `((a + b)/2, π/2) ∈ Q` (valid since `a < b`) matches the existential quantifier `∃ σ : (ℝ × ℝ) → P` in `GrassmannianYangyang.liouvilleCrossingFlowBox`.
- Applying Gram–Schmidt for `g` to the coordinate frame of a smooth chart at `p(α(s₀))` produces a smooth local orthonormal frame `(E₁, E₂)`. Since `p ∘ arc` is `ContMDiffOn` of order `∞` on the open interval `(a, b)` and `T(s) = (p ∘ α)'(s)`, `T` is smooth in this frame near `s₀`.
- The continuous unit orthogonal normal `N` satisfies `g(N(s), J T(s)) ∈ {-1, 1}` where `J T` is the positive quarter-turn of `T` in `(E₁, E₂)`. Continuity on a small connected interval around `s₀` forces this sign to be constant, so `N = ± J T` is smooth near `s₀`.
- Choosing an open angular interval of length `< 2π` around the frame angle of `σ(q₀)` gives a smooth local inverse to the circle parametrization for the real angle readout `β`.

### Step 2: Identify the local phase measure in these coordinates — **PASS**

- Since `hp : IsCoveringMap p`, there is an open sheet `W ⊆ disk` containing `α(s₀)` on which `p` is a homeomorphism onto the open set `p '' W`. The projection `z ↦ z.val.2` restricts to a homeomorphism from `{z : P | z.val.1 ∈ W}` onto `baseProjection g ⁻¹' (p '' W)`.
- Checked against `GE-D4-push` (`GrassmannianYangyang.endpointCurrent`, printed by `--review`): `(endpointCurrent g p hp).1 (unnormalizedLiouville g) (ν.map Subtype.val)` asserts `((ν.map Subtype.val).restrict (W ×ˢ univ)).map Prod.snd = (unnormalizedLiouville g : Measure (UnitSphere g)).restrict (baseProjection g ⁻¹' (p '' W))`. For any Borel `S ⊆ {z : P | z.val.1 ∈ W}`, injectivity of `z ↦ z.val.2` on that sheet yields `ν(S) = (unnormalizedLiouville g)(π₂(S))` exactly.
- Checked against `GE-D4-mass` (`GrassmannianYangyang.unnormalizedLiouville`, printed by `--review`) and its underlying definitions `SmoothMetric.liouville`, `SmoothMetric.area`, `SmoothMetric.area_ne_zero`, `UnitTangent.angularLaw_eq`, and `TauCeti.riemannianVolume`:
  - `unnormalizedLiouville g = (area g).mass • (liouville g).toFiniteMeasure`, where `liouville g = mixture g.areaProbability g.angular` and `g.areaProbability = g.area.normalize`. Multiplying by `(area g).mass ≠ 0` cancels the area normalization, leaving `(g.area : Measure M).bind (fun x ↦ (g.angular x : Measure (UnitSphere g)))`.
  - By `UnitTangent.angularLaw_eq`, `g.angular x` equals `framedLaw` for the smooth local orthonormal frame `(E₁(x), E₂(x))` of Step 1, which pushes forward `AddCircle.haarAddCircle` (locally `dβ / (2π)` on any injective open interval of length `< 2π`).
  - Relative to an orthonormal basis of the model space `B`, `TauCeti.riemannianVolume` has chart density `√(det G(x))` with respect to 2D Lebesgue measure, giving smooth positive product chart density `√(det G(x)) / (2π)` in `(x, β)`.

### Step 3: Compute the derivative at time zero and obtain an injective box — **PASS**

- By continuity of `σ` on `Q` and joint continuity of `Φ : Flow ℝ P`, `Ψ(s, θ, u) = Φ_u(σ(s, θ))` stays in the sheet `W` and the base-and-angle chart on an open neighborhood of `(s₀, θ₀, 0)` (also shrunk inside the Step 1 smoothness interval for `N`).
- Because `(Φ u z).val.2 = geodesicFlow g u z.val.2` and `UnitTangent.smooth_sprayFlow` is smooth, the coordinate map `F(s, θ, u) = (x(s, θ, u), β(s, θ, u))` is smooth on this neighborhood.
- At `u = 0`: `∂x/∂s = Dχ(T)`, `∂x/∂θ = 0`, and `∂x/∂u = Dχ(cos θ • T + sin θ • N)` (using `UnitTangent.geodesic` / `UnitTangent.velocity_lift`). For fixed `s`, `(T(s), N(s))` differs from `(E₁, E₂)` by an element of `O(2)`, so `∂β/∂θ = ±1`.
- Expanding the `3 × 3` determinant along the `θ`-column gives `|det DF(s, θ, 0)| = |sin θ| · |det A|` where `A = [Dχ(T), Dχ(N)]`. Orthonormality gives `Aᵀ G A = I₂`, so `√(det G) |det A| = 1`, hence `|det DF(s, θ, 0)| · √(det G) = |sin θ|`.
- On `Q`, `sin θ₀ ≠ 0`, so `DF(s₀, θ₀, 0)` is invertible. The inverse function theorem gives an open neighborhood where `F` is injective; choosing an open box `V × (-ε, ε)` with `q₀ ∈ V ⊆ Q` and `ε > 0` inside both neighborhoods gives `InjOn F (V × (-ε, ε))`, hence `InjOn Ψ (V × (-ε, ε))`.

### Step 4: Pull back the volume on all Borel subsets of the box — **PASS**

- `V × (-ε, ε)` is open in `ℝ² × ℝ` (hence Polish). `P` is a closed subtype of `disk × UnitSphere g` (`disk` open in `ℂ`, `UnitSphere g` compact Hausdorff second-countable via `sphere_compact` and `sphereSecondCountable`), hence Polish. Lusin–Souslin therefore yields Borel measurability of `Ψ[D]` and `F[D]` for every Borel `D ⊆ V × (-ε, ε)`.
- Combining Step 2's sheet identity and coordinate density with the change-of-variables formula for the smooth injective map `F` gives `ν(Ψ[D]) = ∫⁻_D f`, with continuous finite-valued density `f(z) = ENNReal.ofReal (|det DF(z)| · √(det G((F z).1)) / (2π))` on the box (extended by `0` outside). By Step 3, `f(s, θ, 0) = ENNReal.ofReal (|sin θ| / (2π))` for all `(s, θ) ∈ V`.

### Step 5: Transport the density along the time coordinate — **PASS**

- For any `r ∈ ℝ` and `Tᵣ(s, θ, u) = (s, θ, u + r)`, `Flow.map_add` gives `Ψ ∘ Tᵣ = Φ_r ∘ Ψ` on the open overlap `Oᵣ = B ∩ Tᵣ⁻¹(B)`.
- For every Borel `D ⊆ Oᵣ`, `Φ_r` invariance and invertibility (`Φ_{-r}⁻¹(Ψ[D]) = Φ_r(Ψ[D]) = Ψ[Tᵣ D]`) give `ν(Ψ[Tᵣ D]) = ν(Ψ[D])`. Step 4 and translation invariance of Lebesgue measure then give `∫⁻_D (f ∘ Tᵣ) = ∫⁻_D f` for all Borel `D ⊆ Oᵣ`.
- Since `f` and `f ∘ Tᵣ` are continuous and finite-valued on `Oᵣ`, they are locally bounded (hence σ-finite density / integrable on compact subsets of `Oᵣ`), so agreement of set integrals on all Borel `D ⊆ Oᵣ` gives `f =ᵐ f ∘ Tᵣ` on `Oᵣ`, and continuity upgrades this to pointwise equality everywhere on `Oᵣ`.
- For each `(s, θ, u) ∈ V × (-ε, ε)`, taking `r = u` at `(s, θ, 0) ∈ O_u` yields `f(s, θ, u) = f(s, θ, 0)`.

### Step 6: Evaluate a Borel rectangle — **PASS**

- For Borel `A ⊆ V` and Borel `J ⊆ (-ε, ε)`, `A × J` is Borel in the box, so `Ψ[A × J]` is Borel by Step 4. Substituting Step 5 (`f(s, θ, u) = ENNReal.ofReal (|sin θ| / (2π))`) into Step 4 and applying Tonelli on `(ℝ × ℝ) × ℝ` factors out `(volume : Measure ℝ) J`, yielding the exact `ENNReal` identity of `GrassmannianYangyang.liouvilleCrossingFlowBox`.

## Source Correspondence, Reuse-Map Citations, and Non-Blocking Notes

- **Source correspondence (`paper/sections/04-currents.tex:130-143`)**: Faithful to the unnormalized Liouville measure `dL_g = dA_g dθ/(2π)` and flow-contraction density `|sin θ|/(2π)` before orientation folding (which stays in `GE-S4-densityAngle`). No orientation or no-conjugate-points hypothesis is needed or used.
- **Proof inputs & reuse citations**: `proof_inputs: []` is accurate; the proof uses only the frozen statement inputs (`GE-D4-mass`, `GE-D4-push`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-sphere`, and transitively `GE-D1-area` / `GE-D1-liouville`) plus standard Mathlib/TauCeti results (Gram–Schmidt, IFT, Lusin–Souslin, change of variables, Tonelli, `TauCeti.riemannianVolume`, `UnitTangent.angularLaw_eq`, `UnitTangent.smooth_sprayFlow`, `UnitTangent.geodesic`). All Lean-correspondence remarks match the actual frozen declaration and library types.
- **Non-blocking sketch notes**:
  1. In `GE-S4-densityBox.md`, `Source correspondence` explicitly records that the source leaves the coordinate determinant, Borel image argument, and time-zero-to-strip extension implicit and that Steps 3–5 fill them, while `## Open issues` is empty; Lead 6 may optionally mirror those three filled items as `- [filled]` bullets under `## Open issues` for blueprint-template completeness.
  2. In Step 5's Lean formalization, when deducing `f =ᵐ f ∘ Tᵣ` on `Oᵣ` from `setLIntegral` equality on Borel subsets, remember to supply σ-finiteness of `(volume.restrict Oᵣ).withDensity f` (from continuity and finiteness of `f` on `Oᵣ`) or contradict a pointwise inequality directly on a bounded open ball where `f < c < f ∘ Tᵣ` for finite `c`.

## What Was Not Checked

- No Lean proof sketch or provider file exists yet; compilation, proof bodies, and axiom closure (`--lean`, `--deep`) were not checked.
- Downstream `GE-S4-densityAngle` proof integration was not re-checked beyond verifying that `GE-S4-densityBox` supplies the exact flow-box interface consumed by `GE-S4-densityAngle` Step 1–2.
