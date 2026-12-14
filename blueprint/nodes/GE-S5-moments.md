---
id: GE-S5-moments
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:171-177"
package: selection
statement_inputs: [GE-D1-area, GE-D5-class, GE-D5-conformal, GE-D1-region, GE-D4-length, GE-D4-curve, GE-D4-L, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D1-base]
proof_inputs: [GE-S5-variation, GE-S5-penalty]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.simultaneousMoments
lean_module: GrassmannianYangyang.Frozen.Paper.SimultaneousMoments
lean_fingerprint: n1:00000000373e23df
---

# GE-S5-moments: Simultaneous weighted moments

## Statement

For the same maximizer tₙ and every chosen i, the weighted orbit integral equals ∫fᵢ exp(Σ(tₙ)ⱼfⱼ)dA_g+2(tₙ)ᵢ and converges to ∫fᵢ dA_g.

For every sufficiently large n and all i≤m the weighted integral equals ∫fᵢexp(Σ(t_n)ⱼfⱼ)dA_g+2(t_n)ᵢ and tends to ∫fᵢdA_g.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-area](GE-D1-area.md), [GE-D5-class](GE-D5-class.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Reference argument (paper/sections/05-selection.tex:171–177).

~~~tex
Differentiating \eqref{eq:penalty} there and using
\eqref{eq:length-variation} gives, for $1\le i\le m$,
\begin{equation}\label{eq:moments}
 w_n\int_{\gamma_{c_n}(g_{t_n})} f_i\,ds_{g_{t_n}}
 =\int_M f_i e^{\sum_j(t_n)_j f_j}\,dA_g+2(t_n)_i
 \longrightarrow\int_M f_i\,dA_g .
\end{equation}
~~~

Use [GE-S5-variation](GE-S5-variation.md), [GE-S5-penalty](GE-S5-penalty.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:171-177.

## Lean correspondence

Statement candidate `GrassmannianYangyang.simultaneousMoments` in `GrassmannianYangyang.Frozen.Paper.SimultaneousMoments`, stating the simultaneous first-order optimality moment identities and convergence to `∫ f_i dA_g` at the common penalty maximizers `t n`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
