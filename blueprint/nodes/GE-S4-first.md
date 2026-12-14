---
id: GE-S4-first
kind: step
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:354-357"
package: angular
statement_inputs: [GE-D4-push, GE-D4-intersection, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse, GE-D1-region, GE-D4-chi, GE-D4-current]
proof_inputs: [GE-S4-short, GE-S4-fatou, GE-S4-diff]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularLowerBound
lean_module: GrassmannianYangyang.Frozen.Paper.AngularLowerBound
lean_fingerprint: n1:0000000014975a2d
---

# GE-S4-first: Intersection bounded by angular energy

## Statement

For ν in Proposition 4.3 divide the short-crossing estimate by s² to obtain the first inequality with the same conditional kernel as in the second.

Explicitly i(𝒞_g(ν),𝒞_g(ν))≤J.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D4-intersection](GE-D4-intersection.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Fix the disintegration of Proposition 4.3 throughout. In each chart restrict this same kernel to the fibres on its full-area set and take its frame coordinates. This allows atoms. For the ordered starting pair law use ν⊗ν with no division by two. Apply the lower bound s²i≤P_s from the short-segment argument, then Fatou and differentiation with these conditionals. The stronger equality in GE-S4-short is unnecessary here (paper/sections/04-currents.tex:249–259,274–286,316–357).

Reference argument (paper/sections/04-currents.tex:347–357).

~~~tex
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
~~~

Use [GE-S4-short](GE-S4-short.md), [GE-S4-fatou](GE-S4-fatou.md), [GE-S4-diff](GE-S4-diff.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:354-357.

## Lean correspondence

Statement candidate `GrassmannianYangyang.angularLowerBound` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean` freezes `(currentIntersection act).2 D α α ≤ ENNReal.ofReal J` for any hyperbolic disk universal covering `(q, A, Bdy, act)`, endpoint current `α`, linked-pair fundamental domain `D`, and Markov disintegration `κ` over `area g`, with `J` matching `AngularDifferentiation.lean` (`GE-S4-diff`) and `AngularMaximum.lean` (`GE-S4-max`) definitionally. Metadata approved by coordinator in `a16` (`msg_16b5bbd2a477`).

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c3792182e845 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v3.md
