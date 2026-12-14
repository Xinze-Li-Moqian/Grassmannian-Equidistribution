# Independent Acceptance Review: `GE-S3-project` v1 (`lead-3-project-unique-acceptance`)

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_c4b77b032e2e`
- **Agent / model / effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Task / Dispatch / Session / Terminal:** `task_a8c9f4134dca` / `ctx_c4b77b032e2e` / `orca_session_id:d4790e8b-ea68-4138-8668-ebe3edc1f254` / `structworker_6d4fe173-260e-43e6-96c5-bc4e1a81db63`
- **Date:** `2026-12-14`
- **Package / Stage / Scope:** `density` / `acceptance` / `GE-S3-project` v1 only
- **Assigning Lead Run:** `run:run_6736d41a99ff` (Lead 3)
- **Independent copy address:** `dispatch:ctx_6b3063b291d6` (intake; fallback `run:run_cef001381d97`)
- **Independence:** Fresh session; authored nothing in `density` or `GE-S3-project` (launch record lists `codex` contributors for `GE-S3-project`).
- **Reviewed candidate commit:** `cec5c0c6d6c51d9f9efe12029e273c4e40817a4b` (`Lead 3: publish GE-S3-project scoped integration manifest`, branch `formalize-thm11`; working tree verified clean on all target, frozen, provider, manifest, and cited review files prior to writing this report and appending the acceptance verdict line).

## Verdict Summary

| Node | Interface v | Frozen Declaration | Fingerprint | Conditional On | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-S3-project` | 1 | `GrassmannianYangyang.projectUnique` | `n1:00000000b4042405` | none (unconditional) | **PASS** |

## Committed Receipts & File Hashes

Computed via `campaign_ops.py receipt-hashes --commit cec5c0c6d6c51d9f9efe12029e273c4e40817a4b`:

- `f04336259939bd1715c76508687dbb6c2c13e1539e572f6f8389a80c2497abde`  `blueprint/nodes/GE-S3-project.md`
- `e1cc210555d98c690b67253d9ffd0845a1b49ce20a29789c5df5cbaab0c60645`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ProjectUnique.lean`
- `55acc8cc649d7f36d477f1ae54b9ecc916f8df4c23044df511ca23319f61893a`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ProjectUnique.lean`
- `71669e18bb8ffa1a5d1ae38e92b68e8295ae494e07d2ef2c9de3de359c56fd13`  `campaign/reviews/lead-3-project-unique-integration.json`
- `f13ba9d5fd01d7bb131ca6a9ec77e656c611178b4484a207aa4af89e7e320898`  `campaign/reviews/density-statement-v1.md`
- `a54c6abe5caf3b80f7f92aac1fea509cf518d20eca905e310f228e015dca85b0`  `campaign/reviews/density-expansion-ports-v1.md`
- `e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2`  `formalization_Yangyang/GrassmannianYangyang.lean`
- `dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24`  `formalization_Yangyang/lean-toolchain`
- `68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3`  `formalization_Yangyang/lakefile.toml`
- `fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44`  `formalization_Yangyang/lake-manifest.json`
- `75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3`  `formalization.json`
- `3add84285e9cfb510e30bf837094fb45b5228c9de0b571a2ca9e0e9d01711ca4`  `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean`
- `cd5692bda302c8c56f1463892616651949b36398cd557529593540cbb13106fa`  `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean`
- `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`  `paper/main.pdf`

Receipt verification (`campaign_ops.py check-receipt`):
- `campaign/reviews/density-statement-v1.md`: `14 hash claims, 0 mismatches, 0 unchecked`.
- `campaign/reviews/density-expansion-ports-v1.md`: `12 hash claims, 0 mismatches, 0 unchecked`.
- `campaign/reviews/lead-3-project-unique-integration.json`: `14 hash claims, 0 mismatches, 14 unchecked` (JSON places paths and hashes on separate lines); all 14 hashes in the manifest were verified directly against `cec5c0c6d6c51d9f9efe12029e273c4e40817a4b` above with zero discrepancies.

## Chronology, Freeze Integrity & Mechanical Checks

1. **Provider & review chronology (`git log --stat`):**
   - `42e3c8bed764` (2026-12-13 19:03:48): statement candidate `Frozen/Paper/ProjectUnique.lean` prepared.
   - `a873a0ec7b51` (2026-12-13 19:16:29): independent statement review `ctx_630f15fb4d26` (`density-statement-v1.md`, PASS) published.
   - `eb6dd894895b` (2026-12-13 19:23:22): `GE-S3-project` frozen at fingerprint `n1:00000000b4042405`.
   - `df971e6570b3` (2026-12-13 20:41:07) → `44617636d8de` (2026-12-13 20:47:47): proof expansion committed and approved by independent expansion review `ctx_df98eff1c1fb` (`density-expansion-ports-v1.md`, PASS).
   - `e781f3ed0472` (2026-12-13 21:02:47): provider `Provider/Paper/ProjectUnique.lean` first committed — strictly after both the freeze and the approved expansion.
   - `5e44f6dafdbb` (2026-12-14 06:46:44): `Frozen/Paper/ProjectUnique.lean` linked to `Provider.projectUnique`, node set to `formalized`.
   - `cec5c0c6d6c5` (2026-12-14): scoped integration manifest `campaign/reviews/lead-3-project-unique-integration.json` published (`verdict: PASS`, `failed: []`).

