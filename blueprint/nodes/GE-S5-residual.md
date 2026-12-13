---
id: GE-S5-residual
kind: step
status: statement-frozen
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:205-219"
package: selection
statement_inputs: [GE-D1-region, GE-D2-ref, GE-D1-liouville, GE-D4-chi, GE-D1-metric, GE-D1-orbit, GE-D1-sphere, GE-D2-radial]
proof_inputs: [GE-P5.3, GE-S5-move, GE-S2-cont]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.residualApproximation
lean_module: GrassmannianYangyang.Frozen.Paper.ResidualApproximation
lean_fingerprint: n1:00000000f8b0a8de
---

# GE-S5-residual: Open dense weak approximation sets for χ<0

## Statement

For χ<0 the metrics in O admitting a single orbit within 1/k of their own Liouville probability form an open dense set for each k≥1. Intersect and choose witnesses to obtain individual weak convergence.

For every k≥1 the locus E_k admitting a single orbit with d_w(η_γ,m_h)<1/k is relatively open dense in O. Every h in their intersection has a sequence converging individually.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-region](GE-D1-region.md), [GE-D2-ref](GE-D2-ref.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D4-chi](GE-D4-chi.md).

## Proof

Outline. Reference argument (paper/sections/05-selection.tex:206–219).

~~~tex
For $k\ge1$ put
\[
 E_k=\{h\in\mathcal O:\text{some closed }h\text{-geodesic }\gamma
                  \text{ satisfies }d_w(\eta_\gamma,m_h)<1/k\}.
\]
Each $E_k$ is open in $\mathcal O$. By Lemma~\ref{lem:nondegenerate}
the witnessing orbit continues, and both its normalized orbital
measure and $m_h$ vary continuously. Each $E_k$ is dense by
Proposition~\ref{prop:selection}, since $m_{h_j}\rightharpoonup m_g$
along the approximating metrics there. Hence $\bigcap_k E_k$ is
residual in $\mathcal O$.

At a fixed metric $g$ in this intersection choose one witnessing
orbit for each $k$. Their probabilities converge to $m_g$.
~~~

Use [GE-P5.3](GE-P5.3.md), [GE-S5-move](GE-S5-move.md), [GE-S2-cont](GE-S2-cont.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:205-219.

## Lean correspondence

Reduction. The remaining manuscript premises are open.

- Adapt `GrassmannianEquidistribution.residual_individual_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Residual.lean:40` at `836d63c`.
- Adapt `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_53f28653138d | scope: statement | verdict: pass | campaign/reviews/selection-statement-v1.md
