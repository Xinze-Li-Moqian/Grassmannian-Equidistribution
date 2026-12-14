---
id: GE-S3-realize
kind: step
status: statement-frozen
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:167-170 · paper/sections/02-preliminaries.tex:106-134"
package: analytic
statement_inputs: [GE-D1-admissible, GE-D2-wave, GE-D2-mode, GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-area]
proof_inputs: [GE-L2.6, GE-L3.3, GE-S2-disint, GE-X-liouville]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.positivePart
lean_module: GrassmannianYangyang.Frozen.Paper.PositivePart
lean_fingerprint: n1:000000009cf83d0a
---

# GE-S3-realize: Realize the positive spectrum on the analytic bundle

## Statement

Take the strictly positive part of μ−m_g. In analytic angular charts its mode densities are uniformly bounded, and weak transport gives the analytic wavefront bound and regularity near the marked orbit.

For μ∈P_g the positive part u has coefficients bounded by one, Xu=0 and u is analytic on a neighborhood of any periodic orbit admitting a negative test.

## Conventions

Write dm_g=ρ(x) dx dθ with ρ=√det(gᵢⱼ)/(2π A_g). The bound one applies to the scalar coefficients aₖ(x)=∫exp(−ikθ) dμₓ(θ), k≥1, for conditional probabilities, simultaneously almost everywhere. In the pushforward chart pairing these become ρaₖ. Divide the Euclidean test by ρ to recover the scalar series before applying the bound one. The positive part is (F−1)/2 (paper/sections/02-preliminaries.tex:106–134 and paper/sections/03-conjugate-points.tex:167–170).

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Use u=(F−1)/2 from paper/sections/02-preliminaries.tex:106–134. In analytic angular coordinates write dm_g=ρ(x) dx dθ with positive analytic ρ. Apply the m_g-relative functional to ψ/ρ for each compactly supported Euclidean test ψ extended by zero in the chart. This gives precisely the scalar series of paper/sections/03-conjugate-points.tex:105–125. Intersect the countably many full-measure sets for the coefficient bounds. Transport concerns the scalar u, so no coordinate divergence term is added to the pointwise first integral.

Reference argument (paper/sections/03-conjugate-points.tex:167–174).

~~~tex
For $\mu\in\mathcal P_g$ form $u$ as in \eqref{eq:positive-modes}.
Lemma~\ref{lem:analytic} makes $u$ analytic near $\Gamma$. It is
analytic on the flow saturation of this neighborhood, since flow
maps are analytic and preserve $u$ as a distribution. Invariance
is therefore a pointwise identity there. Write $c$ for the value
on $\Gamma$. Both $W^s(\Gamma)$ and $W^u(\Gamma)$ lie in the
saturation, and $u=c$ on them by convergence to $\Gamma$ in forward
and backward time, respectively.
~~~

Use [GE-L2.6](GE-L2.6.md), [GE-L3.3](GE-L3.3.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:106-134.

## Lean correspondence

Adapt the scalar chart distribution to the Liouville pairing. The frozen target requires the quantitative coefficient bound one and positivity after arbitrary cotangent transport. Weak invariance of the subtracted constant uses [GE-X-liouville](GE-X-liouville.md).

- Adapt `GrassmannianEquidistribution.Surface.positiveAngularSpectrum_of_weakLimit` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/PositiveSeries.lean:34` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.analytic_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Admissible.lean:48` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
