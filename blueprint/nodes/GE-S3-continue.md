---
id: GE-S3-continue
kind: step
status: accepted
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
provider_target: GrassmannianYangyang.Provider.continuation
provider_module: GrassmannianYangyang.Provider.Paper.Continuation
layer: paper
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

Outline. Use paper/sections/03-conjugate-points.tex:194–198. Adapt `GrassmannianEquidistribution.constant_of_one_sided_waveFront`, `GrassmannianEquidistribution.SmoothMetric.liouville_of_patch` and `GrassmannianEquidistribution.probability_eq_of_constant` to chart densities and the undoubled positive series.

### Step 1: Prepare the global law

Justification: Choose the analytic atlas with chart at each point an oriented analytic angular chart with model E via L. The compact second-countable unit bundle is connected, since any separation would partition its connected circle fibers and their open projections would separate the base. Write m for Liouville probability and P(f)=∫f dm. On the complex subspace of smooth functions put w=u−aP. Part gives linearity there. Extend w by zero on an algebraic linear complement to obtain the linear map on all functions required by [GE-T2.10](GE-T2.10.md). Only smooth values are tested. The given representation gives zeroOn w V.

### Step 2: Supply the chart distributions

Justification: Pair ψ on the chart target with u applied to the zero extension of ψ∘e. It is smooth by compact support inside the chart. On each fixed compact support convergence to zero in all derivative seminorms gives TestNull after extension by the chain rule on compact chart overlaps and vanishing elsewhere. Thus this functional is continuous on each fixed-support Fréchet space by sequential continuity, hence on test functions by the inductive limit topology. Restricting to real tests gives a distribution v whose complex pairing recovers lawOn by complex linearity. The chart distribution of w is v minus the regular density aρ, where ρ is the positive analytic Liouville coordinate density.

### Step 3: Subtract the analytic density

Justification: At any nonzero frequency outside the wavefront of v take the defining uniformly supported witnesses v_N. Choose cutoffs χ_N in a compact ball inside their equality neighborhood, equal to one on a fixed smaller ball about the point. Convolve a fixed smooth plateau with N unit-mass mollifiers of radius ε/N for N≥1, choosing ε within both margins. Assign each derivative to a distinct mollifier to bound derivatives of order j≤N by C(CN)^j. Analyticity bounds derivatives of ρ by C^{j+1}j! on this compact ball. Leibniz and N integrations by parts along the frequency direction bound |η|^N times the Fourier modulus of aρχ_N by C′(C′(N+1))^N in every direction. Set χ₀=χ₁. Subtract these regular densities from v_N. They have uniform order zero, so the differences have a common order estimate on the union of the compact supports. A cutoff equal to one near that union leaves both Fourier evaluations unchanged. The smaller neighborhood and original cone therefore witness regularity of the difference in this direction. Every remaining wavefront frequency pairs positively with L(0,1) by hypothesis, excluding its negative.

### Step 4: Apply continuation and evaluate the constant mode

Justification: These chart witnesses give chartLaw. Apply the connected-space clause of [GE-T2.10](GE-T2.10.md) to the nonempty open V. All smooth tests have compact support here, so u(f)=aP(f) on them. At f=1 every positive dualMode vanishes by integration of a nontrivial character against Haar probability. Part gives u(1)=0. Since P(1)=1, a=0 and u vanishes on every smooth test.

### Step 5: Recover μ

Justification: Apply the admissible clause of [GE-L2.6](GE-L2.6.md) and then its positive-series clause to obtain F. Its series on smooth f is P(f) plus twice the partial sums in Part, hence F(f)=P(f)+2u(f)=P(f) by uniqueness of limits. Substitute for f and its conjugate in the real-part identity. Conjugation commutes with integration against m, giving ∫f dμ=P(f). Smooth partitions of unity subordinate to finite covers of arbitrarily small test oscillation approximate continuous real tests uniformly. Both probabilities have mass one, so equality extends to those tests and determines μ=m.

## Lean correspondence

Adapt continuation to the chart densities and extend the law linearly off smooth tests. For measure recovery use the undoubled normalization u=(F−1)/2.

- Adapt `GrassmannianEquidistribution.constant_of_one_sided_waveFront` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Continuation.lean:24` at `836d63c`.
- Adapt `GrassmannianEquidistribution.probability_eq_of_constant` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/MeasureIdentity.lean:28` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.liouville_of_patch` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Patch.lean:42` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_78697c83af7a | scope: expansion | verdict: pass | campaign/reviews/analytic-continue-expansion-v1.md
- 2026-12-14 | reviewer: ctx_5e455c5c1178 | scope: acceptance | verdict: pass | campaign/reviews/analytic-continue-acceptance-v1.md
