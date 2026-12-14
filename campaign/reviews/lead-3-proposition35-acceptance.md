# Independent Acceptance Review: `GE-P3.5` (v1)

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_921cb4df706d`
- **Agent / model / effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task / Dispatch / Session / Terminal:** `task_f398d440d5b3` / `ctx_921cb4df706d` / `orca_session_id:b5a91b0b-eff6-455b-8a8a-03fa740b527e` / `structworker_1b82351e-b3bc-49ea-8145-5165b66347ca`
- **Date:** `2026-12-14`
- **Package / Stage:** `density` / `acceptance` (`GE-P3.5` interface v1)
- **Source lead Task / Dispatch / Run:** `task_80c9e7134526` / `ctx_f4d29d705b5e` / `run:run_6736d41a99ff`
- **Independence:** Fresh session; authored nothing in `density` or `GE-P3.5` (recorded `GE-P3.5` contributors: `codex`).
- **Candidate commit:** `880219cbe35b4bba56de85c98c69a8b879c6eb7f` (`Lead 3: publish scoped GE-P3.5 integration manifest` on `formalize-thm11`).

## Summary Verdict

| Node | Interface | Frozen Declaration | Fingerprint | Conditional Status | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-P3.5` | v1 | `GrassmannianYangyang.proposition35` | `n1:00000000be9e3482` | Conditional on 15 registered external stubs (not complete) | **PASS** (conditional) |

