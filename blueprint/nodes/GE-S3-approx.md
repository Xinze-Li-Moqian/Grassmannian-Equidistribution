---
id: GE-S3-approx
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:306-322"
package: density
statement_inputs: [GE-D1-metric, GE-D2-cover, GE-D1-sphere]
proof_inputs: [GE-X-whitneyApproximation]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticApproximation
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticApproximation
lean_fingerprint: n1:00000000920e3828
---

# GE-S3-approx: Approximate in the chosen finite orders

## Statement

Inside any smooth neighborhood choose finite derivative controls, approximate symmetric coefficient functions analytically and preserve positivity. The pullback to the orientation cover is analytic in its lifted atlas.

For each finite r≥2 and each Cʳ neighborhood of the starting smooth metric there is an analytic metric in it, with analytic pullback to the orientation cover.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:306–322).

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
Approximate the coefficients for $j\le k$ in $C^r$ by analytic
functions \cite[Section~8, Theorem~2(a),(d)]{Whitney} and extend by
symmetry. For a sufficiently close approximation the resulting tensor
$g$ is positive definite and lies in the ball. Its pullback, when
needed, is analytic in the lifted atlas.
~~~

Use [GE-S3-model](GE-S3-model.md), [GE-X-whitneyApproximation](GE-X-whitneyApproximation.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:306-322.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.analytic_metric_density` from `formalization/GrassmannianEquidistribution/Paper/External/Whitney.lean:54` at `836d63c`.
- Import `GrassmannianEquidistribution.proposition35_on_analytic_model` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Approximation.lean:56` at `836d63c`.

## Open issues

- [doubt] The registered Whitney approximation needs an analytic Euclidean embedding of the same analytic atlas being approximated. The frozen model theorem supplies a potentially different analytic manifold and a smooth diffeomorphism, which does not transport analyticity to the already fixed atlas. The proposed v2 takes the analytic embedding and injective tangent derivative as explicit data supplied by the model choice at Proposition 3.5.

## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
