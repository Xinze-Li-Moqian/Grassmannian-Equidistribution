# Acceptance Review: `currents` (`GE-L4.1`, v1)

## Reviewer & Provenance

- **Role / Stage:** independent reviewer, `acceptance`
- **Package:** `currents`
- **Agent / Model / Effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Task ID:** `task_c733b09559f3`
- **Dispatch ID:** `ctx_886d67fa06c9`
- **Orca Session ID:** `orca_session_id:9f384b4a-0bc5-490e-8283-2291bb00731d`
- **Terminal Handle:** `structworker_45a85dc0-b3b6-4c1a-bca9-37a394540940`
- **Assigning Lead:** Lead 3 (`run:run_6736d41a99ff`, source `task_80c9e7134526` / `ctx_f4d29d705b5e`)
- **Independent Copy Targets:** intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`) and Lead 3 `run:run_6736d41a99ff`
- **Independence:** authored nothing in `currents` or `GE-L4.1`; fresh review session.
- **Review Date:** `2026-12-14`

## Per-Node Verdict

| Node | Declaration | Verdict | Conditional On |
| --- | --- | --- | --- |
| `GE-L4.1` | `GrassmannianYangyang.endpointCurrentContinuity` | **PASS** (conditional) | `GE-X-morseTracking` |

> **Conditional acceptance:** `GE-L4.1` is accepted as proved **conditional on the single registered external stub `GE-X-morseTracking`** (`GrassmannianYangyang.externalMorseTracking`, `external: true`, frozen as `by sorry`), reached through `GE-S4-test` -> `GE-S4-track` -> `GE-X-morseTracking`. It is not complete and must not be promoted to `audited` while `GE-X-morseTracking` remains an external stub.

## Reviewed Candidate Commit & Receipts

- **Candidate commit:** `e06135b3257ae0e117fa48ed79968a194fc896aa` (`Record scoped integration PASS for GE-L4.1`). Working-tree diff against `e06135b3257ae0e117fa48ed79968a194fc896aa` was empty for `blueprint/nodes/GE-L4.1.md`, `Frozen/Paper/EndpointCurrentContinuity.lean`, `Provider/Paper/EndpointCurrentContinuity.lean`, and `campaign/reviews/lead-3-endpoint-current-integration.json` prior to appending the verdict line.
- **Frozen fingerprint:** `n1:00000000b59f2af5` (matches `GE-L4.1.md` and `lead-3-endpoint-current-integration.json`).
- **Committed file hashes** (computed by `campaign_ops.py receipt-hashes --commit e06135b3257ae0e117fa48ed79968a194fc896aa ...`):
  - `sha256 f8413038051cbde67ff5f531d380e12a1c2a5e3017a77a320620fb29f2be4a52` — `blueprint/nodes/GE-L4.1.md`
  - `sha256 882e96196b4c48f96e6303f12cb9820956a3a065f115740d39e5b34b48e24710` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrentContinuity.lean`
  - `sha256 c28cccfe219d9ef66ebeb9433b079d2b6b1aa1778597979e31d0747ecb3755f1` — `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/EndpointCurrentContinuity.lean`
  - `sha256 b46464da06eb5c8a7230ade319ea0307761566508b7c8832c791417514c8b34e` — `campaign/reviews/lead-3-endpoint-current-integration.json`
  - `sha256 2ab6083c205ff3ed3b3b55639a716275ecfccf2ae9f81aa2d39ae66e35110992` — `campaign/reviews/currents-continuity-length-orbit-statement-v1.md`
  - `sha256 28c88c371c1f2f6dc0680e0234871c0422f6256af366c2a6ef2ab6c6b1b7789c` — `campaign/reviews/currents-tracking-and-comparison-expansion.md`
  - `sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8` — `paper/sections/04-currents.tex`
  - `sha256 c8241b349580556f01a586e8c637644201b9b8906ad9deb8af997efd96f7db05` — `overleaf/sections/04-currents.tex`
  - `sha256 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55` — `blueprint/nodes/GE-X-morseTracking.md`
  - `sha256 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean`
  - `sha256 8ee293923bbe1851dca1a3827cbb61d5623116b716c91dadb69eb449163d6251` — `blueprint/nodes/GE-S4-test.md`
  - `sha256 23bd47b9c8420c897d7cf99ff55889a4bf699e31fabb59562d46f2f7e46653c0` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentTestRepresentation.lean`
  - `sha256 88d61180a577d5ae863e5ff57e1eb2d8e5497952c736f4bb8613ae5bfe4c7b5b` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalLiftConvergence.lean`
  - `sha256 95d7b4d3387ec6df2492790423d2d7db2ff71f363b2532cede1a34a7da8459ff` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean`
  - `sha256 0a209f9aec31d2f9f24d2879e8a14f4f3287a9cbb1778e8bc9e8c54ca15d81d6` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean`
  - `sha256 f45a626617b119c0ba5381f9a69e050b3ec9c287265404cc26c5ae061ff1d2c3` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCurrent.lean`
  - `sha256 f477db97732cd66b1548dc0b2c0dc9dfa0ced2880e1467b0b2cf06598e5bd6a3` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean`
  - `sha256 763d08eae7c04bb2a66e15acefec2c100aa168fc4544bf35f23844af9dd0ad44` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeodesicCurrent.lean`
  - `sha256 55a618735ee158d2117a3dce81f78f0ab1e206684361077ebcfc213470df91e8` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UnnormalizedLiouville.lean`
  - Remaining 5 manifest receipts verified against `e06135b3257ae0e117fa48ed79968a194fc896aa`:
    - `sha256 e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2` — `formalization_Yangyang/GrassmannianYangyang.lean`
    - `sha256 dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24` — `formalization_Yangyang/lean-toolchain`
    - `sha256 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3` — `formalization_Yangyang/lakefile.toml`
    - `sha256 fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44` — `formalization_Yangyang/lake-manifest.json`
    - `sha256 75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3` — `formalization.json`

