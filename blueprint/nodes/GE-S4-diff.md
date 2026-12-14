---
id: GE-S4-diff
kind: step
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:347-357"
package: angular
statement_inputs: [GE-D1-angle, GE-D1-area, GE-D1-flow, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-region, GE-D4-chi, GE-D1-reverse]
proof_inputs: [GE-S4-frame, GE-S4-sine, GE-S2-disint]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularDifferentiation
lean_module: GrassmannianYangyang.Frozen.Paper.AngularDifferentiation
lean_fingerprint: n1:000000005eb5fcc0
---

# GE-S4-diff: Limit for singular fibre laws

## Statement

Apply Lebesgue differentiation to each bounded measurable angular moment in the base variable. Dominated convergence and absolute summability identify the limit with the area integral of the fibre double integral, without densities in angle.

For ε↓0 the integral of K_ε(x,y)|sin∠(v,P_{y→x}w)| against ν⊗ν tends to J, including singular conditional laws.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-angle](GE-D1-angle.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Apply the probability disintegration to ν/A_g. Its conditional laws are unchanged when the base measure is rescaled to dA_g. After localization, use Lebesgue differentiation coefficient by coefficient with a summable majorant.

Reference argument (paper/sections/04-currents.tex:325–355).

~~~tex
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
~~~

Use [GE-S4-frame](GE-S4-frame.md), [GE-S4-sine](GE-S4-sine.md), [GE-S2-disint](GE-S2-disint.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:347-357.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v1.md
