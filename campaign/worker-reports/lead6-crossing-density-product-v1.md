# Lead 6 Preparation Report: `GE-S4-densityAngle` Step 2 & Step 3 Borel Count

## Provenance

- **Target:** `GE-S4-densityAngle` (`GrassmannianYangyang.liouvilleCrossingDensity`)
- **Scope:** Report-only preparation for Step 2 (injective slice shrinking, Borel slice-to-path recentering with `endpointCurrent` transverse-product law, strip-measure comparison) and Step 3 (countable disjointification of crossing incidences and everywhere-measurability of `Measure.count (visits line)`). Excludes Step 1 geometric Jacobian / volume calculation and Step 3–4 folded angle integral.
- **Worker configuration:** `antigravity` / Gemini 4 Neon (Low) / `default`, role `worker_routine`, stage `prepare`, pool index 1 of 2
- **Orca IDs:** Task `task_9c6faf7cab18`, Dispatch `ctx_16b5be9299ac`, Session `orca_session_id:81120fb1-7794-4d2c-aa8f-caaaa9808e3f`
- **Assigning Lead:** Lead 6 (`task_0ea9d6c105ee` / `ctx_e7f43c5d0ffd`)
- **Main HEAD:** `8d1196e18d933a0df1f3fd02cf96c3cbb8f9ad56`
- **Lean build / provider edit:** None (report-only preparation).

## Input Hashes (SHA-256)

- `d68a91a645dd0ea634a1fef22fa1c073ff8d29dec30c350a051f486d6d43ed61`  `blueprint/nodes/GE-S4-densityAngle.md`
- `55eea38863b379853e3fd444663514a9f6152cca0503b812ae68d9db6727647a`  `blueprint/nodes/GE-D4-push.md`
- `160163fa4e7361f76acab7e9fd23dee94d00f03676837edeff8b1de94c4a76c3`  `blueprint/nodes/GE-S4-lift.md`
- `73281f0874ac80e392fa9e020bd97fbcdfb501a63d5328ae6692269a4e75b412`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean`
- `f477db97732cd66b1548dc0b2c0dc9dfa0ced2880e1467b0b2cf06598e5bd6a3`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean`
- `e7bebe65d631c0795c641af18e5f539b927539916eb2c05d21c6dc670990e321`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean`
- `ba4a8999842fe3a8efe5e885d9cf7106125aa46ddf4d9aceeb11bb4b7f4cfebc`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransverseDisintegration.lean`
- `2737e70ae3552cd76f61eece70db48e43a60fd8be7ed5b4f6a6d05c2ceb519e0`  `formalization_Yangyang/GrassmannianYangyang/Library/Measures/CoveringFlowDisintegration.lean`

---

## 1. Exact Available APIs

### 1.1 Frozen Target & Input Interfaces

- **`GrassmannianYangyang.liouvilleCrossingDensity`** (`Frozen/Paper/LiouvilleCrossingDensity.lean:22-88`):
  Supplies:
  - `τ : Measure paths` (`paths := C(ℝ, disk)`, `MeasurableSpace paths := borel paths`),
  - `(endpointCurrent g p hp).2.1 (unnormalizedLiouville g) τ`,
  - `initial : paths → UnitSphere g`, `Measurable initial`, `∀ᵐ c ∂τ, isLift c (initial c)`,
  - `(endpointCurrent g p hp).1 (unnormalizedLiouville g) ((τ.prod volume).map (fun q ↦ (q.1 q.2, geodesicFlow g q.2 (initial q.1))))`.
  Requires for every framed smooth arc `(a, b, arc, tangent, normal)` and `S : Set (ℝ × ℝ)` with `MeasurableSet S`:
  - `Measurable (fun line ↦ Measure.count (visits line))` (everywhere on `paths`, not just `τ`-a.e.), and
  - `(∫⁻ line, Measure.count (visits line) ∂τ) = ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 upper), ENNReal.ofReal (|Real.sin z.2| / upper) ∂volume`.

- **`GrassmannianYangyang.endpointCurrent`** (`Frozen/Paper/EndpointCurrent.lean:23-60`):
  - `.1 ν μ` (`lifted`): `(∀ᵐ y ∂μ, p y.1 = baseProjection g y.2) ∧ ∀ W, IsOpen W → InjOn p W → (μ.restrict (W ×ˢ univ)).map Prod.snd = ν.restrict (baseProjection g ⁻¹' (p '' W))`. This is definitionally `SheetLift p (baseProjection g) ν μ`.
  - `.2.1 ν τ` (`transverse`): `SigmaFinite τ ∧ ∃ initial₀, Measurable initial₀ ∧ (∀ᵐ c ∂τ, ∀ t, p (c t) = baseProjection g (geodesicFlow g t (initial₀ c)) ∧ ‖(c 0).val‖ ≤ ‖(c t).val‖ ∧ (‖(c 0).val‖ = ‖(c t).val‖ → 0 ≤ t)) ∧ lifted ν ((τ.prod volume).map (fun z ↦ (z.1 z.2, geodesicFlow g z.2 (initial₀ z.1))))`.

