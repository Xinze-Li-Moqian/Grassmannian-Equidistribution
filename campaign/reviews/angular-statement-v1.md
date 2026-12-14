# Statement Review: `angular-statement-v1`

## Provenance

- **Reviewer identity (Review log `<ID>`)**: `ctx_534e4deb1cf6`
- **Agent / model / effort**: `antigravity` / `gemini-4-neon-medium` / `default`
- **Role / stage / package**: `reviewer` / `statement` / `angular`
- **Task / Dispatch / Session / Terminal**: `task_34a60375c23b` / `ctx_534e4deb1cf6` / `orca_session_id:7334b50f-ee48-4536-8608-469d7f9a935e` / `structworker_62bb3d02-1504-4c2a-afa6-d7d2ff9f5089`
- **Independence**: Confirmed. Recorded contributors to the candidate statements are `codex` (`codex/gpt-6.3-astra`); this reviewer authored nothing in the package.
- **Review date**: `2026-12-13`

## Reviewed Commit and File Hashes

Candidate commit: `05059b978f315489373b14cf104cbb07380d39fe` (`Prepare angular statement candidates for review`, contained in main HEAD `912442eff3422af791d1507321332e49bf646004`; `git diff 05059b978f315489373b14cf104cbb07380d39fe HEAD` on all 10 paths below is empty).

Hashes computed by `campaign_ops.py receipt-hashes --commit 05059b978f315489373b14cf104cbb07380d39fe ...`:

| Path | SHA256 |
| --- | --- |
| `blueprint/nodes/GE-S4-bigon.md` | `5440b92246177983994935c0357b30e2cac85bc4bce868dbfe86eabc47846316` |
| `blueprint/nodes/GE-S4-diff.md` | `404aaa8b57d48fffaf74c7657b373a1a32e16df0d9024c3b58ec49aa593aaf28` |
| `blueprint/nodes/GE-S4-frame.md` | `a6c1b60c1ca2c50dab06990ea9bf3daec2c3b7a691e2ed900ac807b11a103ffd` |
| `blueprint/nodes/GE-S4-jac.md` | `d5126b9b4d6a9fe67a0a80417b7d90080f7514c642393ee5bb545f4295ae118a` |
| `blueprint/nodes/GE-S4-sine.md` | `18d2ca0360900cb883ece724a518b59cafe9fd5399ca3951ac2e1cbd5fde92e5` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean` | `5a88014e1964525b47ac78f3dfeb4a1646d3f129ed9f5d48bbe08ec7e7e031c8` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean` | `7cffeef932526fb1fb06b7881190b18bfb382a70a46601fd27e5bcf4cf8265aa` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean` | `0fcbf44e17167976562d5ceb5e5f4dabea2dff4214e25fb56d066acc4b4c7a9b` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean` | `9f6f1398d292a86c46827d5b04a6041c499f5040e0fd496eff227a386557fa5c` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean` | `7c156305ad4acbafc989f73421cf118b63171c5b67083b6be600499a2ce5f2c6` |

## Summary of Verdicts

| Node | Declaration | Mechanical `--review` | Verdict | Summary |
| --- | --- | --- | --- | --- |
| `GE-S4-bigon` | `GrassmannianYangyang.uniqueCrossing` | `[statement checked]`, 0 elisions | **FAIL** | Omits embeddedness and uniqueness of the pair of intersecting lifts up to a common deck transformation (`paper/sections/04-currents.tex:270-272`, `GE-S4-bigon.md` Statement). |
| `GE-S4-diff` | `GrassmannianYangyang.angularDifferentiation` | `[statement checked]`, 0 elisions | **PASS** | Matches `paper/sections/04-currents.tex:347-357` and `GE-S4-diff.md`, universally quantified over arbitrary (including singular) Markov disintegration kernels `κ`. |
| `GE-S4-frame` | `GrassmannianYangyang.angularFrameError` | `[statement checked]`, 0 elisions | **FAIL** | Hides the orthonormal frame-chart / partition-of-unity `O(ε)` angle-error conclusion (`paper/sections/04-currents.tex:332-338`, `GE-S4-frame.md` Statement) inside a hypothesis on an arbitrary `F`. |
| `GE-S4-jac` | `GrassmannianYangyang.crossingJacobian` | `[statement checked]`, 0 elisions | **PASS** | Matches `paper/sections/04-currents.tex:288-315` and `GE-S4-jac.md`: right inequality direction, Lebesgue measure on `(0, s)^2`, `K_ε` times transported `|sin ∠|`, and interior transverse crossing indicator. |
| `GE-S4-sine` | `GrassmannianYangyang.sineSeries` | `[statement checked]`, 0 elisions | **PASS** | Matches `paper/sections/04-currents.tex:342-346` and `GE-S4-sine.md`: exact indexing, signs, coefficients, and uniform summable majorant on `ℝ`. |

---

## Node-by-Node Review

### 1. `GE-S4-bigon` — `GrassmannianYangyang.uniqueCrossing` — **FAIL**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-bigon` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flag: `Real.sqrt: √x = 0 for x < 0` (harmless because `z, w` are unit vectors, so `|dot z w| ≤ 1` and `1 - dot z w ^ 2 ≥ 0`).
- **Source & Node comparison**:
  - `paper/sections/04-currents.tex:266-272`:
    > Fix $0<s<\inj_g(M)/3$. Two forward geodesic segments of length $s$ have at most one transverse crossing. ... Also, each segment is embedded. A crossing therefore specifies a unique pair of intersecting lifts of the two segments up to a common deck transformation, by lifting both at the crossing.
  - `blueprint/nodes/GE-S4-bigon.md` Statement:
    > For 0<s<inj_g(M)/3 two forward s-segments have at most one transverse crossing by the normal-ball bigon argument. It determines the pair of lifts up to common deck action.
