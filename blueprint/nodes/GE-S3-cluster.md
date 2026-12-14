---
id: GE-S3-cluster
kind: step
status: audited
source: "§3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · paper/sections/03-conjugate-points.tex:74-81 · paper/sections/03-conjugate-points.tex:347-356"
package: support
statement_inputs: [GE-D1-sym, GE-D1-projected, GE-D1-admissible, GE-D1-normal, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-orbit, GE-D1-reverse, GE-D1-flow]
proof_inputs: [GE-S2-weak, GE-D2-radial]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.admissibleClusters
lean_module: GrassmannianYangyang.Frozen.Paper.AdmissibleClusters
provider_target: GrassmannianYangyang.Provider.admissibleClusters
provider_module: GrassmannianYangyang.Provider.Paper.AdmissibleClusters
layer: paper
lean_fingerprint: n1:00000000e9d8de33
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-cluster: Admissible cluster of cumulative laws

## Statement

For a base-equidistributed sequence the period-weighted averages of the symmetrized probabilities have an admissible cluster point and every cluster is admissible.

For every base-equidistributed sequence and every weakly convergent subsequence of its symmetrized cumulative time laws, the limit belongs to P_g.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-normal](GE-D1-normal.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Follow paper/sections/03-conjugate-points.tex:74–81,347–356 up to admissibility. Rewrite `GrassmannianEquidistribution.cumulative_invariant` for the two symmetries and adapt `GrassmannianEquidistribution.exists_admissible_cluster` and `GrassmannianEquidistribution.admissible_of_mapClusterPt` to the specified subsequences.

### Step 1: Check the two symmetries before taking limits

Justification: For the jth marked trajectory let Tⱼ>0 be its period and λⱼ the image of dt/Tⱼ on [0,Tⱼ] under t↦φₜzⱼ. Its integral of a continuous test is unchanged by any flow time r because the test along the trajectory is Tⱼ-periodic and its integral over [r,r+Tⱼ] equals that over [0,Tⱼ]. Reversing initial velocity reverses geodesic time by uniqueness, so φᵣι=ιφ₋ᵣ. Hence ι_*λⱼ is also invariant. Since ι²=id, ηⱼ=(λⱼ+ι_*λⱼ)/2 is invariant under both operations. Set Aₙ=∑_{j=0}^n Tⱼ>0. The weighted probability avg(n)=∑_{j=0}^n Tⱼηⱼ/Aₙ inherits each invariance by linearity of pushforward on finite sums.

### Step 2: Compute the projected limit

Justification: For f continuous real on M the pullback f∘π is unchanged by ι. Thus ∫ f d(π_*avg(n)) is the sum of the integrals of f(πφₜzⱼ) from 0 to Tⱼ for j=0,…,n, divided by Aₙ. Indeed the period weight cancels each orbit normalization and the two halves agree. The hypothesis gives convergence to ∫ f d(areaProbability g) for each such f. This is weak convergence on the compact base.

### Step 3: Produce a subsequence in the required form

Justification: The unit bundle is compact metrizable by compactness of the base, compact circle fiber and second countable manifold topology. Its probability space in the weak topology is compact metrizable by compactness of probability laws on a compact metric space. Take a cluster point of the sequence there. Each ball of radius 1/(n+1) around it meets every tail, so recursively choose an index k(n) larger than the preceding one in that ball. This supplies the first conjunct with StrictMono k and weak convergence.

### Step 4: Check every subsequential limit

Justification: Now let ν and k be any witnesses of convergence as in the cluster definition. Forget the probability normalization to obtain convergence of finite measures, since the weak topology uses the same bounded continuous tests. Apply [GE-S2-weak](GE-S2-weak.md) with both reference and limit metric g and the constant sequence g. Radial normalization from g to itself fixes unit vectors, so the conjugated flow is the original one. Step 1 supplies the hypotheses for every time and index and for reversal. The resulting two map equalities give invariance of ν after identifying the underlying measures. The projected finite measures converge to π_*ν by the first clause of the same input. Strict increase implies k(n)→∞, so Step 2 gives normalized area as another limit. Uniqueness of weak limits identifies the base marginal. These three properties give ν∈P_g.

## Lean correspondence

Specialize `cumulative_invariant` directly. The two cluster results use `MapClusterPt`. Adapt them to strictly increasing subsequences, using [GE-S2-weak](GE-S2-weak.md) for the finite-measure limit passage.

Provider implementation: `GrassmannianYangyang.Provider.admissibleClusters` in `GrassmannianYangyang.Provider.Paper.AdmissibleClusters` follows Steps 1–4 directly on `GrassmannianEquidistribution.weightedProbability` and `GrassmannianYangyang.symmetrizedOrbit`: flow and reversal invariance via `GrassmannianEquidistribution.symmetrizedOrbit_flow`, `GrassmannianEquidistribution.symmetrizedOrbit_reversal`, and `GrassmannianEquidistribution.map_weightedProbability` (Step 1); base-projection weak convergence via `GrassmannianEquidistribution.period_mul_integral_projection` and `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto` (Step 2); subsequence extraction from compact metrizability of `ProbabilityMeasure` via `isCompact_univ.tendsto_subseq` (Step 3); and admissibility of every subsequential weak limit via `GrassmannianYangyang.weakLimitsInvariant` (`GE-S2-weak`) and `tendsto_nhds_unique` (Step 4).

- Import `GrassmannianEquidistribution.cumulative_invariant` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Cumulative.lean:32` at `836d63c`.
- Adapt `GrassmannianEquidistribution.exists_admissible_cluster` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:57` at `836d63c`.
- Adapt `GrassmannianEquidistribution.admissible_of_mapClusterPt` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean:37` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
- 2026-12-14 | reviewer: ctx_a1c95cc38488 | scope: expansion | verdict: pass | campaign/reviews/support-cluster-expansion-v1.md
- 2026-12-14 | reviewer: ctx_fc6984a835ed | scope: acceptance | verdict: pass | campaign/reviews/lead2-cluster-acceptance-v1.md
