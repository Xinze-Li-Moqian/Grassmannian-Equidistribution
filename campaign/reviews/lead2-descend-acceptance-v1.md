# Independent Acceptance Review: `lead2-descend-acceptance-v1` (`GE-S3-descend` v1)

## Provenance and Independence

- **Package**: `density`
- **Target**: `GE-S3-descend` v1 (`GrassmannianYangyang.descendUniqueness`)
- **Stage / Scope**: `acceptance` (independent noncontributing acceptance review, conditional on 8 external stubs)
- **Reviewer identity (Review log)**: `ctx_d3fdfda536e7`
- **Agent / model / effort**: `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Task / Dispatch / Session / Terminal**: `task_68a13705dd9a` / `ctx_d3fdfda536e7` / `orca_session_id:aa0df669-f5f4-4f3e-b66c-e49a0bcc5aad` / `structworker_39237987-09c6-4592-a4af-03f59927d510`
- **Date**: `2026-12-14`
- **Independence**: Confirmed. All committed content of `GE-S3-descend` was authored by `codex` (Lead 3 authored statement, expansion `df971e657`, and provider `e781f3ed0`; routed to Antigravity per coordinator decision `msg_afaf9096cd37`). This reviewer authored nothing in `density`.
- **Candidate commit**: `d4727ce2e84577503781922c61792d9bfb67b0af` (verified zero diff to `HEAD` `f60353f42541932963af47d419c1c9d7625bab0f` and working tree on all four reviewed files prior to appending the acceptance verdict line).
- **Primary source**: `paper/sections/03-conjugate-points.tex:324-329`, `overleaf/sections/03-conjugate-points.tex:112`, `paper/main.pdf` (sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`).

## Per-Node Verdict

| Node | Lean Declaration | Fingerprint | Scope | Status | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-S3-descend` | `GrassmannianYangyang.descendUniqueness` | `n1:00000000d2882bf1` | `acceptance` | conditional on 8 external stubs | **PASS** |

`GE-S3-descend` is accepted **conditional on** exactly the 8 registered external stubs:
`GE-T2.10`, `GE-X-abbondandoloMajer`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`, `GE-X-swCriterion`, `GE-X-swOperator`, `GE-X-symplecticReturn` (proved modulo cited results frozen as `by sorry`; not complete and not audited while any remains).

## Candidate File Hashes and Receipts

Computed by `campaign_ops.py receipt-hashes --commit d4727ce2e84577503781922c61792d9bfb67b0af`:

| File | SHA256 |
| --- | --- |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DescendUniqueness.lean` | `0f88871b2581aaa85260abf0965df12087c0e8deed98570b7f97dcb16590b727` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DescendUniqueness.lean` | `f9901bd161a9418884e9d49d4da6e5dee6d227b5f9b27e0538fab2686071fbdb` |
| `blueprint/nodes/GE-S3-descend.md` | `0b5e57622f5aff50bbe0cce6806111acb7bd79685eec02d45ff7e9b0fbae0717` |
| `campaign/reviews/lead2-descend-integration-v1.json` | `5d68b45fa12e24f4f22b2a4b03f9a6aadf30dd66d80017386dc4c22304b42730` |

All hashes match the scoped integration manifest `campaign/reviews/lead2-descend-integration-v1.json` (verdict `PASS`, `IC=0`) and the assignment brief verbatim. `git diff d4727ce2e84577503781922c61792d9bfb67b0af HEAD` and `git diff HEAD` on all four files were empty prior to appending the verdict line to `blueprint/nodes/GE-S3-descend.md`.

## Mechanical, Chronology, and Freeze Checks

