# Independent Acceptance Review: `density-acceptance-v1`

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_5b05d362db7f`
- **Agent / model / effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task / Dispatch / Session / Terminal:** `task_cdcddffc373f` / `ctx_5b05d362db7f` / `orca_session_id:6ab796c8-07fd-45c0-b6a6-d0f28945d087` / `structworker_53e95a6e-c7f0-4400-be6d-3b27938f8d09`
- **Date:** `2026-12-13` (UTC `2026-12-14`)
- **Package / Stage:** `density` / `acceptance` (interface version 1)
- **Source lead Task / Dispatch / Run:** `task_80c9e7134526` / `ctx_f4d29d705b5e` / `run:run_6736d41a99ff`
- **Independence:** Fresh session; authored nothing in `density`.
- **Immutable candidate commit:** `b4dbfbb60895e5d3dda4ad0dbfc445e16b22d1e8` (`Publish density-first-integration.json (GE-S3-baire, model, family, Gdelta; only config-pins fails, standing path-package disposition applies)` on `formalize-thm11`; verified zero diff between `b4dbfbb60895e5d3dda4ad0dbfc445e16b22d1e8` and working tree on the integration manifest and all 12 target node/frozen/provider files prior to appending Review log verdicts).

## Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit b4dbfbb60895e5d3dda4ad0dbfc445e16b22d1e8`:

- Integration manifest:
  - `7b205e7ab545532c13bb4d0bf830ec47f94869f83bd8d2197e18dc124e64f9fb`  `campaign/reviews/density-first-integration.json`
- Blueprint node files:
  - `30dca7ffb701ae6d3f5e4adc15519ecea9c8e8d17d3644856c1e8685e59e66a9`  `blueprint/nodes/GE-S3-baire.md`
  - `5cd2d8974520d5e379590a49d8d04b5b4fe361c5fa82728f0acae9764c5e08ff`  `blueprint/nodes/GE-S3-model.md`
  - `5ecde4a53bec85fcffb30bcccf8d9badac2d5d03ca90dbaae93846c4c952fe1e`  `blueprint/nodes/GE-S3-family.md`
  - `72e5a5c6b23c93bb491490bfccaf0872f2358a705211b45d2c85bd6e56d59fea`  `blueprint/nodes/GE-S3-Gdelta.md`
- Frozen Lean modules:
  - `7c76fe54a26605aa4c8a7cc5abd3a962e5127db2f48d16822a96f5b7205ccc4b`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothBaire.lean`
  - `2e113da0f2b3892b317cfd1b74452a397ea648ff6709c45b7768bccf1dd2952c`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticModel.lean`
  - `921424daeabea254216002990139a9745cefc73b9494e21ffd7b19cfc424ff96`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturnFamily.lean`
  - `7c794a13450d24cefe36042961ca0626f6306013887a3d96449d8ed9fdfcea53`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniquenessGdelta.lean`
- Provider Lean modules:
  - `9f2f0b38534761a873f83fcfac4d96229cb9ceb45631783336ce2460c57f7f4c`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SmoothBaire.lean`
  - `0e9ea6124ebb4882438237a53c0440d76a4ca8a832b43dacc432be29e3cbc315`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnalyticModel.lean`
  - `cbcc1a08347ac9ea6237cbf030ee986cb9ede0f958879e0bfa6bcf30708be72d`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SmoothReturnFamily.lean`
  - `750e904f8bd2c7117e4a41b50e5d7c90e6c061eb6b5b9fb29204a902fc60c438`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniquenessGdelta.lean`

## Integration Manifest, Disposition & Provenance Checks