**Exact conditional status:** `GE-P3.5` is accepted **conditional on external stub(s)** `GE-T2.10`, `GE-T2.11`, `GE-T2.8`, `GE-X-abbondandoloMajer`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-contrerasOliveira`, `GE-X-liStaffa`, `GE-X-liouville`, `GE-X-morseIndex`, `GE-X-swCriterion`, `GE-X-swOperator`, `GE-X-symplecticReturn`, `GE-X-whitneyApproximation`, `GE-X-whitneyEmbedding` (proved modulo cited results frozen as `by sorry`; not complete, never audited while any remains).

## Candidate & Receipt Hashes

Computed from committed blobs at `880219cbe35b4bba56de85c98c69a8b879c6eb7f` via `campaign_ops.py receipt-hashes --commit 880219cbe35b4bba56de85c98c69a8b879c6eb7f ...`:

- `c5bb6790aeffeee8a118ee2020b4b854031c86b78e663e29f14ece6dadd39fb6`  `blueprint/nodes/GE-P3.5.md`
- `708bec156de7a55d1133aa656c77dd19bdea5de05a25940dae3b387532d73a64`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition35.lean`
- `90a72e8d45c02bda2351ba653f3cdb8d04eeb794540ff000f4994e2509bd8de2`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Proposition35.lean`
- `59f8304ee494549b423178a5415cc650ca7369ebec19218ff49dd1195700ce9e`  `campaign/reviews/lead-3-proposition35-integration.json`
- `ae828d99cdf6a239f121a070e66ffe509e9501a4f87cd026cd7590d2c77e0a88`  `campaign/reviews/constitutional-statement-A.md`
- `066e5032b5e864e5bc58c024245bb1be61a9f7a533f7e3ee927d8a4099309656`  `campaign/reviews/constitutional-statement-B.md`
- `ca63d8fd72494ff9b695fcb3bdb9ec5a64d3c227ed082612f84798c1cad54018`  `campaign/reviews/density-expansion-density-and-approx.md`
- `75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3`  `formalization.json`
- `e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2`  `formalization_Yangyang/GrassmannianYangyang.lean`
- `dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24`  `formalization_Yangyang/lean-toolchain`
- `68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3`  `formalization_Yangyang/lakefile.toml`
- `fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44`  `formalization_Yangyang/lake-manifest.json`

Every file hash in the scoped integration manifest `campaign/reviews/lead-3-proposition35-integration.json` matches the committed blobs at `880219cbe35b4bba56de85c98c69a8b879c6eb7f`, and all listed files were clean in the working tree prior to appending the Review log verdict line. (The manifest recorded `file-hashes.commit = 9e448286263ca82b197231cefa0bd552e76942fa` and top-level `commit = f00a5c591a27e219f079eecb08853dd1eaf948cd`; the only intervening commits to `880219cbe35b4bba56de85c98c69a8b879c6eb7f` are `f00a5c591` coordinator checkpoint and `880219cbe` publishing the manifest itself, leaving all `GE-P3.5` blobs unchanged.)

## Mechanical & Chronology Verification

1. **Lean & Blueprint Gate (`check_blueprint.py --root ../blueprint --lean GE-P3.5` in `formalization_Yangyang` without overlay):**
   - Exited `0`: `OK   GE-P3.5: proved, conditional on external stub(s) GE-T2.10, GE-T2.11, GE-T2.8, GE-X-abbondandoloMajer, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-contrerasOliveira, GE-X-liStaffa, GE-X-liouville, GE-X-morseIndex, GE-X-swCriterion, GE-X-swOperator, GE-X-symplecticReturn, GE-X-whitneyApproximation, GE-X-whitneyEmbedding (proved modulo cited results frozen as 'by sorry'; not complete)`.
   - Frozen fingerprint `n1:00000000be9e3482` matches `blueprint/nodes/GE-P3.5.md` and the manifest (`recorded == live`).
2. **Freeze, Expansion, Provider & Link Chronology (`git log --stat`):**
   - Dual constitutional statement reviews passed (`ctx_848429e196ad`, `ctx_9b788ceac6d7`, recorded in `cb92b1094`).
   - Statement frozen at `4d31009c1` (`Freeze the 27 constitutional statements (dual review PASS)`).
   - Proof expansion committed at `0f0b3e8ea` and passed independent expansion review (`ctx_fbd791b21a55`, `campaign/reviews/density-expansion-density-and-approx.md`, published at `969a9bb87`).
   - Provider `Provider/Paper/Proposition35.lean` was first added at `0212c3d4b` (strictly after both freeze `4d31009c1` and expansion PASS `969a9bb87`) and refactored at `06db83c9a` (`Prove Proposition 3.5 atlas transport without original Section imports`).
   - At `0bbdccc09`, the unused direct `GE-X-morseIndex` edge was dropped from `proof_inputs` (its transitive dependency remains), `Frozen/Paper/Proposition35.lean` was linked to `Provider.proposition35`, and status moved to `formalized`.
   - Scoped integration manifest published at `880219cbe`.
3. **Proof-Input Scope After Removing Direct `GE-X-morseIndex`:**
   - `Provider/Paper/Proposition35.lean` does not import or reference `GrassmannianYangyang.morseIndex` (`GE-X-morseIndex`) directly; its conjugate-locus characterization helper `noNegativeIndex` uses `GrassmannianYangyang.indexCriterion` (`GE-L2.3`). Dropping the unused direct edge from `proof_inputs` is accurate. `GE-X-morseIndex` remains a transitive dependency (via `GE-L2.3` and `GE-S2-closed`).
   - All 19 `proof_inputs` listed in `blueprint/nodes/GE-P3.5.md` align with the direct frozen dependencies of `Provider/Paper/Proposition35.lean`.
4. **Name Check (`check_blueprint.py --root ../blueprint --check-names ...`):**
   - `blueprint/nodes/GE-P3.5.md`: `OK` (`0` resolved, `0` unresolved).
   - `campaign/reviews/constitutional-statement-B.md`: `OK` (`50` resolved, `0` unresolved).
   - `campaign/reviews/density-expansion-density-and-approx.md`: `OK` (`19` resolved, `0` unresolved).
   - `campaign/reviews/constitutional-statement-A.md`: reported `1` unresolved Mathlib instance name (`MeasureTheory.ProbabilityMeasure.instTopologicalSpace`, line 79) because `check_blueprint.py`'s auto-generated Lean probe failed on a truncated import (`import TauCeti.Analysis.Calculus.TangentCon`). This is a tooling artifact in an earlier constitutional review file and does not affect `GE-P3.5`'s Lean statement or proof.
5. **Axiom & `sorryAx` Closure Inspection (`lake env lean --stdin` in `formalization_Yangyang`):**
   - `#print axioms GrassmannianYangyang.proposition35` reports only `[propext, sorryAx, Classical.choice, Quot.sound]` (no custom axioms).
   - Traversing the full compiled constant closure of `GrassmannianYangyang.proposition35` (`93,243` visited constants) shows **exactly 14** constants directly referencing `sorryAx`, and every single one is a registered `external: true` frozen stub. **No additional proof holes appear.**

## External Stub Accounting: Graph-Recorded vs. Proof-Term Entry

Every one of the 15 graph-recorded external stubs has `external: true` and `status: statement-frozen` in `blueprint/nodes/`. None is used directly by `Provider/Paper/Proposition35.lean`; all enter transitively through frozen proof inputs:

