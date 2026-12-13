---
id: GE-S6-inject
kind: step
status: statement-specified
source: "§6 cor:sphere (overleaf/sections/06-conclusion.tex:9) · paper/sections/06-conclusion.tex:115-123"
package: special
statement_inputs: [GE-D2-mode]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
---

# GE-S6-inject: Injectivity of lowering on the sphere

## Statement

On the two-sphere η₋ is injective on each positive degree, by absence of holomorphic k-differentials and elliptic regularity for distributions.

For every smooth metric on S², integer k≥1 and distribution w of fibre degree k, η₋w=0 implies w=0.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:115–127).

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

- [doubt] BLP Lemmas 2.2 and 5.2 are cited for an argument without a curvature assumption. This is distinct from all four registered BLP inputs.

## Review log
