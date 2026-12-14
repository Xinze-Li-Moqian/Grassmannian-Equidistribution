# Expansion Review: `geodesics-periodic-children-expansion-v1`

## Provenance & Reviewed Artifacts

- **Date:** 2026-12-14
- **Reviewer:** Antigravity (`antigravity`, Gemini 4 Neon Medium, effort `default`), role `reviewer`, stage `expansion`, pool index `none`
- **Session / Terminal / Task / Dispatch:** `orca_session_id:60707a6b-98ae-4407-a5e1-ec1b2363c740` / `structworker_568f1bb5-c345-481c-a593-47ff3384409d` / `task_a0ac2eb2257d` / `ctx_6d7a44327257`
- **Independence:** Fresh session; authored nothing in package `geodesics`. Expansions authored by `codex` (`dispatch:ctx_dfc79ede02f1`).
- **Package:** `geodesics`
- **Scope:** `expansion`
- **Candidate commit:** `3a6bdb168870c7438185b9e98f165db014654747`
- **Reviewed candidate node blobs** (computed by `campaign_ops.py receipt-hashes --commit 3a6bdb168870c7438185b9e98f165db014654747 blueprint/nodes/GE-S5-periodicJacobi.md blueprint/nodes/GE-S5-periodicIndex.md blueprint/nodes/GE-S5-bumpIndex.md` and verified identical to the pre-review working tree via `shasum -a 256`):
  - `a58a738f3073b91c05f3ccd9f6db9e904edeea5c7fbfcefe2dc297aa6cb743be  blueprint/nodes/GE-S5-periodicJacobi.md`
  - `8811e65f265de405bbb6cf06649230f1030d19d79e6912309e9e107ba97d1482  blueprint/nodes/GE-S5-periodicIndex.md`
  - `3962d1dee6084dfb68217032fa922e93fd80bb17bb3c56fc31341d59f4a48f7d  blueprint/nodes/GE-S5-bumpIndex.md`
- **Source passages inspected:** `paper/sections/05-selection.tex:1-150` (specifically lines `9-25` and `62-95`), plus `blueprint/nodes/GE-S5-periodic.md`.

## Mechanical Checks Executed

1. **Proof layout gate** (`python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S5-periodicJacobi GE-S5-periodicIndex GE-S5-bumpIndex`, exit 0):
   ```
   ok GE-S5-periodicJacobi: Proof layout as the sketch gate requires
   ok GE-S5-periodicIndex: Proof layout as the sketch gate requires
   ok GE-S5-bumpIndex: Proof layout as the sketch gate requires
   ```
2. **Name resolution** (`cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-periodicJacobi.md ../blueprint/nodes/GE-S5-periodicIndex.md ../blueprint/nodes/GE-S5-bumpIndex.md`, exit 0):
   ```
   OK ../blueprint/nodes/GE-S5-periodicJacobi.md: 1 name(s) resolved, 0 unresolved
   OK ../blueprint/nodes/GE-S5-periodicIndex.md: 2 name(s) resolved, 0 unresolved
   OK ../blueprint/nodes/GE-S5-bumpIndex.md: 1 name(s) resolved, 0 unresolved
   OK check-names: 3 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved
   ```
3. **Frozen proof-input statement checks** (run serially from `formalization_Yangyang` with `--root ../blueprint --no-build --review`):
   - `GE-X-symplecticReturn`: exit 0, `# GE-X-symplecticReturn: GrassmannianYangyang.externalSymplecticReturn [statement checked]`, complete elaborated type verified.
   - `GE-L5.1`: exit 0, `# GE-L5.1: GrassmannianYangyang.minimizingPeriod [statement checked]`, complete elaborated type verified.

## Summary of Verdicts