- **`GrassmannianYangyang.transverseDisintegration`** (`Frozen/Paper/TransverseDisintegration.lean:20-52`):
  Given `e : UniversalCover o ≃ₜ disk`, `p : C(disk, M)`, `hp : IsCoveringMap p`, and `deck : FundamentalGroup M o →* (disk ≃ₜ disk)` (constructed by conjugating the `FundamentalGroup M o` action on `UniversalCover o` by `e`), supplies:
  1. **Freeness:** `∀ c, isLine c → ∀ t, c t = c 0 → t = 0`.
  2. **Properness:** `∀ K, IsCompact K → ∃ bound, ∀ c, isLine c → c 0 ∈ K → ∀ t, c t ∈ K → |t| ≤ bound`.
  3. **Unique local lift:** `∃! lift, (endpointCurrent g p hp).1 ν lift`.
  4. **Unique transverse law:** `∃ τ, (endpointCurrent g p hp).2.1 ν τ ∧ (∀ σ, (endpointCurrent g p hp).2.1 ν σ → σ = τ) ∧ ...`.

### 1.2 Public Library APIs in `GrassmannianYangyang.Internal.CoveringFlow`

(`Library/Measures/CoveringFlowDisintegration.lean`)

- `Phase p b` (line 148): `{z : X × V // p z.1 = b z.2}`
- `existsLiftedFlow` (line 154): `∃ Φ : Flow ℝ (Phase p b), ∀ t z, (Φ t z).val.2 = φ t z.val.2`
- `measurable_first_minimum` (line 75): produces Borel `center : A → ℝ` attaining the earliest global minimum of a continuous family `f : A → ℝ → ℝ` with compact sublevels.
- `SheetLift` (line 353), `measurable_incidence` (line 360), `existsUniqueSheetLift` (line 445), `existsPhaseLift` (line 521).
- `Section center` (line 613): `{x : Z // center x = 0}`.
- `centeredCoordinates` (line 617): `Z ≃ᵐ Section center × ℝ` sending `x ↦ (⟨φ (center x) x, ...⟩, -(center x))`, inverse `q ↦ φ q.2 q.1.val`.
- `coords_flow` (line 640): `coords (φ t x) = ((coords x).1, t + (coords x).2)`.
- `product_of_shift_invariant` (line 779): `∃ τ : Measure A, SigmaFinite τ ∧ τ.prod volume = μ`.

### 1.3 Mathlib APIs Used

- `MeasureTheory.Measure.measurable_measure_prodMk_left` (`Mathlib/MeasureTheory/Measure/Prod.lean:96`): `[SFinite ν] → MeasurableSet s → Measurable (fun a ↦ ν (Prod.mk a ⁻¹' s))`.
- `MeasureTheory.Measure.prod_apply` (`Mathlib/MeasureTheory/Measure/Prod.lean:227`): `MeasurableSet s → (μ.prod ν) s = ∫⁻ a, ν (Prod.mk a ⁻¹' s) ∂μ`.
- `MeasureTheory.Measure.count_apply` (`Mathlib/MeasureTheory/Measure/Count.lean:46`) and `MeasureTheory.Measure.count_singleton` (`Count.lean:127`).
- `Set.disjointed`, `Set.disjoint_disjointed`, `Set.iUnion_disjointed`, `MeasurableSet.disjointed`.
- `MeasureTheory.lintegral_tsum`, `Measurable.ennreal_tsum`.

---

## 2. Step-by-Step Route (Steps 2 & 3)

