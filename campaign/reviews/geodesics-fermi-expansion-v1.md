# Expansion Review: `geodesics-fermi-expansion-v1`

## Provenance

- **Reviewer**: `antigravity` / Gemini 4 Neon (Medium), effort `default`
- **Role / Stage**: `reviewer` / `expansion` (independent; authored nothing in `geodesics`)
- **Task / Dispatch**: `task_2c8b103c78ad` / `ctx_171a634cbfbf`
- **Orca Session**: `orca_session_id:5291fa5c-27ac-426f-936e-c91451a1e6fd`
- **Terminal Handle**: `structworker_fef7285d-810d-4814-b72d-bbc693b6f53c`
- **Date**: 2026-12-14
- **Candidate Commit**: `d14f4c81053d73b4d2c025aeb02573b9641d55da`

## Reviewed Blobs (Receipt Hashes)

Computed by `campaign_ops.py receipt-hashes --commit d14f4c81053d73b4d2c025aeb02573b9641d55da blueprint/nodes/GE-S5-Fermi.md blueprint/nodes/GE-S5-self.md blueprint/nodes/GE-D5-conformal.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelfPairs.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalFamily.lean`:

- `efc3b8a414b51f2fb10c7ab5ae5b93b047e82b773aa1cb1b408302090ad9c84f  blueprint/nodes/GE-S5-Fermi.md`
- `27fa00a8da742144252b4a48e539b204834f022230bdcbacdc5ffedf1fafe14a  blueprint/nodes/GE-S5-self.md`
- `955ec50d4ddf3edb41e69360e3fadf290bdb8b9fae44fc30ebf1f6f6c0f1b208  blueprint/nodes/GE-D5-conformal.md`
- `42df34ce2aa8064d74a2188318642cd47da38d9a7dcc559ceabe3d027d3f425f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean`
- `beac008df94fe5c397c88307d6444951e22424631fc1e07df5be4ffb7c663e9c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelfPairs.lean`
- `9e601af09bc149c94e4a12e03776ad5d5a96dea4411efab2f3e03f90ea55d335  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalFamily.lean`

Working-tree verification (before appending the review log line): `git diff d14f4c81053d73b4d2c025aeb02573b9641d55da -- blueprint/nodes/GE-S5-Fermi.md` produced empty output (exact match to candidate commit).

## Summary Verdict

| Node | Declaration | Scope | Verdict |
| --- | --- | --- | --- |
| `GE-S5-Fermi` | `GrassmannianYangyang.fermiControls` | `expansion` | **PASS** |

## Mechanical Checks

1. `python3 .../check_blueprint.py --proof-layout GE-S5-Fermi` — exit code 0:
   `ok GE-S5-Fermi: Proof layout as the sketch gate requires`
2. `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-Fermi.md` — exit code 0:
   `OK check-names: 1 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`