| Node | Frozen Lean target | Fingerprint | Conditional on | Verdict |
| --- | --- | --- | --- | --- |
| `GE-S5-periodicJacobi` | `GrassmannianYangyang.periodicJacobi` | `n1:00000000372e1e97` | `GE-X-symplecticReturn` | **PASS** |
| `GE-S5-periodicIndex` | `GrassmannianYangyang.periodicIndex` | `n1:0000000091f2c171` | none | **PASS** |
| `GE-S5-bumpIndex` | `GrassmannianYangyang.bumpIndex` | `n1:00000000d809e73e` | none | **PASS** |

---

## Finding-by-Finding Review

### 1. `GE-S5-periodicJacobi` — **PASS**

**Frozen target inspected:** `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicJacobi.lean:31-44` (`GrassmannianYangyang.periodicJacobi`).

**Frozen proof and definition inputs inspected:**
- `GE-X-symplecticReturn` (`ExternalSymplecticReturn.lean:27-71`, verified via `--review`)
- `GE-D2-return` (`HasMultiplier.lean:22-28`, `Multipliers.lean:35-63`, `Planar/Multipliers.lean:26-49`, `TransverseSection.lean`, `ReturnGerm.lean:23-35`, `ReturnConjugacy.lean:60-78`, `DifferentiableSection.lean:27-73`)
- `TauCeti/Geometry/Manifold/Riemannian/Jacobi/Basic.lean:59-71` (`IsJacobiFieldOn`) and `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Scalar/Basic.lean:33-35` (`scalarCurvature = 2K` in dimension 2 with `R(w,u)v = K(⟨u,v⟩w - ⟨w,v⟩u)`).

