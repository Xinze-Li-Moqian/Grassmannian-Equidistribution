# Independent Acceptance Review: `analytic-stable-acceptance-v1`

## Provenance and Scope

- **Package**: `analytic`
- **Stage / Scope**: `acceptance` (conditional on external stubs `GE-X-abbondandoloMajer`, `GE-X-symplecticReturn`)
- **Reviewer**: `ctx_6445b8b76532` (`antigravity`, Gemini 4 Neon (Medium), effort `default`; Task `task_4c3fd50cfbea`, Dispatch `ctx_6445b8b76532`, Orca session `orca_session_id:b413dc0c-f8f2-45a0-b099-ebdc1ae858f8`, terminal handle `structworker_e5584aea-0707-4f09-a300-5952910fc680`)
- **Assigning Lead**: Lead 4 (`codex`, GPT-6.2 Sol, high; source Task `task_fe941e125b86`, Dispatch `ctx_58bf1285d338` in paper Run `run:run_cef001381d97`; review Run `run:run_e20c634ce13c`)
- **Independence**: Confirmed. Package contributors recorded in launches are `codex` (`codex/gpt-6.3-astra`), and the sketch/provider were prepared by Lead 4 (`codex`); this reviewer authored nothing in `analytic`.
- **Immutable candidate commit**:
  `e15c30782bb26789401f1d1aeb0447db310e59f7`