- **Scoped integration manifest** (`campaign/reviews/lead2-descend-integration-v1.json`): `PASS` on all active checks (`status`, `node-gates`, `lean`, `fingerprints`, `importers`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, `config-pins`); `GE-S3-descend` recorded as `proved`, conditional on exactly the 8 stubs listed above, with live and recorded fingerprint `n1:00000000d2882bf1` and unchanged importer fingerprint for `GE-P3.5` (`n1:00000000be9e3482`).
- **Statement check** (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review GE-S3-descend`, exit 0): `[statement checked]`, zero elisions, all 10 statement inputs `audited`, conditional on exactly the 8 listed external stubs.
- **No package-internal children**: `GE-S3-descend` has no package-internal children (`proof_inputs`: `GE-P3.4` accepted in `analytic`; `GE-L2.2` audited in `measures`; `GE-D1-area`, `GE-D1-base`, `GE-D1-normal` audited in `geometry`).
- **Chronology** (`git log --stat -- blueprint/nodes/GE-S3-descend.md .../Frozen/Paper/DescendUniqueness.lean .../Provider/Paper/DescendUniqueness.lean`):
  1. `42e3c8bed764` (2026-12-13 19:03:48 -0500): statement candidate `Frozen/Paper/DescendUniqueness.lean` prepared.
  2. `a873a0ec7b51` (2026-12-13 19:16:29 -0500): independent statement review `density-statement-v1.md` (`ctx_630f15fb4d26`, PASS) published.
  3. `c6d062029f3a` (2026-12-13 19:21:02 -0500): `GE-S3-descend` frozen (`n1:00000000d2882bf1`).
  4. `df971e6570b3` (2026-12-13 20:41:07 -0500): proof expansion committed.
  5. `44617636d8de` (2026-12-13 20:47:47 -0500): independent expansion review `density-expansion-ports-v1.md` (`ctx_df98eff1c1fb`, PASS) published.
  6. `8f43c18d8da6` (2026-12-13 20:56:58 -0500): direct proof edges (`GE-D1-area`, `GE-D1-base`, `GE-D1-normal`) added.
  7. `e781f3ed0472` (2026-12-13 21:02:47 -0500): `Provider/Paper/DescendUniqueness.lean` first committed — strictly after the freeze and expansion review.
  8. `82b76b8437c3` (2026-12-14 07:17:14 -0500): `Frozen/Paper/DescendUniqueness.lean` linked to `Provider.descendUniqueness`; status updated to `formalized`.
- **Holes & quality**: Direct inspection of all 52 lines of `Frozen/Paper/DescendUniqueness.lean` and all 62 lines of `Provider/Paper/DescendUniqueness.lean` confirms zero `sorry`, `admit`, or `axiom`. `lead2-descend-integration-v1.json` confirms `quality: PASS`, `joint-import: PASS` (0 unnamed instances), and `holes: PASS`.
- **Cited-evidence name scan** (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-descend.md ../campaign/reviews/density-statement-v1.md ../campaign/reviews/density-expansion-ports-v1.md`):
  - `OK ../blueprint/nodes/GE-S3-descend.md: 1 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/density-statement-v1.md: 10 name(s) resolved, 0 unresolved`
  - `FAIL ../campaign/reviews/density-expansion-ports-v1.md: 1 of 26 name(s) unresolved: TauCeti.MetricCInfty (line 67)` (generic Lean probe failed on unrelated `TauCeti.Analysis.Calculus.TangentCon`).
  - **Disposition (non-blocking)**: Line 67 of `density-expansion-ports-v1.md` belongs to section `2. GE-S3-baire` (outside `GE-S3-descend`), and `TauCeti.MetricCInfty` is a real scoped notation namespace (`open scoped TauCeti.MetricCInfty`, used at `Frozen/Paper/DescendUniqueness.lean:20`). All names in `GE-S3-descend.md`, `density-statement-v1.md`, and section `3. GE-S3-descend` of `density-expansion-ports-v1.md` resolved cleanly.

## Finding-by-Finding Mathematical and Lean Audit

Primary source: `paper/sections/03-conjugate-points.tex:324-329` (inside the proof of `prop:density`, `overleaf/sections/03-conjugate-points.tex:112`).