### Step 2A: Shrinking Flow Boxes to Injective Slices
1. Let `D := Ioo a b ×ˢ (Ioo (0 : ℝ) (2 * Real.pi) \ {Real.pi})` be the open crossing parameter domain, `σ : D → Phase p (baseProjection g)` the continuous crossing-vector map `(s, θ) ↦ (arc s, cos θ • u(s) + sin θ • n(s))`, and `Φ : Flow ℝ (Phase p (baseProjection g))` from `existsLiftedFlow`.
2. Step 1 (assumed) gives around each `x₀ ∈ D` an open neighborhood `U₀ ⊆ D` and `ε > 0` such that `Ψ(x, u) := Φ u (σ x)` is injective on `U₀ ×ˢ Ioo (-ε) ε` and pushes forward `|sin θ|/(2π) ds dθ du` to the unique lifted Liouville measure `ρ` on `Phase p (baseProjection g)` (equivalently `μ := ρ.map Subtype.val` satisfying `(endpointCurrent g p hp).1 (unnormalizedLiouville g) μ`).
3. Shrink `U₀` to an open `U ⊆ U₀` with `x₀ ∈ U` such that every `Φ`-orbit meets `σ '' U` at most once (`∀ x y ∈ U, ∀ u : ℝ, Φ u (σ x) = σ y → x = y ∧ u = 0`):
   - Assume for contradiction sequences `x_n, y_n → x₀` in `U₀` and `u_n ∈ ℝ` with `Φ u_n (σ x_n) = σ y_n` and `(x_n, u_n) ≠ (y_n, 0)`.
   - Injectivity of `Ψ` on `U₀ ×ˢ Ioo (-ε) ε` forces `|u_n| ≥ ε`.
   - Continuity of `σ` keeps `{(σ x_n).val.1, (σ y_n).val.1}` in a compact neighborhood `K ⊆ disk` of `arc x₀.1`; properness from `transverseDisintegration` bounds `|u_n| ≤ bound`.
   - Extract a convergent subsequence `u_{n_k} → u_*` with `|u_*| ≥ ε > 0`; continuity gives `Φ u_* (σ x₀) = σ x₀`, contradicting freeness from `transverseDisintegration`.

### Step 2B: Borel Slice-to-Path Recentering & Strip-Measure Comparison (Avoiding Polish-Space Borel Inverse)
1. Construct `center : Phase p b → ℝ` via `measurable_first_minimum` on `f z t := ‖(phasePaths p b Φ z t).val‖` and `coords := centeredCoordinates Φ Φ.cont'.measurable center hm hs : Phase p b ≃ᵐ Section center × ℝ` (exact pattern of `Provider/Paper/TransverseDisintegration.lean`).
2. Obtain `κ : Measure (Section center)` with `SigmaFinite κ` and `κ.prod volume = ρ.map coords`, and note `τ = κ.map j` where `j : Section center → paths := phasePaths p b Φ ∘ Subtype.val` is a `MeasurableEmbedding` (since `Phase p b` is `SigmaCompactSpace` and `paths` is `T2Space`).
   - Note: uniqueness of `τ` and `μ` ties the supplied `τ` in `liouvilleCrossingDensity` to `κ.map j` directly via `(endpointCurrent g p hp).2.1`.
3. **Key simplification (no `PolishSpace C(ℝ, disk)` or Lusin–Suslin needed):**
   - For an injective open slice `U ⊆ U₀` and any Borel `B ⊆ U`, fix `I := Ioo (-ε/2) (ε/2) ⊆ Ioo (-ε) ε` (so `0 < volume I < ⊤`).
   - Because `U ×ˢ Ioo (-ε) ε` is `SigmaCompactSpace` and `Ψ` is continuous and injective into Hausdorff `Phase p b`, `Ψ` is a `MeasurableEmbedding` (same σ-compactness argument as `continuous_measurableEmbedding_of_sigmaCompact`).
   - Hence `Ψ '' (B ×ˢ I)` is `MeasurableSet` in `Phase p b`, and `E := coords '' (Ψ '' (B ×ˢ I))` is `MeasurableSet` in `Section center × ℝ`.
   - By `coords_flow`, `(a, t) ∈ E ↔ ∃ x ∈ B, a = (coords (σ x)).1 ∧ t ∈ (coords (σ x)).2 + I`.
   - By orbit-injectivity of `U`, for each `a : Section center` the fiber `Prod.mk a ⁻¹' E` is either `(coords (σ x)).2 + I` (of Lebesgue measure `volume I`, if `a ∈ A_B := (Prod.fst ∘ coords ∘ σ) '' B`) or `∅` (measure `0`).
   - By `Measure.measurable_measure_prodMk_left`, `a ↦ volume (Prod.mk a ⁻¹' E)` is `Measurable`; hence `A_B = {a | volume (Prod.mk a ⁻¹' E) = volume I}` is **`MeasurableSet` in `Section center`**, and `j '' A_B` is **`MeasurableSet` in `paths`**.
   - By `Measure.prod_apply` on `E` and `κ.prod volume = ρ.map coords`:
     `volume I * κ A_B = (κ.prod volume) E = ρ (Ψ '' (B ×ˢ I)) = volume I * ∫⁻ z in B, ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi)) ∂volume`.
   - Dividing by `0 < volume I < ⊤` (`ENNReal.mul_right_inj`) gives `κ A_B = ∫⁻ z in B, ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi)) ∂volume`.

