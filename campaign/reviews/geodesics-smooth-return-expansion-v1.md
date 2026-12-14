# Expansion Review: `geodesics-smooth-return-expansion-v1`

## Provenance

- **Reviewer**: `antigravity` / Gemini 4 Neon (Medium), effort `default`
- **Role / Stage**: `reviewer` / `expansion` (independent; authored nothing in `geodesics`)
- **Task / Dispatch**: `task_d019f9b0b563` / `ctx_4a74ea797a5c`
- **Orca Session**: `orca_session_id:62da1692-8f7a-4dd9-a177-a8fd004c417d`
- **Terminal Handle**: `structworker_a1a7f622-5909-418c-b2af-d3231a07473f`
- **Date**: 2026-12-14
- **Candidate Commit**: `82f2a2729f40f94c5e524393ce14c3b1a3341ee0`

## Reviewed Blobs (Receipt Hashes)

Computed by `campaign_ops.py receipt-hashes --commit 82f2a2729f40f94c5e524393ce14c3b1a3341ee0 blueprint/nodes/GE-S5-smoothReturn.md blueprint/nodes/GE-S5-self.md blueprint/nodes/GE-S5-Fermi.md blueprint/nodes/GE-X-symplecticReturn.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturn.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelfPairs.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean`:

- `b06f988184ed8d1da9867bf929ce902716ef7d99114291ac711517edb53f5f85  blueprint/nodes/GE-S5-smoothReturn.md`
- `a5258575cb04a64c35d828bb0c9547f91fc54c15438d4a8897b8de6735ed5683  blueprint/nodes/GE-S5-self.md`
- `4ceace6fc04767facdd6fbf9d6afaabbb95f662f47fb4a5f2209500ecd88679a  blueprint/nodes/GE-S5-Fermi.md`
- `4a78139105828d8f756777bc59aafca85e9e6561c097b822947d8fe3718ba052  blueprint/nodes/GE-X-symplecticReturn.md`
- `a612ad1d7819ec965de3e82917fb5e4e1d7ddbc3766e4593bfc61bf90efddd23  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturn.lean`
- `beac008df94fe5c397c88307d6444951e22424631fc1e07df5be4ffb7c663e9c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelfPairs.lean`
- `42df34ce2aa8064d74a2188318642cd47da38d9a7dcc559ceabe3d027d3f425f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean`
- `27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean`

Working-tree verification (before appending the review log line): `shasum -a 256 blueprint/nodes/GE-S5-smoothReturn.md` matched `b06f988184ed8d1da9867bf929ce902716ef7d99114291ac711517edb53f5f85`.

## Summary Verdict

| Node | Declaration | Scope | Verdict |
| --- | --- | --- | --- |
| `GE-S5-smoothReturn` | `GrassmannianYangyang.smoothReturn` | `expansion` | **PASS** |

## Mechanical Checks

1. `python3 .../check_blueprint.py --proof-layout GE-S5-smoothReturn` — exit code 0:
   `ok GE-S5-smoothReturn: Proof layout as the sketch gate requires`
2. `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-smoothReturn.md` — exit code 0:
   `OK check-names: 1 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved`
3. `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review <ID>` for `GE-S5-smoothReturn`, `GE-S5-self`, `GE-S5-Fermi`, and `GE-X-symplecticReturn` — all 4 exited 0 (`[statement checked]`).

---

## Step-by-Step Mathematical and Lean-Interface Review

### Step 1: Smooth family on an isolated arc — **PASS**

- **Isolation via `GE-S5-self`**: `GrassmannianYangyang.selfPairs` applies under the exact ambient and primeness hypotheses of `smoothReturn` (`γ.period = g.flow.minimalPeriod γ.point`) and yields finiteness of `pairs = {p : ℝ × ℝ | p.1 ∈ Ico 0 T ∧ p.2 ∈ Ico 0 T ∧ p.1 ≠ p.2 ∧ baseProjection g (v p.1) = baseProjection g (v p.2)}`. Removing the finite first-coordinate projection from `(0, T)` leaves a nonempty open set containing an open interval `I` with `closure I ⊆ (0, T)`. Every `s ∈ I` then satisfies `∀ t ∈ Ico 0 T, c s = c t → s = t`, matching the exact isolation hypothesis of `GE-S5-Fermi`.
- **Conformal curvature family via `GE-S5-Fermi`**: For three smooth nonnegative bumps `χ : Fin 3 → ℝ → ℝ` compactly supported in `I` and extended `T`-periodically, `GrassmannianYangyang.fermiControls` (with `m = 3`) produces fixed smooth functions `f : Fin 3 → C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯` before varying `p ∈ ℝ³`. For `h_p = conformalFamily g f p = exp(2 ∑ p_i f_i) g`, `fermiControls` directly supplies:
  - exact chart 0-jet and 1-jet agreement `G h_p (chartAt B x x) = G g (chartAt B x x)` and `fderiv ℝ (G h_p) (chartAt B x x) = fderiv ℝ (G g) (chartAt B x x)` along `x = c t`, matching the first-jet clause of `smoothReturn`;
  - exact curvature formula `h_p.scalarCurvature (c t) / 2 = g.scalarCurvature (c t) / 2 + ∑ i, p i * χ i t`, i.e., `K_p(t) = K(t) + ∑ p_i χ_i(t)`.