**Step-by-step verification:**
- **Step 1 (Extract a real fixed vector on the normal slice):**
  - `h : g.HasMultiplier γ.point γ.period 1` unpacks (`Multipliers.lean:38-40`, `Planar.multiplier_ofReal`) to a `ReturnChart` `e` whose return derivative `fderiv ℝ (e.poincare γ.period) 0` has real eigenvalue `1` (nonzero real fixed vector).
  - `externalSymplecticReturn B M g γ` applies directly (its typeclasses are a subset of `periodicJacobi`'s, and `γ : MarkedOrbit g` is `g.flow.PeriodicTrajectory`), supplying the open neighborhood `U ⊆ Nθ = θ⊥ × θ⊥`, smooth slice `σ : Nθ → g.Sphere` matching the Levi-Civita horizontal/vertical splitting at `0`, local return diffeomorphism `(P, Q)`, and hitting time `δ` with `δ 0 = γ.period` and `σ (P u) = g.flow (δ u) (σ u)` near `0`.
  - Identifying `Nθ ≃L[ℝ] ℝ × ℝ` via a unit normal `e₀ ∈ θ⊥` (possible since `finrank ℝ B = 2`), adjoining flow time and applying IFT yields a flow box `d : FlowCoordinates g.flow θ (ℝ × ℝ)` whose slice is `σ ∘ ι`; local unit normalization `TM \ {0} → S_g M` extends `d.project` smoothly to `TM`, establishing `d.Regular (IB).tangent (fun w ↦ (w.val : TM))`.
  - Uniqueness of hitting returns in a flow box (`FlowCoordinates.return_eq_of_hitting`, `ReturnGerm.lean:23`) identifies the conjugated germ `ι⁻¹ ∘ P ∘ ι` with `d.poincare γ.period` near `0`, giving `g.ReturnChart γ.period d`.
  - Regular section transition and conjugacy (`g.hasMultiplier_iff γ.apply_period hd`, backed by `Regular.transition_equiv` and `Regular.deriv_commutes`) transport the real fixed vector to nonzero `(u, v) ∈ Nθ` with `fderiv ℝ P 0 (u, v) = (u, v)`.
  - Exact match to the Lean definitions and `GE-X-symplecticReturn`.
- **Step 2 (Construct the normal field before using the derivative identity):**
  - Parallel transporting `e₀` along the unit-speed geodesic `c` on `ℝ` produces a smooth parallel section `N`; metric compatibility of the Levi-Civita connection and `D_t c' = 0` preserve `⟨N, c'⟩ = 0` and `⟨N, N⟩ = 1`.
  - Writing `u = y₀ N(0)`, `v = y₁ N(0)` gives `(y₀, y₁) ≠ (0, 0)`. The linear scalar ODE `y'' + (g.scalarCurvature (c t) / 2) y = 0` has smooth coefficients, so global existence/uniqueness on compact intervals yields a `C^∞` solution `y : ℝ → ℝ`.
  - In dimension 2 with TauCeti's curvature convention (`R(J, c')c' = K_g(⟨c', c'⟩ J - ⟨J, c'⟩ c') = K_g J` for normal `J = y N` and unit `c'`), `D_t²(y N) + R(y N, c')c' = (y'' + K_g y) N = 0`, so `J = y N` satisfies `IsJacobiFieldOn IB c J univ` and orthogonality to `c'`, matching all hypotheses of the Jacobi-field derivative identity in `externalSymplecticReturn`.
- **Step 3 (Use the marked holonomy sign):**
  - At `T = γ.period`, `geodesicFlow g T γ.point = γ.point` gives `c(T) = c(0)` and `c'(T) = c'(0)` (after transport along `ha : c T = c 0`). Since `N(T)` and `N(0)` are unit vectors in the 1D space `θ⊥`, `ha ▸ N(T) = σ • N(0)` for `σ ∈ {-1, 1}`.
  - The derivative identity of `externalSymplecticReturn` applied to `J = y N` gives `fderiv ℝ P 0 (y₀ N(0), y₁ N(0)) = (σ y(T) N(0), σ y'(T) N(0))`; equality with `(y₀ N(0), y₁ N(0))` and `σ² = 1` yield `y(T) = σ y₀` and `y'(T) = σ y₁`.
  - Parallel-transport uniqueness identifies `ht ▸ N(t + T) = σ • N(t)` for all `t : ℝ`, and ODE uniqueness using periodicity of `t ↦ K_g(c(t))` identifies `y(t + T) = σ y(t)` and hence `y'(t + T) = σ y'(t)` for all `t : ℝ`.
- **Coverage, source alignment, reuse citations, sketch readiness:** Covers arbitrary marked periods (including positive iterates) and one-sided orbits (`σ = -1`), matches `paper/sections/05-selection.tex:78-85` and `Contreras §2 pp. 766-767`, has no stale reuse-map citations, and is ready for a Lean sketch.

---

### 2. `GE-S5-periodicIndex` — **PASS**

**Frozen target inspected:** `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicIndex.lean:32-44` (`GrassmannianYangyang.periodicIndex`).

**Frozen proof and definition inputs inspected:**
- `GE-L5.1` (`MinimizingPeriod.lean:32-37`, verified via `--review`)
- `GE-D5-class` (`Represents.lean:26-27`, `FreeClass.lean:34-49`, `Loop.lean:25-115`)
- `TauCeti` curvature conventions (`Jacobi/Basic.lean:65`, `Scalar/Basic.lean:33-35`).

**Step-by-step verification:**
- **Step 1 (Build a smooth variation through loops):**
  - For `J = y N`, the common sign `σ ∈ {-1, 1}` cancels (`σ² = 1`), making `t ↦ TotalSpace.mk' B (c t) (J t)` genuinely `T`-periodic and `C^∞`.
  - Smoothness of `exp^h` near the zero section and compactness of `[0, T]` yield a common strip `(-δ, δ) × ℝ` on which `α(s, t) = exp^h_{c(t)}(s J(t))` is jointly `C^∞` and `T`-periodic in `t`.
  - Since `‖V(0, t)‖ = ‖c'(t)‖ = 1`, shrinking the strip ensures `‖V(s, t)‖ ≥ 1/2 > 0` uniformly; hence speed `‖V‖ = √(2e)` is smooth with two continuous `s`-derivatives, and `∂_s² ‖V‖` is uniformly continuous on a smaller closed strip `[-δ₀, δ₀] × [0, T]`. All required smoothness and compactness hypotheses are explicitly stated.
- **Step 2 (Compute the speed derivatives with the curvature sign):**
  - Each `s`-curve `s ↦ α(s, t)` is an affinely parametrized `h`-geodesic (including when `J(t) = 0`, where it is constant), so `D_s W = 0` everywhere.
  - Torsion-freeness gives `D_s V = D_t W`. With TauCeti's curvature sign `R(X, Y)Z = [∇_X, ∇_Y]Z - ∇_{[X,Y]}Z`, `D_s² V = D_s D_t W - D_t D_s W = R(W, V)W = -R(V, W)W`, and in dimension 2 `⟨R(V, W)W, V⟩ = K_h(‖V‖² ‖W‖² - ⟨V, W⟩²)` where `K_h = scalarCurvature / 2`.
  - At `s = 0`: `V = c'`, `W = y N`, `D_s V = D_t(y N) = y' N` (using `D_t N = 0`). For `e = ⟨V, V⟩ / 2`, `e_s(0, t) = ⟨y' N, c'⟩ = 0` and `e_{ss}(0, t) = ‖D_s V‖² - ⟨R(V, W)W, V⟩ = (y')² - K_h y²`.
  - For speed `√(2e)` with value `1` and vanishing first `s`-derivative at `s = 0`, `∂_s² ‖V‖|_{s=0} = e_{ss}(0, t) = (y')² - K_h y²`. Because no division by `‖J‖` occurs, the calculation is valid at zeros of `J`.
  - The derivation is fully self-contained and detailed enough to formalize without any Mathlib second-variation formula.
- **Step 3 (Integrate the expansion uniformly):**
  - Taylor's formula with integral remainder bounds `|‖V(s, t)‖ - 1 - (s²/2) ∂_s²‖V(0, t)‖|` by `(s²/2) · sup_{|r|≤|s|, t∈[0,T]} |∂_s²‖V(r, t)‖ - ∂_s²‖V(0, t)‖|`.
  - Uniform continuity on the compact strip from Step 1 sends the supremum to `0` as `s → 0`, and integrating over `t ∈ [0, T]` gives `L(s) = T + (s²/2) I + o(s²)`.
- **Step 4 (Retain the same deck transformation when the base point moves):**
  - On `UniversalCover (c 0)`, lifting the marked traversal `r ↦ c(T r)` (`r ∈ [0, 1]`) gives `δ : FundamentalGroup M (c 0)` with `h.represents δ γ` (exact hypothesis of `GE-L5.1`, which needs no `δ ≠ 1` assumption).
  - Covering homotopy lifting of `(u, r) ↦ α(u s, T r)` from the initial lift, combined with `T`-periodicity of `α` in `t` and uniqueness of path lifting for `u ↦ L(u, 1)` vs `u ↦ δ • L(u, 0)`, shows that `r ↦ α(s, T r)` satisfies `HasMonodromy (UniversalCover.proj (x₀ := c 0)) δ`, handling moving basepoints (`J(0) ≠ 0`) and iterates cleanly.
- **Step 5 (Apply minimality and take the quadratic limit):**
  - Each `r ↦ α(s, T r)` is `C^∞`, hence `IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 · 0 1`. Applying `GrassmannianYangyang.minimizingPeriod` (`GE-L5.1`) yields `ENNReal.ofReal T ≤ h.loopLength (fun r ↦ α(s, T r))`.
  - Substituting `t = T r` (`T > 0`) identifies `h.loopLength (fun r ↦ α(s, T r)) = ENNReal.ofReal (L(s))`, so `T ≤ L(s)` in `ℝ`. Subtracting `T`, dividing by `s²/2` for small `s ≠ 0`, and letting `s → 0` yields `0 ≤ I`.
- **Coverage, source alignment, reuse citations, sketch readiness:** Covers iterates and one-sided orbits (`σ = -1`) with no orientability, primitivity, or `δ ≠ 1` restriction; matches `paper/sections/05-selection.tex:9-25, 89-94` and `GE-L5.1`; has no stale reuse-map citations; and is ready for a Lean sketch. (Non-blocking note: the prose Statement uses `h` for the metric while the frozen Lean signature uses `g`, and the frozen Lean signature exports only `0 ≤ I` while keeping the `o(s²)` expansion internal to the proof, as already documented in `Lean correspondence` and accepted in `geodesics-periodic-statement-v1.md`.)

---

### 3. `GE-S5-bumpIndex` — **PASS**

**Frozen target inspected:** `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/BumpIndex.lean:16-24` (`GrassmannianYangyang.bumpIndex`).

**Proof inputs:** none (self-contained real analysis / scalar ODE lemma).

**Step-by-step verification:**
- **Step 1 (Cancel both boundary signs):**
  - Since `ContDiff ℝ ∞ y` and `y''(t) + K(t) y(t) = 0`, `d/dt (y(t) y'(t)) = (y'(t))² + y(t) y''(t) = (y'(t))² - K(t) y(t)²`.
  - By FTC on `[0, T]`, `∫₀ᵀ ((y')² - K y²) dt = y(T) y'(T) - y(0) y'(0) = (σ y(0))(σ y'(0)) - y(0) y'(0) = 0` since `σ ∈ {-1, 1}` gives `σ² = 1`.
  - Continuity of `y`, `y'`, `K`, `χ` gives interval integrability on `[0, T]`, and linearity yields `∫₀ᵀ ((y')² - (K + ε χ) y²) dt = -ε ∫₀ᵀ χ y² dt`.
- **Step 2 (Find a strictly positive subinterval):**
  - Continuity of `χ` and `χ(t₀) > 0` at `t₀ ∈ (0, T)` give an open subinterval around `t₀` inside `(0, T)` on which `χ > 0`.
  - If `y` vanished on that open interval, then `y(t₀) = 0` and `y'(t₀) = 0`. For the first-order linear system `(y, y')' = (y', -K y)` with continuous coefficient `K` on the compact segment `[0, t₀]`, ODE uniqueness forces `(y(0), y'(0)) = (0, 0)`, contradicting `hinit`.
  - Hence `χ(t₁) y(t₁)² > 0` at some `t₁ ∈ (0, T)`, so by continuity `χ y²` is bounded below by a positive constant on a closed subinterval of positive length inside `[0, T]` and nonnegative elsewhere on `[0, T]`. Thus `∫₀ᵀ χ y² dt > 0`, and multiplying by `-ε < 0` gives `-ε ∫₀ᵀ χ y² dt < 0`.
- **Coverage, source alignment, reuse citations, sketch readiness:** Covers arbitrary `T > 0` and both `σ = ±1`, matches `paper/sections/05-selection.tex:82-91`, has no unresolved names or stale reuse-map citations, and is directly ready for a Lean sketch.

---

## What Was Not Checked

- Did not compile Lean proof files or sketches (`PeriodicJacobi.lean`, `PeriodicIndex.lean`, `BumpIndex.lean` remain `by sorry` stubs at `statement-frozen`), and did not run full Lake builds or `--lean`/`--deep` axiom audits.
- Did not run `check_blueprint.py --review` on the target nodes themselves (their frozen statements were already reviewed and passed in `campaign/reviews/geodesics-periodic-statement-v1.md`) or on the audited `GE-D1-*` definitions (their Lean files and underlying `Multipliers.lean`/`FreeClass.lean`/`Loop.lean` definitions were inspected directly on disk to respect the heavy-load single-file constraint).
