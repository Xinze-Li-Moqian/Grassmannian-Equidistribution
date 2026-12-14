---
id: GE-S4-first
kind: step
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:354-357"
package: angular
statement_inputs: [GE-D4-push, GE-D4-intersection, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse, GE-D1-region, GE-D4-chi, GE-D4-current]
proof_inputs: [GE-S4-short, GE-S4-fatou, GE-S4-diff]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularLowerBound
lean_module: GrassmannianYangyang.Frozen.Paper.AngularLowerBound
lean_fingerprint: n1:0000000014975a2d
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

Outline. To prove `(currentIntersection act).2 D α α ≤ ENNReal.ofReal J` for any hyperbolic disk model `(q, hq, A, Bdy, act)`, endpoint current `α` of `ν`, linked-pair fundamental domain `D`, and Markov disintegration `κ`: (1) pick a short length `s > 0` satisfying `Short s` from the positive injectivity radius of compact `(M, g)`; (2) construct a measurable short parallel-transport map `T : M → S → S` satisfying `Transport T` explicitly on a finite smooth orthonormal frame cover using 90°-rotation along the unique short minimizing geodesic; (3) combine `GE-S4-short` (`shortIdentity`), `GE-S4-fatou` (`crossingFatou`), and `GE-S4-diff` (`angularDifferentiation` composed with `ENNReal.continuous_ofReal`) to obtain `ENNReal.ofReal (s ^ 2) * (currentIntersection act).2 D α α ≤ ENNReal.ofReal (s ^ 2) * ENNReal.ofReal J`, then cancel `0 < ENNReal.ofReal (s ^ 2) < ⊤`.

### Step 1: Existence of a short segment length `s > 0` satisfying `Short s`

Justification: Install `RiemannianBundle` from `g.toRiemannianMetric` and `MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M`. Since `M` is compact, `TauCeti.Manifold.injectivityRadius_pos` yields `0 < injectivityRadius 𝓘(ℝ, B) M`, so choose `r > 0` with `ENNReal.ofReal r < injectivityRadius 𝓘(ℝ, B) M` and set `s := r / 4 > 0` (so `r > 3 * s`). For any `x : M`, `TauCeti.Manifold.isNormalDomain_ball_of_lt_injectivityRadiusAt` shows `Metric.ball (0 : TangentSpace 𝓘(ℝ, B) x) r` is a normal domain, so `riemannianExp 𝓘(ℝ, B) M x` is injective on `Metric.ball 0 r`. If `z, w : S` satisfy `p z = p w = x`, `a, b ∈ Ioo 0 r`, and `p (Φ a z) = p (Φ b w)`, then `riemannianExp x (a • z.val.snd) = riemannianExp x (b • w.val.snd)` (`UnitTangent.velocity_lift`, `riemannianExp_smul`) with `‖a • z.val.snd‖ = a < r` and `‖b • w.val.snd‖ = b < r`, so injectivity gives `a • z.val.snd = b • w.val.snd`. Taking norms gives `a = b`, and multiplying by `a⁻¹ > 0` gives `z.val.snd = w.val.snd`, hence `z = w`. Thus `Short s` holds.

### Step 2: Construction of a measurable short parallel-transport map `T` satisfying `Transport T`