- **Unchanged lift, period, and parallel transport**: Matching chart metric and first derivatives along `c` fixes unit speed and Christoffel symbols along `c`, so `c` remains a unit-speed `h_p`-geodesic with identical velocity lift `(h_p.flow t β.point).val = (g.flow t γ.point).val` for all `t ∈ ℝ`, identical marked period `T`, and unchanged normal parallel transport along `c`.
- **Smooth-topology convergence**: Checked `TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology`: `TauCeti.MetricCInfty` is the initial topology of `chartMetricDerivative g x m` with the compact-open topology on `(extChartAt I x).target`, and `continuous_chartCk_iff` characterizes continuity of a family by joint continuity of chart derivatives in `(p, z)`. Because `(p, z) ↦ exp(2 ∑ p_i f_i(z)) • G g(z)` is jointly `C^∞`, `h_p → g` in `TauCeti.MetricCInfty` as `p → 0`.

### Step 2: Realize the prescribed frame for every metric — **PASS**

- **Symplectic frame isomorphism**: `hn` puts `X u, Y u ∈ θ⊥`, and `hs` (`⟨Y u, X v⟩ - ⟨X u, Y v⟩ = u.2 * v.1 - u.1 * v.2`) forces `ker(u ↦ (X u, Y u)) = 0`. Since `dim(Plane) = dim(θ⊥ × θ⊥) = 2`, `Φ : u ↦ (X u, Y u)` is a linear isomorphism `Plane ≃ₗ[ℝ] Nθ` preserving `ω`.
- **Flow coordinates, `ReturnChart`, and `GE-X-symplecticReturn`**: `GrassmannianYangyang.externalSymplecticReturn` applies to every `(h_p, β_p)` and gives a `C^∞` slice `σ : Nθ → h_p.Sphere` near `0` matching the Levi-Civita splitting at `0`, a local return diffeomorphism `(P, Q)` with differentiable return time `δ` (`δ 0 = T`, `σ (P u) = h_p.flow (δ u) (σ u)`), and `fderiv ℝ P 0 (J(0), D_t J(0)) = (J(T), D_t J(T))` for every normal Jacobi field `J` on `univ`. Flowing the transverse slice (transverse to the geodesic flow generator) yields a regular `FlowCoordinates` `e` satisfying `h_p.ReturnChart T e` and the horizontal/covariant-vertical framing conditions in `framed h_p β_p A_p`, with `A_p = Φ⁻¹ ∘ fderiv ℝ P 0 ∘ Φ`.
- **Normal Jacobi ODE, curvature sign, and one-sided-orbit sign `σ = ±1`**: Verified in TauCeti that `IsJacobiFieldOn` uses `D²J + R(J, c')c' = 0` (`TauCeti/Geometry/Manifold/Riemannian/Jacobi/Basic.lean:66-70`) and `scalarCurvature = n(n-1)κ = 2K` (`Scalar/Basic.lean:214-218`) with `R(n, c')c' = K n`. Thus `J(t) = y(t) n(t)` along a parallel unit normal `n` satisfies `y'' + K_p y = 0`, i.e., `Y_p' = [[0, 1], [-K_p, 0]] Y_p`, `Y_p(0) = I_2`. Comparing `n(T) = σ n(0)` (`σ = ±1`, independent of `p` since parallel transport is unchanged) and letting `C : Plane ≃ₗ[ℝ] ℝ²` convert `(X u, Y u)` to scalar coordinates relative to `n(0)` gives `A_p = C⁻¹ (σ Y_p(T)) C`. Since `tr([[0, 1], [-K_p, 0]]) = 0`, `det Y_p(T) = 1`, hence `det A_p = σ² det Y_p(T) = 1` for both `σ = +1` and one-sided orbits `σ = -1`.
- *Non-blocking Lean sketch note*: When formalizing Step 2, composing `σ` from `externalSymplecticReturn` directly with `Φ` (`e.slice = σ ∘ Φ` near `0`) avoids needing a separate slice comparison, and extending `n` and `Y_p` globally to `ℝ` (automatic for linear ODEs with smooth periodic coefficients) supplies `IsJacobiFieldOn ... univ` directly.

### Step 3: Compute the differential in the three parameters — **PASS**

- Smooth dependence of the affine-in-`p` linear ODE `Y_p' = (M_0 - ∑ p_i χ_i E_{21}) Y_p`, `Y_p(0) = I_2` on `[0, T]` permits differentiation at `p = 0`.
- Differentiating `Y_0⁻¹ ∂_i Y_p|_0` in `t`: `(Y_0⁻¹)' Z_i + Y_0⁻¹ Z_i' = -Y_0⁻¹ M_0 Z_i + Y_0⁻¹ (M_0 Z_i - χ_i E_{21} Y_0) = -χ_i Y_0⁻¹ E_{21} Y_0`, with zero initial value at `t = 0`.
- Integrating on `[0, T]` and conjugating by `C` yields `A_0⁻¹ ∂_i A_p|_0 = C⁻¹ (-∫_0^T χ_i Y_0⁻¹ E_{21} Y_0 dt) C`. The normal sign `σ = ±1` cancels (`σ⁻¹ σ = 1`), and neither conjugation by `C` nor left multiplication by `A_0` changes rank.