| External Stub | Frozen Target | Shortest Blueprint Path from `GE-P3.5` | In Compiled `sorryAx` Closure? |
| --- | --- | --- | --- |
| `GE-T2.10` | `externalUniqueContinuation` | `GE-S3-descend -> GE-P3.4 -> GE-S3-continue -> GE-T2.10` | Yes |
| `GE-T2.11` | `externalGenericJets` | `GE-S3-select -> GE-T2.11` | Yes |
| `GE-T2.8` | `externalSingularSupport` | `GE-S3-select -> GE-C3.2 -> GE-L3.1 -> GE-S3-regular -> GE-T2.8` | Yes |
| `GE-X-abbondandoloMajer` | `externalStableGraph` | `GE-S3-descend -> GE-P3.4 -> GE-S3-transverse -> GE-X-abbondandoloMajer` | Yes |
| `GE-X-blpExpansion` | `externalModeExpansion` | `GE-S3-descend -> GE-P3.4 -> GE-S3-continue -> GE-L2.6 -> GE-S2-Szego -> GE-X-blpExpansion` | Yes |
| `GE-X-blpSmoothProjection` | `externalSmoothProjection` | `GE-S3-descend -> GE-P3.4 -> GE-S3-continue -> GE-L2.6 -> GE-S2-Szego -> GE-X-blpSmoothProjection` | Yes |
| `GE-X-contrerasOliveira` | `externalHomoclinics` | `GE-S3-mark -> GE-S2-cross -> GE-T2.14 -> GE-X-contrerasOliveira` | Yes |
| `GE-X-liStaffa` | `externalLiStaffa` | `GE-S3-select -> GE-S1-generic -> GE-X-liStaffa` | Yes |
| `GE-X-liouville` | `externalLiouville` | `GE-S3-descend -> GE-P3.4 -> GE-S2-liouville -> GE-X-liouville` | Yes |
| `GE-X-morseIndex` | `morseIndex` | `GE-S2-closed -> GE-S2-segment -> GE-X-morseIndex` (also via `GE-L2.3`) | Yes |
| `GE-X-swCriterion` | `externalWaveCriterion` | `GE-S3-descend -> GE-P3.4 -> GE-S3-realize -> GE-L3.3 -> GE-S3-positive -> GE-L2.9 -> GE-X-swCriterion` | No (graph-recorded only) |
| `GE-X-swOperator` | `externalWaveOperator` | `GE-S3-descend -> GE-P3.4 -> GE-S3-realize -> GE-L3.3 -> GE-S3-positive -> GE-L2.9 -> GE-X-swOperator` | Yes |
| `GE-X-symplecticReturn` | `externalSymplecticReturn` | `GE-S3-open -> GE-S3-C2 -> GE-X-symplecticReturn` | Yes |
| `GE-X-whitneyApproximation` | `externalWhitneyApproximation` | `GE-S3-approx -> GE-X-whitneyApproximation` | Yes |
| `GE-X-whitneyEmbedding` | `externalWhitneyEmbedding` | `GE-S3-model -> GE-X-whitneyEmbedding` | Yes |

## Finding-by-Finding Mathematical & API Review (`paper/sections/03-conjugate-points.tex:203-329`)

1. **Statement Fidelity (`Frozen/Paper/Proposition35.lean:21-29`):**
   - `Dense {g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ | admissible g.val = {liouville g.val}}` on a closed, connected, smooth 2-manifold $M$ (with no orientability hypothesis) matches Proposition 3.5 (`paper/sections/03-conjugate-points.tex:203-206`) verbatim.
2. **Actual Analytic Atlas and Embedding (`Provider/Paper/Proposition35.lean:185-192`):**
   - `proposition35` invokes `GrassmannianYangyang.analyticModel` (`GE-S3-model`) to obtain a real-analytic manifold `N : Type v` with `[IsManifold IB ω N]`, a smooth diffeomorphism `Φ : M ≃ₘ^∞⟮IB, IB⟯ N`, and an analytic embedding `ι : N → EuclideanSpace ℝ (Fin n)` with injective `mfderiv`.
   - `CompactSpace N`, `T2Space N`, `SecondCountableTopology N`, and `ConnectedSpace N` are transported along `Φ`, and `N` is equipped with `borel N` (`BorelSpace N := ⟨rfl⟩`).
   - Crucially, the exact analytic atlas `[IsManifold IB ω N]` and embedding `(n, ι, hι)` are threaded directly into `densityOnModel` and then into `analyticApproximation` (`GE-S3-approx` v2), faithfully matching paper lines 309–311 with no atlas mismatch.
3. **Smooth Tested Hyperbolic Mark (`Provider/Paper/Proposition35.lean:82-100`):**
   - Given a nonempty open $U \subseteq \mathcal{C}_N$, `closedNoConjugate` (`GE-S2-closed`) gives `IsOpen Conjugate`, so `W = Subtype.val '' U` is open in `SmoothMetric B N` and meets $\mathcal{C}_N$.
   - `selectPrimeMark` (`GE-S3-select`) supplies $g \in W$ with `GenericJets g`, `g.TransverseIntersections`, a prime `MarkedOrbit g` $a$, and a smooth compactly supported test $b$ with `normalIndex g a.point b < 0`.
   - `nearbyHyperbolic` (`GE-S3-hyper`, applied with `univ`) yields a hyperbolic marked orbit $c$ with the same strict negative test $b$.
   - `lemma212` (`GE-L2.12`) upgrades `GenericJets g` and `g.TransverseIntersections` to `KupkaSmale g`.
   - `orientedMark` (`GE-S3-mark`) produces the designated oriented witness (on $N$ when `Orientable IB N`, or on `(orientationCover g).2.2.1` when `¬ Orientable IB N`) carrying hyperbolic return, `normalIndex < 0` for $b$, and `HasTransverseHomoclinic`. Matches paper lines 208–265 cleanly.
