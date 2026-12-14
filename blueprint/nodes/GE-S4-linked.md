---
id: GE-S4-linked
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:91-102"
package: currents
statement_inputs: [GE-D4-intersection, GE-D1-region, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-reverse, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-diverge, GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.linkedCrossingCriterion
lean_module: GrassmannianYangyang.Frozen.Paper.LinkedCrossingCriterion
lean_fingerprint: n1:000000009235c8d9
---

# GE-S4-linked: Linked endpoints characterize crossings

## Statement

Distinct lifted g-lines cross transversely at most once. They cross precisely when their endpoints alternate, by separation of the disk by a simple arc.

In particular for distinct lines of the same g∈N a crossing occurs iff their unordered endpoint pairs are linked.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D1-region](GE-D1-region.md).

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

Use [GE-S4-diverge](GE-S4-diverge.md), [GE-S4-min](GE-S4-min.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:91-102.

## Lean correspondence

The candidate connects existence of a meeting of two distinct lifted lines to the frozen linked predicate. It states uniqueness for the two arclength parameters. At a meeting the compared vectors are at the same base point, and transversality is expressed by excluding equality with either orientation of the second unit vector.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
