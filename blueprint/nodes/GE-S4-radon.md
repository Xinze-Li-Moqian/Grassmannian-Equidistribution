---
id: GE-S4-radon
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:110-117 · paper/sections/04-currents.tex:174-189"
package: currents
statement_inputs: [GE-D4-push, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-reverse, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-lift, GE-S4-end, GE-S4-track]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.endpointCurrentRadon
lean_module: GrassmannianYangyang.Frozen.Paper.EndpointCurrentRadon
lean_fingerprint: n1:00000000e0cbffd1
---

# GE-S4-radon: Radon property of the endpoint push

## Statement

All lines over a compact set of endpoint pairs meet a common ball and spend uniformly positive time in a larger ball, giving local finiteness of the equivariant endpoint push.

Consequently for every admissible finite input the endpoint pushforward is a Γ-invariant Radon measure, even when endpoints fail to distinguish lines.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:104–117).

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
Tracking implies that lines with endpoints in a compact set of pairs
all meet a fixed compact ball. Their transverse mass is finite by
integrating over a slightly larger ball where each spends a uniformly
positive time, as made explicit in \eqref{eq:current-test} below.
~~~

Use [GE-S4-lift](GE-S4-lift.md), [GE-S4-end](GE-S4-end.md), [GE-S4-track](GE-S4-track.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:174-189.

## Lean correspondence

The candidate exposes the common compact-ball and positive visit-time estimates in the auxiliary disk. For each finite invariant input the endpoint graph has a representative, and each representative belongs to the frozen invariant Radon current set for the induced boundary action.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
