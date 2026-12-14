# Acceptance Review: `lead-3-fermi-acceptance` (`GE-S5-Fermi` v1)

## Provenance

- **Reviewer**: `antigravity` / Gemini 4 Neon (Medium), effort `default`
- **Role / Stage**: `reviewer` / `acceptance` (independent; authored nothing in `geodesics`)
- **Task / Dispatch**: `task_57442e96de74` / `ctx_b8150a94c1c1`
- **Orca Session**: `orca_session_id:0c7d49f2-55e2-4613-9535-d1645f3d6426`
- **Terminal Handle**: `structworker_1802ba2a-c9bb-46f9-a893-81c942d8cc9a`
- **Date**: 2026-12-14
- **Reviewed Candidate Commit**: `7af318a546dab721b8473091bb330d659390febc` (branch `formalize-thm11`)
- **Integration Manifest**: `campaign/reviews/lead-3-fermi-integration.json` (generated at commit `38dc449bd13740923378f5ece4a9689aabce6e4b`, published at `7af318a546dab721b8473091bb330d659390febc`)

## Reviewed Blobs (Receipt Hashes)

Computed by `campaign_ops.py receipt-hashes --commit 7af318a546dab721b8473091bb330d659390febc blueprint/nodes/GE-S5-Fermi.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/FermiControls.lean campaign/reviews/lead-3-fermi-integration.json paper/sections/05-selection.tex`:

- `08862f096a9df3baf3dd7bde9d09601c45be3f284f23dda5ac7e5947ec875a18  blueprint/nodes/GE-S5-Fermi.md`
- `98cd2f79746538a99aaa4e403de12a538bc8873f763fbc6d0c2641429db16b3f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean`
- `83fa18678f49f242ea668a82b1b6e951c2af3a63bea49f90d5cae946f1539c51  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/FermiControls.lean`
- `d5e518b02ecc44facad75686dd41f372e34dab121d322a5e2ab7f68a08e57041  campaign/reviews/lead-3-fermi-integration.json`
- `e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex`

Working-tree verification (before appending the acceptance review log line): `git diff 7af318a546dab721b8473091bb330d659390febc -- blueprint/nodes/GE-S5-Fermi.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/FermiControls.lean campaign/reviews/lead-3-fermi-integration.json` produced empty output. All node, frozen, provider, and source hashes match `campaign/reviews/lead-3-fermi-integration.json` byte for byte.

## Summary Verdict

