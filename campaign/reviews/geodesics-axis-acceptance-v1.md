# Geodesics · GE-S5-axis acceptance v1 — acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_5af4744e8340`, Dispatch `ctx_56412fd557a3`, session `orca_session_id:dc643853-f47a-413d-9acf-e6660422e3ad`, terminal `structworker_86341d72-f4c4-409d-89cb-9d9ee7017c73`, Run `run_458a0e90ef7b` (assigning Lead 6 coordinator session `orca_session_id:43a6e245-df21-45c5-b6f8-31a56193f778`, Lead 6 provenance Task `task_0ea9d6c105ee` / Dispatch `ctx_e7f43c5d0ffd`). Authored nothing in `geodesics`.

## Per-node verdict

- `GE-S5-axis` (`GrassmannianYangyang.liftedAxis`): **PASS** (unconditional; no external stubs, `conditional_on: {}`)

## Candidate receipt

```
commit 55ff4aac741e1f894ab6b7fe9f0319b528ae4eab
sha256 73cb59ca2953acd9fec4ef879669e459c2f759da3c65800bfde8f184fc495ce1  blueprint/nodes/GE-S5-axis.md
sha256 8b139b2e575c2f01d2b3c77bf0410b591b91da639c4aa4a7c89140aa152b022e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean
sha256 85ff700aba8341cc60fbf71f0eeda4b2ddbc261c53faa2cec6310b939291d6ae  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftedAxis.lean
sha256 9ed3633c7435062613946ee18a16a163534dfdb9cd8b1a7670a2a4cefc4f5730  campaign/reviews/geodesics-GE-S5-axis-integration-v1.json
sha256 679b66fd9caa9ddfab769f746d3f8b34500aac32a69513830fa57cd625d2beb3  campaign/reviews/geodesics-axis-expansion-v1.md
sha256 c8851f1bfc1d713c83c78d870f4cf4b6affc0c20d161e1074c933835dbc28779  campaign/reviews/geodesics-four-statement-v1.md
sha256 7ba6b64c06407a74475dc369c609ccc077c927b24dbce1d89e6e981f4e9569de  blueprint/nodes/GE-S4-min.md
sha256 60d3a508990a2a5ec60549897847e6c9f3e3069834775af905ff0870ef6179a5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
(computed by: campaign_ops.py receipt-hashes --commit 55ff4aac741e1f894ab6b7fe9f0319b528ae4eab blueprint/nodes/GE-S5-axis.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftedAxis.lean campaign/reviews/geodesics-GE-S5-axis-integration-v1.json campaign/reviews/geodesics-axis-expansion-v1.md campaign/reviews/geodesics-four-statement-v1.md blueprint/nodes/GE-S4-min.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean paper/sections/05-selection.tex)
```

Working-tree blobs of `blueprint/nodes/GE-S5-axis.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean`, `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftedAxis.lean`, and `campaign/reviews/geodesics-GE-S5-axis-integration-v1.json` matched commit `55ff4aac741e1f894ab6b7fe9f0319b528ae4eab` prior to appending the single `acceptance` line (`git diff 55ff4aac741e1f894ab6b7fe9f0319b528ae4eab -- ...` was empty).

Reused mechanical evidence (no Lake build run):