1. **Source fidelity of the frozen statement** (`Frozen/Paper/DescendUniqueness.lean:39-50`) — **PASS**:
   - Assumes a closed, connected, Hausdorff, second-countable, Borel-measurable smooth 2-manifold (`Fact (finrank ℝ B = 2)`) equipped with an analytic atlas `[IsManifold IB ω M]`, an analytic metric `ha : g.IsAnalytic`, and a smooth compactly supported normal variation test `b : ℝ → ℝ` (`hb : ContDiff ℝ ∞ b`, `hc : HasCompactSupport b`).
   - Splits cleanly on the designated oriented surface (`Orientable IB M` on `M` with `g`, or `¬ Orientable IB M` on the connected orientation double cover with pullback metric `(orientationCover g).2.2.1`), requiring a marked periodic orbit `a` with `HyperbolicReturn a.point a.period`, `normalIndex ... a.point b < 0`, and `HasTransverseHomoclinic a.point` (verified in `Homoclinic.lean:33-35` to require an off-orbit point approaching in both directions with transverse stable/unstable branches).
   - Concludes `admissible g = {liouville g}`. Matches `paper/sections/03-conjugate-points.tex:324-329`, the node Statement/Conventions, and downstream consumer `GE-P3.5`. No missing conclusion is smuggled into hypotheses.

2. **Step 1 — Orientable base branch** (`Provider/Paper/DescendUniqueness.lean:51-55`) — **PASS**:
   - Unpacks `⟨horient, a, hmark⟩`, rewrites `finrank ℝ B = 2` via `Fact.out` on `horient.nonempty_orientation` to obtain `o : TauCeti.Manifold.Orientation IB M (Fin 2)`, and applies `_root_.GrassmannianYangyang.analyticRigidity g ha o a b hb hc hmark` (`GE-P3.4`, `Frozen/Paper/AnalyticRigidity.lean:31-38`, accepted).
   - Every hypothesis matches `GE-P3.4` directly and yields `admissible g = {liouville g}`. Matches Step 1 of `blueprint/nodes/GE-S3-descend.md`.

3. **Step 2 & Step 3 — Nonorientable cover branch and measure descent** (`Provider/Paper/DescendUniqueness.lean:56-60`) — **PASS**:
   - Unpacks `⟨hnonorient, a, hmark⟩` and derives `ConnectedSpace (TauCeti.Manifold.OrientationCover IB M)` via `GrassmannianEquidistribution.OrientationLift.connected hnonorient` (which also supplies `[Nonempty (OrientationCover IB M)]` alongside `[Nonempty M]` from `[ConnectedSpace M]`).
   - Applies `(_root_.GrassmannianYangyang.orientationDoubleCover g).2.2.2.2` (`GE-L2.2`, `Frozen/Paper/OrientationDoubleCover.lean:28-47`, audited), whose 5th conjunct is `admissible c.2.2.1 = {liouville c.2.2.1} → admissible g = {liouville g}` for `c := orientationCover g`.
   - Verified in `Frozen/Paper/OrientationCover.lean:38` that `(orientationCover g).2.2.1` is definitionally `GrassmannianEquidistribution.OrientationLift.metric g`, and in `AnalyticMetric.lean:38-52` that `ha.lift` proves `(metric g).IsAnalytic` from `ha : g.IsAnalytic`.
   - Supplies the canonical orientation `GrassmannianEquidistribution.OrientationLift.canonical B M` and invokes `_root_.GrassmannianYangyang.analyticRigidity (orientationCover g).2.2.1 ha.lift ... a b hb hc hmark` (`GE-P3.4`) upstairs. Matches Steps 2–3 of `blueprint/nodes/GE-S3-descend.md` and `paper/sections/03-conjugate-points.tex:324-329`.

