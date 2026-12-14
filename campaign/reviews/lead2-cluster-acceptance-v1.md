# Acceptance review: GE-S3-cluster (support) — v1

- Reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance; Dispatch `ctx_fc6984a835ed`, Task `task_1a6d33282c3b`, Orca session `a46117f5-701d-4980-b824-f04469722880`. Not an author or contributor of the package.
- Candidate: `0bd872c97fe226ecd4fc5a94b18f85381d6f1b6a` (formalize-thm11). The integration manifest is at `163553b59935d091a806c205a468440df1bc180a`.
- Date: 2026-12-14

## Verdict

| Node | Verdict |
| --- | --- |
| GE-S3-cluster | **PASS** (unconditional: the manifest's `conditional_on` is `{}` and `--lean` reports `proved` with no stub list) |

## Hashes (committed blobs)

From `campaign_ops.py receipt-hashes --commit 0bd872c97fe226ecd4fc5a94b18f85381d6f1b6a ...`:

```
sha256 0ad3c2a0716a1ce981d3f59a3555c3ff70af053dcc228bdebe77af95e145d27c  blueprint/nodes/GE-S3-cluster.md
sha256 dc66ca389c60dd564325029acf610b04d6f969ae0acd09296798a5f5e9a8e699  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AdmissibleClusters.lean
sha256 82cf5e9a4b30cdc96a0525cf686994d7f660878efe6f9fa00232d699ee56ca68  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AdmissibleClusters.lean
sha256 6d708a3d6f254243a59b73eef8179d9fad02bc33b588b76c7d77ed78e97dacd8  campaign/reviews/lead2-cluster-integration-v1.json
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
```

## Commands executed

- From `formalization_Yangyang/`: `check_blueprint.py --root ../blueprint --lean GE-S3-cluster` returned `OK   GE-S3-cluster: proved`. The only other output was the unrelated `WARN constitutional launch` lines. Run from the repository root with `--root blueprint`, the same command reports "module file(s) not found", because it resolves modules relative to the current directory. That is how the tool is invoked, not a finding.
- `check_blueprint.py --root blueprint --check-names campaign/reviews/lead2-cluster-integration-v1.json` returned `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.

## Findings

### 1. Source fidelity of the statement: PASS
- Source: cor:negative proof (03-conjugate-points.tex:74-81) and the proof of the main theorem (lines 347-356, eq:averages). In both places a weak subsequential limit of the length-weighted averages of η_{γ_j} is shown to be flow- and reversal-invariant and to project to normalized area. That is membership in P_g.
- Hypothesis: the paper defines "base-equidistributed" (01-introduction.tex:55-56) as eq:grassmannian for tests depending only on x, with the normalized area integral on the right. `GrassmannianEquidistribution.ProjectedEquidistributed γ (baseProjection g) (areaProbability g)` (Projected.lean:23) states that, for every H ∈ C(M,ℝ), (Σ_{j≤n} ∫_0^{T_j} H(π φ_t z_j) dt)/(Σ_{j≤n} T_j) tends to ∫ H d(area). That is the same length-weighted cumulative statement, with indices starting at 0 instead of 1, which does not matter.
- Averages: `weightedProbability (range (n+1)) period … (symmetrizedOrbit (reversal g) (γ i))` has weights ofReal(T_i/ΣT_j) on η_i = midpoint(orbitProbability, its reversal pushforward). This is exactly eq:averages.
- Conclusion: (∃ν, cluster ν) ∧ ∀ν, cluster ν → ν ∈ admissible g, where cluster means the limit along some StrictMono subsequence. The source's "weak subsequential limit" says the same. The existence conjunct is supplied by compactness of the probability space, which the source uses implicitly ("Compactness gives…").
- `admissible g` unfolds to `IsAdmissible` (Admissible.lean:24-32): flow invariance at every real t, reversal invariance, and `map π = area`. These are the three conditions of eq:conditions. The node's two prose sentences match the Lean statement.

### 2. Freeze ordering and history: PASS
- The frozen file was created in `efb52328b` (2026-12-13 19:48, with `by sorry`). The freeze was `83dcc9cc3` (2026-12-13 20:30), after the statement review in `1f0716c6e`.
- Since the freeze, `git diff 83dcc9cc3 0bd872c97` of the frozen file shows only two changes: an added `import GrassmannianYangyang.Provider.Paper.AdmissibleClusters`, and `by sorry` replaced by `Provider.admissibleClusters g γ he`. The statement text is unchanged.
- The provider file first appears in `96f4e01f4` (2026-12-14 05:11), which is after the freeze. It did not exist at `efb52328b`. No provider or helper code predates the freeze.

### 3. Proof inputs state the cases used: PASS
- GE-S2-weak (`weakLimitsInvariant`) is applied with r = g, the constant sequence a = fun _ ↦ g (`tendsto_const_nhds`), and finite-measure convergence obtained from `ProbabilityMeasure.tendsto_nhds_iff_toFiniteMeasure_tendsto_nhds`. All three conjuncts are used: projection convergence, flow invariance (under `(radial g g).conjFlow`) and reversal invariance. These are exactly the cases the frozen statement provides.
- GE-D2-radial: `radial_self_conjFlow` reduces the conjugated flow to `geodesicFlow g` using `g.radial_self` (Radial.lean:111, a proved theorem, not an assumption). This matches node Step 4: "radial normalization from g to itself fixes unit vectors".
- Step 1 uses library lemmas `symmetrizedOrbit_flow` / `symmetrizedOrbit_reversal` with `g.flow_reverse` (SmoothMetric.lean:108) and `g.reverse_involutive` (:49), and uses `map_weightedProbability`. These match the node's justification: φ_r ι = ι φ_{−r}, ι² = id, and linearity.
- Step 2 uses `period_mul_integral_projection` with `g.base_reverse` (`rfl`, :53). This is the cancellation of period weights and the agreement of the two halves under π∘ι = π described in the node.
- Step 3 uses `isCompact_univ.tendsto_subseq` on `ProbabilityMeasure (UnitSphere g)`. Compactness and sequential compactness come from Prokhorov / metrizability imports. This matches the node.
- Step 4 identifies the base marginal with `tendsto_nhds_unique`. It composes the full-sequence projection limit with `hk.tendsto_atTop` and uses a local `MetricSpace M` from `metrizableSpaceMetric` for the Hausdorff property. This is sound.

### 4. Mathematical route: PASS
The route follows the source: invariance before the limit, then the projected limit from base equidistribution, then compactness, then passage to the limit by the closed-graph lemma GE-S2-weak. I found no gap. The extra existence conjunct is a correct use of compactness.

### 5. API and clarity
- No blocking findings. The `let avg` / `let cluster` form of the frozen statement is readable. The private `cumulativeAvg` matches the `avg` in the statement by `rfl`, since the term in the provider is unfolded identically.
- Nit (not blocking, no action required for acceptance): the node's Conventions paragraph starting "Let μ∈P_g be an invariant… In oriented charts F has constant coefficient 1…" is package boilerplate that this node does not use. A later blueprint cleanup could trim it.
- Nit: the node's "Lean correspondence" names `admissible_of_mapClusterPt` and `exists_admissible_cluster` as adaptation sources. The provider does not call them: it re-derives the result through GE-S2-weak. The node does disclose this ("Adapt them… using GE-S2-weak"), so this is consistent.

## Not checked
- I did not rebuild or compile anything. I rely on the integration manifest (PASS, build true) and on the `--lean` `proved` line above.
- I did not run the axiom check (remote_verify.py / full build). It remains the coordinator's milestone check.
- I did not review the frozen bodies of the D1/D2/S2 inputs beyond the declarations and lemmas cited above. Those inputs are audited.
- I did not review the other support nodes (GE-C3.2, GE-L3.1, GE-S3-J, GE-S3-cover, GE-S3-gap, GE-S3-hit, GE-S3-regular, GE-S3-sign). They are outside this target.
