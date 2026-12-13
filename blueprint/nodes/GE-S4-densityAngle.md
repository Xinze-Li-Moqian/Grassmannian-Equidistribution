---
id: GE-S4-densityAngle
kind: step
status: statement-specified
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:135-143"
package: currents
statement_inputs: [GE-D4-L, GE-D4-mass]
proof_inputs: [GE-S4-lift, GE-S2-liouville]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S4-densityAngle: Crofton density

## Statement

For crossings of a short arclength arc the transverse Liouville density is sin θ dθ ds/π on (0,π), from normal speed and the two orientations. Count multiplicities on longer arcs.

Here 0<θ<π is the unoriented angle and ds denotes arclength for the metric defining the transverse measure. Count every transverse crossing separately.|Reference argument (paper/sections/04-currents.tex:135–144).@@@@~~~tex@@For unoriented lines crossing a short arc parametrized by@@$g$-arclength $s$, the transverse density in the crossing angle is@@\begin{equation}\label{eq:crofton-density}@@ \frac{1}{\pi}\sin\theta\,d\theta\,ds,\qquad 0<\theta<\pi .@@\end{equation}@@Indeed, contraction with the flow gives the normal speed@@$|\sin\theta

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-mass](GE-D4-mass.md).

## Proof

Outline. $ and summing the two orientations doubles $1/(2\pi)$.
The formula counts crossings with multiplicity for a general smooth
arc. Write $\ell_g(c)$ for the minimum length in the class $c$,
realized by a closed geodesic. Integration in angle gives
~~~

Use [GE-S4-lift](GE-S4-lift.md), [GE-S2-liouville](GE-S2-liouville.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:135-143.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
