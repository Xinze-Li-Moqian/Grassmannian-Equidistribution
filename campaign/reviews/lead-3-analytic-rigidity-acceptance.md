# Independent Acceptance Review: `lead-3-analytic-rigidity-acceptance` (`GE-P3.4` v1)

## Provenance and Scope

- **Package**: `analytic`
- **Target**: `GE-P3.4` v1 (`GrassmannianYangyang.analyticRigidity`)
- **Stage / Scope**: `acceptance` (independent noncontributing acceptance review)
- **Reviewer**: `ctx_53f809a0fbb8` (`antigravity`, Gemini 4 Neon (Medium), effort `default`; Task `task_1d69bd55bf75`, Dispatch `ctx_53f809a0fbb8`, Orca session `orca_session_id:24b94fa6-2bbc-4413-810f-c9f0497f9377`, terminal handle `structworker_6367ac63-b86a-413e-9bcc-d83d6964866a`)
- **Independence**: Confirmed. Package `analytic` contributors recorded in launches are `codex` (`codex/gpt-6.3-astra`: `ctx_f2436e50323e`, `ctx_621695412063`, `ctx_e7ae844b6193`, `ctx_8faa6c2760cb`). This reviewer authored nothing in `analytic`.
- **Candidate commit**: `da25ef9234c044b530a2bbde80adf3e693d3684b` (*Lead 3: publish GE-P3.4 scoped integration manifest* on `formalize-thm11`), which adds only `campaign/reviews/lead-3-analytic-rigidity-integration.json` on top of `a29dee86de1e40ffca4aadb50d7ba2856bf29fe2` (the commit recorded in the integration manifest).
- **Primary source**: `paper/sections/03-conjugate-points.tex:159-199`, `overleaf/sections/03-conjugate-points.tex:93-98`, `paper/main.pdf` (sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`).

## Per-Node Verdict

| Node | Lean Declaration | Fingerprint | Scope | Status | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-P3.4` | `GrassmannianYangyang.analyticRigidity` | `n1:00000000a2eb2ea0` | `acceptance` | conditional on 8 external stubs | **PASS** |

`GE-P3.4` is accepted **conditional on** exactly the 8 registered external stubs:
`GE-T2.10`, `GE-X-abbondandoloMajer`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`, `GE-X-swCriterion`, `GE-X-swOperator`, `GE-X-symplecticReturn` (proved modulo cited results frozen as `by sorry`; not complete and not audited while any remains).

## Candidate File Hashes and Receipts

Computed by `campaign_ops.py receipt-hashes --commit da25ef9234c044b530a2bbde80adf3e693d3684b`:

| File | SHA256 |
| --- | --- |
| `blueprint/nodes/GE-P3.4.md` | `3caa67864b0dc65bdc7039e3c5bc10328fa333b1c38ca6b2058a21e07961fece` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean` | `8e93d2e47cda1a6921ce141d3bf6f7171dd3de0b44153ee15fb639ace9e4c6af` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnalyticRigidity.lean` | `9b8b86c5a5f971e89c559ac9e278ba968f7d10aea47e157eb2bd01670dc3756b` |
| `campaign/reviews/lead-3-analytic-rigidity-integration.json` | `d41be674047785895a3b727cb16b33897ac8f14102b31101d63865f0c4142b7a` |
| `campaign/reviews/analytic-bridges-statement-v1.md` | `c1e9559cf68cc4aade321d57ca7659f717f7809a233308c7d3a141f1e7df9b75` |
| `campaign/reviews/analytic-P3.4-expansion-v1.md` | `45bf71b9942118502e76656e464cf807c0cedeb05a548e494871cb014fd80361` |
| `paper/sections/03-conjugate-points.tex` | `01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8` |
| `overleaf/sections/03-conjugate-points.tex` | `f75aef7e406b953aa35994dd6c8540cd3234420f5243d73cbcee7475eb7536db` |

All hashes match the integration manifest `campaign/reviews/lead-3-analytic-rigidity-integration.json` verbatim. All target files were clean against `HEAD` (`da25ef9234c044b530a2bbde80adf3e693d3684b`) prior to appending the acceptance verdict line.

## Mechanical, Chronology, and Freeze Checks

- **Blueprint Lean check** (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --lean GE-P3.4`, exit 0):
  `OK   GE-P3.4: proved, conditional on external stub(s) GE-T2.10, GE-X-abbondandoloMajer, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-swCriterion, GE-X-swOperator, GE-X-symplecticReturn (proved modulo cited results frozen as 'by sorry'; not complete)`
