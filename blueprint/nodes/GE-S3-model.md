---
id: GE-S3-model
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:306-313"
package: density
statement_inputs: [GE-D1-metric]
proof_inputs: [GE-X-whitneyEmbedding, GE-X-whitneyApproximation]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticModel
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticModel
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

Outline. Reference argument (paper/sections/03-conjugate-points.tex:306–317).

~~~tex
Since $M$ is compact, a basic smooth neighborhood imposes only
finitely many derivative bounds. Choose a finite $r\ge2$ and a $C^r$
ball about $g_0$ small enough for the preceding persistence and with
all its smooth metrics in $\mathcal U$. By Whitney
\cite[Section~8, Theorem~1]{Whitney} choose a compatible analytic
structure and analytic embedding $\iota:M\hookrightarrow\mathbb R^N$.
Identify $T_xM$ with its image and let $P_x$ be orthogonal projection
onto it. Since $v=\sum_j d\iota_j(v)P_xe_j$ for a tangent vector $v$,
\[
 g_0=\sum_{j,k}a_{jk}\,d\iota_j\otimes d\iota_k,\qquad
 a_{jk}(x)=g_0(P_xe_j,P_xe_k).
\]
~~~

Use [GE-X-whitneyEmbedding](GE-X-whitneyEmbedding.md), [GE-X-whitneyApproximation](GE-X-whitneyApproximation.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:306-313.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.exists_analytic_model` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/AnalyticModel.lean:26` at `836d63c`.
- Import `GrassmannianEquidistribution.density_of_analytic_models` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Density.lean:30` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