3. `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review <ID>` for `GE-S5-Fermi`, `GE-D5-conformal`, `GE-S5-self`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow` — all exited 0 (`[statement checked]`). Frozen abbrevs `GE-D1-sphere` (`UnitSphere`) and `GE-D1-region` (`NoConjugatePoints`) were inspected directly in `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/`.

---

## Reuse-Map Citations Check

- `SmoothMetric.conformal` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:30`): directly underlies `GrassmannianYangyang.conformalFamily g f ε = g.conformal (∑ i, ε i • f i)` (`GE-D5-conformal`). Apt.
- `SmoothMetric.conformal_same_orbit` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:29`): establishes that `u = 0` and `HasMFDerivAt IB 𝓘(ℝ) u (c t) 0` along the trace preserve unit speed, the metric spray, and the marked periodic orbit for `g.conformal u` with arbitrary signed `u`. Apt as the first-jet / orbit-preservation reference (note that `fermiControls` itself states the first-jet agreement `u x = 0`, `mfderiv u x = 0`, `G h = G g`, `fderiv (G h) = fderiv (G g)` directly, without needing to construct the lifted `PeriodicTrajectory`).

---

## Step-by-Step Mathematical and Lean-Interface Review

### Step 1: Separate the compact parameter supports from other visits — **PASS**

- **Relation to `GE-S5-self`**: In `GrassmannianYangyang.fermiControls`, the isolation hypothesis `∀ s ∈ I, ∀ t ∈ Ico 0 γ.period, c s = c t → s = t` is supplied directly, without requiring primeness of `γ`. Step 1 explicitly and accurately notes that `GE-S5-self` supplies such an isolated `I` for prime orbits (as used by consumers like `GE-S5-smoothReturn`), while `fermiControls` itself works directly from the given isolation hypothesis.
- **Compactness of `S`**: Let `S = ⋃ i : Fin m, tsupport (χ i) ∩ Ico 0 T` (`T = γ.period`). Since `I ⊆ Ioo 0 T` is open and `tsupport (χ i) ∩ Ico 0 T ⊆ I`, `0 ∉ tsupport (χ i)`. Because `tsupport (χ i)` is closed and `T`-periodic, it misses a neighborhood of both `0` and `T`, so `tsupport (χ i) ∩ Ico 0 T = tsupport (χ i) ∩ Icc 0 T` is closed in `[0, T]`, hence compact; `S` is a finite union of compact sets inside `I`.
- **Empty case & interval cover**: If `S = ∅`, then `χ i ≡ 0` by `T`-periodicity and `f i = 0` satisfies both clauses of `fermiControls` trivially. For `S ≠ ∅`, covering `S` by finitely many intervals with closure in `I`, merging overlapping/touching intervals to obtain finitely many pairwise disjoint closed intervals `[a_k, b_k] ⊆ I` whose interiors cover `S`, and choosing smaller closed intervals `[a'_k, b'_k] ⊂ (a_k, b_k)` still covering `S` is completely sound.
- **Embedding & separation**: On each `[a_k, b_k] ⊆ I ⊆ [0, T)`, `c` is a continuous injective immersion from a compact interval into Hausdorff `M`, hence an embedding. For each `k`, `c([a'_k, b'_k])` is compact and disjoint from the compact set `c([0, T] \ (a_k, b_k))` (and from `c([a'_j, b'_j])` for `j ≠ k`) by the isolation hypothesis and `T`-periodicity (`c(0) = c(T)`).

### Step 2: Choose normal coordinates on each arc — **PASS**

- **Parallel normal and flow map**: Along each `[a_k, b_k]` (with a slight extension `[a_k - η, b_k + η] ⊂ I` for endpoint charts), parallel transport of a unit normal `N(s)` orthogonal to `c'(s)` exists smoothly without any orientability assumption on `M` (since `dim M = 2`). Defining `F_k(s, r) = (g.flow r (c(s), N(s))).val.proj` yields a smooth map on `ℝ × ℝ` with `F_k(s, 0) = c(s)`, `r ↦ F_k(s, r)` following the unit-speed geodesic from `z_s = (c(s), N(s)) ∈ g.Sphere`, and orthonormal derivative columns `dF_k(s, 0)(1, 0) = c'(s)` and `dF_k(s, 0)(0, 1) = N(s)`, matching lines 43–48 of `FermiControls.lean`.
- **Injectivity and tubular separation**: Because `dF_k(s, 0)` is an isomorphism, `F_k` is a local diffeomorphism near `(s, 0)`. The compactness-subsequence argument on `[a_k, b_k] × [-1/n, 1/n]` (using injectivity of `c` on `[a_k, b_k]` and local injectivity of `F_k` at `(s, 0)`) correctly yields `ε_k > 0` such that `F_k` is injective on `[a_k, b_k] × [-ε_k, ε_k]`. Shrinking to `0 < ρ_k ≤ ε_k` by compact separation ensures the closed tubes `T_k = F_k([a'_k, b'_k] × [-ρ_k, ρ_k])` are pairwise disjoint and miss `c([0, T] \ (a_k, b_k))`, so any trace point `c(t) ∈ T_k` (`t ∈ [0, T)`) must have `t ∈ (a_k, b_k)` and `(t, 0) = (s, r)` by injectivity of `F_k`.

### Step 3: Extend the controls and check every real time — **PASS**

- **Global smooth extension**: Choosing a smooth cutoff `ρ : ℝ → ℝ` with `tsupport ρ ⊆ (-ρ_k, ρ_k)` and `ρ ≡ 1` near `0`, each local piece `f_{i,k}(F_k(s, r)) = -r² χ_i(s) ρ(r) / 2` has compact support inside `T_k ⊂ F_k((a_k, b_k) × (-ρ_k, ρ_k))` (since `tsupport (χ_i) ∩ [a_k, b_k] ⊆ [a'_k, b'_k]`), hence extends smoothly by `0` to `M`. Pairwise disjointness of the `T_k` ensures `f_i = ∑_k f_{i,k}` is smooth and agrees with `f_{i,k}` near `T_k`.
- **Case analysis for every `t ∈ ℝ`**: Writing `t = t_0 + n T` with `t_0 ∈ [0, T)`, `n ∈ ℤ`:
  - If `t_0 ∉ tsupport (χ_i)`, then `χ_i(t) = 0` and `c(t) = c(t_0)` lies outside the closed set `⋃_k F_k((tsupport (χ_i) ∩ [a'_k, b'_k]) × tsupport ρ) ⊇ tsupport (f_i)` (by Step 2's identification of trace visits with `r = 0`), giving the first disjunct `χ i t = 0 ∧ ∀ᶠ x in 𝓝 (c t), f i x = 0`.
  - If `t_0 ∈ tsupport (χ_i)` (including boundary zeros of `χ_i`), then `t_0 ∈ [a'_k, b'_k] ⊂ (a_k, b_k)` for a unique `k`. Translating `F̃(s, r) = F_k(s - n T, r)` yields the local smooth Fermi parametrization near `(t, 0)` with `ρ(r) = 1`, `f_i(F̃(s, r)) = -r² χ_i(s) / 2` (by `T`-periodicity of `χ_i` and disjointness of `T_j` for `j ≠ k`), `F̃(s, 0) = c(s)`, and the same unit-normal flow and orthonormality properties. No global normal field is needed.
- *Non-blocking Lean sketch note*: When formalizing, define `f_{i,k}` on the larger open tube `F_k((a_k, b_k) × (-ρ_k, ρ_k))` (where `tsupport (χ_i) ∩ [a_k, b_k] ⊆ [a'_k, b'_k] ⊂ (a_k, b_k)`), so the support of `f_{i,k}` is strictly inside the open diffeomorphism image.

### Step 4: Compute the jets for arbitrary signed sums — **PASS**

- At every trace point `x = c(t)`:
  - Off `tsupport (χ_i)` mod `T`, `f_i` vanishes near `x`, so `f_i(x) = 0`, `df_i(x) = 0`, `Δ_g f_i(x) = 0 = -χ_i(t)`.
  - On `tsupport (χ_i)` mod `T`, differentiating `-r² χ_i(s) / 2` at `r = 0` gives value `0`, first partials `(0, 0)` (hence `mfderiv IB 𝓘(ℝ) (f_i) x = 0`), and second partials `∂_{ss} = 0`, `∂_{sr} = 0`, `∂_{rr} = -χ_i(t)`. Since `df_i(x) = 0`, the connection term in `Hess_g f_i(x)` vanishes; since `{c'(t), N(t)}` is `g`-orthonormal, `Δ_g f_i(x) = -χ_i(t)` (with `Δ_g = div_g grad_g`).
- By linearity, `u = ∑ i, ε_i • f_i` satisfies `u(x) = 0`, `mfderiv IB 𝓘(ℝ) u x = 0`, and `Δ_g u(x) = -∑ i, ε_i χ_i(t)` for every `ε : Fin m → ℝ`.
- In `chartAt B x`, `G h = exp(2 u ∘ chartAt⁻¹) • G g`, so `u(x) = 0` and `mfderiv u x = 0` immediately give `G h (chartAt B x x) = G g (chartAt B x x)` and `fderiv ℝ (G h) (chartAt B x x) = fderiv ℝ (G g) (chartAt B x x)` by the product rule, matching lines 54–56 of `FermiControls.lean`.

### Step 5: Evaluate the exact curvature change — **PASS**

- **Sign and convention verification against TauCeti**: Checked `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Scalar/Basic.lean:34,214-222,291-308`. TauCeti uses Lee's convention `R(w, u)v = κ (⟨u, v⟩ w - ⟨w, v⟩ u)` with `scalarCurvature = n(n - 1)κ = 2K` in dimension 2, so `⟨R(e_1, e_2)e_2, e_1⟩ = +K` and `scalarCurvature / 2 = K`.
- **Conformal curvature computation**: For `h = e^{2u} g`, the connection difference is `D^k_{ij} = \tilde{Γ}^k_{ij} - Γ^k_{ij} = δ^k_i u_j + δ^k_j u_i - g_{ij} u^k`. In `g`-normal orthonormal coordinates at `x`, `g_{ij}(x) = δ_{ij}`, `Γ^k_{ij}(x) = 0`, `u(x) = 0`, and `u_i(x) = 0`, so `D^k_{ij}(x) = 0` and quadratic terms vanish. Hence:
  `Δ ⟨R(e_1, e_2)e_2, e_1⟩ = ∂_1 D^1_{22} - ∂_2 D^1_{12} = ∂_1(-u_1) - ∂_2(u_2) = -(u_{11} + u_{22}) = -Δ_g u(x)`.
- Since `h(x) = g(x)`, `{e_1, e_2}` remains `h`-orthonormal at `x`, and `h.scalarCurvature x / 2 = g.scalarCurvature x / 2 - Δ_g u(x) = g.scalarCurvature x / 2 + ∑ i, ε_i χ_i(t)`, holding for all real `ε : Fin m → ℝ` without sign or overlap restrictions.
- *Non-blocking Lean sketch note*: TauCeti already provides `Bundle.ContMDiffRiemannianMetric.scalarCurvature_rescale_eq_sum`, and at `x` where `D(x) = 0` the curvature difference formula `R^h(X, Y)Z - R^g(X, Y)Z = (∇^g_X D)(Y, Z) - (∇^g_Y D)(X, Z)` holds tensorially in any chart, offering a direct alternative to constructing `g`-normal coordinates if convenient in Lean.

---

## Source Correspondence & Sketch Readiness

- Faithfully matches `paper/sections/05-selection.tex:50–56,62–76` while cleanly extending to an arbitrary finite family with arbitrary signed real coefficients `ε : Fin m → ℝ` (explicitly documented in `Open issues` `[note]` as required for `GE-S5-smoothReturn`).
- Every step follows from the frozen inputs and standard smooth-manifold/Riemannian arguments at a level of detail sufficient for a Lean sketch without consulting the paper.
- No blocking issues, missing reductions, or open doubts found.

## What Was Not Checked

- No Lean proof sketch or provider implementation exists yet; compilation, proof bodies, and axiom closure (`--lean`, `--deep`) were not checked.
- `overleaf/sections/05-selection.tex` was not separately inspected (the canonical source `paper/sections/05-selection.tex:50-76` was checked).
