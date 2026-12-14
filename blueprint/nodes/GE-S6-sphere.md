---
id: GE-S6-sphere
kind: step
status: statement-frozen
source: "§6 cor:sphere (overleaf/sections/06-conclusion.tex:9) · paper/sections/06-conclusion.tex:115-126 · paper/sections/01-introduction.tex:97-100"
package: special
statement_inputs: [GE-D1-liouville, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D4-chi]
proof_inputs: [GE-S6-inject, GE-S2-Fourier, GE-S2-low, GE-S2-liouville, GE-L2.2]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.sphereUniqueness
lean_module: GrassmannianYangyang.Frozen.Paper.SphereUniqueness
lean_fingerprint: n1:000000007b759bb7
---

# GE-S6-sphere: Uniqueness on sphere and projective plane

## Statement

Apply transport recursively to μ−m_g from its zero and first modes. All positive modes vanish, then the negative modes by conjugation. Descend uniqueness to the projective plane.

For every smooth g on S² or ℝP² the admissible fibre consists exactly of m_g.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-admissible](GE-D1-admissible.md).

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

Use [GE-S6-inject](GE-S6-inject.md), [GE-S2-Fourier](GE-S2-Fourier.md), [GE-S2-low](GE-S2-low.md), [GE-S2-liouville](GE-S2-liouville.md), [GE-L2.2](GE-L2.2.md) for this implication. The detailed argument is located at paper/sections/01-introduction.tex:97-100.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_9540dcaf6b52 | scope: statement | verdict: pass | campaign/reviews/special-rigidity-statement-v1.md
