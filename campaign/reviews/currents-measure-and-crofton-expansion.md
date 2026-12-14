# Currents · Measure, Domain, Radon, and Crofton v2 — expansion review

2026-12-13. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_50f7c614ce31`, Dispatch `ctx_df5ab130845d`, session `orca_session_id:fe409443-88bf-43ea-a883-e4863ebdcbf9`, terminal `structworker_78bc569a-ef5c-4b78-a4a6-90d3ed40a18c`, assigning lead Run `run:run_9f77944b8d22` (source Task `task_746f5efa196d`, source Dispatch `ctx_ba9c3ab674ba`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdicts

- `GE-S4-lift` (`GrassmannianYangyang.transverseDisintegration`): **FAIL**
- `GE-S4-domain` (`GrassmannianYangyang.intersectionFundamentalDomain`): **PASS**
- `GE-S4-radon` (`GrassmannianYangyang.endpointCurrentRadon`): **PASS**
- `GE-S4-crofton` (`GrassmannianYangyang.crofton`): **PASS**

## Candidate and evidence receipts

Candidate commit: `4e40d5b6d7d770623209f2b0de60e5b2e8b4ada1` (working-tree diff against candidate was empty for all 4 target node files before appending verdict lines).

Target node and frozen Lean files (computed by `campaign_ops.py receipt-hashes --commit 4e40d5b6d7d770623209f2b0de60e5b2e8b4ada1 ...`):

```
commit 4e40d5b6d7d770623209f2b0de60e5b2e8b4ada1
sha256 af5e15dac99438651041e9708ce0a53b4f2c85bc097009fdf20a6bc06c45674c  blueprint/nodes/GE-S4-lift.md
sha256 b48c07c971ecc2b88e3968d0d2b661c70546fb7628fad633e76aaacebd3343da  blueprint/nodes/GE-S4-domain.md
sha256 f852fe53965bb7b432028724642b026054d6628fe210499270a15fc632d4382e  blueprint/nodes/GE-S4-radon.md
sha256 9711db7dcdb23e8c6dface08b3aa1b1df5f77f1c127853fb2f9dcc8e71c915a9  blueprint/nodes/GE-S4-crofton.md
sha256 4da03cc3d7c3d5dc8ee2f51ff11688daf9eb7b64de30b51ae703df0e785c1f85  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean
sha256 b3fd1eb5f1d3e8a49a36aa91e4bf65b3a352ed5da36700d130a49118aa8a92fc  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean
sha256 6a0c45789ef5947d6fa6343360ec66b64ef4ed6b5b00c3765312a3fda5209a58  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrentRadon.lean
sha256 0c1f4a15c9fbac32c2ca009d12a381906a7ca423d38a785bfebadc4cb4a65f10  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean
```

Key frozen input Lean files and prior review reports inspected (computed by `campaign_ops.py receipt-hashes --commit 4e40d5b6d7d770623209f2b0de60e5b2e8b4ada1 ...`):

```
commit 4e40d5b6d7d770623209f2b0de60e5b2e8b4ada1
sha256 60d3a508990a2a5ec60549897847e6c9f3e3069834775af905ff0870ef6179a5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean
sha256 f477db97732cd66b1548dc0b2c0dc9dfa0ced2880e1467b0b2cf06598e5bd6a3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean
sha256 7c4b93cdc426cd27780f4f8d12ffa0cd5d9d02b76d090cb9f602ea0ab980ffc3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentIntersection.lean
sha256 763d08eae7c04bb2a66e15acefec2c100aa168fc4544bf35f23844af9dd0ad44  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeodesicCurrent.lean
sha256 3368d6a843dc8c599ddd06c92afb2b0ad38c3692f07a50f13f6042357dd7dae4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/JointEndpointContinuity.lean
sha256 7bcf7377eeaa2adead629128bd1caa52688c087ec952a26e3b437adde6cb8a55  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformHyperbolicTracking.lean
sha256 73281f0874ac80e392fa9e020bd97fbcdfb501a63d5328ae6692269a4e75b412  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean
sha256 e1a786646d95940fca041174dff873d48e573618ec60c3e253c5a4d311e30be9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ActualCrossingIntersection.lean
sha256 14a93ef3153787727e33d0ea0bde414a7f4e132ff2df18204d686b1f206bd0c2  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitalCurrent.lean
sha256 a6cb717ff50f2f42f745aa4dc51a68f475c928f000734d341167386f5efb4065  campaign/reviews/currents-crofton-expansion-v1.md
sha256 8e5880ef6a480e9f4e231e360007eaf6b23fc419f98f2b827a6fbe36e13713ba  campaign/reviews/currents-crossings-and-lifts-statement-v1.md
```

Mechanical checks run:
- `check_blueprint.py --proof-layout GE-S4-lift GE-S4-domain GE-S4-radon GE-S4-crofton`: exit code `0`, `ok` for all 4 targets.
- `check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/currents-crofton-expansion-v1.md ../campaign/reviews/currents-crossings-and-lifts-statement-v1.md`: exit code `0`, `OK check-names: 2 file(s), 23 distinct name(s), 23 found in sources, 0 by Lean probe, 0 unresolved`.

## Finding-by-finding review

### 1. `GE-S4-lift` (`GrassmannianYangyang.transverseDisintegration`) — FAIL

- **Finding 1 (FAIL — frozen input side-condition mismatch in Step 2):** `TransverseDisintegration.lean` lines 19–24 omit `[Fact (finrank ℝ B = 2)]`, whereas Step 2 directly cites frozen `GE-S4-min` (`GrassmannianYangyang.universalCoverMinimization`), whose frozen signature (`UniversalCoverMinimization.lean` line 22) requires `[Fact (finrank ℝ B = 2)]`. No reduction is supplied (deducing `finrank ℝ B = 2` from `e : UniversalCover o ≃ₜ Metric.ball (0 : ℂ) 1` would require invariance of domain, which is neither cited nor in Mathlib). To resolve, either upgrade `GE-S4-lift` to interface v2 adding `[Fact (finrank ℝ B = 2)]` (matching all surface consumers such as `GE-S4-radon` and `GE-S4-densityAngle`), or replace the citation of `GE-S4-min` in Step 2 with a dimension-free minimization lemma if the underlying `GrassmannianEquidistribution` exponential-covering/minimization API does not require `finrank ℝ B = 2`.
- **Finding 2 (FAIL — unproved two-dimensional tangent model assumption in Step 3):** Step 3 extends `initial` off the centered path subspace by *"a fixed unit vector. A point of the base and the two-dimensional tangent model supply such a vector."* Because `TransverseDisintegration.lean` does not assume `[Fact (finrank ℝ B = 2)]`, the two-dimensional tangent model is not in scope. If `GE-S4-lift` remains without `[Fact (finrank ℝ B = 2)]`, Step 3 must explicitly deduce `Nontrivial B` (hence `Nonempty (UnitSphere g)` at `o`) from `e : UniversalCover o ≃ₜ Metric.ball (0 : ℂ) 1` (since `Metric.ball (0 : ℂ) 1` is connected and nontrivial while a 0-dimensional manifold is discrete).
- **Verified sound mathematics (Steps 1–5):**
  - *Step 1 (local-to-global measure transport):* Constructing `lift` on the closed incidence bundle `{(y, v) | p y = baseProjection g v}` via a disjointified countable cover of `disk` by open injective sheets `V_n`, verifying the open-sheet identity on arbitrary open injective sheets, uniqueness from the incidence a.e. condition + `InjOn p V_n`, deck invariance via `p ∘ deck δ = p`, and lifted flow invariance via open neighborhoods whose start and arrival lie in injective sheets are all mathematically sound.
  - *Step 2 (earliest minimizing center measurability):* Existence of the minimum of `t ↦ ‖(c t).val‖` and its earliest attainment `s*(v)` follows from properness (compact sublevels). Writing `m(v) = inf_{r ∈ ℚ} ‖(c_v r).val‖` and `m_{≤ q}(v) = inf_{r ∈ ℚ, r ≤ q} ‖(c_v r).val‖`, noting attainment on `(-∞, q]` by properness, and characterizing `{v | s*(v) ≤ q} = {v | m_{≤ q}(v) = m(v)}` gives a clean, rigorous proof of Borel measurability of `s*`.
  - *Step 3–5 (Borel bijection, disintegration, uniqueness, deck transport):* Countable compact exhaustion of the locally compact second-countable incidence bundle into Hausdorff `C(ℝ, disk)` gives a Borel inverse on the σ-compact image of actual paths and measurability of the centered subspace. Haar/Lebesgue uniqueness on rectangles `A × I` over each compact piece yields `τ` and `SigmaFinite τ`; uniqueness of `τ` follows because any `σ` satisfying `(endpointCurrent g p hp).2.1 ν σ` is concentrated on centered paths and pushes `σ ⊗ volume` to the unique `lift`; recentering deck transport `(c, t) ↦ (transport_δ c, t - s_δ(c))` preserves `τ` by translation invariance of Lebesgue measure and deck invariance of `lift`.
- **Editorial note (non-blocking):** Steps 1, 2, 4, and 5 contain mangled control characters from unescaped backslashes (`\nu`, `\tau`, `\times`, `\le`).

### 2. `GE-S4-domain` (`GrassmannianYangyang.intersectionFundamentalDomain`) — PASS

- **Step 1 (crossing map, continuity, equivariance):** The Klein map `z ↦ 2z / (1 + |z|²)` sends Poincaré geodesics (diameters and orthogonal circular arcs `2 Re(q̄ z) = 1 + |z|²`) to straight chords while fixing `S¹`. The frozen determinant condition in `CurrentIntersection.lean` (`det (b - a) (c - a) * det (b - a) (d - a) < 0`) is symmetric under endpoint swaps and equivalent to strict separation of `c, d` across the chord `ab`, yielding a unique interior crossing point solving a nonsingular `2 × 2` linear system. Local root labeling in disjoint neighborhoods gives continuity on the open set `linked ⊆ E × E`. Deck transformations are Riemannian isometries of `(UniversalCover o, h.universalCover o)` conjugated to Poincaré disk isometries extending continuously to `boundary δ`, so the crossing map is `deck`-equivariant.
- **Step 2 (Borel transversal and ordered-pair freeness):** Covering compact `M` by finitely many open images `U_i = p(V_i)` of open injective sheets `V_i` with compact closures in `disk`, disjointifying `A_i = U_i \ ⋃_{j<i} U_j`, and setting `W = ⋃_i (V_i ∩ p⁻¹(A_i))` yields a Borel covering section contained in the compact union `⋃_i cl(V_i)`. Its pullback `D = χ⁻¹(W)` is Borel in `E × E` (since `linked` is open). Because `UniversalCover.proj` fibers are exact `deck`-orbits and `deck` acts freely on `disk`, `D` meets each linked `action`-orbit uniquely and the diagonal action on `linked` is free.
- **Step 3 (independence of Borel transversal):** `FundamentalGroup M o` is countable (injects into a discrete fiber in second-countable `disk`). Every `α, β ∈ (geodesicCurrents action).1` is `Measure.Regular`, hence finite on compacts and `SigmaFinite` on σ-compact `E`, so `α.val.prod β.val` is invariant under the diagonal measurable bijection `action γ × action γ`. Partitioning `D` by `D ∩ γ⁻¹ D'` (disjoint by the transversal condition and ordered-pair freeness) and translating by `γ` yields a disjoint Borel partition of `D'`, giving `(currentIntersection action).2 D α β = (currentIntersection action).2 D' α β` in `ℝ≥0∞`.
- **Step 4 (compact support bound and finiteness):** Every Poincaré line meeting the compact set `L = ⋃_i cl(V_i)` is parameterized by `(z, u) ∈ L × S¹` via Möbius diameter automorphisms whose distinct ideal endpoints depend continuously on `(z, u)`, so their unordered coefficient pairs lie in a compact `K ⊆ E`. Thus `D ⊆ K × K`, and regularity gives `(α.val.prod β.val) D ≤ α.val K * β.val K < ⊤`. Ordered pairs are used throughout, counting both orders at a transverse self-crossing.
- **Editorial note (non-blocking):** Steps 1–4 contain mangled LaTeX escapes (`zmapsto`, `igcup`, `setminus`, `	imes`, etc.).

