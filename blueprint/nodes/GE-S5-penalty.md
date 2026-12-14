---
id: GE-S5-penalty
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:158-170"
package: selection
statement_inputs: [GE-D5-conformal, GE-D4-length, GE-D1-area, GE-D4-curve, GE-D4-L, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-uniform, GE-L4.2, GE-S4-crofton]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.penaltyMaximizers
lean_module: GrassmannianYangyang.Frozen.Paper.PenaltyMaximizers
lean_fingerprint: n1:0000000066987d79
---

# GE-S5-penalty: Interior maximizing parameters tend to zero

## Statement

Subtract ∫exp(Σ tᵢfᵢ)dA_g and ‖t‖² from Fₙ(g_t). The limiting function is at most −‖t‖² and equals zero at zero. Any maximizers converge to zero and eventually lie in the interior.

On the fixed closed ball maximizers exist, every choice t_n tends to zero and all such choices are eventually interior.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Reference argument (paper/sections/05-selection.tex:158–170).

~~~tex
The length bound \eqref{eq:conformal-bound} suggests subtracting
its right side and enforcing a strict maximum at the origin in the
limit. Put
\begin{equation}\label{eq:penalty}
 Q_n(t)=F_n(g_t)-\int_M e^{\sum_i t_i f_i}\,dA_g-|t|^2 .
\end{equation}
The uniform limit satisfies
\[
 Q(t)=\ell_{g_t}(C_g)-\int_M e^{\sum_i t_i f_i}\,dA_g-|t|^2
      \le-|t|^2,\qquad Q(0)=0.
\]
Thus any maximizers $t_n$ of $Q_n$ on $B_r$ tend to zero, since
every limit point maximizes $Q$. They are interior for large $n$.
~~~

Use [GE-S5-uniform](GE-S5-uniform.md), [GE-L4.2](GE-L4.2.md), [GE-S4-crofton](GE-S4-crofton.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:158-170.

## Lean correspondence

Statement candidate `GrassmannianYangyang.penaltyMaximizers` in `GrassmannianYangyang.Frozen.Paper.PenaltyMaximizers`, stating existence of maximizers on `Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R`, convergence to `0`, and eventual interiority `‖t n‖ < R`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
