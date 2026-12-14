# Support · GE-S3-hit expansion review (v1)

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_b8c89b3df830`, Dispatch `ctx_df433d640929`, session `orca_session_id:0341ce1b-7d89-487e-9ae9-dd49f1d449e6`, terminal `structworker_eb71202f-f175-48e6-9835-7df6b0fecb79`. Authored nothing in `support`.

## Per-node verdict

- `GE-S3-hit` (`GrassmannianYangyang.conjugateHit`): **PASS**

## Candidate receipt and mechanical checks

Candidate commit and node blob (matches working tree prior to appending the Review log line; `git diff 14ab8f2a5f0a410f4493c9f4a0a6b30e9a09a930 -- blueprint/nodes/GE-S3-hit.md` was empty):

```
commit 14ab8f2a5f0a410f4493c9f4a0a6b30e9a09a930
sha256 12304a8351b72daea34c0127eb7e859638c1dcd3d129fa5323185c89a0073c1e  blueprint/nodes/GE-S3-hit.md
(computed by: campaign_ops.py receipt-hashes --commit 14ab8f2a5f0a410f4493c9f4a0a6b30e9a09a930 blueprint/nodes/GE-S3-hit.md)
```

- Proof layout check (`check_blueprint.py --proof-layout GE-S3-hit`):
  `ok GE-S3-hit: Proof layout as the sketch gate requires` (exit 0).
- Name resolution check (`check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-hit.md ../campaign/reviews/support-first-statement-v1.md` from `formalization_Yangyang`):
  `OK ../blueprint/nodes/GE-S3-hit.md: 5 name(s) resolved, 0 unresolved`
  `OK ../campaign/reviews/support-first-statement-v1.md: 12 name(s) resolved, 0 unresolved`
  `OK check-names: 2 file(s), 17 distinct name(s), 17 found in sources, 0 by Lean probe, 0 unresolved` (exit 0).
- Elaborated Lean statements inspected via `check_blueprint.py --root ../blueprint --review` for `GE-S3-hit`, `GE-L2.3`, `GE-D1-orbit`, `GE-D2-index`, `GE-D1-sym`, `GE-D1-jacobi`, and direct source inspection of the frozen abbreviations `SmoothMetric.lean`, `UnitSphere.lean`, `BaseProjection.lean`, `GeodesicFlow.lean`, `Reversal.lean`, plus `NormalIndex.lean`, `ConjugateHit.lean`, `IndexCriterion.lean`, and library files `Orbital.lean`, `WeightedProbability.lean`, `Cumulative.lean`, `SmoothMetric.lean`, `Invariance.lean`.

## Finding-by-finding review (`GE-S3-hit`)

### 1. Alignment with source and frozen statement

- Source passage `paper/sections/03-conjugate-points.tex:74-80` (proof of `cor:negative`) argues by contrapositive that if no closed orbit meets the open conjugate-point set $U$, then the length-weighted averages of the symmetrized orbital probabilities are supported in the closed complement $U^c$, and any weak subsequential limit inherits the same support restriction.
- Frozen statement `GrassmannianYangyang.conjugateHit` (fingerprint `n1:0000000008adf1ed`) takes `g : SmoothMetric B M`, `μ : ProbabilityMeasure (UnitSphere g)`, `γ : ℕ → MarkedOrbit g`, a `StrictMono` subsequence `k` with `avg (k n) → μ` where `avg` is `weightedProbability (Finset.range (n+1)) (fun i ↦ (γ i).period) ... (fun i ↦ symmetrizedOrbit (reversal g) (γ i))` (definitionally equal to `GrassmannianEquidistribution.cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit g.reverse (γ j))`), and `z ∈ (μ : Measure S).support` with `HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))`, and concludes `∃ n, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point))`.
- The expanded proof unpacks the source's compressed support-restriction claim into three complete steps with no unrecorded source gaps.

### 2. Step-by-step mathematical and Lean-input verification

- **Step 1 (Turn the subsequence into a cluster point).**
  - Cites `GE-L2.3` (`GrassmannianYangyang.indexCriterion`) for openness and flow invariance of `U = {w : UnitSphere g | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t w))}`. Verified against the elaborated type of `indexCriterion`: its third conjunct states exactly `IsOpen {z : UnitSphere g | conjugate g z} ∧ ∀ (z : UnitSphere g) (t : ℝ), conjugate g (geodesicFlow g t z) ↔ conjugate g z`, under the exact same typeclass hypotheses on `B` and `M` as `conjugateHit`.
  - Converts `StrictMono k` (`k n → ∞`) and `Tendsto (fun n ↦ avg (k n)) atTop (𝓝 μ)` to `MapClusterPt μ atTop avg`. Mathematically exact and directly supplies the `MapClusterPt` hypothesis of `orbit_hits_open_of_cluster_support`.

- **Step 2 (Find a contributing traversal).**
  - Uses compactness and Hausdorffness (indeed metrizability) of `UnitSphere g` (`g.sphere_compact`, `T2Space`, `SecondCountableTopology`) to construct continuous `f : C(UnitSphere g, ℝ)` with `0 ≤ f ≤ 1`, `f z = 1`, and `f = 0` on the closed complement `Uᶜ` (Urysohn's lemma).
  - Deduces `∫ f dμ > 0` from `z ∈ supp μ` and the open neighborhood `{f > 1/2}` of `z`, then uses weak continuity of integration against `f` (on compact `UnitSphere g`) together with Step 1's `MapClusterPt` to obtain `N` with `∫ f d(avg N) > 0`.
  - Correctly expands `∫ f d(avg N)`: the denominator is the positive sum of periods `∑ j ≤ N, (γ j).period`, and each numerator term `(γ j).period * ∫ f d(symmetrizedOrbit (reversal g) (γ j))` simplifies by cancellation of `(γ j).period` to half the sum of the time integrals of `f` along `t ↦ φ_t(γ_j.point)` and `t ↦ ι(φ_t(γ_j.point))` over `[0, (γ j).period]` (verified against `integral_weightedProbability` / `integral_cumulative` and `integral_symmetrizedOrbit`).
  - Concludes by contrapositive that there exist `j` (with `j ≤ N`) and `t` such that `w = φ_t(γ_j.point) ∈ U` or `ι w ∈ U`.

- **Step 3 (Remove reversal and move to the marked point).**
  - Correctly notes that `GE-L2.3` (`indexCriterion`) does not directly state reversal invariance, and proves it explicitly from `indexCriterion`'s first conjunct (`conjugate g z ↔ negative g z`) and the frozen definition `GE-D2-index` (`normalIndex`):
    - If `ι w ∈ U`, `indexCriterion.1` yields `b ∈ C_c^∞(ℝ)` with `normalIndex g (reversal g w) b < 0`.
    - `baseProjection g (geodesicFlow g s (reversal g w)) = baseProjection g (geodesicFlow g (-s) w)` follows from `g.flow_reverse` and `g.base_reverse` (since `geodesicFlow`, `reversal`, `baseProjection` are transparent `abbrev`s for `g.flow`, `g.reverse`, `g.base`).
    - Reflecting `s ↦ b (-s)` preserves `ContDiff ℝ ∞` and `HasCompactSupport`, satisfies `(deriv (fun s ↦ b (-s)) s)^2 = (deriv b (-s))^2`, and by change of variables `s ↦ -s` (`integral_neg_eq_self`) gives `normalIndex g w (fun s ↦ b (-s)) = normalIndex g (reversal g w) b < 0`.
    - Applying the converse direction of `indexCriterion.1` puts `w ∈ U`.
  - Finally, applying the flow invariance from Step 1 (`(indexCriterion.2.2.1 g).2`) moves `w = φ_t(γ_j.point) ∈ U` to `(γ_j).point ∈ U`.

### 3. Reuse-map / Lean correspondence citations

- `GrassmannianEquidistribution.orbit_hits_open_of_cluster_support` at `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:30` at `836d63c`: verified at exact line 30 (and unchanged in the working tree). Directly applicable after converting `cluster μ` to `MapClusterPt` because `avg` is definitionally `cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit g.reverse (γ j))`.
- `GrassmannianEquidistribution.corollary32_of_support` at `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean:35` at `836d63c`: verified at exact line 35 (and unchanged in the working tree). Appropriately marked "Adapt", since the existing theorem takes `External.MorseIndex B M`, `ProjectedEquidistributed`, and support inclusion, whereas `conjugateHit` takes `cluster μ` and `z ∈ supp μ ∩ U` directly and gets openness, flow invariance, and the index equivalence from frozen `GE-L2.3` (conditional on `GE-X-morseIndex`).
- The expansion is self-contained and detailed enough for a worker to write the Lean sketch and proof directly without consulting the paper.

No defects found.

## What was not checked

- No Lean sketch, provider proof, or axiom closure exists or was compiled for `GE-S3-hit` (scope is `expansion` before the sketch; `ConjugateHit.lean` remains a frozen stub `by sorry`).
- `check_blueprint.py --review` was run on `GE-S3-hit`, `GE-L2.3`, `GE-D1-orbit`, `GE-D2-index`, `GE-D1-sym`, and `GE-D1-jacobi`; the remaining five audited geometry `abbrev`s (`GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-reverse`) were verified directly from their frozen `.lean` source files and blueprint nodes.
- No commits were made and no builds under `formalization/` or `formalization_Yangyang/` were run.
