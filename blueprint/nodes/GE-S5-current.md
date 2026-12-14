---
id: GE-S5-current
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:127-141"
package: selection
statement_inputs: [GE-D4-L, GE-D4-length, GE-D4-curve, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S4-density, GE-S4-pair, GE-S4-crofton]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.fixedCurveCurrentSequence
lean_module: GrassmannianYangyang.Frozen.Paper.FixedCurveCurrentSequence
lean_fingerprint: n1:00000000a721c9cf
---

# GE-S5-current: Fixed single-curve approximation and length limit

## Statement

Choose positive weights wₙ and classes cₙ independently of h with wₙcₙ→C_g. Then Fₙ(h)=wₙℓ_h(cₙ)→ℓ_h(C_g) at every h in N.

For each g there exists one sequence w_n c_n→C_g such that F_n(h)→ℓ_h(C_g) for every h∈N.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D4-L](GE-D4-L.md), [GE-D4-length](GE-D4-length.md), [GE-D4-curve](GE-D4-curve.md).

## Proof

Outline. Reference argument (paper/sections/05-selection.tex:128–141).

~~~tex
By the density theorem of Section~\ref{sec:currents}, choose
individual closed-curve currents $c_n$ with
\begin{equation}\label{eq:approx-current}
 w_nc_n\longrightarrow C_g,\qquad w_n>0 .
\end{equation}
Keep these classes and weights fixed as the metric varies. The
weighted length functions $F_n(h)=w_n\ell_h(c_n)$ satisfy
\begin{equation}\label{eq:length-limit}
 F_n(h)\longrightarrow\ell_h(C_g)
\end{equation}
for every $h\in\mathcal N$ by \eqref{eq:length-current} and
continuity of intersection. We select metrics at which the first
derivatives in \eqref{eq:length-variation} control finitely many
base integrals simultaneously.
~~~

Use [GE-S4-density](GE-S4-density.md), [GE-S4-pair](GE-S4-pair.md), [GE-S4-crofton](GE-S4-crofton.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:127-141.

## Lean correspondence

Statement candidate `GrassmannianYangyang.fixedCurveCurrentSequence` in `GrassmannianYangyang.Frozen.Paper.FixedCurveCurrentSequence`, using the frozen auxiliary hyperbolic model signature matching `GE-S4-crofton`, `GE-D4-length`, `GE-D4-curve`, `GE-D4-L`, and `GE-D4-current`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
