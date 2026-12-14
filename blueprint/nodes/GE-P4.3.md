---
id: GE-P4.3
kind: proposition
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · overleaf/sections/04-currents.tex:67-81 · paper/sections/04-currents.tex:249-263 · paper/sections/04-currents.tex:265-371"
package: angular
statement_inputs: [GE-D4-intersection, GE-D4-push, GE-D4-L, GE-D4-mass, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse, GE-D1-region, GE-D4-chi, GE-D4-current]
proof_inputs: [GE-S4-first, GE-S4-max, GE-S4-crofton]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.angularRigidity
lean_module: GrassmannianYangyang.Frozen.Paper.AngularRigidity
lean_fingerprint: n1:00000000e72ba411
---

# GE-P4.3: Proposition 4.3 · Angular bound and rigidity

## Statement

Let $g$ have no conjugate points. Suppose $\nu$ is a finite measure
on $S_gM$ invariant under the flow and reversal, with
$\pi_*\nu=dA_g$. Write $d\nu=dA_g(x)\,d\nu_x(\theta)$, where
$\nu_x$ is a probability. Then
$$
 \begin{aligned}
 i(\mathcal C_g(\nu),\mathcal C_g(\nu))
 &\le\int_M\iint|\sin(\theta-\phi)|\,
      d\nu_x(\theta)\,d\nu_x(\phi)\,dA_g(x)\\
 &\le\frac{2}{\pi}A_g .
 \end{aligned}
$$
If $\mathcal C_g(\nu)=C_g$, then $\nu=\mathcal{L}_{g}$.

## Conventions