- **What is right**:
  - `Short s` (`0 < s ∧ ∃ r > 3 * s, ∀ z w, p z = p w → ∀ a b ∈ Ioo 0 r, p (Φ a z) = p (Φ b w) → z = w ∧ a = b`) accurately characterizes `0 < s < inj_g(M)/3` under `NoConjugatePoints g`: if a closed loop `p (Φ a z) = p z` existed with `0 < a < r`, comparing `z` and `reversal (Φ a z)` at time `a/2 ∈ (0, r)` forces a contradiction, so the exponential map at $x$ is injective on $B(0, r)$ for every $x$, hence $r \le \operatorname{inj}_g(M)$.
  - `hits s z w` (`{t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧ p (Φ t.1 z) = p (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)}`) accurately captures interior transverse crossing parameter pairs and excludes endpoints and tangential coincidences (`sine = 0`).
  - `Short s → (hits s z w).Subsingleton` accurately states uniqueness of the interior transverse crossing parameter pair.
- **Blocking defect (FAIL)**:
  - The Lean statement **completely omits** the second part of both the source (`paper/sections/04-currents.tex:270-272`) and the node Statement ("It determines the pair of lifts up to common deck action"): it never mentions embeddedness of each segment, the universal cover, lifts of the two segments, or uniqueness of the intersecting pair of lifts up to a common deck transformation. Its consumer `GE-S4-short` explicitly uses uniqueness of the lifted crossing modulo deck action to identify `P_s = s^2 i(𝒞_g(ν), 𝒞_g(ν))`.

### 2. `GE-S4-diff` — `GrassmannianYangyang.angularDifferentiation` — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-diff` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flags: division-by-zero warning (harmless: `ball ε` divides by `π * ε^2 > 0` on `𝓝[>] 0`) and `Real.sqrt` (harmless: `|dot z w| ≤ 1`).
- **Source & Node comparison**:
  - `paper/sections/04-currents.tex:347-357` and `250-261`, `blueprint/nodes/GE-S4-diff.md` Statement & Conventions: for `g` without conjugate points, `χ(M) < 0`, finite flow- and reversal-invariant `ν` on `S_g M` with `π_* ν = dA_g`, and conditional probabilities `ν_x`, the `K_ε(x, y) |sin ∠(v, P_{y→x} w)|` integral against `ν ⊗ ν` tends as `ε ↓ 0` to `J = ∫_M ∬ |sin(θ - φ)| dν_x(θ) dν_x(φ) dA_g(x)`, including singular conditional laws.
