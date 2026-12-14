---
id: GE-S5-variation
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:105-116"
package: selection
statement_inputs: [GE-D5-class, GE-D5-conformal, GE-D4-length, GE-D1-metric, GE-D1-region, GE-D4-curve, GE-D4-L, GE-D4-current, GE-D4-intersection, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D1-base]
proof_inputs: [GE-S5-continue, GE-S4-crofton, GE-S5-exist]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.conformalLengthVariation
lean_module: GrassmannianYangyang.Frozen.Paper.ConformalLengthVariation
lean_fingerprint: n1:000000000fce1db2
---

# GE-S5-variation: Conformal first variation of marked length

## Statement

For each class separately on a conformal ball in O, ∂ᵢℓ_{g_t}(c)=∫_{γ_c(g_t)} fᵢ ds. The closed curve variation vanishes and the metric variation contributes fᵢ per unit arclength.

For every t with g_t∈O, every i and every nontrivial closed class c the derivative is the integral over the full marked period, with no normalization by length.

## Conventions

At each parameter t₀ continue c locally and parametrize γₜ on [0,1] with constant speed equal to its marked length.

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Differentiate the length of this smooth family. With V=∂ᵢγ and U the unit tangent, the curve term is ∫₀¹⟨∇ᵤV,U⟩du where u is the loop parameter. Integration by parts gives zero since U is parallel and both fields match at the endpoints. The remaining term is ½∫(∂ᵢgₜ)(U,U)ds. Substitute 2fᵢgₜ. This calculation is local for each c, including powers.

Reference argument (paper/sections/05-selection.tex:97–116).

~~~tex
For a closed-curve current $c$ denote its geodesic representative at
$h\in\mathcal O$ by $\gamma_c(h)$, including multiplicity. Since the
linearized return has no eigenvalue one, the implicit function theorem
on a transverse section continues the marked geodesic, using the return
near the prescribed period even for a power. The orbit and period
depend continuously on the metric and smoothly in smooth
finite-dimensional families. The class is locally constant, so
uniqueness identifies the local branches up to parametrization.
In the family
\begin{equation}\label{eq:conformal-family}
 g_t=e^{2\sum_{i=1}^m t_i f_i}g
\end{equation}
with smooth real $f_i$ and $g_t\in\mathcal O$, the first variation is
\begin{equation}\label{eq:length-variation}
 \partial_{t_i}\ell_{g_t}(c)=\int_{\gamma_c(g_t)} f_i\,ds_{g_t}.
\end{equation}
The curve variation vanishes by stationarity, while the metric
variation $2f_i g_t$ contributes $f_i$ per unit of arclength.
The argument applies separately to each $c$ and requires no common
continuation neighborhood for infinitely many curves.
~~~

Use [GE-S5-continue](GE-S5-continue.md), [GE-S4-crofton](GE-S4-crofton.md), [GE-S5-exist](GE-S5-exist.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:105-116.

## Lean correspondence

Statement candidate `GrassmannianYangyang.conformalLengthVariation` in `GrassmannianYangyang.Frozen.Paper.ConformalLengthVariation`, using the frozen auxiliary hyperbolic model signature matching `GE-S4-crofton`, `GE-D4-length`, `GE-D4-curve`, `GE-D5-conformal`, and `GE-D5-class`.

- Adapt `GrassmannianEquidistribution.SmoothMetric.conformal_traversal_length` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Length.lean:73` at `836d63c`.

## Open issues

None at statement level. The proof obligations above remain.

## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
