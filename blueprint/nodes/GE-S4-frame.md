---
id: GE-S4-frame
kind: step
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:325-340"
package: angular
statement_inputs: [GE-D1-angle, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-region, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularFrameError
lean_module: GrassmannianYangyang.Frozen.Paper.AngularFrameError
lean_fingerprint: n1:000000008fc4af1d
provider_target: GrassmannianYangyang.Provider.angularFrameError
provider_module: GrassmannianYangyang.Provider.Paper.AngularFrameError
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-frame: Remove short parallel transport

## Statement

Uniform ball mass is 1+O(ε²). With finitely many compactly supported frame cutoffs the angle error is O(ε) uniformly, hence the integrated error tends to zero using the area marginal.

The integrated error replacing short parallel transport by common chart angles tends to zero uniformly over conditional probability kernels for the fixed metric.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-angle](GE-D1-angle.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Install the Riemannian bundle and Riemannian metric space `TauCeti.MetricSpace.ofRiemannianMetric` on compact connected `M`. (1) Identify the geodesic-infimum function `d x y` with `dist x y`. (2) Obtain the uniform ball area expansion `|(∫ y, ball ε x y ∂A₀) - 1| ≤ C₀ ε²` via TauCeti's Günther lower bound and Bishop–Ricci upper bound in dimension 2 with uniform curvature bound `Λ` and elementary `cos`/`cosh` quadratic error bounds. (3) Construct a finite open cover `(U i)_{i : Fin n}` by smooth local orthonormal frames `(e i, f i)` (`TauCeti.exists_isLocalFrameOn_orthonormal`), a subordinate smooth partition of unity `φ`, compact collars `tsupport (φ i) ⊆ interior (K i) ⊆ K i ⊆ U i`, and positive margin `r ≤ min r_cov r_T`. (4) Bound the angle error `|angular i z w - sine z (T (p z) w)| ≤ C d (p z) (p w)` using the smooth geodesic-velocity frame-rotation ODE (controlled by the smooth spin 1-form on `K i`) together with connectedness sign-constancy of the continuous normal component of the `Transport T` curve `v`. (5) Integrate the weighted pointwise bound against any finite `ρ` with `ρ.map p = A₀` using `integral_map` and the uniform ball mass bound `≤ 2`.

### Step 1: Identify `d x y` with the Riemannian distance `dist x y`

Justification: Install `RiemannianBundle` from `g.toRiemannianMetric` and `MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M` (which keeps the topology definitionally equal to the manifold topology on compact connected Hausdorff `M`). For any `x, y : M`: (a) if `t ≥ 0` and `z : S` satisfy `p z = x` and `p (Φ t z) = y`, then `γ s := p (Φ s z)` is a smooth unit-speed geodesic (`UnitTangent.geodesic`, `UnitTangent.velocity_lift`) with `pathELength 𝓘(ℝ, B) γ 0 t = ENNReal.ofReal t`, so `TauCeti.Manifold.dist_le_toReal_pathELength` gives `dist x y ≤ t`; (b) conversely, if `x = y`, any unit vector `z : S` over `x` (which exists since `finrank ℝ B = 2`) witnesses `t = 0 = dist x y`, while if `x ≠ y`, compactness gives completeness (`expDomain = univ`), so `TauCeti.Manifold.exists_riemannianExp_eq_and_norm_eq_dist` provides `v ∈ T_x M` with `exp_x v = y` and `‖v‖ = dist x y > 0`, and `z := ‖v‖⁻¹ • v ∈ S` satisfies `p (Φ (dist x y) z) = exp_x v = y` (`riemannianExp_smul`). Hence `d x y = dist x y` for all `x, y : M`. In particular `d` is symmetric and continuous, `{y | d x y < ε} = Metric.ball x ε`, and for `ε > 0`, `∫ y, ball ε x y ∂A₀ = A₀.real (Metric.ball x ε) / (π * ε ^ 2)`.

### Step 2: Uniform ball area expansion `1 + O(ε²)` via Günther and Bishop–Ricci

Justification: By `TauCeti.Manifold.injectivityRadius_pos`, choose `r_inj > 0` with `ENNReal.ofReal r_inj < injectivityRadius 𝓘(ℝ, B) M`, so for every `x : M` and `0 < ε ≤ r_inj`, `Metric.ball (0 : TangentSpace 𝓘(ℝ, B) x) ε` is a normal domain (`isNormalDomain_ball_of_lt_injectivityRadiusAt`). By `continuous_scalarCurvature` and `exists_bound_abs_ricciTensor_unit_of_isCompact` on compact `M`, choose `Λ > 0` such that `|scalarCurvature x / 2| ≤ Λ` (hence sectional curvature `≤ Λ` by `hasSectionalCurvatureAt_scalarCurvature_div_two` in dimension 2) and `ricciTensor x v v ≥ -Λ * ‖v‖²` for all `x, v`. Set `ε₀ := min r_inj (min (π / √Λ) (1 / √Λ)) > 0`. For every `x : M` and `ε ∈ Ioo 0 ε₀`, `EuclideanSpace.volume_ball` gives `volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) 1) = ENNReal.ofReal π`; `guenther_of_sectionalCurvature_le` (with `κ = Λ`, `n = 2`, `modelBallVolume_two_dim_of_pos`) gives `2 * ((1 - Real.cos (√Λ * ε)) / Λ) * π ≤ A₀.real (Metric.ball x ε)`; and `IsNormalDomain.riemannianVolume_ball_le_model_of_ricci` (with `κ = -Λ`, `n = 2`, `modelBallVolume_two_dim_of_neg`) gives `A₀.real (Metric.ball x ε) ≤ 2 * ((Real.cosh (√Λ * ε) - 1) / Λ) * π`. Using the elementary bounds `u ^ 2 / 2 - u ^ 4 / 24 ≤ 1 - Real.cos u` (for all `u`) and `Real.cosh u - 1 ≤ u ^ 2 / 2 + u ^ 4 / 12` (for `|u| ≤ 1`) at `u = √Λ * ε ∈ (0, 1]`, dividing by `π * ε ^ 2` gives `1 - (Λ / 12) * ε ^ 2 ≤ ∫ y, ball ε x y ∂A₀ ≤ 1 + (Λ / 6) * ε ^ 2`, hence `|(∫ y, ball ε x y ∂A₀) - 1| ≤ (Λ / 6) * ε ^ 2` uniformly in `x`.

### Step 3: Finite smooth orthonormal frame cover, partition of unity, and collars `K i`

Justification: For each `x₀ : M`, `TauCeti.exists_isLocalFrameOn_orthonormal` produces an open neighborhood `U_x₀ ∋ x₀` and a smooth orthonormal frame `u : Fin (finrank ℝ B) → Π x, TangentSpace 𝓘(ℝ, B) x` on `U_x₀`; reindex to `Fin 2` via `finCongr Fact.out`. Compactness of `M` extracts a finite open cover `(U i)_{i : Fin n}`. Define `e i, f i : M → S` using `u i 0 x` and `u i 1 x` for `x ∈ U i` (unit norm from `Orthonormal.norm_eq_one`, smooth on `U i`) and arbitrary unit vectors outside `U i`. Apply `SmoothPartitionOfUnity.exists_isSubordinate` to `isClosed_univ` and `U` to obtain smooth `φ : Fin n → M → ℝ` with `0 ≤ φ i x`, `∑ i, φ i x = 1`, `tsupport (φ i) ⊆ U i`, and `IsCompact (tsupport (φ i))`. For each `i : Fin n`, compactness of `tsupport (φ i)` inside open `U i` in the compact metric space `M` yields a positive radius `r_i > 0` such that the closed collar `K i := Metric.cthickening (r_i / 2) (tsupport (φ i))` (or finite union of closed balls around `tsupport (φ i)`) is compact, satisfies `tsupport (φ i) ⊆ interior (K i) ⊆ K i ⊆ U i`, and `∀ x ∈ tsupport (φ i), ∀ y, d x y < r_i / 2 → y ∈ K i`. Let `r_cov := min_i (r_i / 2) > 0` and `r := min r_cov r_T > 0`, where `r_T > 0` is the witness radius from `Transport T`.

### Step 4: Uniform `O(d(p z, p w))` angle error for short parallel transport

Justification: On each `U i`, define the smooth spin coefficients `spin_i 0 x := ⟪(f i x).val.snd, D (e i) x (e i x)⟫` and `spin_i 1 x := ⟪(f i x).val.snd, D (e i) x (f i x)⟫` (using the Levi-Civita covariant derivative, smooth on `U i`). By compactness of `K i`, choose `M_i ≥ 0` bounding `|spin_i 0 x| + |spin_i 1 x| ≤ M_i` on `K i`, and set `C := max 1 (max_i M_i) > 0`. Fix `i : Fin n` and `z, w : S` with `p z ∈ tsupport (φ i)` and `L := d (p z) (p w) < r`.
- If `p z = p w` (`L = 0`), `Transport T` gives `T (p z) w = w`; in the orthonormal basis `(e i (p z), f i (p z))` of `T_{p z} M`, Lagrange's identity `(z_e w_e + z_f w_f)^2 + (z_e w_f - z_f w_e)^2 = 1` gives `angular i z w = √(1 - dot z w ^ 2) = sine z (T (p z) w)`, so the error is `0 ≤ C * 0`.
- If `p z ≠ p w` (`0 < L < r`), symmetry of `d` gives `d (p w) (p z) = L < r_T`, so `Transport T` gives `z₀ : S` and continuous `v : ℝ → S` with `p z₀ = p w`, `p (Φ L z₀) = p z`, `v 0 = w`, `v L = T (p z) w`, and `∀ t, p (v t) = p (Φ t z₀) ∧ dot (v t) (Φ t z₀) = dot w z₀`. For every `t ∈ Icc 0 L`, `d (p z) (p (Φ t z₀)) ≤ L - t < r_cov` (by Step 1 along the reversed segment of length `L - t`), so `γ t := p (Φ t z₀) ∈ K i ⊆ U i`. Set `a t := dot (Φ t z₀) (e i (γ t))` and `b t := dot (Φ t z₀) (f i (γ t))`. Differentiating via `IsMetricCompatible.hasDerivAt_inner_alongCurve`, the geodesic equation `alongCurve cov γ γ' = 0`, and the 2D frame derivative identities `D_v e_i = ω_i(v) f_i`, `D_v f_i = -ω_i(v) e_i` gives `a' t = ω_i(γ' t) b t` and `b' t = -ω_i(γ' t) a t` with `|ω_i(γ' t)| = |a t * spin_i 0 (γ t) + b t * spin_i 1 (γ t)| ≤ M_i`. By the mean value theorem (`Convex.norm_image_sub_le_of_norm_deriv_le` on `Icc 0 L`), `√((a L - a 0)^2 + (b L - b 0)^2) ≤ M_i * L`. Next define the continuous unit normal `n t := (-b t) • e i (γ t) + (a t) • f i (γ t)` and continuous scalar `s t := ⟪(v t).val.snd, n t⟫` on `Icc 0 L`. Since `(γ' t, n t)` is an orthonormal basis of `T_{γ t} M` and `c := dot w z₀ = dot (v t) (Φ t z₀)` is constant, `(s t)^2 = 1 - c^2` for all `t ∈ Icc 0 L`. Connectedness of `Icc 0 L` (`isPreconnected_Icc`) forces `s L = s 0`. Hence the frame coordinates `(u_e t, u_f t) := (c * a t - s 0 * b t, c * b t + s 0 * a t)` of `v t` satisfy `√((u_e L - u_e 0)^2 + (u_f L - u_f 0)^2) = √((a L - a 0)^2 + (b L - b 0)^2) ≤ M_i * L`. Finally, `sine z (T (p z) w) = |z_e u_f L - z_f u_e L|` and `angular i z w = |z_e u_f 0 - z_f u_e 0|`, so the reverse triangle inequality and Cauchy–Schwarz give `|angular i z w - sine z (T (p z) w)| ≤ 1 * M_i * L ≤ C * d (p z) (p w)`.

### Step 5: Uniform integrated error over all finite `ρ` with `ρ.map p = A₀`

Justification: Fix `δ > 0` and choose `ε_δ := min (min r ε₀) (min (1 / √(2 * C₀ + 1)) (δ / (2 * C * A₀.real univ + 1))) > 0` (where `C₀ = Λ / 6` from Step 2). Take any `ε ∈ Ioo 0 ε_δ` and any finite measure `ρ` on `S` with `ρ.map p = A₀`. Whenever `d (p z) (p w) < ε < r`, every `i` with `φ i (p z) > 0` has `p z ∈ tsupport (φ i)` and `p w ∈ U i`, so multiplying Step 4 by `φ i (p z) ≥ 0` and summing over `i : Fin n` (`∑ i, φ i (p z) = 1`) gives `|F z w - sine z (T (p z) w)| ≤ C * ε`. Both `kernel T ε` and `ball ε (p z) (p w) * F z w` are bounded and jointly Borel measurable (masking `angular i` to `p ⁻¹' U i` changes nothing on `{d (p z) (p w) < ε}` for `ε < r`), hence integrable against `ρ` and `ρ.prod ρ`. Integrating in `w` then `z` and applying `integral_map` twice via `ρ.map p = A₀` yields
`|total ρ T ε - ∫ z, ∫ w, ball ε (p z) (p w) * F z w ∂ρ ∂ρ| ≤ C * ε * ∫ z, ∫ w, ball ε (p z) (p w) ∂ρ ∂ρ = C * ε * ∫ x, (∫ y, ball ε x y ∂A₀) ∂A₀`.
By Step 2 and `C₀ * ε ^ 2 ≤ 1`, `∫ y, ball ε x y ∂A₀ ≤ 2` for all `x : M`, so the right-hand side is at most `2 * C * A₀.real univ * ε < δ`, uniformly in `ρ`.

## Lean correspondence

Frozen target `GrassmannianYangyang.angularFrameError` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean` (fingerprint `n1:000000008fc4af1d`). Provider `GrassmannianYangyang.Provider.angularFrameError` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularFrameError.lean` (`layer: paper`) proves the uniform `1 + O(ε²)` ball area expansion via TauCeti's Günther and Bishop–Ricci comparison theorems, constructs the finite smooth orthonormal frame cover and partition of unity, bounds the short parallel-transport angle error via the frame-rotation ODE and connectedness sign-constancy (addressing expansion review findings F1 and F2), and proves the uniform integrated error bound over all finite measures with `A₀` marginal.

## Open issues

- [filled] The source's normal-coordinate area expansion `1 + O(ε²)` is established uniformly on compact `M` via TauCeti's Günther lower bound and Bishop–Ricci upper bound in dimension 2 with elementary `cos`/`cosh` quadratic error bounds.
- [filled] Because `Transport T` supplies continuity rather than differentiability of `v`, Step 4 bounds the frame angle error via the smooth geodesic-velocity frame-rotation ODE combined with connectedness sign-constancy of the normal component of `v`.



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: fail | campaign/reviews/angular-statement-v1.md
- 2026-12-13 | reviewer: ctx_5850d6ea4704 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v2.md
- 2026-12-13 | reviewer: ctx_703328e9863c | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v1.md
- 2026-12-13 | reviewer: ctx_7328e0897388 | scope: acceptance | verdict: pass | campaign/reviews/angular-acceptance-v1.md