- **Detailed checks**:
  - `d x y = sInf {t : ℝ | 0 ≤ t ∧ ∃ z : S, p z = x ∧ p (Φ t z) = y}` agrees with Riemannian distance `d_g(x, y)` on compact connected `M`.
  - `Transport T` requires measurability of `Function.uncurry T`, `T x w = w` when `p w = x`, and for `0 < d (p w) x < r` a minimizing unit-speed geodesic `Φ t z` from `p w` to `x` and a continuous unit vector field `v : ℝ → S` along `Φ t z` with `v 0 = w`, `v (d (p w) x) = T x w`, and constant inner product `dot (v t) (Φ t z) = dot w z`. In real dimension 2 (`finrank ℝ B = 2`), a continuous unit vector field along a geodesic making a constant angle with the geodesic velocity is uniquely parallel transport along that geodesic, and for `d (p w) x < min(r, inj_g(M))` the minimizing geodesic is unique.
  - `total ν T ε = ∫ z, ∫ w, ball ε (p z) (p w) * sine z (T (p z) w) ∂ν ∂ν` matches `∬ K_ε(x, y) |sin ∠(v, P_{y→x} w)| dν(x, v) dν(y, w)`, with `T (p z) w` transporting `w` from `p w` to `p z`, and the integrand bounded and measurable on finite `ν` for `ε > 0`.
  - `Disintegration ν κ` (`IsMarkovKernel κ ∧ A₀.bind κ = ν ∧ ∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x`) and `energy κ = ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂A₀` match `dν = dA_g(x) dν_x` and `J`, universally quantified over any Markov disintegration `κ` (no density assumption, so singular conditional laws are covered).
  - `Tendsto (total ν T) (𝓝[>] 0) (𝓝 (energy κ))` matches the `ε ↓ 0` limit; no conclusion is hidden in a hypothesis.

### 3. `GE-S4-frame` — `GrassmannianYangyang.angularFrameError` — **FAIL**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-frame` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flags: division-by-zero warning and `Real.sqrt` (both harmless on `𝓝[>] 0` and unit vectors).
- **Source & Node comparison**:
  - `paper/sections/04-currents.tex:325-340`:
    1. Uniform ball mass: `∫_M K_ε(x, y) dA_g(y) = Area_g(B_g(x, ε)) / (π ε^2) = 1 + O(ε^2)` uniformly in `x`.
    2. Partition of unity subordinate to finitely many orthonormal frame charts with compactly supported cutoffs; for `ε` below the Lebesgue number and chart-boundary distance, the joining segment stays in the chart and parallel transport changes the angular difference in the frame by `O(ε)`.
    3. The resulting integrated error in `(eq:fatou)` tends to zero using `π_* ν = dA_g` and the uniform ball-mass bound.
  - `blueprint/nodes/GE-S4-frame.md` Statement:
    > Uniform ball mass is 1+O(ε²). With finitely many compactly supported frame cutoffs the angle error is O(ε) uniformly, hence the integrated error tends to zero using the area marginal.
    > The integrated error replacing short parallel transport by common chart angles tends to zero uniformly over conditional probability kernels for the fixed metric.
- **What is right**:
  - The first conjunct `∃ C : ℝ, ∀ᶠ ε in 𝓝[>] 0, ∀ x : M, |(∫ y, ball ε x y ∂A₀) - 1| ≤ C * ε^2` is properly uniform in `x`.
  - The second conjunct `∀ δ > 0, ∀ᶠ ε in 𝓝[>] 0, ∀ ρ : Measure S, IsFiniteMeasure ρ → ρ.map p = A₀ → |total ρ T ε - ∫ z, ∫ w, ball ε (p z) (p w) * F z w ∂ρ ∂ρ| < δ` has the right quantifier order (uniform over all `ρ` with area marginal `A₀`, not pointwise in `ρ`).
- **Blocking defect (FAIL)**:
  - The core geometric content of `paper/sections/04-currents.tex:332-338` and `GE-S4-frame.md` — constructing finitely many compactly supported orthonormal frame cutoffs and proving that replacing short parallel transport by common chart angles incurs a uniform `O(ε)` error — is **hidden in a hypothesis** on an arbitrary measurable `F : S → S → ℝ`:
    `(∃ C r : ℝ, 0 < r ∧ ∀ z w : S, d (p z) (p w) < r → |F z w - sine z (T (p z) w)| ≤ C * d (p z) (p w))`.
  - Nowhere does the theorem assert the existence of a finite partition of unity subordinate to orthonormal frame charts (or a chart-angle replacement `F` built from local orthonormal frames) satisfying this `O(d(p z, p w))` bound. With that bound assumed as a hypothesis, the second conjunct is a routine consequence of the first conjunct and the triangle inequality, leaving the entire geometric frame-approximation work unstated and pushed onto `GE-S4-diff`.

