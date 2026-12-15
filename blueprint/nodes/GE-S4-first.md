---
id: GE-S4-first
kind: step
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:354-357"
package: angular
statement_inputs: [GE-D4-push, GE-D4-intersection, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse, GE-D1-region, GE-D4-chi, GE-D4-current]
proof_inputs: [GE-S4-short, GE-S4-fatou, GE-S4-diff]
owner: unassigned
interface_version: 2
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularLowerBound
lean_module: GrassmannianYangyang.Frozen.Paper.AngularLowerBound
lean_fingerprint: n1:00000000e1ce3674
provider_target: GrassmannianYangyang.Provider.angularLowerBound
provider_module: GrassmannianYangyang.Provider.Paper.AngularLowerBound
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-first: Intersection bounded by angular energy

## Statement

For ν in Proposition 4.3 divide the short-crossing estimate by s² to obtain the first inequality with the same conditional kernel as in the second.

Explicitly i(𝒞_g(ν),𝒞_g(ν))≤J.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D4-intersection](GE-D4-intersection.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. To prove `(currentIntersection action).2 D α α ≤ ENNReal.ofReal J` for any hyperbolic disk covering `(h, o, e, p, hp, deck, boundary, action)`, endpoint current `α` of `ν`, linked-pair fundamental domain `D`, and Markov disintegration `κ`: (1) prove `d x y = dist x y` via Hopf–Rinow and pick a short length `s > 0` satisfying `Short s` from the positive injectivity radius of compact `(M, g)`; (2) construct a measurable short parallel-transport map `T : M → S → S` satisfying `Transport T` explicitly on a finite smooth orthonormal frame cover using 90°-rotation along the unique short minimizing geodesic, with the global continuous curve `v : ℝ → S` built by gluing local frame normals across uniform grid intervals of length `δ = r_cov / 2` along the entire geodesic line; (3) combine `GE-S4-short` (`shortIdentity`), `GE-S4-fatou` (`crossingFatou`), and `GE-S4-diff` (`angularDifferentiation` composed with `ENNReal.continuous_ofReal`) to obtain `ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α ≤ ENNReal.ofReal (s ^ 2) * ENNReal.ofReal J`, then cancel `0 < ENNReal.ofReal (s ^ 2) < ⊤`.

### Step 1: Travel-time identity `d = dist`, connectedness of normal balls, and existence of `Short s`

Justification: Install `RiemannianBundle` from `g.toRiemannianMetric`, `g.continuous_metric`, and `MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M`. Since `M` is compact, `CompleteSpace M` holds (`completeSpace_iff_isComplete_univ.mpr isCompact_univ.isComplete`), so Hopf–Rinow (`TauCeti.Manifold.tfae_expDomain_eq_univ`) gives `expDomain 𝓘(ℝ, B) M x = univ` for every `x : M`.
- **`d x y = dist x y`**: For `d x y ≤ dist x y`, if `x = y` pick any unit vector `z` over `x` at `t = 0`; if `x ≠ y`, `TauCeti.Manifold.exists_riemannianExp_eq_and_norm_eq_dist` yields `v ∈ T_x M` with `riemannianExp 𝓘(ℝ, B) M x v = y` and `‖v‖ = dist x y > 0`, so normalizing `z := ‖v‖⁻¹ • v ∈ S` gives `p (Φ (dist x y) z) = y` (`UnitTangent.velocity_lift`, `riemannianExp_smul`), hence `d x y ≤ dist x y` by `csInf_le`. For `dist x y ≤ d x y`, any `t ≥ 0` and `z : S` with `p z = x` and `p (Φ t z) = y` give a `C¹` unit-speed geodesic curve `γ r := p (Φ r z)` (`UnitTangent.geodesic`, `UnitTangent.velocity_lift`), whose length is `Manifold.pathELength 𝓘(ℝ, B) γ 0 t = ENNReal.ofReal (t - 0)` (`TauCeti.Manifold.pathELength_eq_of_norm_curveVelocity_eq_one`), so `TauCeti.IsRiemannianManifold.dist_le_toReal_pathELength` yields `dist x y ≤ t`; taking `le_csInf` gives `dist x y ≤ d x y`. In particular `d` is continuous on `M × M`, `0 < d x y ↔ x ≠ y`, and every unit-speed geodesic satisfies `dist (p (Φ t₁ z)) (p (Φ t₂ z)) ≤ |t₁ - t₂|`.
- **`Short s` and connectedness of small balls**: Since `M` is compact, `TauCeti.Manifold.injectivityRadius_pos` yields `0 < injectivityRadius 𝓘(ℝ, B) M`, so choose `r₀ > 0` with `ENNReal.ofReal r₀ < injectivityRadius 𝓘(ℝ, B) M` and set `s := r₀ / 4 > 0` (so `r₀ > 3 * s`). For any `x : M` and `0 < ρ ≤ r₀`, `TauCeti.Manifold.isNormalDomain_ball_of_lt_injectivityRadiusAt` shows `Metric.ball (0 : TangentSpace 𝓘(ℝ, B) x) ρ` is a normal domain, so `riemannianExp 𝓘(ℝ, B) M x` is injective on `Metric.ball 0 ρ`. If `z, w : S` satisfy `p z = p w = x`, `a, b ∈ Ioo 0 r₀`, and `p (Φ a z) = p (Φ b w)`, then `riemannianExp x (a • z.val.snd) = riemannianExp x (b • w.val.snd)` (`UnitTangent.velocity_lift`, `riemannianExp_smul`) with `‖a • z.val.snd‖ = a < r₀` and `‖b • w.val.snd‖ = b < r₀`, so injectivity gives `a • z.val.snd = b • w.val.snd`, hence `a = b` and `z = w`. Thus `Short s` holds. Furthermore, for any `0 < ρ ≤ r₀` and `y : M`, `Metric.ball y ρ = riemannianExp 𝓘(ℝ, B) M y '' Metric.ball (0 : TangentSpace 𝓘(ℝ, B) y) ρ` (for `x ∈ Metric.ball y ρ`, `exists_riemannianExp_eq_and_norm_eq_dist` gives `v ∈ Metric.ball 0 ρ` mapping to `x`; conversely `d = dist` and radial length give `dist y (riemannianExp y v) ≤ ‖v‖ < ρ`), so `Metric.ball y ρ` is connected (`IsConnected.image`) as the continuous image of the convex nonempty ball `Metric.ball (0 : TangentSpace 𝓘(ℝ, B) y) ρ` (`Convex.isConnected`).

### Step 2: Construction of a measurable short parallel-transport map `T` satisfying `Transport T`

Justification: Cover compact `M` by finitely many open sets `(U i)_{i : Fin n}` carrying smooth local orthonormal frames `(e i, f i)` (`TauCeti.exists_isLocalFrameOn_orthonormal`). Let `r_inj > 0` satisfy `ENNReal.ofReal r_inj < injectivityRadius 𝓘(ℝ, B) M`. By compactness of `M` (`lebesgue_number_lemma_of_metric`), choose a Lebesgue number `λ > 0` such that every open ball `Metric.ball y λ` is contained in some `U i` (note: if some `U i = univ`, `Metric.ball y r_cov ⊆ U i` holds for every `y`, so we may handle `U i = univ` separately or take `V i := univ` when `(U i)ᶜ = ∅` and `V i := {y : M | r_cov < Metric.infDist y (U i)ᶜ}` otherwise). Set `r_cov := min (λ / 2) r_inj > 0`, `r := r_cov > 0`, and `δ := r_cov / 2 > 0`. By Step 1 (`d = dist` and `r_cov ≤ r_inj`), every ball `Metric.ball y r_cov` is connected.
- **Smooth unit initial velocity on `W := {(x, w) : M × S | 0 < d (p w) x ∧ d (p w) x < r}`**: Since `d = dist` is continuous (Step 1), `W` is open in `M × S`. For every `q : M`, `TauCeti.Manifold.isNormalDomain_ball_of_lt_injectivityRadiusAt` (using `injectivityRadius ≤ injectivityRadiusAt q`) gives `IsNormalDomain 𝓘(ℝ, B) M q (Metric.ball 0 r_inj)`, whose fields `subset_expDomain`, `injOn`, and `isLocalDiffeomorphOn` satisfy the hypotheses of `TauCeti.Manifold.isLocalDiffeomorphOn_prodMk_proj_riemannianExp` and `TauCeti.Manifold.injOn_prodMk_proj_riemannianExp` on the open tangent tube `Ω := {q : TangentBundle 𝓘(ℝ, B) M | ‖q.snd‖ < r_inj}` (with base set `univ`). Hence `(proj, riemannianExp)` is an injective local diffeomorphism on `Ω`, therefore a homeomorphism (in fact diffeomorphism) onto its open image, which contains `{(y, x) : M × M | dist y x < r_inj}` (by `exists_riemannianExp_eq_and_norm_eq_dist` from Step 1). Its continuous inverse maps `(p w, x)` to `⟨p w, ξ(x, w)⟩`, where `ξ(x, w) := riemannianLog (p w) (Metric.ball 0 r_inj) x ∈ T_{p w} M` satisfies `riemannianExp 𝓘(ℝ, B) M (p w) (ξ(x, w)) = x` and `‖ξ(x, w)‖ = dist (p w) x = d (p w) x > 0` for all `(x, w) ∈ W`. Normalizing gives the unique unit vector `z(x, w) := ‖ξ(x, w)‖⁻¹ • ξ(x, w) ∈ S` over `p w` with `p (Φ (d (p w) x) (z(x, w))) = x`, and `(x, w) ↦ z(x, w)` is continuous on all of `W`.
- **Local 90°-rotation `J i` and orientation-invariant endpoint map `T_W`**: For each `i : Fin n`, on the open set `p ⁻¹' U i`, define the continuous 90°-rotated unit vector `J i u := (-dot u (f i (p u))) • e i (p u) + (dot u (e i (p u))) • f i (p u) ∈ S` (coerced to `S` via its unit-norm proof). Then `p (J i u) = p u`, `dot (J i u) u = 0`, and `(u, J i u)` is an orthonormal basis of `T_{p u} M`. For each `i : Fin n`, define `V i := if (U i)ᶜ = ∅ then univ else {y : M | r_cov < Metric.infDist y (U i)ᶜ}`. Because `y ↦ Metric.infDist y (U i)ᶜ` is continuous (`Metric.continuous_infDist_pt`), every `V i` is open in `M`. Moreover: (i) if `y ∈ V i`, then `Metric.ball y r_cov ⊆ U i` (if `q ∈ Metric.ball y r_cov` were in `(U i)ᶜ`, then `Metric.infDist y (U i)ᶜ ≤ dist y q < r_cov`, contradiction); and (ii) `{V i}` covers `M` (given `y : M`, the Lebesgue number gives `i` with `Metric.ball y λ ⊆ U i`; if `(U i)ᶜ ≠ ∅`, every `q ∈ (U i)ᶜ` satisfies `λ ≤ dist y q`, so `r_cov ≤ λ / 2 < λ ≤ Metric.infDist y (U i)ᶜ`, hence `y ∈ V i`). Therefore the open sets `W i := {(x, w) ∈ W | p w ∈ V i}` form a finite open cover of `W`. For `(x, w) ∈ W i` with `L := d (p w) x < r_cov` and `z := z(x, w)`, define `T_i (x, w) := (dot w z) • Φ L z + (dot w (J i z)) • J i (Φ L z) ∈ S` (well-defined because `dist (p w) (p (Φ L z)) = L < r_cov`, so `p (Φ L z) ∈ Metric.ball (p w) r_cov ⊆ U i`). On overlaps `W i ∩ W j`, the relative orientation `y ↦ det_{(e i, f i)}(e j(y), f j(y)) ∈ {1, -1}` is continuous on the connected ball `Metric.ball (p w) r_cov ⊆ U i ∩ U j` (Step 1), hence constant (`±1`) on `Metric.ball (p w) r_cov`; thus `J j` equals either `+J i` or `-J i` at both `z` and `Φ L z`, so `(dot w (J j z)) • J j (Φ L z) = (dot w (J i z)) • J i (Φ L z)` and `T_i (x, w) = T_j (x, w)`. Hence `T_W : W → S` is well-defined and continuous on the open set `W` (`ContinuousOn` on each open `W i`).
- **Global continuous unit normal field `N : ℝ → S` and witness curve `v : ℝ → S`**: Fix `(x, w) ∈ W` with `p w ∈ V i₀`, `z := z(x, w)`, `L := d (p w) x < r_cov`, and `γ(t) := p (Φ t z)`. Since `γ` is unit-speed (`dist (γ t₁) (γ t₂) ≤ |t₁ - t₂|`, Step 1) and `δ = r_cov / 2`, for every `k : ℤ` and `t ∈ Icc (k * δ) ((k + 1) * δ)` we have `dist (γ (k * δ)) (γ t) ≤ δ < r_cov`, so `γ '' Icc (k * δ) ((k + 1) * δ) ⊆ Metric.ball (γ (k * δ)) r_cov`. By the Lebesgue-number property of `r_cov`, choose a chart index `idx : ℤ → Fin n` with `Metric.ball (γ (k * δ)) r_cov ⊆ U (idx k)` for every `k : ℤ`, choosing `idx 0 = i₀` (valid since `γ 0 = p w ∈ V i₀`). Define signs `σ : ℤ → ℝ` inductively from `σ 0 := 1`:
  - for `k ≥ 0`: `σ (k + 1) := σ k * dot (J (idx k) (Φ ((k + 1) * δ) z)) (J (idx (k + 1)) (Φ ((k + 1) * δ) z))`;
  - for `k ≤ 0`: `σ (k - 1) := σ k * dot (J (idx k) (Φ (k * δ) z)) (J (idx (k - 1)) (Φ (k * δ) z))`.
  Because `T_{γ(t)} M` is 2-dimensional, any two unit vectors orthogonal to `Φ t z` are `±` each other, so their inner product lies in `{1, -1}` and `u₂ = (dot u₁ u₂) • u₁`. By induction, `σ k ∈ {1, -1}` for all `k : ℤ`, and at every grid point `m * δ` (`m : ℤ`) the two adjacent signed local normals agree: `(σ (m - 1)) • J (idx (m - 1)) (Φ (m * δ) z) = (σ m) • J (idx m) (Φ (m * δ) z)`. Define `N : ℝ → S` globally by `N t := (σ ⌊t / δ⌋) • J (idx ⌊t / δ⌋) (Φ t z)`. On every closed interval `Icc (k * δ) ((k + 1) * δ)`, `N` agrees with the continuous map `t ↦ (σ k) • J (idx k) (Φ t z)` (at the right endpoint `(k + 1) * δ` by the grid compatibility identity); hence `N` is continuous at every interior point of `(k * δ, (k + 1) * δ)` and continuous from both left and right at every grid point `m * δ` (`continuousAt_iff_continuous_left_right`), so `Continuous N` holds on all of `ℝ`, with `p (N t) = p (Φ t z)`, `dot (N t) (Φ t z) = 0`, and `N 0 = J i₀ z`. On `[0, L]`, `γ([0, L]) ⊆ Metric.ball (p w) r_cov ⊆ U i₀`, so `t ↦ dot (N t) (J i₀ (Φ t z))` is a continuous `{1, -1}`-valued function on the connected interval `Icc 0 L` taking value `1` at `t = 0`, hence identically `1` on `Icc 0 L`; in particular `N L = J i₀ (Φ L z)`. Now define `v : ℝ → S` by the single global formula
  `v t := (dot w z) • Φ t z + (dot w (J i₀ z)) • N t` for all `t : ℝ`.
  Because `(Φ t z, N t)` is orthonormal at every `t : ℝ` and `(dot w z)^2 + (dot w (J i₀ z))^2 = 1`, `v` takes values in `S`, is continuous on all of `ℝ`, satisfies `v 0 = (dot w z) • z + (dot w (J i₀ z)) • J i₀ z = w`, `v L = (dot w z) • Φ L z + (dot w (J i₀ z)) • J i₀ (Φ L z) = T_W (x, w)`, and `∀ t : ℝ, p (v t) = p (Φ t z) ∧ dot (v t) (Φ t z) = dot w z`.
- **Measurability and `Transport T`**: Define `T x w := if 0 < d (p w) x ∧ d (p w) x < r then T_W (x, w) else w`. Since `W` is open (`MeasurableSet W`), `T_W` is continuous on `W`, and `(x, w) ↦ w` is continuous, `Function.uncurry T` is Borel measurable (`Measurable.piecewise`), `p w = x → T x w = w` (as `d x x = 0`), and for `0 < d (p w) x < r` the global curve `v` constructed above witnesses `Transport T`.

### Step 3: Combine `GE-S4-short`, `GE-S4-fatou`, and `GE-S4-diff` and cancel `s²`

Justification: Fix `s > 0` with `Short s` (Step 1) and `T` with `Transport T` (Step 2).
1. `GrassmannianYangyang.shortIdentity` (`GE-S4-short`, v2) applied directly to `(g, h, χ, hg, o, ν, hr, hi, hm, s, hs, e, p, hp, ..., deck, boundary, action, ..., α, hα, D)` yields `crossing = ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α`.
2. `GrassmannianYangyang.crossingFatou` (`GE-S4-fatou`) yields `crossing ≤ ENNReal.ofReal (s ^ 2) * liminf (fun ε ↦ ENNReal.ofReal (total (ν : Measure S) T ε)) (𝓝[>] 0)`.
3. `GrassmannianYangyang.angularDifferentiation` (`GE-S4-diff`, noting `IsFiniteMeasure (ν : Measure S)` holds automatically for `ν : FiniteMeasure S`) yields `Tendsto (total (ν : Measure S) T) (𝓝[>] 0) (𝓝 J)`. Composing with `ENNReal.continuous_ofReal` (`Continuous.continuousAt`) gives `Tendsto (fun ε ↦ ENNReal.ofReal (total (ν : Measure S) T ε)) (𝓝[>] 0) (𝓝 (ENNReal.ofReal J))`, hence `liminf (fun ε ↦ ENNReal.ofReal (total (ν : Measure S) T ε)) (𝓝[>] 0) = ENNReal.ofReal J` (`Tendsto.liminf_eq`).
4. Combining (1)–(3) gives `ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α ≤ ENNReal.ofReal (s ^ 2) * ENNReal.ofReal J`. Since `0 < s`, `ENNReal.ofReal (s ^ 2) ≠ 0` and `ENNReal.ofReal (s ^ 2) ≠ ⊤`, so cancelling `ENNReal.ofReal (s ^ 2)` (`ENNReal.mul_le_mul_iff_right`) yields `(currentIntersection action).2 D α α ≤ ENNReal.ofReal J`.

## Lean correspondence

Frozen target v2 (`a105`) `GrassmannianYangyang.angularLowerBound` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean` (fingerprint `n1:00000000e1ce3674`), using the canonical `currents` auxiliary hyperbolic disk covering `(h, o, e, p, hp, deck, boundary, action)` matching `GE-S4-short` v2, `GE-S4-crofton`, and `GE-P4.3`. Provider `GrassmannianYangyang.Provider.angularLowerBound` is implemented in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularLowerBound.lean` (`layer: paper`), supported by `formalization_Yangyang/GrassmannianYangyang/Library/Angular/TangentFrames.lean`, assembling `GrassmannianYangyang.shortIdentity` (`GE-S4-short`), `GrassmannianYangyang.crossingFatou` (`GE-S4-fatou`), and `GrassmannianYangyang.angularDifferentiation` (`GE-S4-diff`) with zero `sorry`s in either module (`sorryAx` solely from the three statement-frozen `currents` inputs of `GE-S4-short`).

## Open issues

- [filled] Steps 1–2 explicitly prove `d = dist` via Hopf–Rinow, connectedness of small normal balls, and the internal witnesses `s > 0` (`Short s` from `injectivityRadius_pos`) and measurable `T` (`Transport T` via 90°-rotation in local orthonormal frames glued over open balls, with a global continuous unit normal field `N : ℝ → S` built by inductive sign-matching across uniform grid intervals `[k * δ, (k + 1) * δ]` along the entire geodesic line) needed to instantiate `GE-S4-short`, `GE-S4-fatou`, and `GE-S4-diff`.



## Review log
- 2026-12-13 | reviewer: ctx_c3792182e845 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v3.md
- 2026-12-13 | reviewer: ctx_0c63ab00f792 | scope: expansion | verdict: fail | campaign/reviews/angular-expansion-v2.md
- 2026-12-13 | reviewer: ctx_43bdb77074ad | scope: expansion | verdict: fail | campaign/reviews/angular-expansion-v3.md
- 2026-12-13 | reviewer: ctx_014c138374af | scope: statement | verdict: pass | campaign/reviews/angular-statement-v4.md
- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v4.md
- 2026-12-14 | reviewer: ctx_aa6c3ba623d5 | scope: acceptance | verdict: pass | campaign/reviews/angular-acceptance-v2.md
