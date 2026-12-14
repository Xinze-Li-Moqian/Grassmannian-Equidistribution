---
id: GE-S4-diverge
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:91-99 · audit/CLOSING_LEMMA.md:198-199"
package: currents
statement_inputs: [GE-D1-region, GE-D4-current, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S4-track, GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: research
variant: project
ml: []
lean_target: GrassmannianYangyang.intersectingLinesDisjointEndpoints
lean_module: GrassmannianYangyang.Frozen.Paper.IntersectingLinesDisjointEndpoints
lean_fingerprint: n1:0000000007e8895b
---

# GE-S4-diverge: Intersecting lifts have disjoint endpoints

## Statement

A shared endpoint forces bounded equal-time distance for two rays from the intersection, contradicting divergence of distinct rays on the simply connected cover.

For every g∈N the two endpoint sets of distinct intersecting lifted lines are disjoint.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-region](GE-D1-region.md), [GE-D4-current](GE-D4-current.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:91–102).

~~~tex
Two distinct lifted $g$-lines meet at most once, by uniqueness of
segments, and a meeting is transverse by uniqueness of initial data.
Intersecting lines have no common ideal endpoint. Otherwise the two
rays from their intersection to that endpoint would be at bounded
Hausdorff distance by tracking, hence at bounded distance at equal
times by minimization and the triangle inequality. But by Green's
divergence theorem \cite{Green1954}, in the uniform form of
\cite[Proposition~A.1]{MR}, distinct rays from a point diverge.
Here we may pass to the orientation cover. Each line extends to a simple
arc in the closed disk. A crossing changes the side of the other
arc, and there can be no second crossing. The lines therefore cross
exactly when their endpoints alternate.
~~~

Follow audit/CLOSING_LEMMA.md III.G lines 198–199. In polar coordinates compare the radial Jacobi coefficient $j$ to the positive solution vanishing at time $-1$. The Wronskian makes $j^{-2}$ integrable on $[1,\infty)$. Bounded curvature and positivity at both neighboring times give $|j'|\le Cj$ there. A bounded subsequence would give disjoint intervals contradicting integrability. Along either angular arc between distinct rays, Fatou applied to $\inf_{r\ge R}j(r,\theta)$ now rules out connecting paths of bounded length far from the pole. GE-S4-track and GE-S4-min would give bounded equal-time distance for a shared endpoint.

## Lean correspondence

Candidate `GrassmannianYangyang.intersectingLinesDisjointEndpoints` fixes one auxiliary disk chart by the lifted Poincaré distance identity. Each path projects to the complete unit-speed flow for its own initial vector under the same metric. Distinctness is inequality of the two path ranges, so translations of parameter and orientation reversal represent the same actual line. Endpoints are the two ordered circle limits, and the conclusion compares the resulting unordered endpoint sets.

## Open issues

- [note] The direct polar-coordinate proof replaces Green and Mamani–Ruggiero.

## Review log
- 2026-12-13 | reviewer: ctx_db0dc52b99e9 | scope: statement | verdict: pass | campaign/reviews/currents-lifted-endpoints-statement-v1.md