### 4. `GE-S4-jac` — `GrassmannianYangyang.crossingJacobian` — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-jac` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flags: division-by-zero warning (harmless on `𝓝[>] 0`) and `Real.sqrt` (harmless since `|dot| ≤ 1`).
- **Source & Node comparison**:
  - `paper/sections/04-currents.tex:288-315` and `blueprint/nodes/GE-S4-jac.md` Statement & Conventions: for `0 < s < inj_g(M)/3`, `K_ε(x, y) = 1_{d_g(x, y) < ε} / (π ε^2)`, `I_ε(v, w) = ∫_{(0,s)^2} K_ε(γ_v(t), γ_w(a)) |sin ∠(γ_v'(t), P_{γ_w(a)→γ_v(t)} γ_w'(a))| dt da` (zero outside the support of `K_ε`), we have `1_{interior transverse crossing} ≤ liminf_{ε ↓ 0} I_ε(v, w)`.
- **Detailed checks**:
  - **Direction**: `(if (hits s z w).Nonempty then 1 else 0 : ℝ≥0∞) ≤ liminf ... (𝓝[>] 0)` — matches `1_{...} ≤ liminf_{ε ↓ 0} I_ε(v, w)`.
  - **Measure**: iterated `∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s, ...` with default 1D Lebesgue measure `volume` restricted to `(0, s)` in each variable, matching `∫_{(0, s)^2} ... dt da`.
  - **Integrand**: `ENNReal.ofReal (kernel T ε (Φ a z) (Φ b w))` where `kernel T ε u v = ball ε (p u) (p v) * sine u (T (p u) v)` is nonnegative (zero when `d (p u) (p v) ≥ ε`) and computes `K_ε(γ_z(a), γ_w(b)) |sin ∠(γ_z'(a), P_{γ_w(b)→γ_z(a)} γ_w'(b))|`.
  - **Crossing predicate & hypotheses**: `hits s z w` matches interior transverse crossing in `(0, s)^2`; `Short s` matches `0 < s < inj_g(M)/3` from Conventions; `Transport T` faithfully characterizes 2D parallel transport along minimizing geodesics. No conclusion is hidden in a hypothesis.

### 5. `GE-S4-sine` — `GrassmannianYangyang.sineSeries` — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-sine` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flag: division-by-zero warning (harmless: `π > 0` and `4 * ((n : ℝ) + 1)^2 - 1 ≥ 3 > 0` for all `n : ℕ`).
- **Source & Node comparison**:
  - `paper/sections/04-currents.tex:342-346` (`eq:sine`): `|sin t| = 2/π - (4/π) ∑_{n ≥ 1} cos(2nt) / (4n^2 - 1)`, absolutely convergent (and `GE-S4-sine.md` Statement: "with absolute summability uniform in t. The series converges absolutely and uniformly on ℝ.").
- **Detailed checks**:
  - `a n t = (4 / π) * Real.cos (2 * ((n : ℝ) + 1) * t) / (4 * ((n : ℝ) + 1)^2 - 1)` indexes `n + 1 ≥ 1` over `n : ℕ` in radians.
  - `∀ t : ℝ, HasSum (fun n ↦ a n t) (2 / π - |Real.sin t|)` is algebraically equivalent to `|sin t| = 2/π - (4/π) ∑_{n ≥ 1} cos(2nt)/(4n^2 - 1)` (spot-checked at `t = 0` and `t = π/2`).
  - `∃ b : ℕ → ℝ, Summable b ∧ ∀ n t, |a n t| ≤ b n` states uniform absolute summability on `ℝ` (Weierstrass M-test majorant).

## What Was Not Checked

- Proofs (all five declarations are pre-freeze `sorry` stubs; no proof check, `--lean`, or `--deep` axiom audit was run).
- Lean statements of downstream consumers (`GE-S4-short`, `GE-S4-fatou`, `GE-S4-first`, `GE-S4-max`), which are not yet frozen/present as candidates in this batch.
