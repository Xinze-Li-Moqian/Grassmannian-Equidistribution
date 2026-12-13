---
id: GE-S2-weak
kind: step
status: scaffold
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:23-27 · paper/sections/02-preliminaries.tex:14-24"
package: measures
statement_inputs: [GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D2-radial]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-weak: Projection and invariance under weak limits

## Statement

For smooth gⱼ→g, a weak limit of finite measures preserves each of the two invariances when the approximants satisfy it. Footpoint projections converge weakly. Use uniform convergence on the reference bundle at each fixed time.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse](GE-D1-reverse.md), [GE-D1-base](GE-D1-base.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. The source argument is located at paper/sections/02-preliminaries.tex:14-24. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.weak_limits_invariant` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.weak_limit_varying_metric` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:106` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.continuous_radial_time` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean:67` at `836d63c`.

## Open issues



## Review log