Choose one Borel probability disintegration over unnormalized dA_g. Any two choices agree off a single null set by uniqueness on a countable generating algebra in finitely many bundle charts. Apply this also to reversal, which fixes the base.

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D4-push](GE-D4-push.md), [GE-D4-L](GE-D4-L.md), [GE-D4-mass](GE-D4-mass.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. For 0<s<inj/3 combine GE-S4-short, GE-S4-fatou and GE-S4-diff through GE-S4-first, giving s²i≤s²J. Only the lower bound s²i≤P_s is needed. Cancel s² and apply GE-S4-max to the same kernel. When the current equals C_g, GE-S4-crofton gives i=2A_g/π, forcing equality in GE-S4-max and hence ν=L_g.

Reference argument (paper/sections/04-currents.tex:266–370).

~~~tex
Fix $0<s<\inj_g(M)/3$. Two forward geodesic segments of length
$s$ have at most one transverse crossing. Two crossings would give
a bigon of perimeter at most $2s$ contained in a normal ball and
hence lifting to a bigon in $\widetilde M$, contrary to uniqueness
of segments. Also, each segment is embedded. A crossing therefore
specifies a unique pair of intersecting lifts of the two segments
up to a common deck transformation, by lifting both at the crossing.

Let $P_s$ be the $\nu\otimes\nu$ mass of ordered pairs of vectors
whose forward length-$s$ segments cross transversely in their
interiors. Disintegrate the lifted measures along lines. For each
ordered pair of crossing unoriented lines modulo the deck group,
and either orientation of each, the starting times placing the
crossing in the two segments range over intervals of length $s$.
Reversal symmetry gives weight $1/4$ to each of the four orientation
choices. Endpoint times have zero mass by arclength disintegration.
Since every pair of representatives of linked endpoints crosses
once and the lifted crossing is unique, we obtain
\begin{equation}\label{eq:short-crossing}
 P_s=s^2 i(\mathcal C_g(\nu),\mathcal C_g(\nu)).
\end{equation}

To estimate $P_s$, for small $\varepsilon>0$ put
\[
 K_\varepsilon(x,y)
   =\frac{\mathbf 1_{\{d_g(x,y)<\varepsilon\}}}{\pi\varepsilon^2}.
\]
Let $P_{y\to x}$ denote parallel transport along the short joining
geodesic. For $v,w\in S_gM$ put
\[
 I_\varepsilon(v,w)=\int_{(0,s)^2}
 K_\varepsilon(\gamma_v(t),\gamma_w(a))
 \bigl|\sin\angle\bigl(\dot\gamma_v(t),
 P_{\gamma_w(a)\to\gamma_v(t)}\dot\gamma_w(a)\bigr)\bigr|\,dt\,da ,
\]
with integrand zero outside the support of the kernel.
At an interior transverse crossing the displacement
\[
 (t,a)\longmapsto\exp_{\gamma_v(t)}^{-1}\bigl(\gamma_w(a)\bigr)
\]
in a local orthonormal frame has derivative with columns
$-\dot\gamma_v(t)$ and $\dot\gamma_w(a)$. Its absolute Jacobian
there equals the nonzero absolute sine of the crossing angle.
Changing variables near the crossing thus gives a contribution
tending to one, since the ratio of the sine factor to the absolute
Jacobian tends to one at the origin. Hence
\[
 \mathbf 1_{\{\text{interior transverse crossing}\}}
 \le\liminf_{\varepsilon\downarrow0} I_\varepsilon(v,w).
\]
Applying Fatou's lemma along any sequence $\varepsilon\downarrow0$
and using flow invariance for the independent shifts $t$ and $a$
gives
\begin{equation}\label{eq:fatou}
 P_s\le s^2\liminf_{\varepsilon\downarrow0}
 \iint K_\varepsilon(x,y)
   |\sin\angle(v,P_{y\to x}w)|\,d\nu(x,v)\,d\nu(y,w).
\end{equation}

We compute the limit also for singular conditional measures.
By the area expansion in normal coordinates, uniformly in $x$,
\[
 \int_M K_\varepsilon(x,y)\,dA_g(y)
   =\frac{\Area_g(B_g(x,\varepsilon))}{\pi\varepsilon^2}
   =1+O(\varepsilon^2).
\]
Take a partition of unity in $x$ subordinate to finitely many
orthonormal frame charts, with each support compactly inside its
chart. Take $\varepsilon$ less than a Lebesgue number of this cover
and less than the distance from each support to the complement of
its chart. Thus the joining segment stays in the chosen chart.
Parallel transport changes the angular difference in this frame
by $O(\varepsilon)$. The resulting error in \eqref{eq:fatou} tends
to zero since $\pi_*\nu=dA_g$ and the displayed masses are uniformly
bounded.

Use the absolutely convergent Fourier expansion
\begin{equation}\label{eq:sine}
 |\sin t|=\frac{2}{\pi}
    -\frac{4}{\pi}\sum_{n\ge1}\frac{\cos(2nt)}{4n^2-1}.
\end{equation}
With $\widehat\nu_x(k)=\int e^{-ik\theta}\,d\nu_x(\theta)$ in a
frame, each cosine term integrates in the two angles to
$\operatorname{Re}\bigl(\widehat\nu_x(2n)
\overline{\widehat\nu_y(2n)}\bigr)$. The $K_\varepsilon$ averages
in $y$ of each bounded measurable coefficient converge to its value
at $x$ almost everywhere by Lebesgue differentiation and the mass
estimate above. Dominated convergence in $x$ and absolute summability
justify the limit through the series. Thus the limit in
\eqref{eq:fatou} is the first integral in \eqref{eq:angular-bound}.
Together with \eqref{eq:short-crossing} this gives the first
inequality.

Finally, at almost every $x$, \eqref{eq:sine} gives
\begin{equation}\label{eq:angular-fourier}
 \iint|\sin(\theta-\phi)|\,d\nu_x(\theta)\,d\nu_x(\phi)
   =\frac{2}{\pi}
     -\frac{4}{\pi}\sum_{n\ge1}
         \frac{|\widehat\nu_x(2n)|^2}{4n^2-1}.
\end{equation}
This proves the second inequality. If $\mathcal C_g(\nu)=C_g$,
\eqref{eq:crofton} forces equality throughout. Hence all nonconstant
even coefficients vanish almost everywhere. Reversal symmetry kills
the odd modes, so almost every $\nu_x$ is uniform by Fourier
uniqueness. Thus $\nu=L_g$.
~~~

Use [GE-S4-first](GE-S4-first.md), [GE-S4-max](GE-S4-max.md), [GE-S4-crofton](GE-S4-crofton.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:265-371.

## Lean correspondence

Statement candidate `GrassmannianYangyang.angularRigidity` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean` formalizes Proposition 4.3 (`paper/sections/04-currents.tex:249-263`, `eq:angular-bound`): for any auxiliary hyperbolic disk covering `(h, o, e, p, hp, deck, boundary, action)` and Borel linked-pair fundamental domain `D` (matching `GE-S4-crofton`, `GE-S4-actual`, and `GE-S5-limit`), any finite flow- and reversal-invariant measure `ν` on `UnitSphere g` with base marginal `area g` and endpoint current `α`, and any Markov disintegration `κ` of `ν` over `area g`, it asserts `(currentIntersection action).2 D α α ≤ ENNReal.ofReal J ∧ J ≤ 2 / Real.pi * ((area g).mass : ℝ)` together with rigidity `liouvilleCurrent g p hp α.val → ν = unnormalizedLiouville g`.

Original proof ingredients in `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean` are reference source only (rewrite-not-link rule).

## Open issues

Proof still requires the crossing estimate and the self-pairing part of Crofton. Neither is a hypothesis of the proposition.

## Review log
- 2026-12-13 | reviewer: ctx_014c138374af | scope: statement | verdict: pass | campaign/reviews/angular-statement-v4.md
