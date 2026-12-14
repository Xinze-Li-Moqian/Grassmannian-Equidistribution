---
id: GE-S2-low
kind: step
status: statement-frozen
source: "§2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:178-204 · paper/sections/02-preliminaries.tex:106-123 · paper/sections/01-introduction.tex:114-117"
package: fourier
statement_inputs: [GE-D1-admissible, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville]
proof_inputs: [GE-S2-disint, GE-X-blpSmoothProjection, GE-S2-generator]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.lowModes
lean_module: GrassmannianYangyang.Frozen.Paper.LowModes
lean_fingerprint: n1:00000000d2ef76de
---

# GE-S2-low: Low modes of admissible measures

## Statement

Conditional probabilities have zeroth coefficient one, all coefficients bounded by one and all odd ones zero. The associated distribution is real and invariant.

For every μ∈P_g, Xμ=0 distributionally, μ_k=a_k e^{ikθ} with |a_k|≤1 almost everywhere for all k, μ₀=1 and μ_k=0 for odd k.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Reference argument (paper/sections/02-preliminaries.tex:106–117).

~~~tex
For $\mu\in\mathcal P_g$ disintegrate over normalized area.
Use a local oriented orthonormal frame to write
\begin{equation}\label{eq:disintegration}
 d\mu=\frac{dA_g(x)}{A_g}\,d\mu_x(\theta),
 \qquad a_k(x)=\int e^{-ik\theta}\,d\mu_x(\theta).
\end{equation}
The conditional measures are probabilities almost everywhere.
Regard $\mu$ as a scalar distribution relative to the invariant
density $m_g$. Thus $X\mu=0$ and its $k$th mode is locally
$\mu_k=a_k(x)e^{ik\theta}$. A change of frame changes the coefficient
by the phase compensating the change of angle. We have
$|a_k|\le1$, $\mu_0=1$, and $\mu_k=0$ for odd $k$ by reversal.
~~~

Apply GE-S2-disint and GE-X-blpSmoothProjection to the angular coefficients. Reversal kills odd modes. Apply the forward implication of GE-S2-generator to express flow invariance as the distributional equation.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.zero_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:67` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.odd_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:75` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.firstIntegral_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:94` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.modeDensity_bound` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/ModeDensity.lean:39` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_5dd555bf6c72 | scope: statement | verdict: pass | campaign/reviews/fourier-positive-statement-v1.md
