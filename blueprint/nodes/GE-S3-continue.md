---
id: GE-S3-continue
kind: step
status: statement-frozen
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:194-198"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-mode, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-L2.6, GE-T2.10]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.continuation
lean_module: GrassmannianYangyang.Frozen.Paper.Continuation
lean_fingerprint: n1:000000009da7ccf1
---

# GE-S3-continue: Global continuation and recovery of the measure

## Statement

If the positive part equals a constant on an open flow box, subtract it on the connected analytic unit bundle. The wavefront contains no opposite pair, hence the difference vanishes globally. The zeroth mode and conjugation determine μ.

If the positive part u of μ−m_g equals c on a nonempty open flow box and its analytic wavefront satisfies ξ(V)>0 everywhere, then u≡c=0 and μ=m_g.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:194–198).

~~~tex
Thus $u=c$ in an open flow box. By \eqref{eq:wavefront}, $u-c$
satisfies \eqref{eq:unique-continuation} on the connected analytic
manifold $S_gM$, so $u\equiv c$. Its zeroth mode vanishes, hence
$c=0$. The negative modes of $\mu-m_g$ are conjugates of the positive
ones, and its zeroth mode is zero. Therefore $\mu=m_g$.
~~~

Use [GE-S3-realize](GE-S3-realize.md), [GE-T2.10](GE-T2.10.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:194-198.

## Lean correspondence

Adapt continuation to the chart densities and extend the law linearly off smooth tests. For measure recovery use the undoubled normalization u=(F−1)/2.

- Adapt `GrassmannianEquidistribution.constant_of_one_sided_waveFront` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Continuation.lean:24` at `836d63c`.
- Adapt `GrassmannianEquidistribution.probability_eq_of_constant` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/MeasureIdentity.lean:28` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.liouville_of_patch` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Patch.lean:42` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