4. **Finite Chart $C^r$ Neighborhood with $r \ge 2$ (`Provider/Paper/Proposition35.lean:44-66`):**
   - `finiteOrderNeighborhood` proves `chartCInftyTopology = ⨅ n : ℕ, chartCkTopology (max 2 n : ℕ)` using `antitone_chartCkTopology`, `continuous_chartCk_iff_continuous_chartMetricDerivative`, and `continuous_chartMetricDerivative`, then uses `nhds_iInf` and `mem_iInf_of_directed` to extract `r = max 2 n ≥ 2` such that `U ∈ @nhds G (chartCkTopology r) g`. This rigorously implements paper lines 306–309.
5. **Preservation of the Marked Locus During Approximation (`Provider/Paper/Proposition35.lean:68-75, 95-110`):**
   - `markedLocus` matches the exact set in `openMarked` (`GE-S3-open`), so `hMarked : IsOpen markedLocus` holds directly.
   - Intersecting `W` with `markedLocus` gives a smooth neighborhood of $g$, from which `finiteOrderNeighborhood` extracts a `chartCkTopology r` neighborhood ($r \ge 2$).
   - `analyticApproximation` (`GE-S3-approx` v2) produces an analytic metric `k ∈ W ∩ markedLocus` (`hak : k.IsAnalytic`). Membership in `markedLocus` yields `(b', hb', hsupport', hmark')`, and `descendUniqueness k hak b' hb' hsupport' hmark'` (`GE-S3-descend`) concludes `admissible k = {liouville k}`, proving density on $N$. Matches paper lines 267–328.
6. **Transport of No-Conjugate Points and Singleton Admissibility Back to $M$ (`Provider/Paper/Proposition35.lean:112-174`):**
   - `atlasNormalIndex` establishes `(Φ.pullbackMetricHomeomorph ⊤ h).normalIndex z b = h.normalIndex (ChangeAtlas.directions Φ h z) b` via `Diffeomorph.pullbackMetricHomeomorph_apply`, `scalarCurvature_pullback_of_isInvertible`, and `ChangeAtlas.flow`.
   - `noNegativeIndex` rewrites `NoConjugatePoints g ↔ ∀ z : UnitSphere g, ¬ g.negativeIndex z` using `g.noConjugatePoints_iff` and `GrassmannianYangyang.indexCriterion` (`GE-L2.3`).
   - `atlasNoConjugate` combines `noNegativeIndex`, `(ChangeAtlas.bijective Φ h).surjective.forall`, and `atlasNormalIndex` to identify the conjugate loci under `Φ.pullbackMetricHomeomorph ⊤`.
   - `transportDensity` pulls back any nonempty open $U \subseteq \mathcal{C}_M$ to a nonempty open $W \subseteq \mathcal{C}_N$, picks a rigid metric $h \in W$ from `densityOnModel`, and applies `ChangeAtlas.rigidity Φ h.val hrigid` to conclude `admissible w.val = {liouville w.val}`.
7. **Project-Owned Proof & `ChangeAtlas.rigidity` Audit:**
   - Inspected `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/ChangeAtlas.lean` and `.../Geometry/ChangeAtlas.lean`: `ChangeAtlas.rigidity` is a complete, sorry-free theorem proved from `map_admissible`, `map_liouville`, and `map_injective` (via `measurePreserving_riemannianVolume` and `directionMap_angular`).
   - `Provider/Paper/Proposition35.lean` is project-owned: it imports no `Paper/Section03/` modules and assembles the proof directly from frozen `GrassmannianYangyang` results, `ChangeAtlas`, and `TauCeti` geometry lemmas.
   - *Upstream status note (non-blocking for `GE-P3.5`):* One direct proof input, `GE-S3-descend`, is currently at status `formalized` (pending its own acceptance review); all other direct proof inputs are `accepted` or `audited`.

## What Was Not Checked

- Proof bodies of upstream frozen dependencies (`GE-S3-model`, `GE-S3-approx`, `GE-S3-select`, `GE-S3-hyper`, `GE-L2.12`, `GE-S3-mark`, `GE-S3-open`, `GE-S3-descend`, `GE-S2-closed`, `GE-L2.3`) and the 15 external stubs were not re-audited; only their frozen signatures, `external: true` metadata, and compiled `sorryAx` closure were verified.
- No full Lake build or remote milestone verification (`remote_verify.py`) was run; only targeted serial checks in `formalization_Yangyang` were executed.
