---
id: GE-S3-cone
kind: step
status: audited
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:120-142"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-flow, GE-D1-base, GE-D1-area]
proof_inputs: [GE-S3-cut, GE-S2-WF-local]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.cone
lean_module: GrassmannianYangyang.Frozen.Paper.Cone
lean_fingerprint: n1:000000001d746130
provider_target: GrassmannianYangyang.Provider.cone
provider_module: GrassmannianYangyang.Provider.Paper.Cone
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-cone: Negative cone exclusion

## Statement

For the positive local expansion with uniformly bounded coefficients on compacts, the localized sequence is bounded by a fixed C² seminorm. In ξθ≤−c‖ξ‖ the Fourier transform is bounded by C(CN)^N(1+‖ξ‖)^(-N), with C depending on chart, coefficient bound and c>0.

For each c>0 and every integer N≥1 the localized transforms satisfy |û_N(ξ)|≤C(CN)ᴺ(1+|ξ|)⁻ᴺ when ξ_θ≤−c|ξ|, with C independent of N and ξ. Thus WF_A(u) avoids ξ(V)<0.

## Conventions

For an oriented angular chart e write dm_g=ρ(x) dx dθ with ρ=√det(gᵢⱼ)/(2π A_g). The chart pairing L(ψ)=u(ψ∘e), extended by zero off the chart, already contains ρ. Thus the localized Euclidean Fourier integral uses χρaₖ as base amplitude and frequency ξθ−k in the angle. The factor ρ is bounded on the fixed compact base support and costs no angular derivatives. Keep the phase exp(−i〈z,ξ〉) (paper/sections/03-conjugate-points.tex:105–142).

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Localize the given positive expansion in a product box and obtain the decay from the angular variable alone (paper/sections/03-conjugate-points.tex:105–142). Rewrite the estimates of `Microlocal.analytic_estimate_of_positive_modes` and `Microlocal.HasPositiveAngularExpansion.nonneg_of_mem_chartAnalyticWaveFrontSet` in the chart pairing of the statement.

### Step 1: Choose common supports and a uniform coefficient bound

Justification: Fix the angular frame, the chart distribution v, p in the target and δ>0. Choose a product neighborhood of p with compact closure K inside that target, in the L coordinates. Take a fixed smooth base plateau b and use [GE-S3-cut](GE-S3-cut.md) for angular plateaux ψₙ inside the angular interval. Their products χₙ=bψₙ are supported in K and one on a common smaller open product W containing p. The base projection of K transported back to M is compact inside the frame patch. The given expansion therefore bounds all coefficients there by one constant almost everywhere. The chart density ρ is smooth, positive and bounded on the compact base. Its inclusion converts the base area integral to a Euclidean integral, with no extra density multiplying v.

### Step 2: Control the order of every localized distribution

Justification: Given a test f bounded through derivative order two by B on K, form the test χₙ f. Its pullback extends smoothly by zero because K lies strictly inside the chart. By the chart pairing and expansion the action is the limit of the finite mode sums, with mode k≥1 using coefficient a_{k−1} and phase exp(ikθ). For each base point integrate twice in θ against this phase. Boundary terms vanish by compact support, and ∂θ²(ψₙ f) has norm at most a fixed multiple of B by the uniform low derivative bounds and the unit angular direction L(0,1). The resulting mode integral is bounded by C B/k² after integrating |bρa_{k−1}| over the compact base. Summing and taking the given limit yields C′B independent of n. This argument justifies the estimate without differentiating the coefficients.

### Step 3: Factor the Fourier test and estimate the angular transform

Justification: Use the test χₙ(z) exp(−i⟨z,ξ⟩), where z=L(x,θ). In each finite sum Fubini applies by compact support and the coefficient bound. The base integral is bounded by the same uniform L¹ bound since its phase has modulus one. The angular integral is the Fourier transform of ψₙ at τ=⟨ξ,L(0,1)⟩−k. For |τ|≥1 integrate by parts n+2 times. The fixed support length times the high derivative bound gives C(Cn)ⁿ |τ|^(−n−2). Replace |τ| by 1+|τ| at cost 2^(n+2). For |τ|<1 the uniform L¹ bound works with the same enlargement. Absorb any fixed Fourier normalization into C.

### Step 4: Sum uniformly on the closed negative cone

Justification: On the specified cone |τ|≥δ‖ξ‖+k. Use n powers of 1+|τ| to gain min(1,δ)ⁿ(1+‖ξ‖)ⁿ in the denominator and the remaining two to gain k². Sum the bounds over k, pass to the expansion limit and enlarge one positive C to dominate both the order-two and Fourier estimates. This also works at ξ=0.

### Step 5: Exclude each strictly negative direction

Justification: For a given ξ with negative angular component choose δ strictly between zero and −⟨ξ,L(0,1)⟩/‖ξ‖. The strict cone for this δ is open, dilation invariant and contains ξ. Use χₙv as the sequence, duplicating index one at zero. The order-two bound gives common bounded support in K and the plateaux give agreement on W. An outer test one near K leaves the localized transform unchanged. Multiplying the decay estimate by ‖η‖ⁿ gives the required sequence bound on the open cone for every n≥1. Apply [GE-S2-WF-local](GE-S2-WF-local.md) to obtain exclusion at p.

## Lean correspondence

- `GrassmannianYangyang.Provider.cone` in `GrassmannianYangyang.Provider.Paper.Cone` adapts the separated-mode estimates in the original `Analysis/Fourier/Angular/PositiveModes.lean` and `Analysis/Distribution/WaveFrontSet/Angular.lean`.
- Steps 1–2 use the fixed chart pushforward density, the accepted angular cutoffs, and two directional integrations by parts to obtain a locally uniform order-two bound.
- Steps 3–4 separate the phase, estimate the zeroth and highest cutoff derivatives, and sum on a closed negative cone.
- Step 5 constructs the uniformly supported localized sequence and applies the accepted analytic-direction criterion.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_48ea9abe7077 | scope: expansion | verdict: pass | campaign/reviews/analytic-cone-expansion-v1.md
- 2026-12-14 | reviewer: ctx_56ba4ddcde0f | scope: acceptance | verdict: pass | campaign/reviews/lead-3-cone-acceptance.md
