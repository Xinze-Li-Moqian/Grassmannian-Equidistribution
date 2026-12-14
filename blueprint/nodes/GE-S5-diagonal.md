---
id: GE-S5-diagonal
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:179-193"
package: selection
statement_inputs: [GE-D4-L, GE-D4-push, GE-D1-area, GE-D1-sym, GE-D4-curve, GE-D2-radial, GE-D4-current, GE-D4-intersection, GE-D4-length, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D1-base, GE-D1-reverse]
proof_inputs: [GE-S5-moments, GE-S4-orbit, GE-S5-current]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.diagonalSelection
lean_module: GrassmannianYangyang.Frozen.Paper.DiagonalSelection
lean_fingerprint: n1:00000000318ea4c5
---

# GE-S5-diagonal: Diagonal selection of metrics and orbits

## Statement

Use a countable dense smooth family starting with 1, smooth seminorm bounds and strictly increasing indices. The same weighted measures have mass tending to A_g, base laws tending to area and endpoint currents tending to C_g.

There exist n(m) strictly increasing and h_m∈O tending smoothly to g with ν_m=w_{n(m)}ν_{γ_{c_{n(m)}}(h_m)}, π∗ν_m ⇀ dA_g and 𝒞_{h_m}(ν_m)→C_g simultaneously.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D4-L](GE-D4-L.md), [GE-D4-push](GE-D4-push.md), [GE-D1-area](GE-D1-area.md), [GE-D1-sym](GE-D1-sym.md).

## Proof

Outline. Choose (w_n,c_n) once for g before fixing any test list. For each m work on its own compact ball in ℝᵐ. At a single interior maximizer for n beyond the simultaneous threshold all m moment equations hold. Take n(m)>n(m−1) above that threshold and use that very maximizer for h_m. The weighted symmetrized full-period law then has endpoint current w_{n(m)}c_{n(m)} on the original E with multiplicity unchanged (paper/sections/05-selection.tex:127–139,158–193).

Reference argument (paper/sections/05-selection.tex:179–193).

~~~tex
Choose a countable uniformly dense family of smooth real tests
in $C(M)$ starting with $1$. For the first $m$ tests shrink the
ball so that every metric in it differs from $g$ by less than
$1/m$ in the first $m$ seminorms defining the smooth topology.
Choose strictly increasing indices $n(m)$ for which the first $m$
errors in \eqref{eq:moments} are less than $1/m$. Denote the
selected metrics by $h_m$, their geodesics by $\gamma_m$ and the
weighted measures by $\nu_m=w_{n(m)}\nu_{\gamma_m}$.
Then $h_m\to g$ smoothly. The constant test gives
$\nu_m(Y)\to A_g$, so uniform density gives convergence on all
base tests. Together with \eqref{eq:approx-current} we have
\begin{equation}\label{eq:diagonal}
 \pi_*\nu_m\rightharpoonup dA_g,\qquad
 \mathcal C_{h_m}(\nu_m)=w_{n(m)}c_{n(m)}\longrightarrow C_g .
\end{equation}
~~~

Use [GE-S5-moments](GE-S5-moments.md), [GE-S4-orbit](GE-S4-orbit.md), [GE-S5-current](GE-S5-current.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:179-193.

## Lean correspondence

Statement candidate `GrassmannianYangyang.diagonalSelection` in `GrassmannianYangyang.Frozen.Paper.DiagonalSelection`, selecting strictly increasing `i : ℕ → ℕ`, smooth interior metrics `h m → g`, and marked orbits `a m` whose weighted symmetrized measures `ν m` plug directly into `GE-S5-limit` (`diagonalMeasureLimit`) and `GE-S5-normalize` (`normalizeWeightedOrbits`).

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