### 3. `GE-S4-radon` (`GrassmannianYangyang.endpointCurrentRadon`) — PASS

- **Steps 1–2 (compact ball and uniform visit time):** On compact `K ⊆ E`, `√|s² - 4p| = |a - b|` has a positive minimum, placing all Klein chord midpoints in a closed subdisk of squared radius `≤ 1 - η²/4 < 1` and their Poincaré preimages in a common finite hyperbolic ball. Applying frozen `GE-S4-track` (`UniformHyperbolicTracking.lean`) to the constant sequence `g` gives `scale ≥ 1` and `D` shared by all lifted `g`-geodesics (using `p (e x) = UniversalCover.proj x` to match `GE-S4-track`'s projection equation). Uniqueness of limits identifies the tracking Poincaré line's endpoints with `x`, giving `t₀` with `d(0, c(t₀)) ≤ ρ + D`, hence `‖(c t₀).val‖ ≤ r < 1` via `d(0, z) = 2 artanh ‖z‖`, and `‖(c t).val‖ ≤ R < 1` for `|t - t₀| ≤ δ = 1` via the `scale`-Lipschitz bound.
- **Step 3 (construction in the frozen graph):** Applying frozen `GE-S4-lift` (restricting `deck` from `closedDisk` to `disk`) yields the unique local lift and oriented transverse law `τ`. Applying frozen `GE-S4-end` (`JointEndpointContinuity.lean`) with reference metric `r = g` (`radial g g = id`) and uniqueness of covering lifts gives measurable ordered endpoints on the Borel set of genuine centered lines, hence measurable `ends : C(ℝ, disk) → E` (extended off that set by a fixed pair) with `∀ᵐ c ∂τ, hasEnds c (ends c)` and `(endpointCurrent g p hp).2.2 ν (τ.map ends)`. (Note: `EndpointCurrentRadon.lean` already carries `[Fact (finrank ℝ B = 2)]`, so it satisfies `GE-S4-lift` both as currently frozen and under any v2 adding `[Fact (finrank ℝ B = 2)]`.)
- **Step 4 (local finiteness and regularity):** For any representative `α = τ.map ends`, Step 2 gives occupation time `≥ 2δ` in `closedBall 0 R` for `τ`-a.e. `c ∈ ends⁻¹(K)`. Continuity of `(c, t) ↦ c t` makes the occupation set closed, and Tonelli (`SigmaFinite τ` from `transverse ν τ`) bounds `ENNReal.ofReal (2 * δ) * τ (ends⁻¹ K)` by `lift (closedBall 0 R ×ˢ univ)`. Covering compact `closedBall 0 R` by finitely many open injective sheets bounds this by a finite multiple of `ν univ < ⊤`. Since `E` is an open subset of a compact metrizable space (locally compact, second countable, σ-compact), finiteness on compacts implies local finiteness and Borel regularity (`MeasureTheory.Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure`).
- **Step 5 (deck invariance):** Uniqueness in `GE-S4-lift` identifies `τ` with the deck-invariant transverse law for `ν`. For each `δ`, the recentering `transport` shifts time by a finite `s` (preserving limits) and applies `deck δ` (extending continuously to `boundary δ`), so limit uniqueness and `τ.map transport = τ` give `ends (transport c) = action δ (ends c)` for `τ`-a.e. `c`, hence `α.map (action δ) = α`.
- **Editorial note (non-blocking):** Steps 3–5 contain mangled LaTeX escapes (`\nu`, `\tau`, `\alpha`, `\delta`, `\infty`).

### 4. `GE-S4-crofton` (`GrassmannianYangyang.crofton`, v2 revision) — PASS

Comparison against the prior FAIL report (`campaign/reviews/currents-crofton-expansion-v1.md`):

- **v1 Finding 1 resolved (Step 1 and frozen `GE-S4-densityAngle`):** `GE-S4-densityAngle` (`LiouvilleCrossingDensity.lean`, fingerprint `n1:00000000cd4d6c6b`) is now frozen and exports the exact `ℝ≥0∞` restricted marginal for the oriented Liouville transverse law `τ₂` on complete lifted `g`-geodesics:
  `τ {line | isLift line (initial line) ∧ hasEnds line (ends line) ∧ (x, ends line) ∈ (currentIntersection action).1 ∧ ∃ s ∈ S, ∃ t : ℝ, c s = line t} = ENNReal.ofReal (2 / Real.pi) * volume S`.
  All hypotheses match `Crofton.lean` (`[Nonempty M]` follows from `o : M`). Step 1 also gives the unique-crossing, injectivity, countable half-open arc partition, zero endpoint mass, and two-branch oriented integration `|sin θ|/(2π)` over `(0, π)` and `(π, 2π)` justification. On the slice `{c₂ | (c₁, c₂) ∈ crossings}` from `GE-S4-actual`, replacing `isLine c₂` by `isLift c₂ (initial₂ c₂)` changes the set only inside the `τ₂`-null set `{c₂ | ¬ isLift c₂ (initial₂ c₂)}` (from `transverse (unnormalizedLiouville g) τ₂`), so the `τ₂`-measures agree identically.
- **v1 Finding 2 resolved (Step 2 and frozen `GE-S4-actual`):** `GE-S4-actual` (`ActualCrossingIntersection.lean`, fingerprint `n1:0000000046748c5b`) is now frozen and exports both `MeasurableSet crossings` and `(currentIntersection action).2 D α β = (τ₁.prod τ₂) crossings` in `ℝ≥0∞`, with exact binder and `represents` alignment to `Crofton.lean` and `EndpointCurrent.lean`. Step 2 explicitly constructs the Borel covering transversal `W = ⋃_k (V_k ∩ p⁻¹(A_k))` from a finite evenly covered open cover `U_k` and open injective sheets `V_k`, cites `SigmaFinite` for both transverse laws and joint measurability of `(c, s) ↦ (c s, geodesicFlow g s (initial₁ c))`, applies Tonelli twice to obtain `ENNReal.ofReal (2 / Real.pi) * μ (W ×ˢ univ)`, and supplies the exact open-to-Borel reduction on each `V_k × univ` by evaluating `(μ.restrict (V_k ×ˢ univ)).map Prod.snd` on `baseProjection g ⁻¹' A_k` and using `∀ᵐ y ∂μ, p y.1 = baseProjection g y.2` to conclude `μ (W_k ×ˢ univ) = ν₁ (baseProjection g ⁻¹' A_k)` and hence `μ (W ×ˢ univ) = ν₁ univ < ⊤`.
- **Steps 3–4 (orbital identification, mass, length, marked minimum):** `GE-S4-orbit` (`OrbitalCurrent.lean`, fingerprint `n1:0000000052a3b8fc`) is now frozen and matches `Crofton.lean` binder-for-binder. Unfolding `unnormalizedLiouville g` (`(area g).mass`) and `Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure` (total mass `γ.period`, with `0 < γ.period`), converting the finite `ℝ≥0∞` intersection masses to `ℝ`, unfolding `currentLength` (`(Real.pi / 2) * ...`), and interpreting `γ.period` as the marked minimum via `GE-S5-exist` and `GE-L5.1` are all sound.

## Evidence and limits

- Inspected exact committed blobs at `4e40d5b6d7d770623209f2b0de60e5b2e8b4ada1` for all 4 target node files and frozen Lean declarations, plus frozen input Lean files (`UniversalCoverMinimization.lean`, `EndpointCurrent.lean`, `CurrentIntersection.lean`, `GeodesicCurrent.lean`, `AuxiliaryHyperbolicModel.lean`, `JointEndpointContinuity.lean`, `UniformHyperbolicTracking.lean`, `LiouvilleCrossingDensity.lean`, `ActualCrossingIntersection.lean`, `OrbitalCurrent.lean`, `CurrentLength.lean`, `LiouvilleCurrent.lean`, `UnnormalizedLiouville.lean`, `NoConjugatePoints.lean`, `GeodesicFlow.lean`, `Radial.lean`), `Provider/Paper/UniversalCoverMinimization.lean`, prior reviews `campaign/reviews/currents-crofton-expansion-v1.md` and `campaign/reviews/currents-crossings-and-lifts-statement-v1.md`, and source paper `paper/sections/04-currents.tex:1-371`.
- Ran `check_blueprint.py --proof-layout` on all 4 targets and `check_blueprint.py --check-names` on both cited prior reviews.
- Per task instructions, ran no Lake builds or Lean compilation. Expansion review only: no status change, freeze, or Git commit was performed.
