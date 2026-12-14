# Independent Expansion Review: `support-cluster-expansion-v1`

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_a1c95cc38488`
- **Agent / model / effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Task / Dispatch / Session / Terminal:** `task_25132515a5ad` / `ctx_a1c95cc38488` / `orca_session_id:6d11d8c1-3dce-4cbf-b91f-2c72d8f4b334` / `structworker_603d5efe-05d3-491c-bd13-21fc3a838f68`
- **Date:** `2026-12-14`
- **Package / Stage:** `support` / `expansion` (interface version 1)
- **Author / Orchestrator:** `codex` (math orchestrator, `dispatch:ctx_dfc79ede02f1`; package contributors recorded as `codex`)
- **Independence:** Fresh session; authored nothing in `support`.
- **Candidate commit:** `031fd66e8ac2a3bc07131cbdaccb7af6a1ce0eb3` (`orchestrator: expansion GE-S3-cluster`; verified zero diff between `031fd66e8ac2a3bc07131cbdaccb7af6a1ce0eb3` and the working tree on `blueprint/nodes/GE-S3-cluster.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AdmissibleClusters.lean` prior to appending the Review log line).

## Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit 031fd66e8ac2a3bc07131cbdaccb7af6a1ce0eb3 blueprint/nodes/GE-S3-cluster.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AdmissibleClusters.lean`:

- `408944f1a51e8db6cc49e8e49af7e8794f8a2cca124d69a42704a5f1052a537f`  `blueprint/nodes/GE-S3-cluster.md`
- `097aa003605a8d0651170668a593ab43a182997200ef992cdf4a21c5b57e2e09`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AdmissibleClusters.lean`

## Mechanical Checks

1. `check_blueprint.py --proof-layout GE-S3-cluster`:
   Exited 0 — `ok GE-S3-cluster: Proof layout as the sketch gate requires`.
2. `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-cluster.md`:
   Exited 0 — `OK ../blueprint/nodes/GE-S3-cluster.md: 5 name(s) resolved, 0 unresolved` / `OK check-names: 1 file(s), 5 distinct name(s), 5 found in sources, 0 by Lean probe, 0 unresolved`.
3. `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --review <ID>` inspected for `GE-S3-cluster`, proof input `GE-S2-weak`, and statement inputs `GE-D1-admissible`, `GE-D1-projected`, `GE-D1-sym`, `GE-D1-normal`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`, `GE-D1-orbit`, `GE-D1-reverse`, `GE-D1-flow` (plus underlying frozen/library definitions in `Radial.lean`, `Orbital.lean`, `Projected.lean`, `Liouville.lean`, `Admissible.lean`, `WeightedProbability.lean`, `Borel.lean`, and `SmoothMetric.lean`).

## Summary of Verdicts

| Node | Frozen Target | `--proof-layout` | `--check-names` | Verdict |
| --- | --- | --- | --- | --- |
| `GE-S3-cluster` | `GrassmannianYangyang.admissibleClusters` | PASS | OK (5/5) | **PASS** |

## Finding-by-Finding Review: `GE-S3-cluster` (`GrassmannianYangyang.admissibleClusters`) — PASS

- **Source checked:** `overleaf/sections/03-conjugate-points.tex:67`, `paper/sections/03-conjugate-points.tex:74-81`, `paper/sections/03-conjugate-points.tex:347-356`.
- **Frozen target & inputs checked:** `GrassmannianYangyang.admissibleClusters` (`AdmissibleClusters.lean`, fingerprint `n1:00000000e9d8de33`), `GrassmannianYangyang.weakLimitsInvariant` (`GE-S2-weak`, audited), and all ten audited `GE-D1-*` statement inputs. Note that `avg n` in `AdmissibleClusters.lean` is definitionally `GrassmannianEquidistribution.cumulative (fun i ↦ (γ i).period_pos) (fun i ↦ symmetrizedOrbit (reversal g) (γ i)) n`.
- **Step 1 (Check the two symmetries before taking limits):**
  - Correctly verifies flow invariance of each orbital measure `λⱼ = orbitProbability (γ j)` using `Tⱼ = (γ j).period > 0` (`Flow.PeriodicTrajectory.period_pos`) and translation invariance on the parameter circle (`flow_map_orbitProbability`), then flow invariance of `ι_*λⱼ` via `g.flow_reverse : φᵣ ∘ ι = ι ∘ φ₋ᵣ` (`symmetrizedOrbit_flow`), and reversal invariance of `ηⱼ = symmetrizedOrbit (reversal g) (γ j)` via `g.reverse_involutive : ι² = id` (`symmetrizedOrbit_reversal`).
  - Correctly passes both invariances to `avg n` with total weight `Aₙ = ∑_{j=0}^n Tⱼ > 0` by linearity of pushforward on finite weighted sums (`map_weightedProbability` / `cumulative_invariant`).
