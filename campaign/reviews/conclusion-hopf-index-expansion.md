# Expansion review: GE-S6-hopfIndex (package conclusion)

- Reviewer: Dispatch `ctx_356c1e6db83b`, Task `task_9a0745394a1f`, session `orca_session_id:43addcb8-246d-40b9-86f4-5add5d473337`, terminal handle `structworker_52b0b000-164f-4c05-99c6-9b983dae7744`; agent `antigravity`, model Gemini 4 Neon (Medium) (`gemini-4-neon-medium`), effort `default`, role `reviewer`, stage `expansion`. I authored nothing in the `conclusion` package.
- Assigning lead Run: `run_e20c634ce13c`.
- Source lead Task / Dispatch: `task_fe941e125b86` / `ctx_58bf1285d338` (paper Run `run_cef001381d97`).
- Candidate commit: `1127aedb524bf2e94f741d295dd73cf8df486664` (`Freeze GE-S6-hopfIndex; promote GE-S2-period to formalized`). Prior to appending the review-log verdict line, both `blueprint/nodes/GE-S6-hopfIndex.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfAveragedIndex.lean` had no diff against `1127aedb524bf2e94f741d295dd73cf8df486664`.
- Target: `GE-S6-hopfIndex` (interface version 1, `status: statement-frozen`, `difficulty: hard`, `variant: project`), declaration `GrassmannianYangyang.hopfAveragedIndexNonnegative` in `GrassmannianYangyang.Frozen.Paper.HopfAveragedIndex`, fingerprint `n1:00000000eaff9119`.
- Date: `2026-12-13`.

## Verdict

- **GE-S6-hopfIndex: PASS (expansion).** The proof layout passes the sketch gate, every step is mathematically correct on either orientation type, every cited frozen input states the exact case used, only registered inputs are used, and a formalizer can implement every step directly from the node without reading the paper. No FAIL findings; one minor non-blocking advisory (A1) on a stale Open issues note.

## Committed file hashes

Computed by `campaign_ops.py receipt-hashes --commit 1127aedb524bf2e94f741d295dd73cf8df486664 blueprint/nodes/GE-S6-hopfIndex.md blueprint/nodes/GE-S6-Hopf.md audit/CLOSING_LEMMA.md paper/sections/06-conclusion.tex campaign/reviews/conclusion-hopf-expansion.md campaign/reviews/conclusion-hopf-index-statement.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfAveragedIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateDirectionIffNegativeIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean blueprint/nodes/GE-S2-segment.md blueprint/nodes/GE-S2-liouville.md blueprint/nodes/GE-D2-index.md blueprint/nodes/GE-D1-flow.md blueprint/nodes/GE-D1-admissible.md blueprint/nodes/GE-D1-metric.md blueprint/nodes/GE-D1-region.md blueprint/nodes/GE-D1-liouville.md blueprint/nodes/GE-D1-sphere.md blueprint/nodes/GE-D1-base.md`:

