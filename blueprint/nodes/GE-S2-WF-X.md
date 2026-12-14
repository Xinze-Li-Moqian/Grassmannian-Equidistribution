---
id: GE-S2-WF-X
kind: step
status: statement-frozen
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:281-284 · paper/sections/02-preliminaries.tex:253-257 · paper/sections/03-conjugate-points.tex:144-147"
package: fourier
statement_inputs: [GE-D2-wave, GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: [GrassmannianEquidistribution.Microlocal.SolvesAnalyticTransport.characteristic]
lean_target: GrassmannianYangyang.characteristic
lean_module: GrassmannianYangyang.Frozen.Paper.Characteristic
lean_fingerprint: n1:00000000acfc4360
---

# GE-S2-WF-X: Transport characteristic set

## Statement

For the homogeneous analytic vector field equation Xu=0, each analytic wavefront covector annihilates X.

If X is analytic and Xu=0 distributionally, every (z,ξ)∈WF_A(u) satisfies ξ(X_z)=0.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:144–151).

~~~tex
Analytic elliptic regularity for $X$ gives
$\WF_A(u)\subset\{\xi(X)=0\}$. Since each $\varphi_t^g$ is an
analytic diffeomorphism and $(\varphi_t^g)^*u=u$, covariance makes
$\WF_A(u)$ invariant under cotangent transport. For
$(z,\xi)\in\WF_A(u)$ take $\xi_t$ and $j(t)=\xi_t(V)$ as in
Section~\ref{sec:fourier}. Then $j$ is a nonnegative Jacobi solution
and cannot vanish together with its derivative. A zero would be a
minimum, so $j>0$. This proves \eqref{eq:wavefront}.
~~~

Localize the X equation with analytic coefficients in each chart. Apply the strict characteristic theorem to annihilate the field. This proves the first-order homogeneous case of SW App. C p. 35 directly.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.inner_eq_zero_of_analytic_vector_field` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean:159` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.SolvesAnalyticTransport.characteristic` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean:181` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_40dcd2d61c14 | scope: statement | verdict: pass | campaign/reviews/fourier-wavefront-statement-v1.md
