---
id: GE-S4-crofton
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:143-160"
package: currents
statement_inputs: [GE-D4-length, GE-D4-curve, GE-D4-L, GE-D1-area, GE-D1-flow, GE-D1-metric, GE-D1-orbit, GE-D1-region, GE-D1-sphere, GE-D4-current, GE-D4-intersection]
proof_inputs: [GE-S4-densityAngle, GE-S4-actual, GE-S5-exist, GE-L5.1]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.crofton
lean_module: GrassmannianYangyang.Frozen.Paper.Crofton
lean_fingerprint: n1:00000000f2d97084
---

# GE-S4-crofton: Marked length and self-intersection

## Statement

Integrating the transverse density gives i(c,C_g)=2ℓ_g(c)/π for a minimizing representative and i(C_g,C_g)=2A_g/π. Thus ℓ_g(C_g)=A_g.

Equivalently ℓ_g(c) is the minimum length for every nontrivial class c and ℓ_g(C_g)=A_g.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-length](GE-D4-length.md), [GE-D4-curve](GE-D4-curve.md), [GE-D4-L](GE-D4-L.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:140–160).

~~~tex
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

Use [GE-S4-densityAngle](GE-S4-densityAngle.md), [GE-S4-actual](GE-S4-actual.md), [GE-S5-exist](GE-S5-exist.md), [GE-L5.1](GE-L5.1.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:143-160.

## Lean correspondence

Candidate `GrassmannianYangyang.crofton` uses the same auxiliary disk homeomorphism, covering map, deck action, and induced circle and endpoint-pair actions for both factors. Its first two conclusions give the Liouville self-intersection and length. Its marked-curve conclusions give the ordered pairing and the length for the full marked period. GE-S5-exist realizes each nontrivial class and GE-L5.1 identifies the represented period with the minimum in the class.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_d7a69267d556 | scope: statement | verdict: pass | campaign/reviews/currents-crofton-statement-v1.md