2. **Unchanged linked statement:**
   - `git diff eb6dd894895b..cec5c0c6d6c5 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ProjectUnique.lean` shows only the two permitted linking edits: adding `import GrassmannianYangyang.Provider.Paper.ProjectUnique` and replacing `by sorry` with `Provider.projectUnique g hu a ha`.
   - Manifest records live fingerprint `n1:00000000b4042405` equal to recorded `n1:00000000b4042405`.
   - Scoped `check_blueprint.py --root ../blueprint --lean GE-S3-project` exited `0`: `OK   GE-S3-project: proved` (log: `formalization_Yangyang/.lake/logs/review-project-unique/lean.out`).

3. **Manifest `config-pins` disposition:**
   - In `campaign/reviews/lead-3-project-unique-integration.json`, `config-pins` is `PASS` (`config_exit: 0`, `unverified_packages: []`), with only an informational note for the local path dependency `GrassmannianEquidistribution: ../formalization`. No manifest check failed (`failed: []`).

4. **Scoped `--check-names` check on node and cited reports:**
   - `blueprint/nodes/GE-S3-project.md`: `OK ... 3 name(s) resolved, 0 unresolved`.
   - `campaign/reviews/density-statement-v1.md`: `OK ... 10 name(s) resolved, 0 unresolved`.
   - `campaign/reviews/density-expansion-ports-v1.md`: `FAIL ... 1 of 26 name(s) unresolved:` the declared scope TauCeti.MetricCInfty (line 67) with `NOTE Lean probe failed ... error: import TauCeti.Analysis.Calculus.TangentCon`. Line 67 lies in section `2. GE-S3-baire`, not section `6. GE-S3-project` (lines 99–106, where all names resolve cleanly). TauCeti.MetricCInfty is a declared Lean scope (opened scoped in `ProjectUnique.lean:23`), and the Lean probe failure is a broad import probe artifact from that separate section, not a finding against `GE-S3-project` or its provider.

5. **Unconditionality & focused axiom check:**
   - Manifest reports `"conditional_on": {}` and `holes: PASS`.
   - Focused axiom check (`lake env lean --stdin` importing `GrassmannianYangyang.Frozen.Paper.ProjectUnique` and `GrassmannianYangyang.Provider.Paper.ProjectUnique`, exit `0`, log `formalization_Yangyang/.lake/logs/review-project-unique/axioms.out`):
     - `'GrassmannianYangyang.projectUnique' depends on axioms: [propext, Classical.choice, Quot.sound]`
     - `'GrassmannianYangyang.Provider.projectUnique' depends on axioms: [propext, Classical.choice, Quot.sound]`
   - The result is **unconditional** (standard Lean axioms only; no `sorryAx`, no custom axioms, no external stubs).

## Mathematical, Source & Proof Route Verification

### Source correspondence (`paper/sections/03-conjugate-points.tex:347–360`, `overleaf/sections/01-introduction.tex:97–102`)
- **Hypotheses:** Closed, connected, smooth 2-dimensional surface `M` without orientability assumption (`[Fact (finrank ℝ B = 2)]`, `[IsManifold 𝓘(ℝ, B) ∞ M]`, `[CompactSpace M]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[ConnectedSpace M]`, `[MeasurableSpace M]`, `[BorelSpace M]`), `g : SmoothMetric B M`, `hu : admissible g = {liouville g}`, `a : ℕ → MarkedOrbit g`, and `ha : ProjectedEquidistributed a (baseProjection g) (areaProbability g)`. Exact match to the paper's setup ("At any such metric, let $\{\gamma_j\}$ be base-equidistributed").
- **Conclusions:** Both conjuncts match the source and node Statement verbatim:
  1. Weak convergence of the cumulative length-weighted symmetrized orbital probabilities `\eqref{eq:averages}` to `liouville g` ($m_g$).
  2. `ProjectedEquidistributed a (lineProjection g) (lineProbability g)` (`\eqref{eq:grassmannian}` for all continuous tests on unoriented tangent lines).