## Mechanical Checks Reused and Executed

- **Scoped integration manifest (`campaign/reviews/lead-3-endpoint-current-integration.json`):** `verdict: PASS` (15 PASS, 2 SKIP: `integration-baseline` and `consumer-uses`; 0 FAIL). Confirms `GE-L4.1` is `proved`, fingerprint `n1:00000000b59f2af5`, importer `GE-S5-limit` keeps `n1:00000000022134dd`, `holes: PASS`, `quality: PASS` (with linters), `joint-import: PASS` (0 unnamed instances), `conditional_on: {"GE-L4.1": ["GE-X-morseTracking"]}`, and all 11 committed file receipts match `e06135b3257ae0e117fa48ed79968a194fc896aa`.
- **Name check (executed from the Lake project directory with `--root ../blueprint --no-build --check-names`):**
  - `OK ../campaign/reviews/currents-continuity-length-orbit-statement-v1.md: 17 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/currents-tracking-and-comparison-expansion.md: 25 name(s) resolved, 0 unresolved`
  - `OK ../blueprint/nodes/GE-L4.1.md: 0 name(s) resolved, 0 unresolved`
  - `OK check-names: 3 file(s), 38 distinct name(s), 38 found in sources, 0 by Lean probe, 0 unresolved`
- **Statement review print (executed `check_blueprint.py --root ../blueprint --no-build --review GE-L4.1`):** exit 0; confirms statement-checked type, recorded statement inputs (all 9 `audited`), conditional stub `GE-X-morseTracking`, and the two partial-operation advisories (division by zero and `Real.sqrt`) addressed below.

## Finding-by-Finding Review

### 1. Source Fidelity & Frozen Statement (`GE-L4.1`)

- **Source:** Lemma 4.1 (`lem:current-continuity`), `paper/sections/04-currents.tex:162-170` (proof `172-205`) and `overleaf/sections/04-currents.tex:44-52`.
- **Statement match:** `GrassmannianYangyang.endpointCurrentContinuity` faithfully captures Lemma 4.1: a closed, connected, nonempty smooth 2-manifold `M`, metrics `g` and `gSeq j` in `NoConjugatePoints` with `Tendsto gSeq atTop (𝓝 g)`, one auxiliary hyperbolic metric `h` modeled on `disk = Metric.ball (0 : ℂ) 1` via `e : UniversalCover o ≃ₜ disk` and covering map `p : C(disk, M)`, and the induced vague topology `(geodesicCurrents action).2` on `Measure E`. Given reversal- and flow-invariant finite measures `μ j` on `UnitSphere (gSeq j)` whose radial pushforwards `(μ j).map (radial (gSeq j) g)` converge weakly to `ν`, it concludes both limit invariances (`ν.map (reversal g) = ν` and `∀ t, ν.map (geodesicFlow g t) = ν`), vague convergence `Tendsto α atTop (𝓝 β)` for all endpoint-current graph representatives, and vague convergence `Tendsto C atTop (𝓝 K)` for all unnormalized Liouville current representatives.
- **Reviewed partial-operation advisory (division by zero, `Real.sqrt`):** In the frozen Poincaré disk distance hypothesis,
  ```lean
  Manifold.riemannianEDist 𝓘(ℝ, B) x y =
    ENNReal.ofReal
      (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))
  ```
  both `z = (e x).val` and `w = (e y).val` belong to the open unit disk `disk = Metric.ball (0 : ℂ) 1`, so `‖z‖ < 1` and `‖w‖ < 1`. Consequently `1 - ‖z‖ ^ 2 > 0` and `1 - ‖w‖ ^ 2 > 0`, making the radicand `(1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)` strictly positive and the denominator `Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))` strictly positive everywhere on `disk`. Neither Lean's `Real.sqrt x = 0` for `x < 0` nor `x / 0 = 0` is ever triggered on the open disk.

