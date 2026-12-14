---
id: GE-S3-positive
kind: step
status: statement-frozen
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:144-151"
package: analytic
statement_inputs: [GE-D2-wave, GE-D1-flow, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-area]
proof_inputs: [GE-S3-cone, GE-L2.9, GE-S2-WF-X, GE-L2.5]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.strictPositive
lean_module: GrassmannianYangyang.Frozen.Paper.StrictPositive
lean_fingerprint: n1:000000001871d692
---

# GE-S3-positive: Strict positivity after transport

## Statement

Analytic transport invariance gives ξ(X)=0 and j(t)=ξₜ(V)≥0 for all t. A zero forces j′=0 there, impossible for a nonzero characteristic covector.

For every (z,ξ)∈WF_A(u) one has ξ(X_z)=0 and ξ_t(V)>0 for every real t under inverse-transpose flow transport.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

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

Use the pullback clause of GE-L2.9 for the analytic flow maps, the direct vector-field characteristic proof GE-S2-WF-X, then GE-S3-cone and the GE-L2.5 Jacobi transport formula. This uses no general PDE beyond transport.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.MotionAtlas.analytic_time_maps` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.FlowAtlas.waveFront_bound` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.waveFront_bound` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:70` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
