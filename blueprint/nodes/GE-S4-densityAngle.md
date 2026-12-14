---
id: GE-S4-densityAngle
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:135-143"
package: currents
statement_inputs: [GE-D4-L, GE-D4-mass, GE-D4-push, GE-D4-intersection, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-lift, GE-S2-liouville, GE-S4-linked]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.liouvilleCrossingDensity
lean_module: GrassmannianYangyang.Frozen.Paper.LiouvilleCrossingDensity
lean_fingerprint: n1:00000000cd4d6c6b
---

# GE-S4-densityAngle: Crofton density

## Statement

For crossings of a short arclength arc the transverse Liouville density is sin θ dθ ds/π on (0,π), from normal speed and the two orientations. Count multiplicities on longer arcs.

Here 0<θ<π is the unoriented angle and ds denotes arclength for the metric defining the transverse measure. Count every transverse crossing separately.


For every complete lifted g-geodesic c with its ideal endpoint pair and every Borel set S of its arclength parameters, the oriented Liouville transverse measure of actual lifted g-geodesics linked with c and meeting it at a parameter in S is ENNReal.ofReal(2/π) times the Lebesgue measure of S. The short-arc angle statement retains both original oriented contributions of density |sin θ|/(2π); forgetting orientation sums them.
## Conventions

For each parameter pair (s,t) giving an interior transverse hit, choose the sign of the unit line tangent w so det(c′(s),w)>0 in the oriented disk. Take θ=arccos g(c′(s),w). Reversing the line leaves θ fixed. A change of disk orientation replaces θ by π−θ and preserves the density. Sum over parameter pairs before integration, retaining the two original oriented contributions of weight 1/(2π) each (paper/sections/04-currents.tex:135–142).

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-mass](GE-D4-mass.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:135–160).

~~~tex
For unoriented lines crossing a short arc parametrized by
$g$-arclength $s$, the transverse density in the crossing angle is
\begin{equation}\label{eq:crofton-density}
 \frac{1}{\pi}\sin\theta\,d\theta\,ds,\qquad 0<\theta<\pi .
\end{equation}
Indeed, contraction with the flow gives the normal speed
$|\sin\theta|$ and summing the two orientations doubles $1/(2\pi)$.
The formula counts crossings with multiplicity for a general smooth
arc. Write $\ell_g(c)$ for the minimum length in the class $c$,
realized by a closed geodesic. Integration in angle gives
\begin{equation}\label{eq:crofton}
 i(c,C_g)=\frac{2}{\pi}\ell_g(c),\qquad
 i(C_g,C_g)=\frac{2}{\pi}A_g .
\end{equation}
For the first identity, integrate along a minimizing representative.
For the second, integrate along lines of the first factor against
their transverse measure, modulo deck transformations. Arclength
times this measure has total mass $L_g(S_gM)=A_g$ downstairs.
Thus $C_g$ is $2/\pi$ times the customary Liouville current with
intersection equal to marked length. Compare
\cite[Proposition~4.1, Definition~4.2 and Proposition~4.4]{Constantine}.
For any current $\alpha$ put
\begin{equation}\label{eq:length-current}
 \ell_g(\alpha)=\frac{\pi}{2}i(\alpha,C_g).
\end{equation}
This extends marked length and gives $\ell_g(C_g)=A_g$.
~~~

Use [GE-S4-lift](GE-S4-lift.md), [GE-S2-liouville](GE-S2-liouville.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:135-143.

## Lean correspondence

The candidate counts transverse hits by parameter pairs. A unit tangent and an orthogonal unit normal along the arc label each hit by its oriented angle. Folding angles modulo π gives the unoriented law. On a complete first geodesic the second clause gives the extended mass on any Borel arclength restriction, using the same actual linked crossing predicate as GE-S4-actual.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
