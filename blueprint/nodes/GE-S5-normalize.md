---
id: GE-S5-normalize
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:200-202"
package: selection
statement_inputs: [GE-D1-sym, GE-D1-liouville, GE-D4-mass, GE-D2-ref, GE-D1-metric, GE-D1-orbit, GE-D1-sphere, GE-D2-radial, GE-D1-reverse, GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.normalizeWeightedOrbits
lean_module: GrassmannianYangyang.Frozen.Paper.NormalizeWeightedOrbits
lean_fingerprint: n1:000000006c90add4
---

# GE-S5-normalize: Remove the positive weights

## Statement

Divide by the mass converging to A_g>0. The factors wₙℓₙ cancel and the individual symmetrized probabilities converge on every fixed reference bundle.

For the same marked γ_m and h_m, η_{γ_m}=ν_m/ν_m(Y) ⇀ m_g.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D4-mass](GE-D4-mass.md), [GE-D2-ref](GE-D2-ref.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Reference argument (paper/sections/05-selection.tex:195–202).

~~~tex
The bounded masses give weak subsequential compactness on $Y$.
Any limit $\nu$ is invariant for $g$ by \eqref{eq:invariance-limit},
is reversal symmetric and projects to $dA_g$.
Lemma~\ref{lem:current-continuity} and \eqref{eq:diagonal} give
$\mathcal C_g(\nu)=C_g$. Proposition~\ref{prop:angular} now forces
$\nu=L_g$. Thus the whole sequence converges to $L_g$.
Dividing by total mass cancels the weights and yields
$\eta_{\gamma_m}\rightharpoonup L_g/A_g=m_g$.
~~~

Use [GE-S5-limit](GE-S5-limit.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:200-202.

## Lean correspondence

Statement candidate `GrassmannianYangyang.normalizeWeightedOrbits` in `GrassmannianYangyang.Frozen.Paper.NormalizeWeightedOrbits`, aligning with frozen `GE-D4-mass` (`unnormalizedLiouville : FiniteMeasure (UnitSphere g)`), `GE-S2-weak`/`GE-L2.1` (`FiniteMeasure` weak convergence), and `GE-P5.3` (`referenceOrbit`). The weighted symmetrized orbital measure $w_n \nu_{a_n} = w_n (a_n).\mathrm{period} \cdot \eta_{a_n}$ is pushed forward by `radial (h n) r` in `FiniteMeasure (UnitSphere r)`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_04c5ad818c23 | scope: statement | verdict: pass | campaign/reviews/selection-normalize-statement-v1.md
