---
id: GE-S2-Fourier
kind: step
status: statement-frozen
source: "§2 eq:fourier (overleaf/sections/02-preliminaries.tex:158) · overleaf/sections/02-preliminaries.tex:146-165 · paper/sections/02-preliminaries.tex:89-100"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-frame, GE-X-blpSmoothProjection, GE-X-blpExpansion]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.transportModes
lean_module: GrassmannianYangyang.Frozen.Paper.TransportModes
lean_fingerprint: n1:000000005c661198
---

# GE-S2-Fourier: Raising and lowering transport

## Statement

With η±=(X∓iH)/2, η± maps degree k to k±1 and (Xu)ₖ=η₊uₖ₋₁+η₋uₖ₊₁ for every integer k. Test the bracket identity against single modes.

For every scalar distribution u the transport equation is equivalent to η₊u_{k−1}+η₋u_{k+1}=0 for every integer k.

## Conventions

With complex bilinear testing relative to Liouville probability, ⟨uₖ,φ⟩=⟨u,φ₋ₖ⟩. The formal transpose of each η± is −η± since X,V preserve Liouville and so does their bracket.

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. GE-S2-frame gives [V,η±]=±iη±. On smooth tests this shifts each degree by ±1. Transpose against the opposite test degree to obtain (η±u)ₖ=η±(uₖ∓₁), using smooth Fourier convergence to project. Add the identities and use GE-X-blpExpansion for uniqueness of a distribution from all modes.

Reference argument (paper/sections/02-preliminaries.tex:89–100).

~~~tex
Write $\Omega_k=\ker(V-ik)$ for the space of $k$th fiber modes
on $S_gM$, equivalently the sections of the corresponding complex
line bundle over $M$. For $\eta_\pm=(X\mp iH)/2$ and the Fourier
components $u_k$ of a distribution $u$, one has
\begin{equation}\label{eq:fourier}
 X=\eta_++\eta_-,\quad
 \eta_\pm:\Omega_k\longrightarrow\Omega_{k\pm1},\quad
 Xu=0\ \Longleftrightarrow\
 \eta_+u_{k-1}+\eta_-u_{k+1}=0\quad(k\in\mathbb Z).
\end{equation}
Indeed, $[V,\eta_\pm]=\pm i\eta_\pm$ gives the mapping property,
and the mode equations follow by testing against single modes.
~~~

Use [GE-S2-frame](GE-S2-frame.md), [GE-X-blpSmoothProjection](GE-X-blpSmoothProjection.md), [GE-X-blpExpansion](GE-X-blpExpansion.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:89-100.

## Lean correspondence

The convention is the one used for the direct reconstruction step GE-S2-Szego, including degree zero.

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.Surface.dualMode_turn` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:51` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Surface.flowDerivative` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:56` at `836d63c`.

## Open issues

The displayed projection identity is the general interface. The positive-mode Szegő argument remains a separate specialization.

## Review log
- 2026-12-13 | reviewer: ctx_250e214686f5 | scope: statement | verdict: pass | campaign/reviews/fourier-rules-statement-v1.md
