---
id: GE-S3-cluster
kind: step
status: statement-frozen
source: "§3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · paper/sections/03-conjugate-points.tex:74-81 · paper/sections/03-conjugate-points.tex:347-356"
package: support
statement_inputs: [GE-D1-sym, GE-D1-projected, GE-D1-admissible, GE-D1-normal, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-orbit, GE-D1-reverse, GE-D1-flow]
proof_inputs: [GE-S2-weak]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.admissibleClusters
lean_module: GrassmannianYangyang.Frozen.Paper.AdmissibleClusters
lean_fingerprint: n1:00000000e9d8de33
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

Outline. For n≥0 use ∑_{j=0}^n T_j η_j divided by ∑_{j=0}^n T_j. This is a probability on the compact metrizable unit bundle, so there exists a weakly convergent subsequence. In any such limit test each fixed time and reversal against continuous functions, then test base pullbacks using base equidistribution. No countable restriction on time is needed (paper/sections/03-conjugate-points.tex:74–80).

Reference argument (paper/sections/03-conjugate-points.tex:74–81).

~~~tex
Otherwise the length-weighted averages of the probabilities
\eqref{eq:orbital} are supported on the closed set of directions
without conjugate points. A weak subsequential limit has the same
support restriction. It is invariant under the flow and reversal
and projects to normalized area, contradicting Lemma~\ref{lem:support}
since $g\in\mathcal C$.
~~~

Use [GE-S2-weak](GE-S2-weak.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:347-356.

## Lean correspondence

Specialize `cumulative_invariant` directly. The two cluster results use `MapClusterPt`. Adapt them to strictly increasing subsequences, using [GE-S2-weak](GE-S2-weak.md) for the finite-measure limit passage.

- Import `GrassmannianEquidistribution.cumulative_invariant` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Cumulative.lean:32` at `836d63c`.
- Adapt `GrassmannianEquidistribution.exists_admissible_cluster` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:57` at `836d63c`.
- Adapt `GrassmannianEquidistribution.admissible_of_mapClusterPt` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean:37` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