- **Unchanged frozen statement & fingerprint**: `git diff 8fa06f392802a908f23560506a57d366d7a02491..da25ef9234c044b530a2bbde80adf3e693d3684b -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean` shows only the permitted addition of `import GrassmannianYangyang.Provider.Paper.AnalyticRigidity` and replacement of `by sorry` with `Provider.analyticRigidity g ha o a b hs hc hm`. The live and recorded fingerprints both equal `n1:00000000a2eb2ea0`.
- **Chronology** (`git log --stat`):
  1. `d750435c6260` (2026-12-13 19:48:12): statement candidate `Frozen/Paper/AnalyticRigidity.lean` prepared.
  2. `94ba2bebef72` (2026-12-13 20:26:13): independent statement review `analytic-bridges-statement-v1.md` (`ctx_c76aff2037d2`, PASS) published.
  3. `8fa06f392802` (2026-12-13 20:26:45): `GE-P3.4` frozen.
  4. `cbb02cab4df0` (2026-12-14 05:24:16): expansion written.
  5. `823555e5ff70` (2026-12-14 06:55:47): independent expansion review `analytic-P3.4-expansion-v1.md` (`ctx_7879e92611a3`, PASS) published.
  6. `89559c72f7b1` (2026-12-14 07:04:36): four direct definition edges (`GE-D1-area`, `GE-D1-base`, `GE-D2-mode`, `GE-D2-wave`) added to `proof_inputs`.
  7. `fbb299c3c78f` (2026-12-14 07:05:35): `Provider/Paper/AnalyticRigidity.lean` first committed (strictly after freeze and expansion review).
  8. `621ac190264f` (2026-12-14 07:08:18): `Frozen/Paper/AnalyticRigidity.lean` linked to `Provider.analyticRigidity`; status `sketched -> formalized`.
  9. `da25ef9234c0` (2026-12-14 07:09:55): scoped integration manifest published.
- **Exact proof inputs**: `[GE-S3-saturate, GE-S3-transverse, GE-S3-factor, GE-S3-continue, GE-S2-liouville, GE-S3-realize, GE-S3-stable, GE-D1-area, GE-D1-base, GE-D2-mode, GE-D2-wave]`. All 7 theorem inputs are directly invoked in `Provider/Paper/AnalyticRigidity.lean`, and all 4 direct definition edges are registered.
- **Holes & quality**: Direct inspection of all 40 lines of `Frozen/Paper/AnalyticRigidity.lean` and all 480 lines of `Provider/Paper/AnalyticRigidity.lean` confirms zero `sorry`, `admit`, or `axiom`. `lead-3-analytic-rigidity-integration.json` records `quality: PASS` (0 failing files; 12 private declarations in Provider, all under line limits), `joint-import: PASS` (0 unnamed instances), `holes: PASS`, and `config-pins: PASS` (with the expected note on local path dependency `../formalization`).
- **Cited-evidence name scan** (`check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-P3.4.md ../campaign/reviews/analytic-bridges-statement-v1.md ../campaign/reviews/analytic-P3.4-expansion-v1.md`):
  - `OK ../blueprint/nodes/GE-P3.4.md: 2 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/analytic-bridges-statement-v1.md: 26 name(s) resolved, 0 unresolved`
  - `FAIL ../campaign/reviews/analytic-P3.4-expansion-v1.md: 2 of 24 name(s) unresolved: HasCompactSupport (line 41); c_chart (line 53)` (the generic all-imports Lean probe failed on unrelated `TauCeti.Analysis.Calculus.TangentCon`).
  - **Disposition (non-blocking)**: `HasCompactSupport` is a standard Mathlib predicate used directly in `Frozen/Paper/AnalyticRigidity.lean:33` and `Provider/Paper/AnalyticRigidity.lean:246` (which type-check cleanly under `--lean GE-P3.4`). `c_chart` at `campaign/reviews/analytic-P3.4-expansion-v1.md:53` is a prose-local bound variable ("pick an `AngularFrame o ω` chart `c_chart`"), not a Lean declaration.