Justification: Cover compact `M` by finitely many open sets `(U i)_{i : Fin n}` carrying smooth local orthonormal frames `(e i, f i)` (`TauCeti.exists_isLocalFrameOn_orthonormal`). By compactness of `M` (Lebesgue number lemma, `lebesgue_number_lemma_of_metric`), choose `r_cov > 0` such that every open ball `Metric.ball y r_cov` is contained in some `U i`. Let `r_inj > 0` satisfy `ENNReal.ofReal r_inj < injectivityRadius 𝓘(ℝ, B) M`, and set `r := min r_cov r_inj > 0`.
- For `(x, w) : M × S` with `0 < d (p w) x < r`, since `d (p w) x = dist (p w) x < r_inj`, there is a unique tangent vector `ξ(x, w) := riemannianLog (p w) (Metric.ball 0 r_inj) x ∈ T_{p w} M` with `exp_{p w} (ξ(x, w)) = x` and `‖ξ(x, w)‖ = d (p w) x > 0`. Normalizing gives the unique unit vector `z(x, w) := ‖ξ(x, w)‖⁻¹ • ξ(x, w) ∈ S` over `p w` with `p (Φ (d (p w) x) (z(x, w))) = x`. Moreover, `(x, w) ↦ ξ(x, w)` is smooth (hence continuous) on the open set `W := {(x, w) : M × S | 0 < d (p w) x < r}` by `isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection` (uniqueness on `Metric.ball 0 r_inj` identifies it locally with the smooth local inverse `L(p w, x)`), so `(x, w) ↦ z(x, w)` is continuous on `W`.
- For any `i : Fin n`, on the open subset `W i := {(x, w) ∈ W | Metric.ball (p w) r_cov ⊆ U i}` (which form a finite open cover of `W` since `r ≤ r_cov` and `Metric.ball (p w) r_cov ⊆ U i` is an open condition in `p w` — more simply, shrink to a finite open subcover `(V i)_{i : Fin n}` with `∀ y ∈ V i, Metric.ball y r_cov ⊆ U i` and define `W i := {(x, w) ∈ W | p w ∈ V i}`), for any unit vector `u ∈ S` with `p u ∈ U i`, define the 90°-rotated unit vector `J i u := (-dot u (f i (p u))) • e i (p u) + (dot u (e i (p u))) • f i (p u) ∈ S`. Note `J i` is continuous on `p ⁻¹' U i`, satisfies `p (J i u) = p u`, `dot (J i u) u = 0`, and `(u, J i u)` is an orthonormal basis of `T_{p u} M`.
- For `(x, w) ∈ W i` and `t ∈ ℝ`, define `v_i(x, w, t) := (dot w (z(x, w))) • Φ t (z(x, w)) + (dot w (J i (z(x, w)))) • J i (Φ t (z(x, w)))` for `p (Φ t (z(x, w))) ∈ U i`. Notice: (a) for every `t ∈ [0, L]` (`L := d (p w) x < r ≤ r_cov`), `d (p w) (p (Φ t (z(x, w)))) ≤ t ≤ L < r_cov`, so `p (Φ t (z(x, w))) ∈ U i`; (b) at `t = 0`, `v_i(x, w, 0) = (dot w z) • z + (dot w (J i z)) • J i z = w`; (c) for every `t ∈ [0, L]`, `v_i` has unit norm (`(dot w z)² + (dot w (J i z))² = 1`), basepoint `p (Φ t z)`, and constant inner product `dot (v_i t) (Φ t z) = dot w z`; (d) for `t` outside `[0, L]`, extend `v` continuously along the full line `ℝ → S` by the same formula on `[0, L]` and, outside `[0, L]`, using `TauCeti.Manifold.IsNormalDomain` or continuous global extension along the geodesic `Φ t z` (specifically, since `ℝ` is contractible, any continuous unit normal field `N : ℝ → S` orthogonal to `Φ t z` with `N 0 = J i z` exists globally along the geodesic `t ↦ p (Φ t z)` — e.g. by pulling back the oriented rank-1 orthogonal complement bundle `(ℝ × {u ⊥ Φ t z})` over `ℝ` which is trivial, or simply using the Levi-Civita parallel transport ODE along `γ t := p (Φ t z)` globally on `ℝ` — and on `[0, L]` it agrees with `J i (Φ t z)` up to sign fixed at `t = 0`, hence equals `J i (Φ t z)` at `t = L`!).
- On overlaps `W i ∩ W j`, changing orthonormal frame `(e i, f i)` to `(e j, f j)` on the connected ball `Metric.ball (p w) r_cov ⊆ U i ∩ U j` either preserves orientation (leaving `J` unchanged) or reverses orientation everywhere on the ball (negating both `J(z)` and `J(Φ L z)`, leaving `(dot w (J z)) • J (Φ L z)` invariant). Thus `T_W (x, w) := v_i(x, w, d (p w) x)` is well-defined and continuous on the open set `W`.
- Define `T x w := if 0 < d (p w) x ∧ d (p w) x < r then T_W (x, w) else w`. Since `W` is open (`MeasurableSet W`), `T_W` is continuous on `W`, and `(x, w) ↦ w` is continuous, `Function.uncurry T` is Borel measurable (`Measurable.piecewise`), `p w = x → T x w = w`, and for `0 < d (p w) x < r` the curve `v` witnesses `Transport T`.

