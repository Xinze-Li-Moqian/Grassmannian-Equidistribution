---
id: GE-S4-density
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:31-52"
package: currents
statement_inputs: [GE-D4-curve, GE-D2-cover, GE-D1-metric, GE-D1-orbit, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-Bonahon, GE-S4-axes]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationCoverCurveDensity
lean_module: GrassmannianYangyang.Frozen.Paper.OrientationCoverCurveDensity
lean_fingerprint: n1:00000000c9dea17b
---

# GE-S4-density: Single-curve density downstairs

## Statement

Approximate Jα by wₙĉₙ upstairs. Averaging its deck translate gives (wₙ/2)cₙ→α downstairs with positive weights and individual classes.

For each current α on nonorientable M, the projected individual curves satisfy (w_n/2)c_n→α with w_n>0.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-curve](GE-D4-curve.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Transverse boxes identify local transverse measures with restrictions of the invariant measure on the line space. Partitions of unity on compact supports therefore identify the weak transverse and vague topologies. Take a compact exhaustion of the locally compact second countable line space and countably many uniformly dense tests on each compact support, including cutoffs equal to one on successive compact sets. By Prop. 4.4 choose a positive multiple of one closed curve matching the first n tests within 1/n. The cutoffs give local mass bounds, so uniform approximation gives convergence on every compactly supported test.

Reference argument (paper/sections/04-currents.tex:31–57).

~~~tex
For clarity, these two facts pass to a nonorientable $M$ as follows.
Regard a downstairs current $\alpha$ as an upstairs current
$J\alpha$ on the same boundary-pair space for the index-two subgroup
of the orientation cover $\widehat M$. If $w_n\widehat c_n\to
J\alpha$ is a single-curve approximation upstairs and $\tau$ is
the deck involution, then
\[
 \frac{w_n}{2}\bigl(\widehat c_n+\tau_*\widehat c_n\bigr)
   \longrightarrow J\alpha .
\]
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
Thus $(w_n/2)c_n\to\alpha$. Also
\begin{equation}\label{eq:double-intersection}
 i_{\widehat M}(J\alpha,J\beta)=2i_M(\alpha,\beta)
\end{equation}
by taking two translates of a fundamental domain. This gives the
assertions about the pairing downstairs.
~~~

Use [GE-S4-Bonahon](GE-S4-Bonahon.md), [GE-S4-axes](GE-S4-axes.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:31-52.

## Lean correspondence

The candidate gives positive weights and an approximating sequence of individual closed classes on the connected orientation double cover. The same endpoint measures, acted on through the fundamental-group map of the frozen projection, give the projected closed classes. Each downstairs measure includes the second-sheet translate and its weight is halved. Vague convergence of both sequences uses the frozen current topology on the single endpoint space.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_cbc90a4da3ad | scope: statement | verdict: pass | campaign/reviews/currents-orientation-cover-statement-v1.md