## Finding-by-Finding Mathematical and Lean Audit

Primary source: `paper/sections/03-conjugate-points.tex:159-199` and published expansion in `blueprint/nodes/GE-P3.4.md`.

1. **Positive-mode realization for an arbitrary admissible law** (`Provider/Paper/AnalyticRigidity.lean:459-460`) — **PASS**:
   Fixes `μ ∈ admissible g` and calls `positivePart g o ha μ hμ` (`GE-S3-realize`, `PositivePart.lean:44-77`), retaining `u`, `Part μ u`, `Expansion u (some 1)` (giving `hexp.1 : IsDistribution o u` and `hexp.2.1 : WeakFirstIntegral o u`), `Pos u`, and local `AnalyticRep` near every `z : S` admitting a smooth compactly supported negative `normalIndex` test. Matches `paper/sections/03-conjugate-points.tex:167-168` and Step 1.
2. **Translation and compact support of the negative index test** (`negative_test_translate`, lines 245-254) — **PASS**:
   For `b_t(s) = b(s + t)`, establishes `ContDiff ℝ ∞` via `hs.comp (contDiff_id.add contDiff_const)`, `HasCompactSupport` via `hc.comp_homeomorph (Homeomorph.addRight t)`, and `normalIndex g (Φ t z) (fun s ↦ b (s + t)) = normalIndex g z b < 0` via `deriv_comp_add_const`, `(Φ).map_add`, and `integral_add_right_eq_self` against the exact definition of `normalIndex` (`NormalIndex.lean:24`). Matches Step 1.
3. **Pointwise agreement and partition gluing of local representatives** (`smoothTest_finset_sum`, `isDistribution_sum`, `representsOn_iUnion`, `analyticRep_iUnion`, `regular_near_orbit`, lines 68-270) — **PASS**:
   - Overlap agreement (`analyticRep_iUnion:217`) uses `RepresentsOn.eq_on` (`Representative.lean:51-65`) with `g.liouville_open_pos`, proving pointwise equality of local representatives on `V_j ∩ V_i`.
   - Glued function `F` equals `f i` on `V i`, preserving `AnalyticAt` in every `AngularFrame o ω` chart (`hVan`) and `SmoothAtDirection` (`hsm`).
   - `representsOn_iUnion` covers compact `tsupport ψ ⊆ ⋃ i, V i` by finitely many nonnegative smooth bumps `χf z` (`exists_direction_bump`) supported in `V (tf z)`, forms the smooth partition of unity `ψf z = (χf z / ∑ χf) * ψ`, and combines `isDistribution_sum` with `integral_finsetSum` to prove `RepresentsOn o (liouville g) u F (⋃ i, V i)`. Matches Step 1.
4. **Saturation on both weak manifolds** (lines 463-469) — **PASS**:
   Invokes `GrassmannianYangyang.saturation g o ha u a V f hexp.1 hexp.2.1 hVo horb hf` (`GE-S3-saturate`, `Saturation.lean:41-55`) to obtain `F` with `AnalyticRep g o ha u W F` on the open flow saturation `W = ⋃ t, Φ t '' V` (with `a.point ∈ W`) and `F z = f a.point` for every `z` approaching `a.point` in either `atTop` or `atBot`. Matches `paper/sections/03-conjugate-points.tex:168-174` and Step 2.
