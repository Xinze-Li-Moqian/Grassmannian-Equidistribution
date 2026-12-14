---
id: GE-P3.4
kind: proposition
status: statement-frozen
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · overleaf/sections/03-conjugate-points.tex:93-98 · paper/sections/03-conjugate-points.tex:159-164 · paper/sections/03-conjugate-points.tex:166-199"
package: analytic
statement_inputs: [GE-D2-index, GE-D2-KS, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-S3-saturate, GE-S3-transverse, GE-S3-factor, GE-S3-continue, GE-S2-liouville, GE-S3-realize, GE-S3-stable]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticRigidity
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticRigidity
lean_fingerprint: n1:00000000a2eb2ea0
---

# GE-P3.4: Proposition 3.4 · Analytic rigidity

## Statement

Let $g$ be a real-analytic metric on a closed connected oriented
surface. Suppose its geodesic flow has a hyperbolic periodic orbit
$\Gamma$ admitting a negative compactly supported index variation
and a transverse homoclinic. Then $\mathcal P_g=\{\mathfrak{m}_{g}\}$.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-index](GE-D2-index.md), [GE-D2-KS](GE-D2-KS.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:167–198).

~~~tex
For $\mu\in\mathcal P_g$ form $u$ as in \eqref{eq:positive-modes}.
Lemma~\ref{lem:analytic} makes $u$ analytic near $\Gamma$. It is
analytic on the flow saturation of this neighborhood, since flow
maps are analytic and preserve $u$ as a distribution. Invariance
is therefore a pointwise identity there. Write $c$ for the value
on $\Gamma$. Both $W^s(\Gamma)$ and $W^u(\Gamma)$ lie in the
saturation, and $u=c$ on them by convergence to $\Gamma$ in forward
and backward time, respectively.

Take an analytic transverse section $\Sigma$ through $p\in\Gamma$.
Its local return is analytic by the implicit function theorem.
By the analytic stable manifold theorem
\cite[Theorem~3.1]{AbbondandoloMajer}, choose analytic coordinates
on $\Sigma$ with $p=(0,0)$ and the local stable curve given by
$y=0$. If the germ of $u|_\Sigma-c$ at $p$ is nonzero, its
convergent power series gives
\[
 u|_\Sigma(x,y)-c=y^m B(x,y),\qquad m\ge1,\qquad B(x,0)\not\equiv0 .
\]
Successive returns of the forward tail of the transverse homoclinic
give distinct points $(x_n,0)\to(0,0)$, $x_n\ne0$, at which global
unstable arcs cross the local stable curve transversely. Along each
arc $u=c$. Dividing by $y^m$ off the stable curve and taking the
limit at the crossing gives $B(x_n,0)=0$. This contradicts the
one-variable analytic identity theorem. The argument allows negative
multipliers and complex-valued $u$.

Thus $u=c$ in an open flow box. By \eqref{eq:wavefront}, $u-c$
satisfies \eqref{eq:unique-continuation} on the connected analytic
manifold $S_gM$, so $u\equiv c$. Its zeroth mode vanishes, hence
$c=0$. The negative modes of $\mu-m_g$ are conjugates of the positive
ones, and its zeroth mode is zero. Therefore $\mu=m_g$.
~~~

Use [GE-S3-saturate](GE-S3-saturate.md), [GE-S3-transverse](GE-S3-transverse.md), [GE-S3-factor](GE-S3-factor.md), [GE-S3-continue](GE-S3-continue.md), [GE-S2-liouville](GE-S2-liouville.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:166-199.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.proposition34` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Proof.lean:40` at `836d63c`.
- Adapt `ExternalInputs.proposition34` from `formalization/ExternalInputs/AnalyticApplications.lean:117` at `836d63c`.

Registered scope of the proposed route includes `ExternalInputs.abbondandoloMajer`, `ExternalInputs.blpExpansion`, `ExternalInputs.blpSmoothProjection`, `ExternalInputs.blpSzego`, `ExternalInputs.liouville`, `ExternalInputs.strohmaierWitten`, `ExternalInputs.symplecticReturn`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
