---
id: GE-L4.1
kind: lemma
status: statement-frozen
source: "§4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · overleaf/sections/04-currents.tex:44-52 · paper/sections/04-currents.tex:162-170 · paper/sections/04-currents.tex:172-205"
package: currents
statement_inputs: [GE-D4-push, GE-D4-L, GE-D2-radial, GE-D1-region, GE-D1-flow, GE-D1-metric, GE-D1-reverse, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S2-weak, GE-S2-cont, GE-S4-test, GE-S4-local]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.endpointCurrentContinuity
lean_module: GrassmannianYangyang.Frozen.Paper.EndpointCurrentContinuity
lean_fingerprint: n1:00000000b59f2af5
---

# GE-L4.1: Lemma 4.1 · Continuity of the endpoint current

## Statement

Suppose $g_j\to g$ smoothly in $\mathcal N$ and the finite measures
$\nu_j$ on $S_{g_j}M$, invariant under the corresponding flows and
reversal, converge weakly to $\nu$ after radial identification. Then
$$
 \mathcal C_{g_j}(\nu_j)\longrightarrow\mathcal C_g(\nu).
$$
In particular $C_{g_j}\to C_g$.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D4-L](GE-D4-L.md), [GE-D2-radial](GE-D2-radial.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:173–204).

~~~tex
The limit is invariant by \eqref{eq:invariance-limit} and reversal
symmetry passes to the limit. Let $\psi$ be continuous with compact
support on endpoint pairs. Hyperbolic lines with endpoint pairs
in a compact neighborhood of $\supp\psi$ meet a fixed compact ball.
Uniform tracking puts all corresponding lines for $g$ and the $g_j$
through a common larger ball. Take
$\chi\in C_c^\infty(\widetilde M)$ nonnegative and equal to one on
a still larger ball. For $(h,\rho)$ equal to $(g_j,\nu_j)$ or
$(g,\nu)$, put
\[
 T_h(v)=\int_{\mathbb R}\chi(\gamma_v^h(t))\,dt .
\]
This is uniformly bounded below by a positive constant on the
relevant lines. For starting points in $\supp\chi$, all visits to
$\supp\chi$ occur in a common bounded time interval by minimization.
Hence $T_h(v)$ varies continuously there with $h$ and $v$. If
$\widetilde\rho$ denotes the local lift of $\rho$, disintegration gives
\begin{equation}\label{eq:current-test}
 \int\psi\,d\mathcal C_h(\rho)
 =\int_{S_h\widetilde M}
   \frac{\chi(\pi v)\psi(v_h^-,v_h^+)}{T_h(v)}\,d\widetilde\rho(v).
\end{equation}
The factor $\chi/T_h$ integrates to one along each relevant line.
Define the quotient in \eqref{eq:current-test} to be zero wherever
$T_h=0$. At such a point either the base point lies outside
$\supp\chi$ or the endpoint pair lies outside the chosen neighborhood
of $\supp\psi$. Thus the numerator vanishes on a neighborhood there.
Joint continuity and the common compact support give uniform convergence
of the integrands under radial identification.
The lifted measures converge on compactly supported tests by a
partition of unity in finitely many covering charts. This proves
the assertion, including its application to $L_{g_j}\to L_g$.
~~~

Use [GE-S2-weak](GE-S2-weak.md), [GE-S2-cont](GE-S2-cont.md), [GE-S4-test](GE-S4-test.md), [GE-S4-local](GE-S4-local.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:172-205.

## Lean correspondence

The candidate uses finite measures on the varying unit spheres and weak convergence after the frozen radial identifications to the limit sphere. Flow and reversal invariance are premises for the sequence and conclusions for the limit. The first convergence clause compares representatives of the frozen endpoint graph in a single auxiliary disk using its vague topology. The second compares representatives of the frozen unnormalized Liouville current graph.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_214295c735f2 | scope: statement | verdict: pass | campaign/reviews/currents-continuity-length-orbit-statement-v1.md
