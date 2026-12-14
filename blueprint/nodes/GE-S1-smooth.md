---
id: GE-S1-smooth
kind: step
status: audited
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:61-64 · paper/sections/01-introduction.tex:55-59"
package: main
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-base, GE-D1-normal, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.extendTests
lean_module: GrassmannianYangyang.Frozen.Paper.ExtendTests
provider_target: GrassmannianYangyang.Provider.extendTests
provider_module: GrassmannianYangyang.Provider.Paper.ExtendTests
layer: paper
lean_fingerprint: n1:000000003c432751
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S1-smooth: Smooth tests suffice on the base

## Statement

Uniform approximation extends convergence on all smooth base tests to all continuous real tests, since each cumulative measure has mass one.

For each fixed sequence convergence for all smooth real tests implies convergence for all continuous real tests to normalized area.

## Conventions

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-base](GE-D1-base.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Use paper/sections/01-introduction.tex:55–59. Rewrite `GrassmannianEquidistribution.baseEquidistributed_of_smooth_tests` with the geodesic flow, footpoint projection and normalized area. Reversal fixes the footpoint, so the projected average in that argument equals the given time average. The estimates below apply directly to its interval integrals.

### Step 1: Bound every averaging functional by the uniform norm

Justification: Let Aₙ(f) denote the displayed quotient and Dₙ the sum of the marked periods for j=0,…,n. This finite index set contains zero and each period is positive, so Dₙ>0. For continuous real f and h all orbit integrals exist by continuity. If |f−h|≤δ everywhere, the difference of the jth integrals has absolute value at most δTⱼ. Sum and divide by Dₙ to get |Aₙ(f)−Aₙ(h)|≤δ for every n. The normalized area integrals differ by at most δ as well since that measure has mass one.

### Step 2: Choose one smooth test independent of n

Justification: Fix a continuous real f and ε>0. Around each x take an open neighborhood where |f(y)−f(x)|<ε/3. Choose a finite subcover by compactness and a subordinate smooth partition of unity on the smooth surface. The sum of the partition functions multiplied by the corresponding center values is a smooth real h. At each y the contributing weights are nonnegative and sum to one, so |h(y)−f(y)|≤ε/3.

### Step 3: Pass to all continuous tests

Justification: Apply the hypothesis to this h and its smoothness proof. Eventually Aₙ(h) differs from the normalized area integral of h by less than ε/3. The two estimates in Step 1 and the triangle inequality make the corresponding discrepancy for f strictly less than ε. This gives convergence for each continuous test on the original sequence, exactly ProjectedEquidistributed.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.baseEquidistributed_of_smooth_tests` from `formalization/GrassmannianEquidistribution/Paper/Section02/SmoothTests/Proof.lean:60` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_50421e8a8b40 | scope: statement | verdict: pass | campaign/reviews/main-pair-statement-v1.md
- 2026-12-14 | reviewer: ctx_eb902451950c | scope: acceptance | verdict: pass | campaign/reviews/main-smooth-acceptance-v1.md
