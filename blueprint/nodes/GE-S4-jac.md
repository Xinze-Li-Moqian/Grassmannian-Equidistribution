---
id: GE-S4-jac
kind: step
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:288-315"
package: angular
statement_inputs: [GE-D1-flow, GE-D1-base, GE-D1-metric, GE-D1-sphere, GE-D1-region, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.crossingJacobian
lean_module: GrassmannianYangyang.Frozen.Paper.CrossingJacobian
lean_fingerprint: n1:00000000fd8ec0a8
---

# GE-S4-jac: Crossing Jacobian estimate

## Statement

Normalize the ε-ball kernel by πε². In the two segment times the exponential displacement has columns −v,w at a crossing. Its absolute Jacobian equals the absolute sine, giving an indicator bound by the lower limit of the integrated kernel times transported absolute sine.

For every pair v,w the indicator of an interior transverse crossing is at most liminf_{ε↓0} I_ε(v,w), with the kernel times transported absolute sine integrated over (0,s)².

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:288–315).

~~~tex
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
~~~

The source argument is located at paper/sections/04-currents.tex:288-315.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v1.md
