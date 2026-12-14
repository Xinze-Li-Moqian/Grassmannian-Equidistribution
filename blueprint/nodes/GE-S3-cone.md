---
id: GE-S3-cone
kind: step
status: statement-frozen
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:120-142"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-flow, GE-D1-base, GE-D1-area]
proof_inputs: [GE-S3-cut, GE-S2-WF-local]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.cone
lean_module: GrassmannianYangyang.Frozen.Paper.Cone
lean_fingerprint: n1:000000001d746130
---

# GE-S3-cone: Negative cone exclusion

## Statement

For the positive local expansion with uniformly bounded coefficients on compacts, the localized sequence is bounded by a fixed C² seminorm. In ξθ≤−c‖ξ‖ the Fourier transform is bounded by C(CN)^N(1+‖ξ‖)^(-N), with C depending on chart, coefficient bound and c>0.

For each c>0 and every integer N≥1 the localized transforms satisfy |û_N(ξ)|≤C(CN)ᴺ(1+|ξ|)⁻ᴺ when ξ_θ≤−c|ξ|, with C independent of N and ξ. Thus WF_A(u) avoids ξ(V)<0.

## Conventions

For an oriented angular chart e write dm_g=ρ(x) dx dθ with ρ=√det(gᵢⱼ)/(2π A_g). The chart pairing L(ψ)=u(ψ∘e), extended by zero off the chart, already contains ρ. Thus the localized Euclidean Fourier integral uses χρaₖ as base amplitude and frequency ξθ−k in the angle. The factor ρ is bounded on the fixed compact base support and costs no angular derivatives. Keep the phase exp(−i〈z,ξ〉) (paper/sections/03-conjugate-points.tex:105–142).

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:120–142).

~~~tex
The distributions $u_N=\chi\psi_Nu$ form a bounded set in
$\mathcal E'$ since two integrations by parts in the angle bound
their action on a test by a fixed $C^2$ seminorm times
$C\sum_{k\ge1}k^{-2}$. Use the Fourier phase
$e^{-i(x\cdot\xi_x+\theta\xi_\theta)}$. The base factor satisfies
$|\widehat{\chi a_k}|\le\|\chi a_k\|_{L^1}$ uniformly in $k$.
For the angular factor, integration by parts $N+2$ times for
$|\tau|\ge1$ and the trivial
bound otherwise give
$|\widehat\psi_N(\tau)|\le C(CN)^N(1+|\tau|)^{-N-2}$, increasing
$C$ if necessary. Thus in a cone $\xi_\theta\le-c|\xi|$, $c>0$,
\begin{equation}\label{eq:cutoff}
 \begin{aligned}
 |\widehat u_N(\xi_x,\xi_\theta)|
   &\le C(CN)^N\sum_{k\ge1}(1+|\xi_\theta-k|)^{-N-2}\\
   &\le C'(C'N)^N(1+|\xi|)^{-N}.
 \end{aligned}
\end{equation}
Here $|\xi_\theta-k|\ge c|\xi|+k$. The criterion in
\cite[Proposition~B.2]{SW} requires a bounded sequence agreeing with
$u$ near the point and satisfying this conic estimate. A fixed
smooth base cutoff is admissible because all the decay in this cone
comes from the angular factor.
~~~

Use [GE-S3-cut](GE-S3-cut.md), [GE-S2-WF-local](GE-S2-WF-local.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:120-142.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.analytic_estimate_of_positive_modes` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/PositiveModes.lean:76` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.HasPositiveAngularExpansion.nonneg_of_mem_chartAnalyticWaveFrontSet` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Angular.lean:23` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
