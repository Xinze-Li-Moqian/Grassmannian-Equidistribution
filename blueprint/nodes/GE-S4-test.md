---
id: GE-S4-test
kind: step
status: statement-frozen
source: "§4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · paper/sections/04-currents.tex:174-201"
package: currents
statement_inputs: [GE-D4-push, GE-D2-radial, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-sphere]
proof_inputs: [GE-S4-track, GE-S4-end, GE-S4-radon, GE-S4-lift]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.currentTestRepresentation
lean_module: GrassmannianYangyang.Frozen.Paper.CurrentTestRepresentation
lean_fingerprint: n1:00000000ca4d0b5e
---

# GE-S4-test: Common cutoff representation

## Statement

For a compact endpoint test ψ choose χ=1 on a common enlarged ball. Integrate χψ/T_h against the local lift with T_h the whole-line integral of χ. The zero extension is continuous and the integrands converge uniformly on a common compact set.

For each (h,ρ) in the sequence and its limit the integral equals ∫ χ(πv)ψ(v_h⁻,v_h⁺)/T_h(v) dρ̃(v), taking zero when T_h=0. The integrands converge uniformly with common compact support.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:173–201).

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
~~~

Use [GE-S4-track](GE-S4-track.md), [GE-S4-end](GE-S4-end.md), [GE-S4-radon](GE-S4-radon.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:174-201.

## Lean correspondence

The candidate uses one nonnegative compactly supported cutoff and one compact support for all radially identified tests. Its linewise clause gives integrability of the cutoff, a uniform positive lower bound on the denominator when the endpoint test is nonzero, and the normalized quotient with Lean's division by zero convention. Its integral clause compares the endpoint and local-lift projections of the frozen graph for each metric.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