### Step 3: Combine `GE-S4-short`, `GE-S4-fatou`, and `GE-S4-diff` and cancel `s²`

Justification: Fix `s > 0` with `Short s` (Step 1) and `T` with `Transport T` (Step 2).
1. `GrassmannianYangyang.shortIdentity` (`GE-S4-short`) yields `crossing = ENNReal.ofReal (s ^ 2) * (currentIntersection act).2 D α α`.
2. `GrassmannianYangyang.crossingFatou` (`GE-S4-fatou`) yields `crossing ≤ ENNReal.ofReal (s ^ 2) * liminf (fun ε ↦ ENNReal.ofReal (total ν.toMeasure T ε)) (𝓝[>] 0)`.
3. `GrassmannianYangyang.angularDifferentiation` (`GE-S4-diff`, noting `IsFiniteMeasure ν.toMeasure` holds automatically for `ν : FiniteMeasure S`) yields `Tendsto (total ν.toMeasure T) (𝓝[>] 0) (𝓝 J)`. Composing with `ENNReal.continuous_ofReal.continuousAt` gives `Tendsto (fun ε ↦ ENNReal.ofReal (total ν.toMeasure T ε)) (𝓝[>] 0) (𝓝 (ENNReal.ofReal J))`, hence `liminf (fun ε ↦ ENNReal.ofReal (total ν.toMeasure T ε)) (𝓝[>] 0) = ENNReal.ofReal J` (`Tendsto.liminf_eq`).
4. Combining (1)–(3) gives `ENNReal.ofReal (s ^ 2) * (currentIntersection act).2 D α α ≤ ENNReal.ofReal (s ^ 2) * ENNReal.ofReal J`. Since `0 < s`, `ENNReal.ofReal (s ^ 2) ≠ 0` and `ENNReal.ofReal (s ^ 2) ≠ ⊤`, so cancelling `ENNReal.ofReal (s ^ 2)` (`ENNReal.mul_le_mul_left`) yields `(currentIntersection act).2 D α α ≤ ENNReal.ofReal J`.

## Lean correspondence

Frozen target `GrassmannianYangyang.angularLowerBound` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean` (fingerprint `n1:0000000014975a2d`). Planned provider: `GrassmannianYangyang.Provider.angularLowerBound` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularLowerBound.lean` (`layer: paper`), assembling `GrassmannianYangyang.shortIdentity` (`GE-S4-short`), `GrassmannianYangyang.crossingFatou` (`GE-S4-fatou`), and `GrassmannianYangyang.angularDifferentiation` (`GE-S4-diff`).

## Open issues

- [filled] Steps 1–2 explicitly supply the internal witnesses `s > 0` (`Short s` from `injectivityRadius_pos`) and measurable `T` (`Transport T` via 90°-rotation in local orthonormal frames glued over open balls, extended continuously along each geodesic line) needed to instantiate `GE-S4-short`, `GE-S4-fatou`, and `GE-S4-diff`.



## Review log
- 2026-12-13 | reviewer: ctx_c3792182e845 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v3.md
- 2026-12-13 | reviewer: ctx_0c63ab00f792 | scope: expansion | verdict: fail | campaign/reviews/angular-expansion-v2.md