5. **Same straightened stable chart for the transverse sequence** (lines 470-471) — **PASS**:
   Calls `stableChart g ha a hm.1` (`GE-S3-stable`, `StableChart.lean:31-37`) to obtain `⟨e, he⟩`, and passes the exact same `e` and `he` into `crossings g ha a hm.1 hm.2.2 e he` (`GE-S3-transverse`, `Crossings.lean:31-40`), yielding injective `x : ℕ → ℝ` tending to `0` with `x n ≠ 0` and `C^1` transverse unstable arcs `d_n` through `(x n, 0)`. Matches `paper/sections/03-conjugate-points.tex:176-188` and Step 2.
6. **Analytic composition with the slice** (`analytic_on_slice`, lines 360-379, called at line 472) — **PASS**:
   Uses `c := AngularFrame.atPoint o p`, composes `c.analytic_read L hpc` with `he.2.2.1 : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ω (fun y ↦ (e.slice y).val) 0` to get `AnalyticAt ℝ (c.chart L ∘ e.slice) 0`, then composes with `hF.2 c p ⟨hp, hpc⟩` and `(c.chart L).left_inv` near `0` to conclude `AnalyticAt ℝ (F ∘ e.slice) 0`. Matches Step 3.
7. **One-dimensional identity argument and off-axis closure condition for `zeroGerm`** (`slice_zero_from_crossings`, lines 383-420, called at lines 473-474) — **PASS**:
   For `H y = F (e.slice y) - c`: along each arc `d_n`, backward approach gives `H (d_n t) = 0` near `0`, hence `H (x n, 0) = 0`. Since `x n → 0` in `𝓝[≠] 0`, `AnalyticAt.frequently_zero_iff_eventually_zero` on `s ↦ H (s, 0)` yields `∀ᶠ s in 𝓝 0, H (s, 0) = 0`. Meanwhile `(d_n 0).2 = 0` and `(deriv d_n 0).2 ≠ 0` yield `∀ᶠ t in 𝓝[≠] 0, (d_n t).2 ≠ 0`, so `mem_closure_of_tendsto` places `(x n, 0) ∈ closure {w | w.2 ≠ 0 ∧ H w = 0}`, giving the `∃ᶠ s in 𝓝[≠] 0` hypothesis of `zeroGerm` (`GE-S3-factor`, `ZeroGerm.lean:15-19`), which concludes `∀ᶠ y in 𝓝 0, F (e.slice y) = c`. Matches `paper/sections/03-conjugate-points.tex:181-193` and Step 3.
8. **Pointwise invariance on the saturated open set by weak transport** (`analyticRep_translate`, `saturation_flow_invariant`, lines 273-358, called at line 475) — **PASS**:
   `analyticRep_translate` combines `Saturation.analytic_timeMap`, `Saturation.smoothTest_comp_flow`, and `Saturation.global_flow_invariance` (from the accepted `analytic` helper `Provider/Paper/Saturation/FlowTest.lean`) with flow invariance of `liouville g` from `liouvilleMemAdmissible g` (`GE-S2-liouville`) and `integral_map` to show `z ↦ f (Φ (-t) z)` represents `u` on `Φ t '' V`. `saturation_flow_invariant` applies `RepresentsOn.eq_on` on `W ∩ Φ t '' W` to establish `F (Φ t z) = F z` for all `z ∈ W` and `t : ℝ`. Matches `paper/sections/03-conjugate-points.tex:169-171` and Step 4.