### 2. Proof Route & Provider Verification (`Provider/Paper/EndpointCurrentContinuity.lean`)

The provider (204 lines, originally committed in sketch `815e9b9b07c0c428e2b64c3ba7d97e2e126dc55e` and linked unchanged in `c17ba4df8ba908b5b6f23cd81f0274cb4a67a8cc`) implements all four steps of `GE-L4.1.md` cleanly and without hidden assumptions:

1. **Passage of flow and reversal invariance to the radially identified weak limit (`mapInvariant`, `referenceWeakInvariance`):**
   - `mapInvariant` (`Provider/Paper/EndpointCurrentContinuity.lean:26-33`) transports finite-measure invariance along any measurable intertwining map `b ∘ f = f ∘ a` via `FiniteMeasure.toMeasure_injective` and `Measure.map_map`.
   - `referenceWeakInvariance` (`lines 83-114`) transports each `μ j` to `UnitSphere g` via `radial (gSeq j) g`, obtaining invariance under `(radial (gSeq j) g).conjFlow (geodesicFlow (gSeq j)) t` (via `Homeomorph.conjFlow_apply`) and under `reversal g` (via `(gSeq j).radial_reverse g z`).
   - Applying audited `GrassmannianYangyang.weakLimitsInvariant g g hconv hweak` (`GE-S2-weak`) passes both invariances to `ν`, and `g.radial_self` reduces `(radial g g).conjFlow (geodesicFlow g) t` to `geodesicFlow g t`.
2. **Common cutoff and representative local lifts (`representativeHasLocalLift`, `hvague`):**
   - For each compactly supported continuous test `ψ : E →C_c ℝ`, `hvague` invokes accepted `GrassmannianYangyang.currentTestRepresentation` (`GE-S4-test`) with exact hypothesis match, obtaining the common smooth cutoff `χ`, compact support `K : Set (disk × UnitSphere g)`, continuous integrands `FSeq j` and `F` supported in `K`, the local-lift integral identities `Formula`, and `TendstoUniformly FSeq F atTop`.
   - `representativeHasLocalLift` (`lines 36-50`) extracts from any endpoint-current representative `(endpointCurrent k p hp).2.2 μ α` the transverse law `τ` and its local lift satisfying `(endpointCurrent k p hp).1 μ _`, applied via `choose` for the sequence lifts and `obtain` for the limit lift.
3. **Testwise limit on the reference sphere and induced vague topology (`hvague`):**
   - Invokes accepted `GrassmannianYangyang.localLiftConvergence` (`GE-S4-local`, `.2.2` clause) on the sequence lifts, the limit lift, `K`, `FSeq`, `F`, and `hunif.tendstoUniformlyOn`.
   - Rewrites `∫ x, ψ x ∂(α j)` via `(hseq j).2.2.2` and `integral_map_of_stronglyMeasurable` (using continuity of `FSeq j` and `Prod.fst` / `radial (gSeq j) g ∘ Prod.snd`) to the radially transported local-lift integral, and rewrites `∫ x, ψ x ∂β` via `hlim.2.2.2` and `g.radial_self` to the limit-lift integral of `F`.
   - Since `(geodesicCurrents action).2` is definitionally `TopologicalSpace.induced tests inferInstance` (`GeodesicCurrent.lean:28`), `nhds_induced`, `tendsto_comap_iff`, and `tendsto_pi_nhds` convert testwise convergence for all `ψ : E →C_c ℝ` into `Tendsto α atTop (𝓝 β)` in the vague topology.
