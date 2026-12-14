---
id: GE-S4-max
kind: step
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:359-370"
package: angular
statement_inputs: [GE-D1-angle, GE-D1-area, GE-D4-mass, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse, GE-D1-region, GE-D4-chi]
proof_inputs: [GE-S4-sine, GE-S2-disint]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularMaximum
lean_module: GrassmannianYangyang.Frozen.Paper.AngularMaximum
lean_fingerprint: n1:00000000b3503e8a
---

# GE-S4-max: Sharp fibre inequality and equality

## Statement

For reversal-invariant probability conditionals the even Fourier squared moduli give the deficit from 2/π. Equality forces Haar by vanishing odd modes and Fourier uniqueness. Integrate over unnormalized area and conclude equality of measures in the maximal case.

For every such family J≤2A_g/π, with equality iff ν_x is angularly uniform almost everywhere, equivalently ν=L_g.

## Conventions

For the same fibre the two conditional factors give |ν̂_x(2n)|². A change of orthonormal frame introduces a phase and possibly conjugation, preserving this square. Take a common full-area set for the countably many modes in finitely many charts (paper/sections/04-currents.tex:332–370).

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-angle](GE-D1-angle.md), [GE-D1-area](GE-D1-area.md), [GE-D4-mass](GE-D4-mass.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:359–370).

~~~tex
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

Use [GE-S4-sine](GE-S4-sine.md), [GE-S2-disint](GE-S2-disint.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:359-370.

## Lean correspondence

Statement candidate `GrassmannianYangyang.angularMaximum` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularMaximum.lean` freezes the fibrewise even-Fourier deficit identity (using arbitrary orthonormal fibre frames `(e, f)` at `A₀`-a.e. base point), the sharp upper bound `J ≤ (2 / π) * A₀.real univ`, and both equality characterizations (`κ x = angularLaw g x` a.e. and `ν = unnormalizedLiouville g`).

Read-only original reference implementations (to be rewritten/adapted natively in `GrassmannianYangyang` without importing `GrassmannianEquidistribution.Paper.Section*`, per owner rules `msg_54c1f3f45341` and `msg_79fae0527d77`):

- `GrassmannianEquidistribution.hasSum_sineAverage_self` in `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AngularFourier.lean:80` at `836d63c`.
- `GrassmannianEquidistribution.UnitTangent.meanSine_bound_and_rigidity` in `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/FiberBound.lean:48` at `836d63c`.
- `GrassmannianEquidistribution.SmoothMetric.angularEnergy_bound` in `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:86` at `836d63c`.
- `GrassmannianEquidistribution.SmoothMetric.angularEnergy_admissible` in `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:47` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c3792182e845 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v3.md