```text
commit 1127aedb524bf2e94f741d295dd73cf8df486664
sha256 ca1f716ebce4661b6659dc4a0e0f7092c5a2887eecf97503cc4aee5231ae09d0  blueprint/nodes/GE-S6-hopfIndex.md
sha256 7007cf48d52cf59463375f67e61469350c30310ddd6b9db6b6d2f4c88e58c76b  blueprint/nodes/GE-S6-Hopf.md
sha256 22987bfe93dd212328b52fa019f3668b70ae9af97af9f407e1b706564add4734  audit/CLOSING_LEMMA.md
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
sha256 c036efbe442eb0362a344930b706d8f33ca81b40188533d44ed181d8a50cf74d  campaign/reviews/conclusion-hopf-expansion.md
sha256 1b206be6eb6aec558a6b4bbdb22c9510e028f07fe7be4e06c876fff8ebc5da06  campaign/reviews/conclusion-hopf-index-statement.md
sha256 ffa366346bdc9c337c0c02cacb1d7a96b8990ae2cbaeaed6476576a9fb16d091  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfAveragedIndex.lean
sha256 7941fcce070a7c106d27f4decb3dfaa0cac3a9568fafc72c987b4e37f06fcc20  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateDirectionIffNegativeIndex.lean
sha256 1fd7af2ab40dbed6f8c47101a2f29c016a0f51954264f8eaced6818060932a5c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean
sha256 e958827241f46d29f52d57dc2d69978ffe319b65713c201cfb77413a9c1f2ac5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean
sha256 60ae88440de97518870102f59ca765316491a99b2cf5835eb9ad1cd73b5f5ddb  blueprint/nodes/GE-S2-segment.md
sha256 dc0efcc7f260df46cfff9b2a6f69e8c7c25407557cafe391ae8cf3b111d1bc94  blueprint/nodes/GE-S2-liouville.md
sha256 164124683b4125b3ed4edd85509995e5570f56292a967e0ef865d5fe09f95a7a  blueprint/nodes/GE-D2-index.md
sha256 1c6a1f700c554ee21dffc31dce58c023c363b93ab15f2174cb4aa71f044d8e4d  blueprint/nodes/GE-D1-flow.md
sha256 70aac30fcdac40012f823af3339e5590fd4817136343778a278391cd6f910882  blueprint/nodes/GE-D1-admissible.md
sha256 afac38d3c98f76fc0e76cc547a56df06d4e097dc8b821c97fc27e6a480c2ee86  blueprint/nodes/GE-D1-metric.md
sha256 2f12858e40cf3b5e0f6cc2330ea0be575cd93c70e9ed700b8322b9163f3b5178  blueprint/nodes/GE-D1-region.md
sha256 bbd1a2f092186506149c7243b8dc283b02b063b6049bc1b644eb2ff31008dcd0  blueprint/nodes/GE-D1-liouville.md
sha256 4dc5b9ae9427cbb8afebb739cd2390f74a5c82e4119da1a7a6f76a9002eb5d09  blueprint/nodes/GE-D1-sphere.md
sha256 b450df8c4f1c8c04e230a0c9886eb4fed08924cde8991115656816f078ff5b0c  blueprint/nodes/GE-D1-base.md
```

## Mechanical checks

1. **Proof layout (`--proof-layout`):**
   Ran `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S6-hopfIndex`.
   - Exit code: `0`.
   - Output: `ok GE-S6-hopfIndex: Proof layout as the sketch gate requires`.
2. **Elaborated Lean statements and definition bodies (`--review --no-build`):**
   Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review <ID> --no-build` for `GE-S6-hopfIndex` and all 10 registered statement and proof inputs (`GE-S2-segment`, `GE-S2-liouville`, `GE-D2-index`, `GE-D1-flow`, `GE-D1-admissible`, `GE-D1-metric`, `GE-D1-region`, `GE-D1-liouville`, `GE-D1-sphere`, `GE-D1-base`).
   - Exit code: `0` for all 11 declarations; every print returned `[statement checked]` with zero elisions before definition bodies and downstream `consumer-uses` passing for all frozen definitions.
3. **Cited report name check (`--check-names`):**
   Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/conclusion-hopf-expansion.md ../campaign/reviews/conclusion-hopf-index-statement.md`.
   - For `campaign/reviews/conclusion-hopf-expansion.md` (cited in Open issues): `OK ../campaign/reviews/conclusion-hopf-expansion.md: 14 name(s) resolved, 0 unresolved`.
   - For `campaign/reviews/conclusion-hopf-index-statement.md` (cited in Review log): 6 Lean declaration names resolved; 3 non-declaration prose tokens (field projections on local binder `z` and a checker warning label) did not resolve as standalone Lean constants. This is not a defect in `GE-S6-hopfIndex`.

## Frozen inputs against the exact case used

