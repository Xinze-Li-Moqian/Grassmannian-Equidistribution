---
id: GE-S4-frame
kind: step
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:325-340"
package: angular
statement_inputs: [GE-D1-angle, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-region, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularFrameError
lean_module: GrassmannianYangyang.Frozen.Paper.AngularFrameError
lean_fingerprint: n1:000000008fc4af1d
---

# GE-S4-frame: Remove short parallel transport

## Statement

Uniform ball mass is 1+O(ε²). With finitely many compactly supported frame cutoffs the angle error is O(ε) uniformly, hence the integrated error tends to zero using the area marginal.

The integrated error replacing short parallel transport by common chart angles tends to zero uniformly over conditional probability kernels for the fixed metric.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-angle](GE-D1-angle.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:325–340).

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
~~~

The source argument is located at paper/sections/04-currents.tex:325-340.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: fail | campaign/reviews/angular-statement-v1.md
- 2026-12-13 | reviewer: ctx_5850d6ea4704 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v2.md
