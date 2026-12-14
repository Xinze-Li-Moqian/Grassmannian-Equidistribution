---
id: GE-L3.3
kind: lemma
status: statement-frozen
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · overleaf/sections/03-conjugate-points.tex:74-90 · paper/sections/03-conjugate-points.tex:84-103 · paper/sections/03-conjugate-points.tex:105-157"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-mode, GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-area]
proof_inputs: [GE-S3-positive, GE-S3-clear]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticBound
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticBound
lean_fingerprint: n1:00000000fad7723f
---

# GE-L3.3: Lemma 3.3 · One-sided analytic wavefront

## Statement

Let $g$ be a real-analytic metric on a closed oriented surface.
Suppose that $Xu=0$ and that in every local oriented analytic
angular chart
$$
 u(x,\theta)=\sum_{k\ge1}a_k(x)e^{ik\theta},
 \qquad \sup_{k\ge1}\|a_k\|_{L^\infty(K)}<\infty
$$
for each compact subset $K$ of the base chart. Then
$$
 \mathrm{WF}_A(u)\subseteq
 \bigl\{((x,v),\xi)\in T^*(S_gM)\setminus 0 :
   \xi(X_{(x,v)})=0,\ \xi(V_{(x,v)})>0\bigr\}.
$$
Moreover, $u$ is analytic near every $(x,v)\in S_gM$ for which
$\gamma_{x,v}$ admits a negative compactly supported index variation.

## Conventions

Use the pushforward of the test pairing in an analytic chart e, so L(ψ)=u(ψ∘e) on compactly supported tests extended by zero. With dm_g=ρ(x) dx dθ the Euclidean scalar distribution is ψ↦L(ψ/ρ). Multiplication by ρ and by 1/ρ are analytic order-zero operators, so both readings have the same analytic wavefront set. Transport covectors by the transpose of the inverse flow derivative. Test the angular sign against ∂θ in each oriented chart (paper/sections/03-conjugate-points.tex:88–102, 143–163).

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:106–156).

~~~tex
We first exclude $\xi(V)<0$. In analytic base and angle coordinates
take a fixed smooth compactly supported base cutoff $\chi$ equal
to one near the given base point. Choose angular cutoffs $\psi_N$
supported in a common compact subinterval, equal to one on a common
neighborhood of the given angle, with uniformly bounded derivatives
through order two and
\[
 \|\psi_N^{(N+2)}\|_\infty\le C(CN)^N .
\]
Indeed, convolve a fixed smooth cutoff with $N$ copies of a unit-mass
mollifier rescaled to support radius $\varepsilon/N$, for small fixed
$\varepsilon$. Apply two derivatives to the cutoff and one to each
mollifier, whose differentiated $L^1$ norm is $O(N)$.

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

Analytic elliptic regularity for $X$ gives
$\WF_A(u)\subset\{\xi(X)=0\}$. Since each $\varphi_t^g$ is an
analytic diffeomorphism and $(\varphi_t^g)^*u=u$, covariance makes
$\WF_A(u)$ invariant under cotangent transport. For
$(z,\xi)\in\WF_A(u)$ take $\xi_t$ and $j(t)=\xi_t(V)$ as in
Section~\ref{sec:fourier}. Then $j$ is a nonnegative Jacobi solution
and cannot vanish together with its derivative. A zero would be a
minimum, so $j>0$. This proves \eqref{eq:wavefront}.

Over a direction with a negative variation, such a solution is
impossible by \eqref{eq:positive-jacobi}. Hence there is no analytic
wavefront covector there. By closedness and conicity, the same
holds over a neighborhood, and $u$ is analytic on that neighborhood.
~~~

Use [GE-S3-positive](GE-S3-positive.md), [GE-S3-clear](GE-S3-clear.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:105-157.

## Lean correspondence

The global scalar-distribution conclusion of `GrassmannianEquidistribution.lemma33` omits positivity after arbitrary cotangent transport. The frozen target `GrassmannianYangyang.analyticBound` pairs `strictPositive` and `clear` under the same `Expansion u none` premise.

- Adapt `GrassmannianEquidistribution.lemma33` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Analytic.lean:38` at `836d63c`.

## Open issues

- [note] The proof uses the transport specialization of Lemma 2.9 and the strict square identity. It does not require a general analytic PDE theorem.

## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