- **GE-S2-segment** (`GrassmannianYangyang.conjugateDirection_iff_negativeIndex`): Binders match `GrassmannianYangyang.hopfAveragedIndexNonnegative` exactly (2-dimensional model `B`, closed connected smooth Hausdorff second-countable surface `M`, no orientability hypothesis). States `HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z)) ↔ ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0`. Step 1 uses the contrapositive of the `←` direction directly.
- **GE-D1-region** (`GrassmannianYangyang.NoConjugatePoints`): Body is `GrassmannianEquidistribution.SmoothMetric.noConjugatePoints g`, which is `∀ z : g.Sphere, ¬ HasConjugatePoints I (fun t ↦ g.base (g.flow t z))`. Literally the negation of the left-hand side of `GrassmannianYangyang.conjugateDirection_iff_negativeIndex`, so Step 1 yields `0 ≤ normalIndex g z b` with no reduction gap.
- **GE-D2-index** (`GrassmannianYangyang.normalIndex`): Body is `∫ t : ℝ, (deriv b t) ^ 2 - g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * b t ^ 2`. Exact match with Step 1 and Step 3: full parameter line `ℝ`, real test `b : ℝ → ℝ`, `K = Scal_g / 2`, and purely scalar (no parallel normal frame or orientation required in the integrand).
- **GE-S2-liouville** (`GrassmannianYangyang.liouvilleMemAdmissible`) and **GE-D1-admissible** (`GrassmannianYangyang.admissible`): Binders match `GrassmannianYangyang.hopfAveragedIndexNonnegative` (with `ConnectedSpace M` supplying `Nonempty M` and no orientability hypothesis). `admissible g` unfolds to `IsAdmissible g.flow g.reverse g.base g.areaProbability`, whose `flowInvariant` field gives `(liouville g).map (geodesicFlow g t) = liouville g` for every `t : ℝ`. Exact match with Steps 1 and 3.
- **GE-D1-flow** (`GrassmannianYangyang.geodesicFlow`), **GE-D1-sphere** (`GrassmannianYangyang.UnitSphere`), **GE-D1-base** (`GrassmannianYangyang.baseProjection`), **GE-D1-liouville** (`GrassmannianYangyang.liouville`), **GE-D1-metric** (`GrassmannianYangyang.SmoothMetric`): `geodesicFlow g` unfolds to `SmoothMetric.flow g = UnitTangent.flow 𝓘(ℝ, B) M`, a complete `Flow ℝ (UnitSphere g)` satisfying `UnitTangent.velocity_lift` and `UnitTangent.smooth_sprayFlow` on the compact unit bundle `UnitSphere g` over all of `ℝ`.
- **Registered input discipline:** Every node in `proof_inputs` (`GE-S2-segment`, `GE-S2-liouville`, `GE-D2-index`, `GE-D1-flow`, `GE-D1-admissible`) and `statement_inputs` (`GE-D1-metric`, `GE-D1-region`, `GE-D1-liouville`, `GE-D1-sphere`, `GE-D1-base`) is used cleanly; no unregistered project inputs (such as `GE-D1-area`, `GE-D2-cover`, or Gauss–Bonnet) are invoked.

## Finding-by-finding mathematical verification

1. **Step 1 — Nonnegative normal index and orientation-free invariance:**
   For `g` satisfying `NoConjugatePoints g`, every `z : UnitSphere g`, and every smooth compactly supported `b : ℝ → ℝ`, `conjugateDirection_iff_negativeIndex` gives `¬ (normalIndex g z b < 0)`, hence `0 ≤ normalIndex g z b`. Neither `normalIndex`, `conjugateDirection_iff_negativeIndex`, nor `liouvilleMemAdmissible` assumes orientability, so Step 1 holds on either orientation type. Correct.
2. **Step 2 — Derivative on the full time orbit, continuity, and boundedness:**
   For fixed `z`, the curve `t ↦ baseProjection g (geodesicFlow g t z)` is the complete unit-speed geodesic `maximalGeodesic` defined on all of `ℝ`, and by `UnitTangent.velocity_lift` the lifted flow point at time `t` has velocity vector `curveVelocity` at `t`. Since `f : M → ℝ` and the geodesic are smooth (`C^∞`) on `ℝ`, the orbitwise composition `t ↦ F(φ_t z) = f(π(φ_t z))` is smooth on all of `ℝ`, and the manifold chain rule gives `d/dt F(φ_t z) = (df)_{π(φ_t z)}((φ_t z).snd) = D_f(φ_t z)` for every `t : ℝ`. Moreover, `D_f` is continuous on `UnitSphere g` as the fiber component of the smooth tangent map `Tf` restricted to the unit sphere bundle, and `F`, `D_f`, and `K ∘ π` are continuous hence bounded on the compact space `UnitSphere g`. Correct.
