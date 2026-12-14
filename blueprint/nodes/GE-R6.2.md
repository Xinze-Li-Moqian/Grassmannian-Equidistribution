---
id: GE-R6.2
kind: remark
status: audited
source: "§6 rem:torus (overleaf/sections/06-conclusion.tex:16) · overleaf/sections/06-conclusion.tex:16-19 · paper/sections/06-conclusion.tex:130-140"
package: special
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D4-chi, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S6-parallel, GE-D1-base, GE-D1-flow, GE-D1-normal, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.torusCounterexample
lean_module: GrassmannianYangyang.Frozen.Paper.TorusCounterexample
lean_fingerprint: n1:000000003c248652
provider_target: GrassmannianYangyang.Provider.torusCounterexample
provider_module: GrassmannianYangyang.Provider.Paper.TorusCounterexample
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-R6.2: Remark 6.2 · Flat torus

## Statement

On a flat torus $(M,g)$, there exists $\mu\in\mathcal P_g$
with $\mu\ne \mathfrak{m}_{g}$.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Extract the counterexample from the parallel-direction construction of paper/sections/06-conclusion.tex:130–134. GrassmannianEquidistribution.SmoothMetric.admissible and GrassmannianEquidistribution.SmoothMetric.liouville identify the two predicates to compare, with the actual witness supplied by GE-S6-parallel.

### Step 1: Obtain the probability for the fixed flat metric

Justification: Pass the orientability witness, zero Euler characteristic and pointwise zero scalar curvature to [GE-S6-parallel](GE-S6-parallel.md) at the given metric. Choose its continuous parallel section and then the probability supplied after the section and flow identities.

### Step 2: Retain both required properties

Justification: The first two conjuncts for this same probability give admissibility and inequality to Liouville probability. Introduce it as the existential witness and pair those conjuncts. The additional integral identity describes the witness but imposes no further condition on the conclusion.

## Lean correspondence

The provider applies the frozen construction `GrassmannianYangyang.parallelLaw` to the given metric, orientability witness, zero Euler characteristic, and zero scalar curvature. It keeps the same probability from that construction together with its admissibility and inequality to Liouville. These predicates use the frozen project definitions corresponding to `GrassmannianEquidistribution.SmoothMetric.admissible` and `GrassmannianEquidistribution.SmoothMetric.liouville`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_9540dcaf6b52 | scope: statement | verdict: pass | campaign/reviews/special-rigidity-statement-v1.md
- 2026-12-14 | reviewer: ctx_527e1f571272 | scope: acceptance | verdict: pass | campaign/reviews/special-r62-acceptance-v1.md