9. **Open flow box where the representative is constant** (`constant_rep_near_center`, lines 422-446, called at line 476) — **PASS**:
   Combines `e.flow_slice`, `e.continuousAt_slice`, `e.continuousAt_project`, `hinv`, and `hslice` to obtain an open neighborhood `U` of `a.point` inside `W` on which `F = c`, and builds `AnalyticRep g o ha u U (fun _ ↦ c)`. Matches `paper/sections/03-conjugate-points.tex:194` and Step 4.
10. **Frozen continuation and Liouville-admissibility step** (lines 458, 477-478) — **PASS**:
    Applies `GrassmannianYangyang.continuation` (`GE-S3-continue`, `Continuation.lean:41-61`) with `hpart`, the strict vertical wavefront inequality `(hpos ...).2.1`, `hU`, `⟨a.point, hpU⟩`, and `hUrep`, obtaining `μ = liouville g` and hence `admissible g ⊆ {liouville g}`. The reverse inclusion follows from `liouvilleMemAdmissible g` (`GE-S2-liouville`, `LiouvilleAdmissible.lean:21-30`), proving `admissible g = {liouville g}`. Matches `paper/sections/03-conjugate-points.tex:194-199` and Step 5.

## Verification of Conditional External Stubs

Verified all 8 transitive external stubs reported by `check_blueprint.py --lean GE-P3.4` (`external: true`, frozen as `by sorry`, faithful to their cited sources):

| Stub ID | Frozen Declaration | Cited Source | Verified |
| --- | --- | --- | --- |
| `GE-T2.10` | `GrassmannianYangyang.externalUniqueContinuation` | Strohmaier–Witten Prop. D.2 (`thm:unique-continuation`) | `external: true`; faithful hypersurface & connected-manifold unique continuation under opposite-covector exclusion. |
| `GE-X-abbondandoloMajer` | `GrassmannianYangyang.externalStableGraph` | Abbondandolo–Majer Thm. 3.1 | `external: true`; faithful $C^k$ ($k \ge 1$, incl. $\omega$) local stable graph characterization in spectral splitting. |
| `GE-X-blpExpansion` | `GrassmannianYangyang.externalModeExpansion` | BLP §2.1.2 after (2.5) | `external: true`; faithful vertical Fourier mode decomposition of distributions on $S_g M$. |
| `GE-X-blpSmoothProjection` | `GrassmannianYangyang.externalSmoothProjection` | BLP §2.1.2 (2.4) | `external: true`; faithful smooth vertical mode projection, eigenfunction, and $L^2(m_g)$-orthogonality. |
| `GE-X-liouville` | `GrassmannianYangyang.externalLiouville` | PSU §3.6 pp. 85–87 | `external: true`; faithful flow invariance of unnormalized Liouville measure on closed connected oriented surfaces. |
| `GE-X-swCriterion` | `GrassmannianYangyang.externalWaveCriterion` | Strohmaier–Witten §2.3 & Prop. B.2 | `external: true`; faithful FBI/Bros–Iagolnitzer vs. Hörmander analytic wavefront equivalence. |
| `GE-X-swOperator` | `GrassmannianYangyang.externalWaveOperator` | Strohmaier–Witten App. C | `external: true`; faithful analytic micro-ellipticity / characteristic variety bound for analytic differential operators. |
| `GE-X-symplecticReturn` | `GrassmannianYangyang.externalSymplecticReturn` | Contreras §2 pp. 766–767 | `external: true`; faithful local symplectic Poincaré return and normal Jacobi differential on surfaces. |

## What Was Not Checked

- No full-project build or global axiom audit (`remote_verify.py`) was run (milestone verification belongs to the coordinator/verifier).
- Already-accepted/audited upstream packages and sibling nodes of `analytic` (`GE-L3.3`, `GE-S3-*`, `GE-S2-liouville`, `GE-D1-*`, `GE-D2-*`) were inspected at their frozen interfaces and reused helper `Provider/Paper/Saturation/FlowTest.lean`, not re-audited from scratch.
- No Git commits, status changes, or fingerprint updates were performed (left uncommitted for coordinator/intake publication).
