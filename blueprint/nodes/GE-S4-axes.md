---
id: GE-S4-axes
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:31-51"
package: currents
statement_inputs: [GE-D4-curve, GE-D2-cover, GE-D1-metric, GE-D1-orbit, GE-D1-sphere]
proof_inputs: [GE-S4-hyp]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationCoverAxisCounting
lean_module: GrassmannianYangyang.Frozen.Paper.OrientationCoverAxisCounting
lean_fingerprint: n1:0000000068718981
---

# GE-S4-axes: Index-two axis counting

## Statement

A projected parametrized closed curve c satisfies Jc=ĉ+τ_*ĉ. A discrete cyclic translation stabilizer gives two axis orbits for a two-sided primitive. For a one-sided primitive the two summands agree and the multiplicity is even.

Here ĉ is any closed curve upstairs, τ the deck involution, c the projected parametrized curve and J restriction of invariance to the index-two subgroup.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-curve](GE-D4-curve.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:41–51).

~~~tex
Here the action on currents is independent of the choice of lift of
$\tau$ to $\widetilde M$. For the projected parametrized curve $c_n$,
$Jc_n=\widehat c_n+\tau_*\widehat c_n$. Indeed, the stabilizer of
an axis acts faithfully on it by translations, since fixing a point
is impossible for a nonidentity deck transformation. This subgroup
of translations is discrete by proper discontinuity and hence cyclic.
For a two-sided primitive curve the stabilizer lies in the index-two
subgroup, so the axes split into two orbits of that subgroup.
For a one-sided primitive curve they form a single orbit, and a
closed lift traverses the primitive curve downstairs an even number
of times. The two terms then agree and supply the factor of two.
~~~

Use [GE-S4-hyp](GE-S4-hyp.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:31-51.

## Lean correspondence

The candidate uses the fundamental-group homomorphism of the frozen orientation-cover projection. Both curve laws are the frozen closed-curve graph for the same boundary, with the action restricted upstairs. The equality adds the second-sheet translate. The cyclic stabilizer, disjoint two-sided orbit split, and even one-sided multiplicity are explicit conclusions.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_cbc90a4da3ad | scope: statement | verdict: pass | campaign/reviews/currents-orientation-cover-statement-v1.md