4. **API design and independence from legacy theorem wrapping** — **PASS**:
   - The provider ports the two-branch proof structure directly on top of the campaign's own frozen `GE-P3.4` (`analyticRigidity`) and `GE-L2.2` (`orientationDoubleCover`), without wrapping `GrassmannianEquidistribution.rigidity_of_marked` from `../formalization`.
   - `Frozen/Paper/DescendUniqueness.lean` imports only upstream definitions, statement inputs' frozen modules, and `Provider.Paper.DescendUniqueness`, delegating cleanly to `Provider.descendUniqueness`.

## Verification of Conditional External Stubs

Verified all 8 transitive external stubs reported by `check_blueprint.py --review GE-S3-descend` and `campaign/reviews/lead2-descend-integration-v1.json` (all enter transitively through `GE-P3.4`; `GE-S3-descend` introduces no new stubs):

| Stub ID | Frozen Declaration | Cited Source | Status |
| --- | --- | --- | --- |
| `GE-T2.10` | `GrassmannianYangyang.externalUniqueContinuation` | Strohmaier–Witten Prop. D.2 (`thm:unique-continuation`) | `external: true`; statement-reviewed PASS (`literature-seven-statement-v2.md`); faithful. |
| `GE-X-abbondandoloMajer` | `GrassmannianYangyang.externalStableGraph` | Abbondandolo–Majer Thm. 3.1 | `external: true`; statement-reviewed PASS (`literature-eight-statement-v1.md`); faithful. |
| `GE-X-blpExpansion` | `GrassmannianYangyang.externalModeExpansion` | BLP §2.1.2 after (2.5) | `external: true`; statement-reviewed PASS (`literature-seven-statement-v2.md`); faithful. |
| `GE-X-blpSmoothProjection` | `GrassmannianYangyang.externalSmoothProjection` | BLP §2.1.2 (2.4) | `external: true`; statement-reviewed PASS (`literature-seven-statement-v2.md`); faithful. |
| `GE-X-liouville` | `GrassmannianYangyang.externalLiouville` | PSU §3.6 pp. 85–87 | `external: true`; statement-reviewed PASS (`GE-X-liouville-statement.md`); faithful. |
| `GE-X-swCriterion` | `GrassmannianYangyang.externalWaveCriterion` | Strohmaier–Witten §2.3 & Prop. B.2 | `external: true`; statement-reviewed PASS (`literature-seven-statement-v2.md`); faithful. |
| `GE-X-swOperator` | `GrassmannianYangyang.externalWaveOperator` | Strohmaier–Witten App. C p. 35 | `external: true`; statement-reviewed PASS (`literature-seven-statement-v2.md`); faithful. |
| `GE-X-symplecticReturn` | `GrassmannianYangyang.externalSymplecticReturn` | Contreras §2 pp. 766–767 | `external: true`; statement-reviewed PASS (`dynamics-symplectic-return-statement-v3.md`); faithful. |

## What Was Not Checked

- Full project build (`lake build`) and milestone axiom closure (`remote_verify.py` / `check_blueprint.py --deep`): deferred to milestone verification; this review relied on the validated scoped integration manifest `campaign/reviews/lead2-descend-integration-v1.json` (`IC=0`).
- Internal proof bodies of already-accepted/audited upstream dependencies (`GE-P3.4`, `GE-L2.2`, and the audited geometry/measures/dynamics/jacobi definitions), which were checked at their frozen interfaces and review records.
- The other 16 nodes of package `density` (`GE-P3.5`, `GE-S3-C2`, `GE-S3-Gdelta`, `GE-S3-approx`, `GE-S3-baire`, `GE-S3-cross`, `GE-S3-disk`, `GE-S3-family`, `GE-S3-hyper`, `GE-S3-mark`, `GE-S3-model`, `GE-S3-open`, `GE-S3-project`, `GE-S3-select`, `GE-S3-selectJets`, `GE-S3-sequences`), which are outside this scoped review.