- Scoped integration manifest `campaign/reviews/geodesics-GE-S5-axis-integration-v1.json` (verdict `PASS`, schema `campaign-integration-manifest/v2`, run at commit `f537ed33037aa2e3adc9bb41f014306c095850be` with identical file hashes to `55ff4aac741e1f894ab6b7fe9f0319b528ae4eab`): all applicable rows pass (`status`: `formalized`, `node-gates`, `lean`: `proved`, `fingerprints`: `n1:00000000edb580e9`, `importers`: transitive importer `GE-S5-move` keeps `n1:000000007575dedd`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import` with 0 unnamed instances, `holes`, `config-pins`; `integration-baseline` and `consumer-uses` appropriately `SKIP`).
- Linked axioms log `.lake/logs/geodesics-GE-S5-axis-linked-axioms.log`:
  `'GrassmannianYangyang.liftedAxis' depends on axioms: [propext, Classical.choice, Quot.sound]`
- Name check on `blueprint/nodes/GE-S5-axis.md`:
  `OK ../blueprint/nodes/GE-S5-axis.md: 12 name(s) resolved, 0 unresolved`

## Finding-by-finding review

### GE-S5-axis (`GrassmannianYangyang.liftedAxis`) — PASS

Reviewed `blueprint/nodes/GE-S5-axis.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean`, and `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftedAxis.lean` against the source passage (`paper/sections/05-selection.tex:14-19`), the audited proof input `GE-S4-min` (`blueprint/nodes/GE-S4-min.md`, `UniversalCoverMinimization.lean`), the frozen statement inputs (`Represents.lean`, `NoConjugatePoints.lean`, `SmoothMetric.lean`, `MarkedOrbit.lean`, `GeodesicFlow.lean`, `BaseProjection.lean`, `UnitSphere.lean`), the consumers (`GE-S5-displacement`, `GE-S5-move`), and the strict library reference files (`Axis.lean`, `LengthLift.lean`, `FreeClass.lean`, `Geodesic.lean`).

1. **Source fidelity and frozen statement.**
   - `GrassmannianYangyang.liftedAxis` faithfully captures `paper/sections/05-selection.tex:14-19` (`lem:minimizing` lifting step) as a `generalized` variant without assuming `χ(M) < 0` or `δ ≠ 1`, matching both `GE-S5-axis.md` and consumer `GE-S5-move` (which uses `n = 1` to conclude `δ ≠ 1`).
   - All three conjuncts match the source and conventions: (i) marked monodromy `g.represents δ γ` yields a continuous lift `c` of the projected flow with `c γ.period = δ • c 0` (covering both orientations since `δ` is arbitrary); (ii) any piecewise `C¹` competitor `b` with monodromy `a ∈ {δ, δ⁻¹}` lifts to a continuous `p : ℝ → UniversalCover o` agreeing with `b` on `[0, 1]` and satisfying `p 1 = a • p 0`; (iii) any lift `c` satisfying `lifts c` is equivariant (`∀ t : ℝ, c (t + γ.period) = δ • c t`) and realizes the exact fixed-endpoint infimum `ENNReal.ofReal (n * γ.period)` for every `n : ℕ`.
   - The `invZero` lint note in `node-gates` is benign: `δ⁻¹` is group inversion in `FundamentalGroup M o`.
   - Frozen module `LiftedAxis.lean` was modified from its frozen stub (`2c07fa427ff91eba8121985d408330fc2d6e8fdd`) only in the permitted way at `5ac3ad05330afb13c37641758b020746b5b42178`: importing `GrassmannianYangyang.Provider.Paper.LiftedAxis` and delegating the proof body to `GrassmannianYangyang.Provider.liftedAxis g δ hg γ`, preserving fingerprint `n1:00000000edb580e9`.

2. **Provider adaptation and mathematical route.**
   - `Provider/Paper/LiftedAxis.lean` is cleanly structured with three private helpers (`liftUnitGeodesic`, `extendCompetitorLift`, `rescaledOrbitLength`) and the main theorem `Provider.liftedAxis`, declaring no global unnamed instances.
   - `liftUnitGeodesic` lifts any unit tangent vector `v ∈ T_m M` via `localIsometry.mfderiv_surjective`, transfers geodesic completeness from compact `M` via `isGeodesicallyCompleteAt_of_isCoveringMap`, constructs the complete unit-speed maximal geodesic on the cover, and verifies `q ∘ c = maximalGeodesic IB M m v` and `‖curveVelocity IB c t‖ = 1` for all `t`.
   - `extendCompetitorLift` clamps the `[0, 1]` monodromy witness via `projIcc (0 : ℝ) 1 zero_le_one`, preserving continuity, `EqOn (q ∘ p) b (Icc 0 1)`, and `p 1 = a • p 0` in both `a = δ` and `a = δ⁻¹` cases.
   - In `Provider.liftedAxis`, covering uniqueness (`IsCoveringMap.eq_of_comp_eq`) is properly applied on preconnected `unitInterval` (for the marked monodromy endpoint `c γ.period = δ • c 0`), on `ℝ` (for equivariance `c (t + γ.period) = δ • c t` using `Function.Periodic β γ.period` from `g.flow.map_add` and `γ.apply_period`), and on `ℝ` (to identify any continuous lift `c` satisfying `lifts c` with the complete unit-speed geodesic `σ` through `c 0`). Induction on `n : ℕ` yields `c (n * γ.period) = δ ^ n • c 0` for all `n : ℕ`.

3. **Exact endpoint-constrained infimum.**
   - Let `r = n * γ.period ≥ 0` (from `γ.period_pos.le`). Using `edist (c 0) (δ ^ n • c 0) = ENNReal.ofReal r` (from `GE-S4-min` and `c r = δ ^ n • c 0`), the provider proves equality of the `iInf` via `le_antisymm`.
   - **Upper bound (`≤`):** `rescaledOrbitLength` constructs the admissible witness `p s = c (r * s)`, identifies `q ∘ p` with `maximalGeodesic IB M γ.point.val.proj (r • γ.point.val.snd)` via `g.geodesic_unit` and `g.geodesic_smul`, establishes `IsPiecewiseContMDiffOn IB 1 (q ∘ p) 0 1` via a single smooth piece, and evaluates `g.loopLength (q ∘ p) = ENNReal.ofReal r` using `pathELength_maximalGeodesic` and `γ.point.property`. This uniformly handles `n = 0` (`r = 0`, constant path of length `0`).
   - **Lower bound (`≥`):** for every admissible `p` (`Continuous p`, `p 0 = c 0`, `p 1 = δ ^ n • c 0`, `IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (q ∘ p) 0 1`), applies `GrassmannianEquidistribution.lift_edist_le_length localIsometry hsmooth hp (fun _ _ ↦ rfl)` to obtain `ENNReal.ofReal r = edist (p 0) (p 1) ≤ g.loopLength (q ∘ p)`, since `g.loopLength` is definitionally `Manifold.pathELength IB _ 0 1`.

4. **Use of audited `GE-S4-min` and frozen inputs.**
   - `GE-S4-min` (`GrassmannianYangyang.universalCoverMinimization`) is `audited` (`audited_by: 20261214T0359Z-721b81e0`) with no external stubs.
   - `Provider.liftedAxis` satisfies every hypothesis of `universalCoverMinimization` with the exact pullback Riemannian bundle and `TauCeti.MetricSpace.ofRiemannianMetric` on `UniversalCover o`, and applies its fourth conjunct to `c` (`IsGeodesicCurve 𝓘(ℝ, B) c`, unit speed) to obtain `dist (c 0) (c r) = |r - 0| = r`.
   - All properties attributed to frozen definitions (`Represents`, `NoConjugatePoints`, `SmoothMetric`, `MarkedOrbit`, `geodesicFlow`, `baseProjection`, `UnitSphere`) follow directly from their Lean bodies.

5. **Chronology and external-stub status.**
   - Verified via `git log --stat`:
     - `df0cd0fa1856` (2026-12-13T19:57-05:00): statement candidate prepared (`Frozen/Paper/LiftedAxis.lean` with `by sorry`).
     - `35bbb86bc602` (2026-12-13T20:15-05:00): independent statement review PASS (`ctx_859bf9102eea`).
     - `2c07fa427ff9` (2026-12-13T20:17-05:00): `GE-S5-axis` frozen.
     - `860c5757f343` / `5e455024225a` (2026-12-14T00:12–00:13-05:00): proof expanded.
     - `07ade437f692` (2026-12-14T00:18-05:00): independent expansion review PASS (`ctx_e2b6a01c8108`).
     - `dcd085e4eda0` (2026-12-14T00:24-05:00): `Provider/Paper/LiftedAxis.lean` first committed (strictly after freeze and expansion review).
     - `5ac3ad05330a` (2026-12-14T00:27-05:00): frozen declaration linked to provider; status `formalized`.
     - `55ff4aac741e` (2026-12-14T00:28-05:00): scoped integration PASS manifest recorded.
   - No external stubs (`conditional_on: {}`); standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).

No defects found.

## What was not checked

- Did not run any Lake build, `remote_verify.py`, `lake update`, or `cache get` (per task instructions: reuse available mechanical evidence without a Lake build).
- Did not inspect TauCeti internal proof bodies beyond the verified call sites in `formalization/GrassmannianEquidistribution/` and `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftedAxis.lean`.
- Did not create a Git commit or modify any file other than this report and the single `acceptance` line appended to the Review log of `blueprint/nodes/GE-S5-axis.md`.