### Step 3: Countable Disjointification & Everywhere-Measurability of `Measure.count (visits line)`
1. Because `D` is second-countable, cover `D` by countably many open injective slices `U : ℕ → Set (ℝ × ℝ)` from Step 2A, and disjointify: `P k := disjointed U k` (`MeasurableSet (P k)`, pairwise disjoint, `⋃ k, P k = D`).
2. For any `S : Set (ℝ × ℝ)` with `MeasurableSet S`, set `B_k := S ∩ P k ⊆ U k` (Borel) and `A_k := (Prod.fst ∘ coords ∘ σ) '' B_k ⊆ Section center` (`MeasurableSet A_k` by Step 2B).
3. **Everywhere-measurability subtlety (critical):** `liouvilleCrossingDensity` requires `Measurable (fun line ↦ Measure.count (visits line))` for **all** `line : paths`, including uncentered paths where `isLift line (initial line)` holds.
   - Define `goodLift := {line : paths | isLift line (initial line)}`. Since both `t ↦ p (line t)` and `t ↦ baseProjection g (geodesicFlow g t (initial line))` are continuous, `isLift line (initial line)` is equivalent to equality at all `q : ℚ`; since `M` is `T2Space` and `initial` is measurable, `goodLift` is `MeasurableSet` in `paths`.
   - On `goodLift`, the map `line ↦ ⟨(line 0, initial line), ...⟩ : Phase p (baseProjection g)` is measurable, and `line = phasePaths p b Φ ⟨(line 0, initial line), ...⟩`.
   - Therefore, for **every** `line : paths`, `(s, t) ∈ visits line` iff `line ∈ goodLift` and `Φ t ⟨(line 0, initial line), ...⟩ = σ(s, θ)` for some `(s, θ) ∈ S ∩ D`.
   - Partition `visits line = ⋃ k : ℕ, visits_k line` by `(s, θ) ∈ B_k`.
     - **Pairwise disjointness:** `(s, t)` uniquely determines `σ(s, θ) = (arc s, geodesicFlow g t (initial line))`, and orthonormality of `(u(s), n(s))` uniquely determines `θ ∈ (0, 2π) \ {π}`, so `visits_k line` are pairwise disjoint.
     - **At-most-one visit per piece:** Since `B_k ⊆ U k` is orbit-injective, `visits_k line` is either a singleton (iff `line ∈ L_k`) or `∅`, where `L_k := {line ∈ goodLift | (coords ⟨(line 0, initial line), ...⟩).1 ∈ A_k}` is **`MeasurableSet` in `paths`**.
   - By `measure_iUnion` for `Measure.count` and `Measure.count_singleton`, for **every** `line : paths`:
     `Measure.count (visits line) = ∑' k : ℕ, L_k.indicator 1 line`.
   - `Measurable.ennreal_tsum` gives `Measurable (fun line ↦ Measure.count (visits line))` everywhere on `paths`.
4. **Integration:** By `lintegral_tsum`, `∫⁻ line, Measure.count (visits line) ∂τ = ∑' k, τ L_k`. Since `τ = κ.map j` is concentrated on centered actual lines where `initial` agrees `τ`-a.e. with `initial₀` (by differentiating `p (c t)` at `t = 0`), `L_k` agrees `τ`-a.e. with `j '' A_k`, so `τ L_k = κ A_k = ∫⁻ z in B_k, ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi)) ∂volume`. Summing over `k` via `lintegral_iUnion` yields the `law id (2 * Real.pi)` integral identity.

---

## 3. Interface Gaps & Suggested Library Promotions

1. **Private helpers in `Provider/Paper/TransverseDisintegration.lean`:**
   The following helpers are currently `private` in `Provider/Paper/TransverseDisintegration.lean` and would otherwise have to be duplicated in the `LiouvilleCrossingDensity` provider:
   - `phasePaths`, `phasePaths_zero`, `phasePaths_shift`, `phasePaths_proj`, `phasePaths_unique` (lines 191–220)
   - `phaseCenters` (lines 242–283)
   - `initial_eq_of_base_paths` (lines 293–314)
   - `continuous_measurableEmbedding_of_sigmaCompact` (lines 323–349)
   - `phase_sigmaCompact` (lines 376–380)
   - `lifted_phasePath_injective` (lines 538–551)
   - `unique_path_product` (lines 583–608)
   **Recommendation:** Promote these (or a bundled `centeredPhaseRepresentation` helper) to `GrassmannianYangyang.Library.Measures.CoveringFlowDisintegration` so both `TransverseDisintegration` and `LiouvilleCrossingDensity` share a single source of truth.
2. **No frozen-statement interface gap:** All hypotheses needed for Steps 2 and 3 (including `deck` for `transverseDisintegration`, constructed by conjugating the `UniversalCover o` action by `e`, and `initial =ᵐ[τ] initial₀`) are derivable from the frozen signature of `liouvilleCrossingDensity` without modifying any frozen file.
3. **Remaining blocker for full proof:** Integration with Step 1 (local geometric flow-box Jacobian) and Step 3–4 (angle folding and complete-geodesic marginal), which are outside this preparation task.
