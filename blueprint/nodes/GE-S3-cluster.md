---
id: GE-S3-cluster
kind: step
status: scaffold
source: "§3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · paper/sections/03-conjugate-points.tex:74-81 · paper/sections/03-conjugate-points.tex:347-356"
package: support
statement_inputs: [GE-D1-sym, GE-D1-projected, GE-D1-admissible, GE-D1-normal, GE-D1-metric]
proof_inputs: [GE-S2-weak]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-cluster: Admissible cluster of cumulative laws

## Statement

For a base-equidistributed sequence the period-weighted averages of the symmetrized probabilities have an admissible cluster point and every cluster is admissible.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-normal](GE-D1-normal.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S2-weak](GE-S2-weak.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:347-356.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.cumulative_invariant` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Cumulative.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.exists_admissible_cluster` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:57` at `836d63c`.
- Import `GrassmannianEquidistribution.admissible_of_mapClusterPt` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean:37` at `836d63c`.

## Open issues



## Review log