### Finding-by-finding proof route audit (`Provider/Paper/ProjectUnique.lean:32–86`)
1. **Exact cumulative symmetrized laws (lines 32–38, 62–63):**
   - `averageWithPeriods` defines `GrassmannianEquidistribution.weightedProbability (Finset.range (n + 1)) period (fun i _ ↦ (positive i).le) (Finset.sum_pos (fun i _ ↦ positive i) (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n))) laws`.
   - Applied to `p := fun j ↦ (a j).period_pos` and `η := fun j ↦ symmetrizedOrbit (reversal g) (a j)`. This uses `Finset.range (n + 1)`, the original marked sequence `a` unchanged, and its full marked periods `(a i).period`, matching both the frozen target and `GE-S3-cluster` definitionally.
2. **Application of accepted `GE-S3-cluster` to strictly increasing subsequential limits (lines 64–69):**
   - `GE-S3-cluster` (`GrassmannianYangyang.admissibleClusters`, status `accepted`, v1) concludes that for every `ν` with `∃ k : ℕ → ℕ, StrictMono k ∧ Tendsto (fun n ↦ avg (k n)) atTop (𝓝 ν)`, `ν ∈ admissible g`.
   - Given `hν : MapClusterPt ν atTop (averageWithPeriods p η)`, line 67 invokes `hν.tendsto_subseq` to obtain `⟨k, hk, hsub⟩` (`StrictMono k` and weak convergence along `k`), line 68 applies `(_root_.GrassmannianYangyang.admissibleClusters g a ha).2 ν ⟨k, hk, hsub⟩`, and line 69 rewrites with `hu` and `mem_singleton_iff` to deduce `ν = liouville g`.
3. **First countability and compactness upgrade (lines 65–67):**
   - `UnitSphere g` is compact (`SmoothMetric.sphere_compact`) and metrizable (`SmoothMetric.sphereMetrizable` in `Paper/Definitions/Measures/Borel.lean`), so `ProbabilityMeasure (UnitSphere g)` is compact (via `Mathlib.MeasureTheory.Measure.Prokhorov`) and metrizable/first-countable (via `LevyProkhorovMetric`).
   - `tendsto_nhds_of_unique_mapClusterPt` (compactness) + `hν.tendsto_subseq` (first countability) validly upgrade unique subsequential limit `liouville g` to full-sequence convergence `hlim : Tendsto (averageWithPeriods p η) atTop (𝓝 (liouville g))`, matching Step 2 of the approved expansion.
4. **Continuous line projection, reversal identity, `projectedEquidistributed_iff`, and `map_weightedProbability` (lines 71–85):**
   - Line 72: `change GrassmannianEquidistribution.ProjectedEquidistributed a q ((liouville g).map q)` is definitional since `lineProbability g` is `g.grassmannianProbability := g.liouville.map g.line` (`Liouville.lean:42`).
   - Line 73: `hq (z : UnitSphere g) : q (reversal g z) = q z := g.line_reverse z` (verified in `SmoothMetric.lean:89–90`).
   - Line 74: `rw [GrassmannianEquidistribution.projectedEquidistributed_iff a (reversal g) q hq]` reduces the target to `LengthEquidistributed (fun j ↦ (a j).period) (fun j ↦ (symmetrizedOrbit (reversal g) (a j)).map q) ((liouville g).map q)` using `period_mul_integral_projection` (`Orbital.lean:86–93`), which eliminates symmetrization via `hq`.
   - Line 75: `ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hlim q.continuous` pushes `hlim` forward to `(liouville g).map q`.
   - Lines 76–79: `GrassmannianEquidistribution.map_weightedProbability _ _ _ _ _ q.continuous.measurable` (the underlying theorem invoked by `map_cumulative` in `Cumulative.lean:28–30`) commutes pushforward with the weighted average, carrying the exact same `Finset.range (n + 1)` weighted averages to `averageWithPeriods p (fun i ↦ (η i).map q)`.
   - Lines 80–85: pairs `p` with continuous evaluation `ProbabilityMeasure.continuous_integral_continuousMap H` and `GrassmannianEquidistribution.integral_weightedProbability` to discharge `LengthEquidistributed` for every `H : C(TangentLines g, ℝ)`.
5. **API & code quality:**
   - The provider is a clean, self-contained 87-line proof following the approved expansion directly (not wrapping `formalization/.../Equidistribution.lean:projectedEquidistributed_of_unique_admissible`), passes `quality` (with linters), `joint-import`, and `holes` in the integration manifest, and leaves the frozen interface intact.

## What Was Not Checked

- Full repository `lake build` or remote cluster verification (`remote_verify.py`) — out of scope for a scoped single-node acceptance review (milestone verification belongs to the coordinator/verifier).
- Other nodes in package `density` (explicitly excluded from this review).
- Proofs of already-accepted/audited upstream dependencies (`GE-S3-cluster` and `GE-D1-*`) beyond verifying their frozen statements, definitions, and the focused axiom closure of `GrassmannianYangyang.projectUnique`.