- **Step 2 (Compute the projected limit):**
  - Uses `g.base_reverse : π ∘ ι = π`, so for continuous `f : C(M, ℝ)`, `f ∘ π` is reversal-invariant and the two halves of `ηⱼ` have identical integrals, while multiplication by `Tⱼ` cancels the `1/Tⱼ` orbit normalization (`period_mul_integral_projection`, `map_cumulative`, `integral_cumulative`).
  - Matches `he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)` verbatim (`projectedEquidistributed_iff` + `lengthEquidistributed_iff`) to yield weak convergence `(avg n).map (baseProjection g) → areaProbability g` on the compact base `M`.
- **Step 3 (Produce a subsequence in the required form):**
  - Correctly establishes compactness and metrizability of `S = UnitSphere g` (`g.sphere_compact`, `g.sphereSecondCountable`, `g.sphereMetrizable` in `Borel.lean`), hence compactness and metrizability (and first-countability) of `ProbabilityMeasure S` in the weak topology.
  - Takes a cluster point `ν` of `avg` and recursively selects a strictly increasing sequence `k : ℕ → ℕ` inside the `1/(n+1)`-balls around `ν`, supplying `∃ ν : ProbabilityMeasure S, cluster ν` with `StrictMono k` and `Tendsto (fun n ↦ avg (k n)) atTop (𝓝 ν)`.
- **Step 4 (Check every subsequential limit):**
  - Takes arbitrary witnesses `ν`, `k` with `StrictMono k` and `Tendsto (fun n ↦ avg (k n)) atTop (𝓝 ν)`, and passes to `FiniteMeasure S` via `ProbabilityMeasure.toFiniteMeasure` (continuous in the weak topology since both use bounded continuous tests).
  - Exact interface match with `GE-S2-weak` (`GrassmannianYangyang.weakLimitsInvariant`): all typeclasses on `B` and `M` in `admissibleClusters` cover `weakLimitsInvariant`; instantiating `r := g`, `g := g`, `a := fun _ ↦ g` (`tendsto_const_nhds`) applies directly.
  - Correctly uses `g.radial_self` (`Radial.lean:111`, transitively imported via `WeakLimits.lean`) to identify `(radial g g).conjFlow (geodesicFlow g) t` with `geodesicFlow g t`.
  - Step 1 provides the finite-measure flow- and reversal-invariance hypotheses for `avg (k n)`, and `weakLimitsInvariant` yields both invariances for `ν.toFiniteMeasure`, hence for `ν` after identifying underlying measures.
  - The first conjunct of `weakLimitsInvariant` yields `(avg (k n)).toFiniteMeasure.map (baseProjection g) → ν.toFiniteMeasure.map (baseProjection g)`. Since `StrictMono k` gives `Tendsto k atTop atTop`, Step 2 yields `(areaProbability g).toFiniteMeasure` as a limit of the same sequence. Uniqueness of weak limits in the Hausdorff space `FiniteMeasure M` identifies `ν.map (baseProjection g) = areaProbability g`, completing the three fields of `IsAdmissible` (`ν ∈ admissible g`).
- **Lean correspondence & reuse-map citations:**
  - Verified all three cited declarations at commit `836d63c`:
    - `GrassmannianEquidistribution.cumulative_invariant` at `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Cumulative.lean:32` — exact match, directly specializable.
    - `GrassmannianEquidistribution.exists_admissible_cluster` at `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:57` — exact match, apt template to adapt from `MapClusterPt` to `StrictMono` subsequences.
    - `GrassmannianEquidistribution.admissible_of_mapClusterPt` at `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean:37` — exact match, apt template to adapt using `GE-S2-weak`.
- **Open issues:** Empty, which is appropriate; no source gaps or unresolved reductions exist in this expansion.

No defects found. The expansion is mathematically sound, aligns exactly with `GE-S2-weak` and all `GE-D1-*` frozen interfaces, and is detailed enough for a worker to write a Lean sketch without consulting the paper.

## What Was Not Checked

- Lean provider implementation, sketch compilation, full Lake build, and axiom/dependency audits (`--lean`, `--deep`, `lake build`) — out of scope for an `expansion` review on a shared checkout.
- The provider proof of `GE-S2-weak` (already audited; only its frozen Lean interface and statement were checked for exactness of application).