| Node | Declaration | Interface | Conditional on external stubs | Scope | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-S5-Fermi` | `GrassmannianYangyang.fermiControls` | v1 (`n1:000000004dd68760`) | none (`{}`) | `acceptance` | **PASS** |

## Mechanical & Provenance Checks

1. **Integration manifest (`campaign/reviews/lead-3-fermi-integration.json`)**: `verdict: PASS`, `conditional_on: {}` (empty conditional set), `lean: { GE-S5-Fermi: proved }`, live fingerprint `n1:000000004dd68760` equals recorded fingerprint, `holes: PASS`, `quality: PASS`, `joint-import: PASS`, `freeze-to-current: PASS`, `review-chronology: PASS`, `provider-chronology: PASS`, `import-closure: PASS`, `file-hashes: PASS`, `source-provenance: PASS`, `config-pins: PASS`.
2. **Statement & type check**: Executed `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review GE-S5-Fermi` — exit code 0, `[statement checked]`, zero elisions (`⋯`). Confirmed the divByZero advisory (`x / 0 = 0`) arises solely from constant division by `2 : ℝ` in `-(p.2 ^ 2) * χ i p.1 / 2`, `h.scalarCurvature x / 2`, and `g.scalarCurvature x / 2`, which is benign.
3. **Name check**: Executed `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-3-fermi-integration.json ../blueprint/nodes/GE-S5-Fermi.md` — exit code 0:
   - `OK ../campaign/reviews/lead-3-fermi-integration.json: 0 name(s) resolved, 0 unresolved`
   - `OK ../blueprint/nodes/GE-S5-Fermi.md: 4 name(s) resolved, 0 unresolved`
   - `OK check-names: 2 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`
4. **Git chronology (`git log --stat`)**:
   - `b0637f604`: frozen stub `Frozen/Paper/FermiControls.lean` stated.
   - `10a28572c`: independent statement review (`ctx_4ffc05e95680`, PASS) published.
   - `d176d1f3e`: `GE-S5-Fermi` frozen.
   - `d14f4c810`: expansion of `GE-S5-Fermi` added.
   - `8e1523bb1`: `Provider/Paper/FermiControls.lean` first committed (strictly after freeze `d176d1f3e`).
   - `38dc449bd`: independent expansion review (`ctx_171a634cbfbf`, PASS) published and `Frozen/Paper/FermiControls.lean` linked to `Provider.fermiControls` without altering the v1 statement type.
5. **Input definitions verified directly**:
   - `Frozen/Paper/ConformalFamily.lean` (`conformalFamily g f t := g.conformal (∑ i, t i • f i)`), `Frozen/Geometry/SmoothMetric.lean`, `Frozen/Geometry/MarkedOrbit.lean`, `Frozen/Geometry/GeodesicFlow.lean`, `Frozen/Geometry/UnitSphere.lean`, `Frozen/Geometry/NoConjugatePoints.lean`.
   - `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean` (`SmoothMetric.conformal` rescales the inner product by `Real.exp (2 * u x)`).
   - `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ParallelNormal.lean` (`parallel_tangent_frame` produces a smooth parallel orthonormal frame over `ℝ` without periodicity or orientability assumptions).
   - `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Conformal/Basic.lean` (`scalarCurvature_rescale_of_finrank_eq_two`: `Scal^(e^(2φ) g) = e^(-2φ) (Scal^g - 2 Δφ)` with `Δ = div grad` and `Scal = 2 K` in dimension 2).

---

## Finding-by-Finding Mathematical & Proof-Route Review

### 1. Linked Type v1 and Source Fidelity (`paper/sections/05-selection.tex:62–76`) — **PASS**

- `Frozen/Paper/FermiControls.lean` links `GrassmannianYangyang.fermiControls` directly to `Provider.fermiControls` with unchanged v1 type (`n1:000000004dd68760`).
- Matches `paper/sections/05-selection.tex:62–76` and the node Statement/Conventions: for any smooth closed connected 2-manifold `(M, g)` (no orientability or `χ(M)` hypothesis), marked orbit `γ`, isolated open arc `I ⊆ (0, γ.period)`, and finite family of `γ.period`-periodic smooth nonnegative functions `χ : Fin m → ℝ → ℝ` with `tsupport (χ i) ∩ [0, γ.period) ⊆ I`, produces a single family `f : Fin m → C^∞(M, ℝ)` chosen before the arbitrary signed coefficients `ε : Fin m → ℝ`, realizing the local Fermi quadratic form `-r² χᵢ(s) / 2` (or local vanishing off `tsupport χᵢ`), preserving the 0- and 1-jet of the metric in charts along the trace, and shifting Gaussian curvature `scalarCurvature / 2` by `∑ i, ε i * χ i t`.

### 2. Compact Support and Seam Separation — **PASS**

- `hχ₀` uses `I ⊆ Ioo 0 γ.period` and `tsupport (χ i) ∩ Ico 0 γ.period ⊆ I` to deduce `0 ∉ tsupport (χ i)`.
- `notMem_tsupport_period` uses `γ.period`-periodicity of `χ i` to deduce `γ.period ∉ tsupport (χ i)`.
- `supported_period_in_arc` concludes `S := tsupport (χ i) ∩ Icc 0 γ.period ⊆ I`, so `S` is compact inside the open set `I`, strictly separated from the seam at both `0` and `γ.period`.

### 3. Normal Flow, Inverse Function Theorem, and Ambient Cutoff Extension — **PASS**

- `exists_normalFlow`: Uses `UnitTangent.geodesic` and `parallel_tangent_frame` to build a single smooth global normal flow `F (s, r) = (g.flow r (z s)).val.proj` over `ℝ × ℝ` with `F (s, 0) = c s`, `mfderiv F (s, 0) (1, 0) = c'(s) = N 0 s`, `mfderiv F (s, 0) (0, 1) = N 1 s`, orthonormal columns, and `IsLocalDiffeomorphAt IP IB ∞ F (s, 0)` for all `s ∈ ℝ`. No global periodicity or orientability of `M` is assumed.
- `exists_fermiBump`: Separates `S ⊆ V` with `closure V ⊆ I` compact. By the isolation hypothesis `hisol`, `F` is injective on `closure V ×ˢ {0}`, so TauCeti's `exists_isOpen_superset_isLocalDiffeomorphOn` yields a `PartialDiffeomorph` `e` on an open neighborhood `U ⊇ closure V ×ˢ {0}`. The complementary trace `A := c '' (Icc 0 T \ V)` is closed and disjoint from `c '' S` (checked explicitly for both `t < T` and the seam `t = T` via `c T = c 0`). TauCeti's `exists_contMDiff_one_nhds_tsupport_subset` supplies a smooth ambient cutoff `σ` equal to `1` near `c '' S` with `tsupport σ ⊆ e.target \ A`, extending `σ • (φ ∘ e.symm)` smoothly by zero to `M`.
- Both branches (`t ∉ tsupport χ`, splitting on `t ∈ V` vs `t ∉ V`; and `t ∈ tsupport χ`, using `σ = 1` near `c t`) are verified cleanly for `t ∈ [0, T)`, and `shifted_fermi_germ` translates `F` by `shift p = p - (n • T, 0)` (via `toIcoDiv`) to cover all real times `t ∈ ℝ`.
- Note on relation to approved expansion: using a single global parallel normal flow `F` and an ambient cutoff `σ` with `tsupport σ ⊆ e.target \ A` is a cleaner, mathematically equivalent realization of Steps 1–3 of the expansion (which had sketched merging finitely many intervals and summing local pieces).