4. **Unnormalized Liouville application (`unnormalizedLiouville_tendsto`, main body lines 200–202):**
   - Uses audited `GrassmannianYangyang.weakContinuityMeasures g` (`GE-S2-cont`): `hcont.1` with `FiniteMeasure.continuous_mass` gives `(area (gSeq j)).mass → (area g).mass`, and `hcont.2.2.1` with `ProbabilityMeasure.toFiniteMeasure_continuous` gives weak convergence of `((liouville (gSeq j)).map (radial (gSeq j) g)).toFiniteMeasure`.
   - `harea.smul hprob`, `FiniteMeasure.map_smul`, `unnormalizedLiouville`, and `g.radial_self` yield `Tendsto (fun j ↦ (unnormalizedLiouville (gSeq j)).map (radial (gSeq j) g)) atTop (𝓝 (unnormalizedLiouville g))`.
   - Since `liouvilleCurrent k p hp` is `(endpointCurrent k p hp).2.2 (unnormalizedLiouville k)` (`LiouvilleCurrent.lean:27`), `hvague` applies directly to give `Tendsto C atTop (𝓝 K)`.

### 3. Conditional Dependency Audit (`GE-X-morseTracking`)

- **Chain:** `GE-L4.1` -> `GE-S4-test` (`accepted`) -> `GE-S4-track` (`accepted`) -> `GE-X-morseTracking` (`statement-frozen`, `external: true`, `GrassmannianYangyang.externalMorseTracking`).
- **Fidelity of stub:** `Frozen/Paper/ExternalMorseTracking.lean` faithfully formalizes Gouëzel–Shchur (arXiv:1810.04579, Theorem 1.1, pp. 1–2): for any metric space `X`, `δ ≥ 0` satisfying the 4-point Gromov-product hyperbolicity inequality, `a ≤ b`, `L ≥ 1`, `C ≥ 0`, `(L, C)`-quasi-geodesic `f : [a, b] → X` (no continuity assumed), and isometric segment `c : [0, dist (f a) (f b)] → X` joining `f a` to `f b`, `Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92 * L ^ 2 * (C + δ)`.
- **Completeness:** No other `sorry`, `admit`, or custom axiom appears in `GE-L4.1` or its transitive dependencies (`holes: PASS`, `conditional_on: {"GE-L4.1": ["GE-X-morseTracking"]}`).

### 4. Chronology & API Quality

- **Git chronology (`git log --stat`):**
  1. Statement review published: `225b71ae3a1c06fa8dcab45f2b9e8e6023850faf` (`ctx_214295c735f2`, PASS)
  2. Node frozen: `89848f10970c9de6fd2759186719e18962a2051a` (`n1:00000000b59f2af5`)
  3. Expansion committed: `07d638bc9b0f2e5ab490a6964b69546057b2017d`
  4. Expansion review published: `e877d1d08362ad193af8a2f066bba6c6e125e2f7` (`ctx_2e8edb3cee52`, PASS)
  5. Provider first committed (sketch): `815e9b9b07c0c428e2b64c3ba7d97e2e126dc55e` (strictly after freeze and expansion review)
  6. Linked and marked `formalized`: `c17ba4df8ba908b5b6f23cd81f0274cb4a67a8cc`
  7. Scoped integration manifest committed: `e06135b3257ae0e117fa48ed79968a194fc896aa`
- **API & code quality:** The frozen file (`EndpointCurrentContinuity.lean`) delegates directly to `Provider.endpointCurrentContinuity`, preserves its exact frozen type and importer fingerprint (`GE-S5-limit`), declares no unnamed instances, and passes all project linters. The provider is modular, readable, and cleanly decomposed into four private helper lemmas plus `hvague`.

## What Was Not Checked

- Per the acceptance-review brief, no `lake build`, compiler run, or `--lean` / `--deep` milestone axiom audit was re-executed; mechanical proof status, fingerprints, holes, linters, and importer checks were reused from the verified scoped integration manifest `campaign/reviews/lead-3-endpoint-current-integration.json`.
- Upstream `audited` and `accepted` input proofs (`GE-S2-weak`, `GE-S2-cont`, `GE-S4-test`, `GE-S4-local`, and `GE-S4-track`) were not re-audited beyond verifying their frozen signatures, statuses, and the conditional dependency on `GE-X-morseTracking`.
