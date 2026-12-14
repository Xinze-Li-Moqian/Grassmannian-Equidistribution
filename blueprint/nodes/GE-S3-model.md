---
id: GE-S3-model
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:306-313"
package: density
statement_inputs: [GE-D1-metric]
proof_inputs: [GE-X-whitneyEmbedding]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticModel
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticModel
provider_target: GrassmannianYangyang.Provider.analyticModel
provider_module: GrassmannianYangyang.Provider.Paper.AnalyticModel
layer: paper
lean_fingerprint: n1:00000000fd6d4a7e
---

# GE-S3-model: Compatible analytic model

## Statement

Choose a compatible real-analytic model with an analytic Euclidean embedding and transport the smooth metric problem to it.

For every compact smooth M one may fix a compatible analytic structure and analytic embedding into some finite-dimensional Euclidean space.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Take the smooth specialization of the registered Whitney embedding, retaining the analytic atlas, the smooth diffeomorphism, and the actual embedding with its injective differential.

### Step 1: Obtain an analytic model with explicit smooth comparison

Justification: Apply [GE-X-whitneyEmbedding](GE-X-whitneyEmbedding.md) to the given Hausdorff second-countable smooth manifold, with differentiability index $\infty$. Its inequalities $1\leq\infty$ and $\infty\leq\infty$ hold. Retain its model $N$ in the same universe, topology and chart atlas on $N$ with the original model vector space, analytic manifold instance on $N$, and the smooth diffeomorphism from $M$ to $N$. This diffeomorphism is the meaning of compatibility in the frozen target.

### Step 2: Keep the Euclidean embedding and its differential witnesses

Justification: Use $n=2\dim B+1$ and keep the exact map into the finite-dimensional Euclidean space from Step 1. Its topological embedding, analytic regularity in the displayed atlas, and pointwise injective manifold derivative are the three remaining conjuncts of the frozen interface. The model scope ends with these data. The approximation and positivity estimate at paper lines 312–322 are used in the subsequent approximation proof.

## Lean correspondence

Adapt the witness extraction in `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/AnalyticModel.lean:34`. The current target keeps the Euclidean witness and the full immersion and embedding data that the original construction consumed internally.

## Open issues
- [filled] The frozen model ends at the named Whitney embedding witnesses. The registered approximation input is unused in this proof, and the model selection is needed by the Proposition 3.5 consumer.

## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
- 2026-12-13 | reviewer: ctx_df98eff1c1fb | scope: expansion | verdict: pass | campaign/reviews/density-expansion-ports-v1.md
- 2026-12-13 | reviewer: ctx_5b05d362db7f | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v1.md
