---
id: GE-S1-generic
kind: step
status: accepted
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/01-introduction.tex:5-8 · paper/sections/03-conjugate-points.tex:209-215 · paper/sections/06-conclusion.tex:19-23"
package: main
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-base, GE-D1-normal, GE-D1-sphere]
proof_inputs: [GE-X-liStaffa, GE-S1-smooth, GE-S1-curves]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.genericBase
lean_module: GrassmannianYangyang.Frozen.Paper.GenericBase
lean_fingerprint: n1:000000000df51019
provider_target: GrassmannianYangyang.Provider.genericBase
provider_module: GrassmannianYangyang.Provider.Paper.GenericBase
layer: paper
---

# GE-S1-generic: Generic base sequence for continuous tests

## Statement

On a residual set of smooth metrics on M a single sequence is base-equidistributed.

For each metric in this residual set the same sequence works simultaneously for every continuous real base test with limit ∫f dA_g/A_g.

## Conventions

Choose the sequence once after choosing the metric, before any test. Arclength parametrization keeps each full traversal, including powers and repetitions. Uniform approximation costs at most twice the supremum error independently of k because both normalized laws have mass one (Li–Staffa Thm. 1.1 pp. 1–2, paper/sections/01-introduction.tex:47–59 and paper/sections/06-conclusion.tex:18–23).

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-base](GE-D1-base.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Rewrite `GrassmannianEquidistribution.generic_base_of_liStaffa` and adapt its specialization `ExternalInputs.generic_base` using Li–Staffa Theorem 1.1, paper/sections/01-introduction.tex:47–59 and paper/sections/06-conclusion.tex:18–23. Keep the existential choice inside the residual quantifier and outside the test quantifier.

### Step 1: Select one sequence for each metric in the residual set

Justification: Connectedness supplies nonemptiness. Apply [GE-X-liStaffa](GE-X-liStaffa.md) on the closed smooth surface of real dimension two. By monotonicity of the residual filter it suffices to fix any metric h satisfying that conclusion. Choose its sequence a of marked orbits together with the convergence assertion for all smooth real tests.

### Step 2: Identify the normalization

Justification: [GE-S1-curves](GE-S1-curves.md) applied to a(j) identifies its projected flow trajectory with a closed unit-speed geodesic whose length is the marked period Tⱼ. The integral against arclength along that traversal equals the integral of the base pullback over [0,Tⱼ]. Thus the cited length averages through n+1 terms retain every repetition and the full period of each power. The frozen Li–Staffa input already expresses this identification in time coordinates with index set range(n+1) and normalized area as the limit, so retain a unchanged.

### Step 3: Extend the tests at the fixed metric

Justification: Apply [GE-S1-smooth](GE-S1-smooth.md) to h and a with the simultaneous smooth-test convergence. This gives ProjectedEquidistributed for all continuous real base tests on the same a. Return a as the witness for h. Since this implication holds at each metric of the original residual set, the target follows without any intersection indexed by tests.

## Lean correspondence

The provider uses residual-filter monotonicity on the frozen Li–Staffa result and applies GE-S1-smooth to its marked sequence at each metric. GE-S1-curves explains the normalization already present in the cited input. The Lean proof needs no second conversion of the traversals or periods.

- Adapt `GrassmannianEquidistribution.generic_base_of_liStaffa` from `formalization/GrassmannianEquidistribution/Paper/External/LiStaffa.lean:46` at `836d63c`.
- Adapt `ExternalInputs.generic_base` from `formalization/ExternalInputs/Applications.lean:37` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_f8ea137ea341 | scope: statement | verdict: pass | campaign/reviews/priority-statement-v1.md
- 2026-12-14 | reviewer: ctx_384d641c99ae | scope: acceptance | verdict: pass | campaign/reviews/main-generic-acceptance-v1.md
