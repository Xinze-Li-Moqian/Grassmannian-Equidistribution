# Independent Acceptance Review: `density-acceptance-v2`

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_19723b8cbc1c`
- **Agent / model / effort:** antigravity / gemini-4-neon-medium / default
- **Task / Dispatch / Session / Terminal:** `task_c975222edf89` / `ctx_19723b8cbc1c` / `orca_session_id:18337592-0941-4756-bb51-5125a5c9e3da` / `structworker_40b6e4ef-7a74-4c58-89ab-70d367d34e71`
- **Date:** `2026-12-13` (UTC `2026-12-14`)
- **Package / Stage:** `density` / `acceptance` (interface version 1)
- **Source lead Task / Dispatch / Run:** `task_80c9e7134526` / `ctx_f4d29d705b5e` / `run:run_6736d41a99ff`
- **Independence:** Fresh session; authored nothing in `density`.
- **Immutable candidate commit:** `a199c75e07661098039517c357d718b65f9f99de` (`Publish density-second-integration.json (GE-S3-sequences, cross, disk, mark, C2; only config-pins fails, standing disposition applies)` on branch `formalize-thm11`; verified zero diff between `a199c75e07661098039517c357d718b65f9f99de` and `HEAD` / working tree on the integration manifest and all 15 target node, frozen, and provider files prior to appending Review log verdicts).

## Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit a199c75e07661098039517c357d718b65f9f99de`:

- Integration manifest:
  - `e7104ca5cbe6879524e6179fb434c9f9a4880694a937c9ec00817e23a61a73bd`  `campaign/reviews/density-second-integration.json`
- Blueprint node files:
  - `e74f18a420ee7a3c29843b10d9ec2b4a0e6e733e639dae3bfb7764a0feb83bf5`  `blueprint/nodes/GE-S3-sequences.md`
  - `d76849cd1f1c14b9f403528679fb4291585634773bdfd66f7e731efcc3ff15fe`  `blueprint/nodes/GE-S3-cross.md`
  - `5ad052bcb33679a2555c843f7fc498fbad51a4ce8a0738a8197bd0e7b219d4b3`  `blueprint/nodes/GE-S3-disk.md`
  - `dcccbeb7d677bc677384b42ea1d49004321c1b01ced542cc3ce38078eb882f52`  `blueprint/nodes/GE-S3-mark.md`
  - `b677bb4007f16f68594a812de94a218cae6b0a677ac85acf8b04f042bc1c57c6`  `blueprint/nodes/GE-S3-C2.md`
- Frozen Lean modules:
  - `33f8e47412ddf4629349afa10c84c7c0911ea9450ddea494e99c55672b977f2a`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableGraphs.lean`
  - `c298409414adfea6a66302bd4e286e5ca40551837b002a6615a085f4c913ede5`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PersistentCrossing.lean`
  - `e1a26b1744ef0af7c43b088d5aadca45a253296f469e6917ad07d2639914c655`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskCycle.lean`
  - `a181e5c431a228345309ff0d7fc36fd8f982ec3b95fc05e3ab81a07343cc6d90`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedMark.lean`
  - `f456462a7c1cabb123dc3ed62575d5e7d45eb12741f238c1ec84531da71a2631`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Persistence.lean`
- Provider Lean modules:
  - `2aa3c9c9d13feaa28e11096e64d5b6181d750721938f416c12f860ae3e45ef37`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StableGraphs.lean`
  - `c2f97414ccfc2660185d5407c9742caa6aa110cb627201bd6f7944add6e95788`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PersistentCrossing.lean`
  - `d4296aad7b9229344911a16e80ad33544d4274fe4378eab803490067dd65639d`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DiskCycle.lean`
  - `3a6a60e0c70fb15f23152ff017341c329033341741a8fe1ba1a9e2c0eb2fe402`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientedMark.lean`
  - `c8070ce26f04665b28db99094dfb0b6e4cc7fecb0d53dcdd43fbf2ea733ef1df`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Persistence.lean`

## Integration Manifest, Disposition & Provenance Checks

