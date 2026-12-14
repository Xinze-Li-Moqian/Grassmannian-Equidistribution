---
id: GE-S5-uniform
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:143-156"
package: selection
statement_inputs: [GE-D5-conformal, GE-D4-length, GE-D4-curve, GE-D4-L, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-log, GE-S5-current]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.uniformLengthConvergence
lean_module: GrassmannianYangyang.Frozen.Paper.UniformLengthConvergence
lean_fingerprint: n1:000000006b1ddb73
---

# GE-S5-uniform: Uniform convergence on compact parameter balls

## Statement

With f₁=1 choose a closed ball having a neighborhood in O. The comparison and convergence at zero to positive A_g imply uniform boundedness and equicontinuity, hence uniform convergence on the ball.

For every such finite family there exists r>0 with sup_{t∈B_r}|F_n(g_t)−ℓ_{g_t}(C_g)|→0.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md).

## Proof

Outline. Reference argument (paper/sections/05-selection.tex:143–156).

~~~tex
Fix smooth real functions $f_1,\ldots,f_m$ with $f_1=1$. Choose a
closed ball $B_r$ of positive radius centered at zero in $\mathbb R^m$
so small that \eqref{eq:conformal-family} lies in $\mathcal O$ on an
open neighborhood of $B_r$. Convergence in \eqref{eq:length-limit}
is uniform on this ball. Indeed, compare the lengths of the same
curve in two metrics and minimize in the class in both directions
using Lemma~\ref{lem:minimizing}. This gives
\begin{equation}\label{eq:log-comparison}
 |\log F_n(g_t)-\log F_n(g_a)|
   \le\left\|\sum_{i=1}^m(t_i-a_i)f_i\right\|_\infty .
\end{equation}
Since $F_n(g)\to A_g>0$, we have uniform boundedness and
equicontinuity, so pointwise convergence on the compact ball is
uniform.
~~~

Use [GE-S5-log](GE-S5-log.md), [GE-S5-current](GE-S5-current.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:143-156.

## Lean correspondence

Statement candidate `GrassmannianYangyang.uniformLengthConvergence` in `GrassmannianYangyang.Frozen.Paper.UniformLengthConvergence`, stating uniform convergence `TendstoUniformlyOn` on a closed Euclidean ball `B_R ⊆ ℝ^m` inside `O` using `GE-D5-conformal`, `GE-D4-length`, `GE-D4-curve`, `GE-D4-L`, and `GE-D4-current`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: fail | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_4f2036011393 | scope: statement | verdict: pass | campaign/reviews/selection-uniform-statement-v2.md
