---
id: GE-S6-inject
kind: step
status: statement-frozen
source: "paper/sections/06-conclusion.tex:115-123"
package: special
statement_inputs: [GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D4-chi, GE-D1-flow]
proof_inputs: [GE-X-BLP-genusZero]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.loweringInjective
lean_module: GrassmannianYangyang.Frozen.Paper.LoweringInjective
lean_fingerprint: n1:00000000849b5c21
---

# GE-S6-inject: Injectivity of lowering on the sphere

## Statement

On the two-sphere η₋ is injective on each positive degree, by absence of holomorphic k-differentials and elliptic regularity for distributions.

For every smooth metric on S², integer k≥1 and distribution w of fibre degree k, η₋w=0 implies w=0.

## Conventions

BLP arXiv 2301.07391v3, SHA-256 `897afa2d1b5176f5194d1662d98d43592178cf92311795536bd84e382e2cb774`. Use the lowering operator on degree k viewed as a line-bundle operator on the base.

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. In an oriented local orthonormal frame its principal part after removing the output phase is (e₁+i e₂)/2 acting by directional derivatives. Its symbol has modulus |ξ|/2 for real cotangent ξ. Elliptic regularity on the base makes any distributional kernel element smooth. The smooth kernel dimension is zero for k≥1.

Reference argument (paper/sections/06-conclusion.tex:115–127).

~~~tex
For $M=S^2$ and $\mu\in\mathcal P_g$ put $u=\mu-m_g$, as a
distribution relative to $m_g$. Then $Xu=0$ and $u_0=u_1=0$.
As in \cite[Lemmas~2.2 and~5.2]{BLP}, the operator $\eta_-$ on
$\Omega_k$ is injective for $k\ge1$ since the sphere has no
nonzero holomorphic $k$-differentials. Elliptic regularity gives
the same injectivity on distributions. Starting at $k=1$ in
\eqref{eq:fourier} and proceeding by induction gives $u_k=0$
for all $k>0$. The negative modes vanish by conjugation.
This part of the proof of \cite[Lemma~5.2]{BLP} uses no curvature
assumption. Thus $\mathcal P_g=\{m_g\}$ for every metric on $S^2$,
and the same holds on $\mathbb{RP}^2$ by the lift in
Section~\ref{sec:measures}. The weak-limit argument following
\eqref{eq:averages} proves the corollary.
~~~

The source argument is located at paper/sections/06-conclusion.tex:115-123.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

Propose external GE-X-BLP-genusZero for Lemma 2.2(i) p. 9, dim ker(η₋ on smooth degree k)=max(1−2k,0) for every integer k on a closed oriented genus-zero surface. Supply the elliptic regularity bridge internally. The authors of the present paper observe that the induction in the proof of BLP Lemma 5.2, p. 24, (5.3), uses no curvature assumption (paper/sections/06-conclusion.tex:115–123). No second stub for that induction is needed.

## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