### Step 4: Choose controls of full rank — **PASS**

- Writing `Y_0 = [[a, b], [a', b']]`, the Wronskian `a b' - b a' = det Y_0 = 1` prevents `a` from vanishing identically on `I`, so `a ≠ 0` on a nonempty open subinterval `J ⊆ I`.
- On `J`, `x = b/a` satisfies `x' = (b' a - b a') / a² = 1 / a² > 0`, so `x` is strictly increasing on `J`.
- Direct matrix multiplication with `Y_0⁻¹ = [[b', -b], [-a', a]]` gives `Y_0⁻¹ E_{21} Y_0 = [[-ab, -b²], [a², ab]] = a² [[-x, -x²], [1, x]]`, which is traceless.
- At three distinct interior times `t_1 < t_2 < t_3` in `J`, `a(t_j)² ≠ 0` and `x(t_1) < x(t_2) < x(t_3)`, so the `3 × 3` determinant in `sl_2(ℝ)` is `a(t_1)² a(t_2)² a(t_3)² ∏_{j<k} (x(t_k) - x(t_j)) ≠ 0` (Vandermonde).
- Choosing disjoint smooth nonnegative bumps `χ_i` of integral 1 supported in `(t_i - δ, t_i + δ) ⊂ J`, the deviation `‖∫ χ_i M - M(t_i)‖` is bounded by `sup_{|t - t_i| ≤ δ} ‖M(t) - M(t_i)‖ → 0` as `δ → 0`. By continuity of the determinant, sufficiently small disjoint supports preserve linear independence in `sl_2(ℝ)`. (Note that `Y_0` depends only on `(g, γ)`, so `χ_i` and hence `f_i` are fixed before varying `p`.)

### Step 5: Realize every nearby determinant-one map — **PASS**

- With the three controls fixed, `p ↦ A_p` is smooth into `{D ∈ End_2 : det D = 1}` with `A_0 = A`.
- `D(det)_A(H) = tr(A⁻¹ H)` is surjective onto `ℝ` with kernel `A · sl_2(ℝ)` of dimension 3, and by Steps 3–4 the differential `p ↦ ∂_p A_p|_0` is an isomorphism `ℝ³ ≃ A · sl_2(ℝ)`.
- Restricting `p` to an open neighborhood `W` of `0` with `h_p ∈ U` for `p ∈ W` (by Step 1), the inverse function theorem on `SL_2(ℝ)` gives a relative open neighborhood of `A` in `SL_2(ℝ)` inside `{A_p : p ∈ W}`, which is the intersection of an ambient open neighborhood `Ω ∈ 𝓝 A` in `End_2` with `{D : det D = 1}`. Each `D ∈ Ω` with `det D = 1` thus arises as `A_p` for some `p ∈ W`, supplying `h_p ∈ U`, the marked orbit `β_p`, first-jet agreement, and `framed h_p β_p D`.
- *Non-blocking Lean sketch note*: Extending `p ↦ A_p` to `(p, s) ↦ exp s • A_p : ℝ³ × ℝ → End_2(ℝ)` has invertible Fréchet derivative at `(0, 0)` (since `A · sl_2(ℝ) ⊕ ℝ A = End_2(ℝ)`) and lets a worker apply Mathlib's Euclidean inverse function theorem directly without submanifold IFT, recovering `s = 0` from `1 = det(exp s • A_p) = exp(2s)`.

---

## Source Correspondence & Sketch Readiness

- Replaces the `C²`-only external citation `GE-X-primeReturnPerturbation` for `GE-S5-prime` with an internal `C^∞` signed-control argument adapting Contreras–Paternain §4 (Lemma 4.3 and (19)–(26), pp. 20–23) and `paper/sections/05-selection.tex:50–56,62–76`.
- Every step follows cleanly from the listed proof inputs (`GE-S5-self`, `GE-S5-Fermi`, `GE-X-symplecticReturn`) and frozen definitions (`GE-D1-metric`, `GE-D1-orbit`, `GE-D2-return`, `GE-D1-flow`, `GE-D1-sphere`), with no missing reductions, no curvature or orientability assumptions, and full detail for a Lean sketch.
- No open doubts or blocking issues found.

## What Was Not Checked

- No Lean proof sketch or provider implementation exists yet; compilation, proof bodies, and axiom closure (`--lean`, `--deep`) were not checked.
- Upstream Contreras–Paternain PDF text was not re-audited byte-for-byte since `GE-S5-smoothReturn` is an internal project step (`variant: project`) whose proof is self-contained relative to its frozen inputs.