3. **Step 3 — Cutoff test, compact support on the product, Fubini, Liouville invariance, cross term, rescaling, and limit:**
   - **Cutoff choice and regularity:** Choosing a nonzero `ρ ∈ C_c^∞(ℝ, ℝ)` gives `c_0 = ∫ ρ^2 > 0` (by continuity and nonvanishing of `ρ^2 ≥ 0`) and finite `c_1 = ∫ (ρ')^2 ≥ 0`. For `T > 0` and `z : UnitSphere g`, `b(t) = ρ(t/T) F(φ_t z)` is `C^∞` on `ℝ` with `tsupport b ⊆ T · tsupport ρ`, hence compactly supported, so Step 1 applies to `b`.
   - **Product rule and expansion:** By Step 2 and the product rule, `b'(t) = T⁻¹ ρ'(t/T) F(φ_t z) + ρ(t/T) D_f(φ_t z)`, so
     `(b'(t))² - K(π(φ_t z)) b(t)² = T⁻² (ρ'(t/T))² F(φ_t z)² + 2 T⁻¹ ρ(t/T) ρ'(t/T) F(φ_t z) D_f(φ_t z) + ρ(t/T)² (D_f(φ_t z)² - K(π(φ_t z)) F(φ_t z)²)`.
   - **Compact support for the product measure and Fubini:** By joint continuity of the flow `(t, z) ↦ φ_t z` and continuity of `ρ, ρ', F, D_f, K ∘ π`, every term is jointly continuous on `ℝ × UnitSphere g` and supported inside the compact product `(T · tsupport ρ) × UnitSphere g`. Since Lebesgue measure `λ` on `ℝ` and the probability measure `m_g` on compact `UnitSphere g` are locally finite Borel measures, each term is integrable for `λ × m_g`. Thus `z ↦ normalIndex g z b` is integrable with `0 ≤ ∫ normalIndex g z b dm_g(z)`, and Fubini swaps the `z`- and `t`-integrals term by term.
   - **Liouville invariance:** By `flowInvariant t` from `GE-S2-liouville` and `GE-D1-admissible`, for each `t : ℝ`, `∫ h(φ_t z) dm_g(z) = ∫ h(z) dm_g(z)` for `h ∈ {F², F D_f, D_f² - (K ∘ π) F²}`, factoring the time-zero `z`-integrals out of the `t`-integrals.
   - **Vanishing cross term and rescaling `t = T u`:** For `T > 0`, substituting `t = T u` (`dt = T du`) gives:
     - `∫ T⁻² (ρ'(t/T))² dt = (1/T) ∫ (ρ'(u))² du = c_1 / T`,
     - `∫ 2 T⁻¹ ρ(t/T) ρ'(t/T) dt = 2 ∫ ρ(u) ρ'(u) du = ∫ (ρ²)'(u) du = 0` (by FTC on a compact interval containing `tsupport ρ`),
     - `∫ ρ(t/T)² dt = T ∫ ρ(u)² du = T c_0`.
     This yields `0 ≤ (c_1 / T) ∫ F² dm_g + T c_0 ∫ (D_f² - (K ∘ π) F²) dm_g`.
   - **Division and limit:** Since `T c_0 > 0`, dividing gives `0 ≤ (c_1 / (c_0 T²)) ∫ F² dm_g + ∫ (D_f² - (K ∘ π) F²) dm_g`. As `T → +∞`, `(c_1 / (c_0 T²)) ∫ F² dm_g → 0`, yielding `0 ≤ ∫ (D_f² - (K ∘ π) F²) dm_g`.
   All signs, powers of `T`, and integrability/Fubini hypotheses are exact.

## Comparison with audit/CLOSING_LEMMA.md III.H and parent GE-S6-Hopf

- `audit/CLOSING_LEMMA.md` III.H (lines 234–238) derives `∫ ((Xf)² - K f²) dm_g ≥ 0` for smooth `f` on `S_g M` using `b(t) = ρ(t/T) f(φ_t z)`, Liouville invariance, `∫ ρ ρ' = 0`, division by `T ∫ ρ²`, and `T → +∞`, noting that it works on either orientation type.
- The passed parent expansion of `GE-S6-Hopf` (`campaign/reviews/conclusion-hopf-expansion.md`) specialized this to base-lifted tests `F = f ∘ π` (`XF = D_f`) and then split Steps 1–3 into `GE-S6-hopfIndex` with sole consumer `GE-S6-Hopf`.
- `GE-S6-hopfIndex` faithfully preserves that exact specialized proof, with `variant: project` accurately reflecting that `paper/sections/06-conclusion.tex` (lines 3–7) cites Hopf directly and does not state this intermediate inequality separately.

## Findings

- **A1 (advisory, non-blocking):** In `blueprint/nodes/GE-S6-hopfIndex.md`, the `Open issues` note (`needs its own statement review before freezing`) is slightly stale now that the node passed statement review (`campaign/reviews/conclusion-hopf-index-statement.md`) and is `statement-frozen`. No mathematical or gate impact.

No FAIL findings.

## Not checked

- No Lean proof was written, and no full build, `--lean`, or `--deep` axiom-closure check was run (the target is `statement-frozen` with body `by sorry`).
- The conditional external stubs `GE-X-liouville` and `GE-X-morseIndex` were not reviewed.
- Statement fidelity was not re-reviewed beyond checking alignment with the expansion steps (already covered by `campaign/reviews/conclusion-hopf-index-statement.md`).
- E. Hopf (1948), p. 47 itself was not consulted.