### 4. Normalized Normal Derivative and Bump Jet Calculation — **PASS**

- `normal_inverse_derivative` applies `mfderiv_localInverse_apply_mfderiv_apply` to obtain `mvfderiv IB (Prod.snd ∘ inv) x (mfderiv IP IB F (t, 0) p) = p.2`.
- `bump_jet` decomposes `f =ᶠ[𝓝 x] a * Q` with `r = Prod.snd ∘ inv`, `Q = r * r`, `a = -χ ∘ (Prod.fst ∘ inv) / 2`, proves `r x = 0`, `Q x = 0`, `HasMFDerivAt Q x 0`, `mfderiv f x = 0`, `mgradient Q x = 0`, and `mgradient r x = L (0, 1)` from `eq_mgradient_iff`, surjectivity of `L`, and orthonormality (`hunit`, `horth`). Two applications of `laplaceBeltrami_mul_of_contMDiffAt` yield `laplaceBeltrami Q x = 2` and `laplaceBeltrami f x = -χ t`. Off `tsupport (χ i)` mod `T`, local vanishing of `f i` yields `0 = -χ i t`.

### 5. Conformal Chart Jet and Curvature Identities for Arbitrary Signed Sums — **PASS**

- `sum_bump_derivative` shows `mfderiv (∑ i, ε i • f i) x = 0` by `Finset` induction for arbitrary real `ε : Fin m → ℝ`.
- `conformal_chart_jet` writes `G (g.conformal u) =ᶠ[𝓝 y] fun z ↦ exp(2 * (u ∘ e.symm) z) • G g z` in `extChartAt IB x`, deduces `E y = 1` and `HasFDerivAt E 0 y` from `u x = 0` and `mfderiv u x = 0`, and applies `fderiv_fun_smul` to obtain equality of both the chart metric and its `fderiv` at `chartAt B x x`.
- `conformal_family_jet` uses linearity of `laplaceBeltrami` to obtain `Δ_g u(x) = -∑ i, ε i * χ i t`, then applies TauCeti's `g.scalarCurvature_rescale_of_finrank_eq_two` to obtain `h.scalarCurvature x / 2 = g.scalarCurvature x / 2 + ∑ i, ε i * χ i t` for all real `ε : Fin m → ℝ` without sign or disjointness restrictions.

### 6. Code Quality and API — **PASS**

- All 10 helper theorems in `Provider/Paper/FermiControls.lean` are `private`; only `Provider.fermiControls` is public.
- No `sorry`, `admit`, custom axioms, or unnamed global instances. Clean reuse of `TauCeti` and `GrassmannianEquidistribution`.

---

## What Was Not Checked

- Did not re-run `integration_check.py`, `lake build`, `quality_report.py`, or a fresh Lean axiom probe (`#print axioms`) locally; relied on the passing committed integration manifest (`campaign/reviews/lead-3-fermi-integration.json`, sha256 `d5e518b02ecc44facad75686dd41f372e34dab121d322a5e2ab7f68a08e57041`) and the brief's reported provider axiom check (`propext`, `Classical.choice`, `Quot.sound`). Full milestone build and `--deep` axiom audit remain with `remote_verify.py`.
- `overleaf/sections/05-selection.tex` was not separately inspected; canonical source `paper/sections/05-selection.tex:62–76` was checked.