- **Primary source**: `paper/sections/03-conjugate-points.tex:176-181`, `overleaf/sections/03-conjugate-points.tex:93`, `paper/main.pdf` (sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`).

## Verdict Summary

| Node | Lean Declaration | Fingerprint | Verdict | Conditional On | Summary |
| --- | --- | --- | --- | --- | --- |
| `GE-S3-stable` | `GrassmannianYangyang.stableChart` | `n1:00000000b71fe44a` | **PASS** (conditional) | `GE-X-abbondandoloMajer`, `GE-X-symplecticReturn` | Faithful to `paper/sections/03-conjugate-points.tex:176-181`, frozen interface unchanged except provider link, chronology valid (published hard expansion PASS precedes provider), proof route mathematically sound across orientation-cover descent, sheet-changing return, symplectic determinant transfer, diagonalization/local-diffeomorphism restriction, and time-preserving shear trapping at one radius. |

**Conditional acceptance statement**: `GE-S3-stable` is accepted **conditional on** exactly the registered external stubs `GE-X-abbondandoloMajer` (`GrassmannianYangyang.externalStableGraph`, `external: true`) and `GE-X-symplecticReturn` (`GrassmannianYangyang.externalSymplecticReturn`, `external: true`). It is proved modulo these two cited results frozen as `by sorry`, and is not complete or audited while either stub remains.

## Candidate File Hashes

Verified at immutable candidate commit via `campaign_ops.py receipt-hashes --commit e15c30782bb26789401f1d1aeb0447db310e59f7`:

- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableChart.lean`: `7dfb13fa50263997285758032e67ebda6aebfa2c74855775842deb808f3b380b`
- `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StableChart.lean`: `c1289d02897a25bbf563e83daeb89cfd581158a76206ad4b9cb52377676a4e04`
- `blueprint/nodes/GE-S3-stable.md`: `8f07a43ebe1c06a3d62582f241027835056b96d517af7950fd2e450662e28e2f`
- `formalization_Yangyang/GrassmannianYangyang.lean`: `e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2`
- `formalization_Yangyang/lean-toolchain`: `dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24`
- `formalization_Yangyang/lakefile.toml`: `68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3`
- `formalization_Yangyang/lake-manifest.json`: `fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44`
- `formalization.json`: `75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3`
- `campaign/reviews/analytic-bridges-statement-v1.md`: `c1e9559cf68cc4aade321d57ca7659f717f7809a233308c7d3a141f1e7df9b75`
- `campaign/reviews/analytic-stable-expansion-v1.md`: `debdf7d4e4e780a6804766ce07fc5abd0391458334529fae96fd15cd559f1872`
- `campaign/reviews/analytic-stable-sketch.md`: `fa4336e87902b694d987449b473f679008cc0b403f929340d2b3b1960beed39e`
- `paper/sections/03-conjugate-points.tex`: `01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8`
- `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Multipliers.lean`: `4f2c579454b1d660142516d0d328e49ba190d341f0366d6be0fe8caa9d257144`
- `formalization/GrassmannianEquidistribution/Paper/External/AbbondandoloMajer.lean`: `6c8e8905f9f2c049cfeff42e1cd6734e8462d6aa8e7ad67c32f7a94f5a74dc46`
- `campaign/reviews/analytic-stable-integration.json`: `c1523de41bab29933812220ff805fac08a372b183a35bf26a54001e411a52eea`

All 14 blobs recorded in `campaign/reviews/analytic-stable-integration.json` match the immutable candidate commit bit-for-bit, and `git diff` against the candidate on the target node, frozen module, provider module, and integration manifest was empty prior to appending the review log line.

## Chronology, Frozen Interface, and Integration Manifest Audit

### Chronology (`git log --stat` and `git merge-base --is-ancestor`)

Verified linear ancestry order up to the immutable candidate:

1. Statement review PASS published (`ctx_c76aff2037d2`, `campaign/reviews/analytic-bridges-statement-v1.md`):
   `94ba2bebef72c2eb87a3a9f56b370d4330a95788`
2. Freeze of `GE-S3-stable`:
   `d5952eeee9d88958bb7470907eb45bb497d3e1a9`
3. Hard expansion PASS published (`ctx_f5b74c2fafc8`, `campaign/reviews/analytic-stable-expansion-v1.md`), strictly before the provider:
   `c3fbb790511d528b3a82dcfadb0d277a79224d1b`
4. First commit of `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StableChart.lean`:
   `318c7a95c2d33e88fd26ab72ced5a6580338dbbd`
5. Link of `Frozen/Paper/StableChart.lean` to `Provider.stableChart` (`status: formalized`):
   `47d3d9a2dd693df37a5eeb1746642ee0175f5cb5`
6. Concurrent unrelated commit (`GE-S3-trace: link to Provider.positiveTrace`):
   `b698f99e2a3249cd77234de5b36f7ea6e39cab59`
7. Scoped integration manifest recorded (`campaign/reviews/analytic-stable-integration.json`):
   `e15c30782bb26789401f1d1aeb0447db310e59f7`

`git diff` of `Frozen/Paper/StableChart.lean` from freeze to candidate confirms only two permitted edits: adding `import GrassmannianYangyang.Provider.Paper.StableChart` and replacing `by sorry` with `Provider.stableChart g ha a hh`.

### Row-by-Row Audit of `campaign/reviews/analytic-stable-integration.json`

All 17 check rows inspected (`verdict: "PASS"`, `failed: []`):

- `integration-baseline` (`SKIP`): no separately pinned library.
- `status` (`PASS`): `GE-S3-stable` formalized, `conditional_on: [GE-X-abbondandoloMajer, GE-X-symplecticReturn]`.
- `node-gates` (`PASS`, exit 0): verified `blueprint.err` prints `OK GE-S3-stable: proved, conditional on external stub(s) GE-X-abbondandoloMajer, GE-X-symplecticReturn`.
- `lean` (`PASS`): `GE-S3-stable: proved`.
- `fingerprints` (`PASS`): recorded and live both `n1:00000000b71fe44a`.
- `consumer-uses` (`SKIP`): theorem node, no declared consumer use among checked nodes.
- `importers` (`SKIP`): no other frozen node imports the two changed modules.
- `freeze-to-current` (`PASS`): confirmed directly by `git diff`.
- `review-chronology` (`PASS`): statement review precedes freeze; expansion review precedes provider.
- `import-closure` (`PASS`): frozen module imports only upstream `AnalyticMetric`/`Saddle`, statement inputs' frozen modules, and its provider; provider imports only frozen inputs and project library modules `OrientationCoverEquivariance` and `SymplecticFlowBox`.
- `provider-chronology` (`PASS`): provider added strictly after freeze and after expansion PASS.
- `file-hashes` (`PASS`): top-level manifest commit (chronology item 6) and `file-hashes.details.commit` (chronology item 5) differ due to the concurrent `GE-S3-trace` commit, while all 14 recorded blobs match the immutable candidate bit-for-bit.
- `source-provenance` (`PASS`): `paper/main.pdf` matches inventory sha256.
- `quality` (`PASS`, exit 0): 0 failing files, linters enabled, 10 private helpers in provider (511 total lines, all declarations under 100 lines).
- `joint-import` (`PASS`, exit 0): 0 name clashes, 0 unnamed instances.
- `holes` (`PASS`, exit 0): 0 hits outside frozen stubs.
- `config-pins` (`PASS`, exit 0): `leanprover/lean4:v4.37.0-rc2`, all pinned packages verified clean.

## Mechanical Checks Executed Independently

1. **Elaborated statement inspection** (`check_blueprint.py --root ../blueprint --review GE-S3-stable`, log `.lake/logs/review-analytic-stable-acceptance-v1/review-GE-S3-stable.log`, exit 0): zero elisions, exact match to `Frozen/Paper/StableChart.lean` and consumer `GE-S3-transverse` (`GrassmannianYangyang.crossings`), and confirms `Conditional: conditional on external stub(s) GE-X-abbondandoloMajer, GE-X-symplecticReturn`.
2. **Axiom footprint check** (`lake env lean .lake/logs/review-analytic-stable-acceptance-v1/CheckAxioms.lean`, log `.lake/logs/review-analytic-stable-acceptance-v1/axioms.log`, exit 0):
   `'GrassmannianYangyang.stableChart' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`.
   Direct inspection of `Frozen/Paper/StableChart.lean`, `Provider/Paper/StableChart.lean`, `Library/Dynamics/OrientationCoverEquivariance.lean`, and `Library/Dynamics/SymplecticFlowBox.lean`, together with `holes: PASS` and `check_blueprint.py --lean`, confirms `sorryAx` enters exclusively via `GrassmannianYangyang.externalStableGraph` (`GE-X-abbondandoloMajer`) and `GrassmannianYangyang.externalSymplecticReturn` (`GE-X-symplecticReturn`).
3. **Name check on cited evidence** (`check_blueprint.py --root ../blueprint --check-names` from `formalization_Yangyang/`, log `.lake/logs/review-analytic-stable-acceptance-v1/check-names.log`):
   - `OK ../blueprint/nodes/GE-S3-stable.md: 3 name(s) resolved, 0 unresolved`
   - `OK ../campaign/reviews/analytic-bridges-statement-v1.md: 26 name(s) resolved, 0 unresolved`
   - `OK ../campaign/reviews/analytic-stable-sketch.md: 4 name(s) resolved, 0 unresolved`
   - `FAIL ../campaign/reviews/analytic-stable-expansion-v1.md`: 2 of 30 names unresolved on line 46 (local term projection p.val.snd on `p : UnitSphere g`) and line 62 (prose shorthand Prod.norm for `Prod.norm_def`, which the provider uses correctly at line 362); this is a non-blocking observation on the previously published expansion review report, while the candidate's own node, sketch, and Lean files have 0 unresolved names.

## Finding-by-Finding Mathematical Audit

1. **Source fidelity and frozen interface (`Frozen/Paper/StableChart.lean`)** — **Sound.**
   - Matches `paper/sections/03-conjugate-points.tex:176-181`: given a closed connected real-analytic surface `M` (without requiring a global orientation), real-analytic metric `g`, marked periodic orbit `a`, and `g.HyperbolicReturn a.point a.period`, produces `e : FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ)` with `g.ReturnChart a.period e`, `AnalyticAt ℝ (e.poincare a.period) 0` (fixing `0` by `FlowCoordinates.poincare_zero a.apply_period`), `ContMDiffAt 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ω (fun x ↦ (e.slice x).val) 0`, and `∃ r > 0, ∀ᶠ x in 𝓝 0, x ∈ trappedStable (e.poincare a.period) r ↔ x.2 = 0`. Both orientation types and both signs of real multipliers are covered.

2. **Analytic flow-box descent through orientation cover and ambient tangent inverse (`stable_analytic_tangent_inverse`, `stable_oriented_box`, `stable_analytic_return`)** — **Sound.**
   - `stable_analytic_tangent_inverse` constructs `Q := tangentMap IB IB e` from the local analytic inverse `e` of `IsLocalDiffeomorph IB IB ω f`, proves `ContMDiffAt ... ω Q (tangentMap ... f p)`, and verifies `Q (tangentMap ... f z) = z` on a neighborhood of `p` via `tangentMapWithin_congr`.
   - `stable_oriented_box` constructs an analytic flow box `d` on the oriented cover using `AngularFrame.atPoint`, `transverse_frame`, and `analytic_flowCoordinates`, gives an analytic ambient extension `Fp := prj ∘ c.read ε` of `d.project`, and establishes `ContMDiffAt ... ω (fun y ↦ (g.flow t (d.slice y)).val) 0` for arbitrary `t : ℝ` via `analytic_flow_maps` and a fresh `AngularFrame.atPoint` at the endpoint `g.flow t (d.slice 0)`.
   - `stable_analytic_return` lifts `a.point` to `p` on the orientation cover via `Library.Dynamics.sphereTwoSheeted`, transfers the flow box down via `h.symm.trans d.toOpenPartialHomeomorph` using `Library.Dynamics.local_sphereProjection` and `Library.Dynamics.sphereProjection_flow`, and composes `Fp ∘ Q` to obtain the analytic ambient extension of `e.project` at the ambient tangent vector of `a.point`.

3. **Analytic projected return when the lifted period changes sheet (`hAnalyticEnd`, `hPoincare`)** — **Sound.**
   - Because `stable_oriented_box` evaluates `hval` at a fresh `AngularFrame.atPoint` centered at `w = gu.flow a.period (d.slice 0)`, it does not assume `gu.flow a.period p = p` (it works identically when the lifted trajectory lands on the opposite sheet `sphereDeck g p`).
   - Pushing `hEnd a.period` down by the globally analytic `TP := tangentMap IB IB (projection B M)` and using `sphereProjection_flow` gives `ContMDiffAt ... ω (fun y ↦ (g.flow a.period (e.slice y)).val) 0`. Since `g.flow a.period a.point = a.point` on the base surface, composing with `hProj` yields `AnalyticAt ℝ (e.poincare a.period) 0` regardless of whether the lifted period changes sheet.

4. **Determinant transfer via the symplectic return bridge (`g.det_return`)** — **Sound.**
   - `g.det_return (Library.Dynamics.symplecticReturn_of_external B M) a hd` invokes `symplecticReturn_of_external`, which consumes `GrassmannianYangyang.externalSymplecticReturn` (Option B), builds an internal smooth regular flow box `e₀` on `M` via the orientation cover, proves injectivity/bijectivity of `D(e₀.project ∘ σ)(0)` from the Levi-Civita horizontal-vertical splitting, proves local conjugacy `poincare_local_conjugacy`, pulls back the canonical symplectic 2-form to `ℝ × ℝ`, and transfers `det = 1` to the analytic regular chart `d` via `he.1.transition_equiv hd.1` and `he.1.deriv_commutes hd.1`.

5. **Diagonalization and local-diffeomorphism restriction (`Planar.diagonalize`, `stable_graph_of_diagonal`)** — **Sound.**
   - `Planar.diagonalize hdet (fun z hz ↦ hh z ⟨d, hd, hz⟩)` extracts `L : Plane ≃L[ℝ] Plane` and real eigenvalues `α, β` with `0 < |α| < 1 < |β|` (allowing negative multipliers). Linear coordinate change `e := d.linearChange L` preserves `Regular`, `AnalyticAt` of the return `F`, and `ContMDiffAt ... ω` of the slice, while establishing `DiagonalSaddle F`.
   - `stable_graph_of_diagonal` forms `p := hdiff.toOpenPartialHomeomorph F hL hn` and restricts via `p.restrOpen U hU` to an open neighborhood `U ⊆ p.source` of `0` on which both `F` and `p.symm ∘ F` are analytic, yielding `ContDiffOn ℝ ω f f.source` and `ContDiffOn ℝ ω f.symm f.target` with `(f : Plane → Plane) = F` globally. Applying `GrassmannianYangyang.externalStableGraph ω (by simp)` with `smulLeft α` (`‖a‖ < 1`) and `smulLeft β` (`‖b.symm‖ < 1`) yields `R > 0` and `w` on `closedBall 0 R` with `w 0 = 0`, `fderiv ℝ w 0 = 0`, and exact `trappedStable F R` characterization.

6. **Exact time-preserving shear and both trapping implications at one radius (`stable_graph_extension`, `stable_shear`, `stable_change_box`, `stable_local_contraction`, `stable_axis_trapped`, `stable_shear_trapping`)** — **Sound.**
   - Clamping `x ↦ max (-R) (min R x)` extends `w` to a globally continuous `v : ℝ → ℝ` agreeing with `w` on `closedBall 0 R` (hence `AnalyticAt ℝ v 0`, `v 0 = 0`, `HasDerivAt v 0 0`).
   - `stable_shear v hv` defines the global homeomorphism `S(x, y) = (x, y + v x)` (analytic germ at `0` with analytic inverse), and `stable_change_box` composes the transverse factor with `S.symm` while leaving the time coordinate unchanged, giving `e'.poincare a.period = S.symm ∘ F ∘ S` definitionally and preserving `ReturnChart`, `AnalyticAt`, and `ContMDiffAt ... ω`.
   - Choosing `r = ρ / 2 > 0` with `S '' closedBall 0 r ⊆ closedBall 0 R` gives exact iterate transport `F^[n] (S u) = S (G^[n] u)` for all `n`, proving the forward implication (`u ∈ trappedStable G r → u.2 = 0`) by continuity of `S` at `0`. Conversely, invariance `trappedStable.mapsTo` forces `G (x, 0) = (A x, 0)` on `closedBall 0 R` with `A 0 = 0` and `HasDerivAt A α 0`; `stable_local_contraction` and `stable_axis_trapped` yield a geometric contraction `|A^[n] x| ≤ c^n |x|` on `ball 0 (min δ r)`, proving `(x, 0) ∈ trappedStable G r` at the same radius `r`.

7. **Registered external stubs** — **Verified.**
   - `GE-X-abbondandoloMajer` (`GrassmannianYangyang.externalStableGraph`, `external: true`, statement-reviewed PASS): faithfully states Abbondandolo–Majer Theorem 3.1 (arXiv math/0506292v2, pp. 9–10) in Banach spaces in the adapted maximum norm.
   - `GE-X-symplecticReturn` (`GrassmannianYangyang.externalSymplecticReturn`, `external: true`, statement-reviewed PASS v3): faithfully states Contreras §2 pp. 766–767 (Option B without bundled `FlowCoordinates`).

## What Was Not Checked

- No full `lake build` or global milestone axiom audit (`remote_verify.py`) was executed (out of scope for single-package acceptance review).
- Upstream audited definitions (`GE-D1-*`, `GE-D2-*`) and already-compiled generic library modules in `../formalization/` were read for mathematical compatibility and exact type matching, not re-audited from scratch.