1. **Manifest rows (`campaign/reviews/density-second-integration.json`):**
   - Verified every check row in the manifest at `a199c75e07661098039517c357d718b65f9f99de`: `status` (PASS: all 5 `formalized`), `node-gates` (PASS), `lean` (PASS: all 5 `proved`), `fingerprints` (PASS: live equals recorded for all 5), `importers` (PASS: `GE-P3.5`, `GE-S3-hyper`, and `GE-S3-open` retain recorded fingerprints), `freeze-to-current` (PASS: frozen modules changed only by importing and linking their providers), `review-chronology` (PASS), `import-closure` (PASS), `provider-chronology` (PASS), `file-hashes` (PASS: all 15 node/module hashes match the `receipt-hashes` output above), `source-provenance` (PASS: `paper/main.pdf` sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`), `quality` (PASS: 10 modules, linters included; 3 long-line notices on frozen modules only), `joint-import` (PASS: 10 modules, 0 name clashes, 0 unnamed instances), `holes` (PASS: 0 `sorry`/`admit`/`axiom` outside frozen stubs); `integration-baseline` and `consumer-uses` are `SKIP`.
   - **Sole failing row (`config-pins`):** `"GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages"`. Confirmed in `formalization_Yangyang/lakefile.toml` that `GrassmannianEquidistribution` is a declared local Lake path package (`path = "../formalization"`). Per the standing coordinator disposition recorded at `2026-12-14T03:18:05+00:00` (`msg_13af4a7efd5f`, `campaign/events.jsonl:3453`), the integration manifest counts as **integration PASS**.
2. **Git chronology (`git log --stat a199c75e07661098039517c357d718b65f9f99de`):**
   - Independently confirmed every provider was first committed strictly after its node's freeze commit:
     - `GE-S3-sequences`: frozen `63fdce5b118cf5d769c6e1dbaf6bb9249d80be2b` -> provider added `6f8864a1a72ad88376ef956019c383cd9ce77259` -> linked `0aaa883977`.
     - `GE-S3-cross`: frozen `3055b4a1b9ce90dd801b2d46ffc456e1857b7f86` -> provider added `d5acc3e1028fd13a2d548769d20ceeaeea2f8fc7` -> linked `0aaa883977`.
     - `GE-S3-disk`: frozen `84d39452cf5ec5dee9e2a9ee98e94126bc03bf54` -> provider added `d5acc3e1028fd13a2d548769d20ceeaeea2f8fc7` -> linked `0aaa883977`.
     - `GE-S3-mark`: frozen `cedbad89ca8c10a31c13b42a85c250ba207ad044` -> provider added `0212c3d4b386bde56d45baab987ea33a291bd391` -> linked `0aaa883977`.
     - `GE-S3-C2`: frozen `31482cc68b1a8ffbeb296d40c76999359374f577` -> provider added `778ac606803240d2490ed73fef215893b1dfb59f` -> linked `0aaa883977`.
3. **Section-import rule & rewrite-not-link compliance:**
   - Under owner decision `msg_40e36cc75485` (`2026-12-14T02:56:54+00:00`, `campaign/events.jsonl:3194`), upstream `Paper.Section*` imports are permitted while the rewrite-not-link rule remains in effect for campaign node proofs.
   - Four of the five providers (`StableGraphs`, `PersistentCrossing`, `DiskCycle`, `OrientedMark`) have zero `Paper.Section*` imports; `Persistence` imports only upstream helper modules (`RadialFamily`, `RadialTransfer`, `Multipliers`) and supplies a self-contained 588-line provider proof rather than wrapping `Openness.lean`.
4. **Per-node `--review` and `--check-names`:**
   - Ran `check_blueprint.py --root ../blueprint --review <ID>` sequentially on all five targets: exit 0, `[statement checked]` for all five, with conditional stub lists matching the manifest exactly.
   - Ran `check_blueprint.py --root ../blueprint --check-names` on `campaign/reviews/density-second-integration.json` (`OK`: 0 unresolved), `campaign/reviews/density-expansion-density-and-approx.md` (`OK`: 19 resolved, 0 unresolved), and `campaign/reviews/density-expansion-selection-and-c2.md` (`OK`: 46 resolved, 0 unresolved). On the remaining three cited historical reports (`density-statement-v2.md`, `density-crossing-statement-v3.md`, `density-expansion-dynamics-ports-v1.md`), 4 non-declaration tokens were flagged while the fallback Lean probe hit an unrelated missing `.olean` in the shared tree: the project directory name, the scoped topology namespace, an Orca message type name, and an unqualified backward-filter name. None is a fabricated Lean declaration or a defect in the five candidate nodes.

## Summary of Verdicts

| Node | Frozen Target | Fingerprint | Graph-Recorded External Stub(s) | Proof-Body External Stub(s) | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-S3-sequences` | `GrassmannianYangyang.stableGraphs` | `n1:00000000b80a836d` | none (unconditional) | none | **PASS** |
| `GE-S3-cross` | `GrassmannianYangyang.persistentCrossing` | `n1:00000000e0af5256` | `GE-X-symplecticReturn` (via `GE-S3-family`) | none (unused in proof body) | **PASS** (conditional) |
| `GE-S3-disk` | `GrassmannianYangyang.diskCycle` | `n1:00000000faf94da8` | `GE-X-symplecticReturn` (via `GE-L2.12`) | none (unused in proof body) | **PASS** (conditional) |
| `GE-S3-mark` | `GrassmannianYangyang.orientedMark` | `n1:00000000163767b7` | `GE-X-contrerasOliveira`, `GE-X-symplecticReturn` | `GE-X-contrerasOliveira`, `GE-X-symplecticReturn` | **PASS** (conditional) |
| `GE-S3-C2` | `GrassmannianYangyang.persistence` | `n1:0000000055d94e97` | `GE-X-symplecticReturn` | `GE-X-symplecticReturn` | **PASS** (conditional) |

## Finding-by-Finding Node Review

### 1. `GE-S3-sequences` — `GrassmannianYangyang.stableGraphs` (`PASS`, unconditional)

- **Source correspondence:** `paper/sections/03-conjugate-points.tex:276-298` (Abbondandolo–Majer sequence construction for $C^1$-continuous local stable graphs of recentered planar saddles in a fixed eigenbasis; unstable graphs follow by applying the same theorem to the inverse with axes exchanged).
- **Exact frozen link:** `Frozen/Paper/StableGraphs.lean` links directly to `Provider.stableGraphs F G hF hG hd U hu hf hg hc hc'` with identical signature and fingerprint `n1:00000000b80a836d`.
- **Proof & API review:** `Provider/Paper/StableGraphs.lean` (517 lines) constructs the closed Banach subspace `jets hr` of continuous value-derivative pairs on `closedBall 0 r` satisfying `HasFDerivAt` on `ball 0 r` (`jet_complete` via `hasFDerivAt_of_tendstoUniformlyOn`), proves joint $C^1$ regularity of evaluation (`ev_cont` via MVT and `smooth_ev` via `hasStrictFDerivAt_uncurry_coprod`), adapts the `OnePoint ℕ` preconditioned saddle recurrence `stepOp` to an arbitrary Banach parameter `E` (`step_smooth`, `step_pointwise`, `step_fixed_iff`, `continuePoint`, `step_partial_norm`, `isolate`, `solveSeq`), extracts the graph characterization `smallGraph`, derives uniform $C^0$ and $C^1$ convergence on `Ioo (-r) r` via `generalized_tube_lemma` (`uniformSlice`, `graphFamily`, replacing the finitely many out-of-ball indices by `0` so every `a n` is $C^1$ on `Ioo (-r) r`), and instantiates `E := jets hr` with perturbations `toJet (G n) - toJet F` (`toJet`, `jet_limit`, `perturbations`).
- **Assumptions & dependencies:** Unconditional (0 external stubs); all hypotheses in the signature are used; zero `Paper.Section*` imports.

### 2. `GE-S3-cross` — `GrassmannianYangyang.persistentCrossing` (`PASS`, conditional on `GE-X-symplecticReturn` as graph-recorded)

- **Source correspondence:** `paper/sections/03-conjugate-points.tex:300-304` (persistence of a transverse homoclinic crossing on the transported local stable and unstable branches, remaining off the full moving periodic orbit).
- **Exact frozen link:** `Frozen/Paper/PersistentCrossing.lean` links directly to `Provider.persistentCrossing h hd ho hs hu ht` with identical signature and fingerprint `n1:00000000e0af5256`.
- **Proof & API review:** `Provider/Paper/PersistentCrossing.lean` (134 lines) obtains forward and reversed `BranchCoordinates` from `h.coordinates hd hs ho` and `h.flipped.coordinates (h.flipped_saddle hd) hrev hOff`, selects a straight arc in the unstable chart with nonzero stable-normal derivative (`chooseCrossingDirection`), applies the scalar implicit function theorem `regular_crossing` to continue the transverse crossing (`crossingGraph`), and excludes the entire moving periodic orbit (including nonprime periods) via compactness of `Icc 0 (T 0 + 1)`, Hausdorff separation (`isClosed_diagonal`), and `Function.Periodic.exists_mem_Ico₀` (`excludesMovingOrbit`).
- **External stubs & unused-edge distinction:**
  - **Graph-based condition (retained):** `conditional_on: [GE-X-symplecticReturn]`, inherited transitively through `GE-S3-family` in `proof_inputs`. Accepted as conditional on `GE-X-symplecticReturn` (not complete while listed).
  - **Proof-body dependencies:** `Provider/Paper/PersistentCrossing.lean` uses **no external stub** in its proof body, and does not import `GE-S3-family` or `GE-S3-sequences` (as noted in `GE-S3-cross.md`, the frozen statement already takes a recentered periodic section family `D.Periodic T` and builds `BranchCoordinates` directly from the sorry-free upstream `GrassmannianEquidistribution` library). All signature hypotheses are used.

### 3. `GE-S3-disk` — `GrassmannianYangyang.diskCycle` (`PASS`, conditional on `GE-X-symplecticReturn` as graph-recorded)

- **Source correspondence:** `paper/sections/03-conjugate-points.tex:229-240`, `overleaf/sections/02-preliminaries.tex:299-305` (disk cycles of an area-preserving transverse disk return yield positive total return times whose linearized flow multipliers match the eigenvalues of the iterated disk derivative, are nondegenerate under generic simple returns, and give hyperbolic flow orbits when $|\mathrm{tr}| > 2$).
- **Exact frozen link:** `Frozen/Paper/DiskCycle.lean` links directly to `Provider.diskCycle g hj a hp e F τ hd` with identical signature and fingerprint `n1:00000000faf94da8`.
- **Proof & API review:** `Provider/Paper/DiskCycle.lean` (193 lines) shrinks to `D ∈ 𝓝 0` where `e` recenters (`e.recenter hd.1`), `τ > 0` is continuous, `F` is differentiable with `det DF = 1` (via `Elliptic.PreservesAreaAt.det`), and the hitting identity holds locally; concatenates hitting times (`sumHittingTimes`) and determinants (`areaOneIterates`) along any closing cycle `F^[n] x = x` in `D`; identifies `d.poincare T` locally with `y ↦ L (F^[n] (L⁻¹ y + x) - x)` via `d.return_eq_of_hitting`; transfers multipliers via `g.hasMultiplier_iff`, `LinearEquiv.charpoly_conj`, and `LinearMap.charpoly_baseChange`; rules out multiplier `1` using `hj.1` (`SimpleReturns`) and `det A = 1`; and proves `HyperbolicReturn` from `2 < |trace|` via `LinearMap.trace_conj'` and `norm_ne_one_of_trace`.
- **External stubs & unused-assumption distinction:**
  - **Graph-based condition (retained):** `conditional_on: [GE-X-symplecticReturn]`, inherited transitively through `GE-L2.12` in `proof_inputs`. Accepted as conditional on `GE-X-symplecticReturn` (not complete while listed).
  - **Proof-body dependencies & unused assumption:** `Provider/Paper/DiskCycle.lean` uses **no external stub** and does not import `GE-L2.12` in its proof body (the nonlinear area germ is already supplied by `hd : g.SymplecticDiskReturn a e F τ`, and `hj.1` applies directly to the induced `MarkedOrbit g`). The prime-period hypothesis `_hp : a.period = (geodesicFlow g).minimalPeriod a.point` is unused in the proof body; it is harmlessly satisfied at the call site and matches the source passage.

### 4. `GE-S3-mark` — `GrassmannianYangyang.orientedMark` (`PASS`, conditional on `GE-X-contrerasOliveira`, `GE-X-symplecticReturn`)

- **Source correspondence:** `paper/sections/03-conjugate-points.tex:245-265` (on the designated oriented surface — `M` if orientable, otherwise the connected orientation double cover with pullback metric — the chosen hyperbolic mark retains its strict negative index test and admits an off-orbit transverse homoclinic point).
- **Exact frozen link:** `Frozen/Paper/OrientedMark.lean` links directly to `Provider.orientedMark g hk a hh b hs hc hn` with identical signature and fingerprint `n1:00000000163767b7`.
- **External stub fidelity:**
  - `GE-X-contrerasOliveira` (`GrassmannianYangyang.externalHomoclinics` in `Frozen/Paper/ExternalHomoclinics.lean`, `external: true`) faithfully formalizes Contreras–Oliveira (arXiv 2205.14848v2, Thm. A, p. 2) on homoclinic orbits in every punctured immersed component and closure equality for hyperbolic closed geodesics of Kupka–Smale metrics on closed surfaces.
  - `GE-X-symplecticReturn` (`GrassmannianYangyang.externalSymplecticReturn` in `Frozen/Paper/ExternalSymplecticReturn.lean`, `external: true`) faithfully formalizes Contreras (Annals 172 (2010), §2, pp. 766–767) on the symplectic linearized Poincaré return map and normal Jacobi-field action on `ker λ_θ = θ⊥ ⊕ θ⊥` (Option B boundary without `FlowCoordinates`).
- **Proof & API review:** `Provider/Paper/OrientedMark.lean` (84 lines) splits on `Orientable IB M`. In the orientable branch it obtains an `Orientation IB M (Fin 2)` and invokes `GrassmannianYangyang.homoclinicTransversality` (`GE-S2-cross`). In the nonorientable branch it applies `GrassmannianYangyang.liftingPeriodicOrbits` (`GE-L2.13`) to transfer `KupkaSmale` to `(orientationCover g).2.2.1` and lift `a` through a preimage `p` (from `sphereTwoSheeted.surjective`) to a hyperbolic mark `c` of period `2 * a.period`, proves exact equality `normalIndex ((orientationCover g).2.2.1) c.point b = normalIndex g a.point b` via `scalarCurvature_pullback_of_isInvertible` and `sphereProjection_flow`, and applies `homoclinicTransversality` on the canonically oriented connected double cover.
- **External stubs & unused-assumption distinction:**
  - **Graph-based & proof-body external stubs:** Both `GE-X-contrerasOliveira` and `GE-X-symplecticReturn` are **genuine transitive proof-body dependencies** (via `GE-S2-cross` and `GE-L2.13`, confirmed in manifest `import-closure`). Accepted as conditional on exactly `GE-X-contrerasOliveira, GE-X-symplecticReturn` (never complete while either remains).
  - **Unused assumptions / edges:** The signature hypotheses `_hs : ContDiff ℝ ∞ b` and `_hc : HasCompactSupport b` are unused in the proof body because the local-isometry integrand equality holds pointwise for all `t : ℝ`. In `proof_inputs`, `GE-S2-persist` is not imported or used in the proof body (exact equality via local isometry suffices rather than perturbation persistence).

### 5. `GE-S3-C2` — `GrassmannianYangyang.persistence` (`PASS`, conditional on `GE-X-symplecticReturn`)

- **Source correspondence:** `paper/sections/03-conjugate-points.tex:267-304` (persistence under chart $C^2$ perturbations downstairs of a hyperbolic marked orbit, its fixed compact negative index test, and its off-orbit transverse homoclinic on the designated oriented surface, using the fixed orientation-cover pullback when nonorientable).
- **Exact frozen link:** `Frozen/Paper/Persistence.lean` links directly to `Provider.persistence g b hs hc` with identical signature and fingerprint `n1:0000000055d94e97`.
- **External stub fidelity:** `GE-X-symplecticReturn` (`GrassmannianYangyang.externalSymplecticReturn`, `external: true`) is faithfully stated (see §4 above) and enters through the verified Option B flow-box bridge `Library.Dynamics.symplecticReturn_of_external` (`SymplecticFlowBox.lean`), which builds the smooth regular flow box internally via the orientation cover and conjugates `D_0 P`.
- **Proof & API review:** `Provider/Paper/Persistence.lean` (588 lines) implements the full chart-$C^2$ persistence route cleanly:
  1. `interpolateSections` and `interpolateMetrics` interpolate any chart-$C^2$ convergent sequence `h i → g` into a jointly $C^2$ metric family `H : ℝ → G` with `H 0 = g` and `H (t i) = h (k i)` using disjoint time cutoffs `separated_time_cutoffs`, `convexCombination`, and completeness of `frameTopology` (`isCompletelyMetrizableSpace_frameTopology`, `convergent_diagonal_steps`).
  2. `chartC2FirstCountable` establishes `FirstCountableTopology` of `chartCkTopology 2` on compact `M`, and `c2OrientationCover` establishes chart-$C^2$ continuity of pullback to the fixed orientation cover (`continuous_pullback_chartCk 2`).
  3. `c2ChartMetric`, `c1Spray`, `c1MetricFlow`, `c1Normalization`, and `c1RadialEmbedding` construct the jointly $C^1$ radial flow `EmbeddedFlow` on `UnitSphere r` via `christoffelSecondKind_family_of_nondegenerate`, completeness of the spray on compact `M`, and `contMDiffAt_flowOf_param` at order `1`.
  4. `c1Section` and `continueMarkedFamily` build a $C^1$ `SectionFamily` at `a.point` using `AngularFrame.exists_centered_of_order` and `transverse_frame`, obtain a `DiagonalSaddle` via `r.hyperbolic_saddle (Library.Dynamics.symplecticReturn_of_external B M) a ha`, continue the periodic orbit via `SectionFamily.periodic_continuation`, continue the off-orbit transverse homoclinic via `GrassmannianYangyang.persistentCrossing` (`GE-S3-cross`), and transfer hyperbolicity and transverse homoclinic back to `h s` via `radial_hyperbolic` and `radial_homoclinic`.
  5. `orientedPersistence` argues by contradiction via `mem_closure_iff_seq_limit`, applying `interpolateMetrics`, `continueMarkedFamily`, and `GrassmannianYangyang.normalIndexPersistence` (`GE-S2-persist`); `persistence` combines this with `c2OrientationCover` for the nonorientable case.
- **External stubs & unused-edge distinction:**
  - **Graph-based & proof-body external stubs:** `GE-X-symplecticReturn` is a **genuine proof-body dependency** (invoked via `Library.Dynamics.symplecticReturn_of_external B M` at line 451). Accepted as conditional on exactly `GE-X-symplecticReturn` (never complete while it remains).
  - **Unused edges:** All signature hypotheses `(g, b, hs, hc)` are used. In `proof_inputs`, `GE-S3-cross`, `GE-S2-persist`, and `GE-X-symplecticReturn` are genuinely used in the proof body; `GE-S3-sequences` and `GE-D1-reverse` are not directly imported in `Provider/Paper/Persistence.lean` (their role is encapsulated inside `GE-S3-cross` and upstream `SectionFamily.Periodic.coordinates`).

## What Was Not Checked

- Full project `lake build` and milestone `--deep` axiom audit (`remote_verify.py` on CRC) — deferred to milestone verification per campaign rules; mechanical proof, fingerprint, hole, quality, and joint-import checks are reused from the verified manifest `campaign/reviews/density-second-integration.json`.
- Proofs of external stubs (`GE-X-symplecticReturn`, `GE-X-contrerasOliveira`) — open literature obligations frozen as `by sorry`.
- Other nodes of `density` not assigned in this review (`GE-P3.5`, `GE-S3-Gdelta`, `GE-S3-approx`, `GE-S3-baire`, `GE-S3-descend`, `GE-S3-family`, `GE-S3-hyper`, `GE-S3-model`, `GE-S3-open`, `GE-S3-project`, `GE-S3-select`, `GE-S3-selectJets`).
