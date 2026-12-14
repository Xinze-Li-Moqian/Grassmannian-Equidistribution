---
id: GE-S4-fatou
kind: step
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:316-323"
package: angular
statement_inputs: [GE-D1-flow, GE-D4-push, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-reverse, GE-D1-region, GE-D4-chi]
proof_inputs: [GE-S4-jac]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.crossingFatou
lean_module: GrassmannianYangyang.Frozen.Paper.CrossingFatou
lean_fingerprint: n1:0000000045db94d3
---

# GE-S4-fatou: Fatou and independent time shifts

## Statement

Apply Fatou to the crossing indicator and invariance to both time variables. Bound P_s by s² times the lower limit of the spatial kernel integral against ν⊗ν.

Thus P_s≤s² liminf_{ε↓0}∬ K_ε(x,y)|sin∠(v,P_{y→x}w)|dν(x,v)dν(y,w), where P_s is the ordered crossing mass.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-flow](GE-D1-flow.md), [GE-D4-push](GE-D4-push.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:316–323).

~~~tex
Applying Fatou's lemma along any sequence $\varepsilon\downarrow0$
and using flow invariance for the independent shifts $t$ and $a$
gives
\begin{equation}\label{eq:fatou}
 P_s\le s^2\liminf_{\varepsilon\downarrow0}
 \iint K_\varepsilon(x,y)
   |\sin\angle(v,P_{y\to x}w)|\,d\nu(x,v)\,d\nu(y,w).
\end{equation}
~~~

Use [GE-S4-jac](GE-S4-jac.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:316-323.

## Lean correspondence

Statement candidate `GrassmannianYangyang.crossingFatou` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingFatou.lean` freezes the Fatou and flow-invariance crossing bound in `ℝ≥0∞` (`crossing ≤ ENNReal.ofReal (s ^ 2) * liminf (fun ε ↦ ENNReal.ofReal (∫ z, ∫ w, kernel T ε z w ∂ν.toMeasure ∂ν.toMeasure)) (𝓝[>] 0)`), matching the `ENNReal` conventions of `GE-S4-jac` (`CrossingJacobian.lean`) and `GE-S4-short` (`ShortIdentity.lean`) and avoiding the conditionally complete `ℝ` `Filter.liminf` junk value. Metadata approved by coordinator in `a16` (`msg_16b5bbd2a477`).

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c3792182e845 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v3.md
