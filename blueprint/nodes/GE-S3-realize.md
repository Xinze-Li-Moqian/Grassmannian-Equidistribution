---
id: GE-S3-realize
kind: step
status: accepted
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:167-170 · paper/sections/02-preliminaries.tex:106-134"
package: analytic
statement_inputs: [GE-D1-admissible, GE-D2-wave, GE-D2-mode, GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-area]
proof_inputs: [GE-L2.6, GE-L3.3, GE-S2-disint, GE-X-liouville, GE-D1-normal, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.positivePart
lean_module: GrassmannianYangyang.Frozen.Paper.PositivePart
lean_fingerprint: n1:000000009cf83d0a
provider_target: GrassmannianYangyang.Provider.positivePart
provider_module: GrassmannianYangyang.Provider.Paper.PositivePart
layer: paper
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

Outline. Follow paper/sections/02-preliminaries.tex:106–134 and paper/sections/03-conjugate-points.tex:167–170. Adapt `GrassmannianEquidistribution.SmoothMetric.analytic_admissible` and `GrassmannianEquidistribution.Surface.positiveAngularSpectrum_of_weakLimit` to the undoubled positive series with Liouville-relative tests.

### Step 1: Extract exactly the positive modes

Justification: Write m for Liouville probability and P for its integration functional. Apply the admissible clause of [GE-L2.6](GE-L2.6.md) to μ, then its first clause to the resulting Low witness. Obtain F with Series and weak transport. Set u(f)=(F(f)−P(f))/2. Integration against m defines a distribution by linearity and the uniform order-zero test bound on the compact bundle. Hence u is a distribution by subtraction and scaling. For every smooth test, subtract P(f) from the convergent series and divide by two. Unfolding verticalModes leaves exactly the finite sums of μ applied to dualMode at k+1, k=0,…,n−1. This proves Part. The constant density has zero positive modes by circle averaging.

### Step 2: Check weak transport of the difference

Justification: Apply [GE-X-liouville](GE-X-liouville.md) to the oriented metric and divide its invariant measure by 2π times total area. For a smooth complex test apply invariance separately to the real and imaginary parts. The integral of f∘φₜ against m is constant in t. Differentiate at zero under the integral, justified by the uniform bound on the time derivative on [−1,1] times the compact bundle. Thus P(Xf)=0. Since F(Xf)=0 from Step 1, u(Xf)=0.

### Step 3: Choose the bounded coefficients in each frame

Justification: Use [GE-S2-disint](GE-S2-disint.md) for a Markov kernel Qₓ over normalized area concentrated on the correct fiber almost everywhere. In a given analytic angular frame over U, write w for the complex coordinate of a unit vector in that frame on the whole circle over U, extending w by zero outside π⁻¹U. It is Borel and |w|≤1. Define a k x by integrating the conjugate of w raised to k+1 against Qₓ. Kernel measurability gives a measurable function on M and the probability bound gives |a k x|≤1 simultaneously for all k. Use C=1 on every compact subset of U. This definition avoids any choice of angle across the chart cut.

### Step 4: Identify the test pairings mode by mode

Justification: Take a smooth test f with closed support in the chart source. Disintegrate the μ integral of dualMode for frequency l=k+1. On a fiber with starting angle φ the inner Haar average is the integral of exp(ilτ) f(x,φ+τ). Translation θ=φ+τ turns this into exp(−ilφ) times the Haar integral of exp(ilθ) f(x,θ). Outside U it vanishes. All integrands are bounded, so Fubini and integration over Qₓ give precisely the m integral of a k x times exp(ilθ) f. The support condition permits the chart angle in this formula. In Euclidean coordinates the density is ρa k x, so testing against ψ/ρ recovers the scalar coefficient a k x. Summing the equalities before passing to the limit in Part proves the required convergence, hence Expansion u (some 1).

### Step 5: Retain both analytic conclusions

Justification: Reuse the same coefficients and constants for Expansion u none, whose extra bound implication is vacuous. [GE-L3.3](GE-L3.3.md) gives Pos u including every time and target chart, and for each smooth compactly supported negative test the required open neighborhood and analytic representative relative to m. Return both conclusions with Part and the quantitative expansion. In particular a negative test at a marked direction translates along its orbit by bₜ(s)=b(s+t), preserving index by change of variable and the flow law. The local representatives agree on overlaps by testing their continuous difference against bumps and using the positive Liouville density. They therefore give an analytic representative around the orbit.

## Lean correspondence

Adapt the scalar chart distribution to the Liouville pairing. The frozen target requires the quantitative coefficient bound one and positivity after arbitrary cotangent transport. Weak invariance of the subtracted constant uses [GE-X-liouville](GE-X-liouville.md).

- Adapt `GrassmannianEquidistribution.Surface.positiveAngularSpectrum_of_weakLimit` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/PositiveSeries.lean:34` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.analytic_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Admissible.lean:48` at `836d63c`.

The provider uses the frozen disintegration kernel to integrate relative angle
characters on each fibre. Recovering the coefficient at the zero direction
and applying the rotation character law gives the local positive series. The
coefficient bound holds pointwise, since the kernel is Markov. Scaled subtraction
of the Liouville functional removes the constant and the doubling in the
frozen positive-mode series. The analytic-bound theorem then gives the
transported wavefront constraint and local regularity.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_f74f3600ede0 | scope: expansion | verdict: pass | campaign/reviews/analytic-realize-expansion-v1.md
- 2026-12-14 | reviewer: ctx_2c16be61d49f | scope: acceptance | verdict: pass | campaign/reviews/lead-3-realize-acceptance.md
