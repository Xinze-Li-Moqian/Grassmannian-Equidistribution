---
id: GE-S4-lift
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:104-113"
package: currents
statement_inputs: [GE-D4-push, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-reverse, GE-D1-sphere]
proof_inputs: [GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.transverseDisintegration
lean_module: GrassmannianYangyang.Frozen.Paper.TransverseDisintegration
lean_fingerprint: n1:000000005f1cbd01
---

# GE-S4-lift: Local lift and transverse disintegration

## Statement

The lifted flow is free and proper by minimization. Translation invariance gives a unique transverse measure compatible on overlaps, invariant under deck transport.

For each finite invariant ν there is a deck-invariant transverse measure whose product with dt gives the local lift in every flow box, unique by this requirement.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:104–113).

~~~tex
Let $\nu$ be a finite measure on $S_gM$ invariant under the flow
and reversal. Lift it locally to $S_g\widetilde M$, with the same
mass on each lift of an evenly covered set. In flow boxes the lifted
measure is the product of a transverse measure and arclength $dt$,
by translation invariance. These transverse measures agree under
transport and define a measure on actual oriented lines. Indeed,
the lifted flow acts freely and properly, since a segment with both
ends in a compact set has bounded time by minimization. Forget
orientation, adding the two transverse measures, and push forward by
the endpoint map. Denote the resulting current by $\mathcal C_g(\nu)$.
~~~

Use [GE-S4-min](GE-S4-min.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:104-113.

## Lean correspondence

The candidate expresses freeness and properness through the equality at time zero and the uniform visit-time bound for compact base sets. The two lift witnesses use the first and second projections of the frozen endpoint graph. The transverse uniqueness clause uses the same earliest closest point convention on all actual oriented lines. The deck clause uses translation followed by recentering before applying measure invariance.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
