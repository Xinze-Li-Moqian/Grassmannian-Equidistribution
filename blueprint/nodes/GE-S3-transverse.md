---
id: GE-S3-transverse
kind: step
status: statement-frozen
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:186-192"
package: analytic
statement_inputs: [GE-D2-KS, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-X-symplecticReturn, GE-X-abbondandoloMajer]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.crossings
lean_module: GrassmannianYangyang.Frozen.Paper.Crossings
lean_fingerprint: n1:00000000af8c524b
---

# GE-S3-transverse: Accumulating transverse returns

## Statement

The forward homoclinic tail gives distinct crossings of the stable graph by global unstable arcs converging to the saddle, including the case of negative multipliers.

For an off-orbit transverse homoclinic, there exist distinct nonzero x_n→0 with unstable arcs through (x_n,0) transverse to y=0 in the stable chart.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Use the analytic section and stable graph at the marked period (paper/sections/03-conjugate-points.tex:176–192). After a forward time shift into the local stable branch take successive hits near that period. A repeated hit would make the homoclinic periodic, hence on the limiting orbit. Each projected unstable branch is transverse since both flow manifolds contain X. In every neighborhood of each hit the arc contains points with y≠0. Thus distinct x_n≠0 accumulate at 0, with no uniform arc size or multiplier sign required.

Reference argument (paper/sections/03-conjugate-points.tex:176–192).

~~~tex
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
~~~

Use [GE-S3-stable](GE-S3-stable.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:186-192.

## Lean correspondence

Adapt `frequent_marks` to trap a whole reversed branch germ at one late visit. `constant_at_transverse` concludes constancy. Here retain the transverse velocities and construct C¹ arcs at the individual marks.

- Adapt `GrassmannianEquidistribution.FlowCoordinates.frequent_marks` from `formalization/GrassmannianEquidistribution/Dynamics/Flow/HomoclinicReturns.lean:43` at `836d63c`.
- Adapt `GrassmannianEquidistribution.constant_at_transverse` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Transverse.lean:23` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