1. **Manifest rows (`campaign/reviews/density-first-integration.json`):**
   - Verified every check row in the manifest at `b4dbfbb60895e5d3dda4ad0dbfc445e16b22d1e8`: `status` (PASS), `node-gates` (PASS), `lean` (PASS: all 4 `proved`), `fingerprints` (PASS: live equals recorded for all 4), `importers` (PASS: `GE-P3.5` and `GE-S3-select` retain recorded fingerprints), `freeze-to-current` (PASS), `review-chronology` (PASS), `import-closure` (PASS), `provider-chronology` (PASS), `file-hashes` (PASS: all hashes match `receipt-hashes` above), `source-provenance` (PASS: `paper/main.pdf` sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`), `quality` (PASS: 8 modules, linters included), `joint-import` (PASS: 0 clashes, 0 unnamed instances), `holes` (PASS: 0 `sorry`/`admit`/`axiom` outside frozen stubs); `integration-baseline` and `consumer-uses` are `SKIP`.
   - **Sole failing row (`config-pins`):** `"GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages"`. Confirmed in `formalization_Yangyang/lakefile.toml` at `b4dbfbb60895e5d3dda4ad0dbfc445e16b22d1e8` that `GrassmannianEquidistribution` is a declared local Lake path package (`path = "../formalization"`). Applying the standing coordinator disposition (`2026-12-14T03:18:05+00:00`, `msg_13af4a7efd5f`, `campaign/events.jsonl:3453`), the integration manifest counts as **integration PASS**.
2. **Git chronology (`git log --stat b4dbfbb60895e5d3dda4ad0dbfc445e16b22d1e8`):**
   - Confirmed every provider was first committed strictly after its node's freeze commit:
     - `GE-S3-baire`: frozen `fde0789ce522bbc1ccce9b402e266ba644e948cf` → provider added `0212c3d4b386bde56d45baab987ea33a291bd391` → linked `ec9d63555a1fb68712dbc9a9c4b96ff6b713235e`.
     - `GE-S3-model`: frozen `a1b63964b6c521362b43bfc0bf85a20ed2f7fbe9` → provider added `e781f3ed047244264f0dd5da331c2873736441fb` → linked `ec9d63555a1fb68712dbc9a9c4b96ff6b713235e`.
     - `GE-S3-family`: frozen `1361c343215919b75d48176260432c850f82ae1b` → provider added `631cf0b3f6145f2ca9a26965b5370d75e8c792ce` → linked `1569c7e5d0025b0a50f801bd90d068c357f1437c`.
     - `GE-S3-Gdelta`: frozen `85e68b64855d8707727fb0e94884f19d95b50905` → provider added `e781f3ed047244264f0dd5da331c2873736441fb` (refined `26fea2c4ad7bf13c26da88853f7d44c7e5800891`) → linked `1569c7e5d0025b0a50f801bd90d068c357f1437c`.
3. **Section-import rule lifted & adapted proofs:**
   - Owner decision (`2026-12-14T02:56:54+00:00`, `msg_40e36cc75485`, `campaign/events.jsonl:3194`) lifted the `GrassmannianEquidistribution.Paper.Section*` import ban while keeping already-committed verified rewrites and retaining the rewrite-not-link rule for campaign node proofs.
   - None of the four providers import any `GrassmannianEquidistribution.Paper.Section*` module; all four supply adapted, self-contained provider proofs rather than wrapping original Section theorems.
4. **Per-node `--review` and `--check-names`:**
   - Ran `check_blueprint.py --root ../blueprint --review <ID>` sequentially on all four targets (exit 0, `[statement checked]` for all four).
   - Ran `check_blueprint.py --root ../blueprint --check-names` on cited evidence:
     - `campaign/reviews/density-first-integration.json`: `OK` (0 unresolved).
     - `campaign/reviews/density-statement-v1.md`: `OK` (10 resolved, 0 unresolved).
     - `campaign/reviews/density-expansion-ports-v1.md`: 25/26 resolved in sources; 1 name (`TauCeti.MetricCInfty`, line 67) is a scoped namespace (`open scoped TauCeti.MetricCInfty` in `SmoothBaire.lean`) rather than a Lean declaration, and the fallback Lean probe exited with an unrelated missing `.olean` error in the shared working tree (`PersistentCrossing`). Not a mathematical or correspondence defect in the four candidate nodes.

## Summary of Verdicts

| Node | Frozen Target | Fingerprint | Conditional on External Stub(s) | Verdict |
| --- | --- | --- | --- | --- |
| `GE-S3-baire` | `GrassmannianYangyang.smoothBaire` | `n1:000000001be372bc` | none (unconditional) | **PASS** |
| `GE-S3-model` | `GrassmannianYangyang.analyticModel` | `n1:00000000fd6d4a7e` | `GE-X-whitneyEmbedding` | **PASS** (conditional) |
| `GE-S3-family` | `GrassmannianYangyang.smoothReturnFamily` | `n1:000000004a49a8d9` | `GE-X-symplecticReturn` (recorded in `proof_inputs`; unused in proof body) | **PASS** (conditional as recorded) |
| `GE-S3-Gdelta` | `GrassmannianYangyang.uniquenessGdelta` | `n1:0000000008f93e0b` | `GE-X-liouville` (via `GE-S2-liouville`) | **PASS** (conditional) |

## Finding-by-Finding Node Review

### 1. `GE-S3-baire` — `GrassmannianYangyang.smoothBaire` (`PASS`, unconditional)

- **Source correspondence:** `paper/sections/03-conjugate-points.tex:209-214`, `paper/sections/06-conclusion.tex:36-41`.
- **Exact provider link:** `Frozen/Paper/SmoothBaire.lean` links directly to `Provider.smoothBaire U hu hn W hw` with identical signature and fingerprint `n1:000000001be372bc`.
- **Proof & API review:** `Provider/Paper/SmoothBaire.lean` builds the point-indexed `trivializationAt` cover of `symmetricBilinearMaps`, identifies the `TauCeti.MetricCInfty` chart topology with the frame topology via `chartCInftyTopology_eq_frameTopology`, applies `isCompletelyMetrizableSpace_frameTopology` at `n = ∞` on `[CompactSpace M]` to establish `IsCompletelyMetrizableSpace G`, derives `BaireSpace G` by instance inference, takes `(⋂ n, W n) ∈ residual G` via `countable_iInter_mem.mpr hw`, and concludes `(U ∩ ⋂ n, W n).Nonempty` via `(dense_of_mem_residual hW).inter_open_nonempty U hu hn`.
- **Assumptions & provenance:** Unconditional (0 external stubs), zero `Paper.Section*` imports, matches expansion steps and source exactly.

### 2. `GE-S3-model` — `GrassmannianYangyang.analyticModel` (`PASS`, conditional on `GE-X-whitneyEmbedding`)

- **Source correspondence:** `paper/sections/03-conjugate-points.tex:306-313`.
- **Exact provider link:** `Frozen/Paper/AnalyticModel.lean` links directly to `Provider.analyticModel` with identical signature and fingerprint `n1:00000000fd6d4a7e`.
- **External stub fidelity:** `GE-X-whitneyEmbedding` (`external: true`, `GrassmannianYangyang.externalWhitneyEmbedding` in `Frozen/Paper/ExternalWhitneyEmbedding.lean`) faithfully formalizes Whitney (1936, §8, Thm. 1, p. 654) for `1 ≤ r ≤ ∞`, Hausdorff second-countable `C^r` manifolds, yielding a `C^r`-diffeomorphic real-analytic manifold `N` in the same universe and an analytic topological embedding and immersion into `EuclideanSpace ℝ (Fin (2 * finrank ℝ E + 1))`.
- **Proof & API review:** `Provider/Paper/AnalyticModel.lean` instantiates `externalWhitneyEmbedding (E := B) (M := M) ∞ (by simp) le_rfl` and packages `n := 2 * finrank ℝ B + 1` with the exact witnesses `(N, topology, charts, analytic, comparison, _, ι, hι)`.
- **Assumptions & provenance:** Conditional on **exactly `GE-X-whitneyEmbedding`** (not complete / not audited while that stub remains); zero other `sorry`s; zero `Paper.Section*` imports.

### 3. `GE-S3-family` — `GrassmannianYangyang.smoothReturnFamily` (`PASS`, conditional on `GE-X-symplecticReturn` as recorded)

- **Source correspondence:** `paper/sections/03-conjugate-points.tex:267-274` (`variant: project`).
- **Exact provider link:** `Frozen/Paper/SmoothReturnFamily.lean` links directly to `Provider.smoothReturnFamily g a ha ho h h0 hs` with identical signature and fingerprint `n1:000000004a49a8d9`.
- **External stub fidelity & unused-edge note:** `GE-X-symplecticReturn` (`external: true`, `GrassmannianYangyang.externalSymplecticReturn` in `Frozen/Paper/ExternalSymplecticReturn.lean`) faithfully formalizes Contreras (2010, §2, pp. 766–767) on the symplectic Poincaré return map and normal Jacobi fields. Notably, `Provider/Paper/SmoothReturnFamily.lean` does **not** import or invoke `externalSymplecticReturn` (as transparently noted in `GE-S3-family.md` `## Open issues`); the proof uses absence of multiplier `1` from `ha : g.HyperbolicReturn a.point a.period` directly. Because `GE-X-symplecticReturn` remains listed in `proof_inputs` of `GE-S3-family.md`, acceptance records the checker-derived `conditional_on: [GE-X-symplecticReturn]` (never complete while listed; the coordinator/lead may optionally prune that unused `proof_inputs` edge in a subsequent bookkeeping edit).
- **Proof & API review:** `Provider/Paper/SmoothReturnFamily.lean` (563 lines) is clean, well-structured, and matches all five expansion steps:
  1. `smoothNormalization` and `ambientRadialMotion` prove joint `C^∞` ambient smoothness of the radially conjugated flow `fixedSphereFlow g (h s)` on `ℝ × ℝ × TM` using `smooth_metricSprayFlow` and positive squared norms.
  2. `smoothParameterInverse`, `smoothFixedSection`, and `metricFixedSection` obtain a `Fin 2`-orientation from `ho : Orientable IB M` and `Fact (finrank ℝ B = 2)`, construct a centered `C^∞` angular sphere chart (`Surface.AngularFrame.exists_centered_of_order`), complete the flow velocity via `transverse_frame`, and invert at `C^∞` order to build a constant-slice `SectionFamily` (`∀ s, D.slice s = D.slice 0`) with jointly smooth `read`.
  3. `smoothFlightRead` evaluates `D.coords` on the time-`T` image of the fixed disk and applies `D.decode` plus the flow group law to derive the exact radial return identity `radial g (h p.1) (e.slice (F p)) = geodesicFlow (h p.1) (τ p) (radial g (h p.1) (e.slice p.2))` and `g.ReturnChart a.period e`.
  4. `smoothSaddleContinuation` excludes multiplier `1` via `ha`, establishes bijectivity of `I - D_y F(0, 0)` on `Plane`, and applies the smooth fixed-point IFT to obtain smooth `x` with `x 0 = 0` and `F (s, x s) = x s`; recentering via `C := D.change ...` yields `C.Periodic period`, persistence of hyperbolicity via `Planar.hyperbolic_near` and `C.tendsto_derivative`, and transfer to `h s` via `hyperbolicRadialTransfer` (`FlowCoordinates.liftReturn` and `hasMultiplier_iff`).
  5. `smoothUniformReturn` and `uniformOnCompactDisk` apply the chain rule for partial derivatives and compactness of `Metric.closedBall 0 (ε / 2)` to establish both `C^0` and `C^1` `TendstoUniformlyOn` limits on the same `U ∈ 𝓝 0`.
- **Assumptions & provenance:** Zero `Paper.Section*` imports; zero `sorry`s in the proof body; conditional as recorded on `GE-X-symplecticReturn`.

### 4. `GE-S3-Gdelta` — `GrassmannianYangyang.uniquenessGdelta` (`PASS`, conditional on `GE-X-liouville`)

- **Source correspondence:** `paper/sections/03-conjugate-points.tex:331-345`.
- **Exact provider link:** `Frozen/Paper/UniquenessGdelta.lean` links directly to `Provider.uniquenessGdelta r d hc hz hs ht` with identical signature and fingerprint `n1:0000000008f93e0b`.
- **External stub fidelity:** `GE-X-liouville` (`external: true`, `GrassmannianYangyang.externalLiouville` in `Frozen/Paper/ExternalLiouville.lean`) faithfully formalizes Paternain–Salo–Uhlmann (2022, §3.6, pp. 85–87) on geodesic flow invariance of unnormalized Liouville measure on closed connected oriented surfaces; it enters transitively via `GE-S2-liouville` (`liouvilleMemAdmissible`).
- **Proof & API review:** `Provider/Paper/UniquenessGdelta.lean` uses the exact frozen inputs `admissibleClosedGraph r` (1st conjunct, `GE-S2-graph`), `weakContinuityMeasures r` (3rd conjunct, `GE-S2-cont`), and `liouvilleMemAdmissible` (`GE-S2-liouville`), together with `GrassmannianEquidistribution.probability_map_inverse` (`Paper.Definitions.Measures.Transport`) for the radial probability round-trips. It defines `refBad n` in `G × ProbabilityMeasure (UnitSphere r)`, proves closedness via `isClosed_Ici.preimage`, identifies `bad n = Prod.fst '' refBad n`, projects to closed sets via `isClosedMap_fst_of_compactSpace` (using Prokhorov compactness of `ProbabilityMeasure (UnitSphere r)`), establishes `(⋃ n, bad n) = {h | admissible h = {liouville h}}ᶜ` using `liouvilleMemAdmissible`, `hz`, and `exists_nat_one_div_lt`, and concludes `IsGδ` by countable intersection of open complements.
- **Explicit checks:**
  - `divByZero` notice from `--review GE-S3-Gdelta`: denominator is `(n + 1 : ℝ)` with `n : ℕ`, so `n + 1 ≥ 1 > 0` always; Lean's `x / 0 = 0` convention is never triggered.
  - Unused hypotheses `_hs`, `_ht` (symmetry and triangle inequality of `d`) are harmlessly satisfied by any weak metric $d_w$ and do not weaken applicability.
- **Assumptions & provenance:** Conditional on **exactly `GE-X-liouville`** (not complete / not audited while that stub remains); zero other `sorry`s; zero `Paper.Section*` imports.

## What Was Not Checked

- Full project `lake build` and milestone `--deep` axiom audit (`remote_verify.py` on CRC) — deferred to milestone verification per campaign rules; mechanical proof, fingerprint, hole, quality, and joint-import checks are reused from the verified manifest `campaign/reviews/density-first-integration.json`.
- Proofs of external stubs (`GE-X-whitneyEmbedding`, `GE-X-symplecticReturn`, `GE-X-liouville`) — open literature obligations frozen as `by sorry`.
- Other nodes of `density` not assigned in this review (`GE-P3.5`, `GE-S3-C2`, `GE-S3-approx`, `GE-S3-cross`, `GE-S3-descend`, `GE-S3-disk`, `GE-S3-hyper`, `GE-S3-mark`, `GE-S3-open`, `GE-S3-project`, `GE-S3-select`, `GE-S3-selectJets`, `GE-S3-sequences`).
