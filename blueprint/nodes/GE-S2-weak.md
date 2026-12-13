---
id: GE-S2-weak
kind: step
status: statement-frozen
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:23-27 · paper/sections/02-preliminaries.tex:14-24"
package: measures
statement_inputs: [GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D2-radial, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-cont]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.weakLimitsInvariant
lean_module: GrassmannianYangyang.Frozen.Paper.WeakLimits
lean_fingerprint: n1:0000000042f8a0f9
---

# GE-S2-weak: Projection and invariance under weak limits

## Statement

For smooth gⱼ→g, a weak limit of finite measures preserves each of the two invariances when the approximants satisfy it. Footpoint projections converge weakly. Use uniform convergence on the reference bundle at each fixed time.

Explicitly, if ν_j ⇀ ν on Y then π∗ν_j ⇀ π∗ν, and invariance passes separately for ι and the flows at every t∈ℝ.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse](GE-D1-reverse.md), [GE-D1-base](GE-D1-base.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Masses are bounded by testing 1. For each fixed time, smooth convergence of generators on compact Y gives uniform convergence of flows, so composing a continuous test changes its integral by at most the uniform error times bounded mass. Apply weak convergence to the limiting test. Projection and reversal are fixed.

The source argument is located at paper/sections/02-preliminaries.tex:14-24.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.weakLimitsInvariant` in `GrassmannianYangyang.Frozen.Paper.WeakLimits`. Strict library implementation, with footpoint projection unconditional and geodesic-flow invariance and reversal invariance separated as independent implications.

- Import `GrassmannianEquidistribution.weak_limits_invariant` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.weak_limit_varying_metric` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:106` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.continuous_radial_time` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean:67` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
