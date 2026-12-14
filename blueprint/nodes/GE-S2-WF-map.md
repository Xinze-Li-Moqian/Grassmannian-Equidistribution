---
id: GE-S2-WF-map
kind: step
status: audited
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:276-281 · paper/sections/02-preliminaries.tex:249-256"
package: fourier
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: [GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback]
lean_target: GrassmannianYangyang.analyticMap
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticMap
lean_fingerprint: n1:00000000ba872eac
layer: paper
provider_target: GrassmannianYangyang.Provider.analyticMap
provider_module: GrassmannianYangyang.Provider.Paper.AnalyticMap
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-WF-map: Analytic pullback covariance

## Statement

A local analytic diffeomorphism carries analytic wavefront by the transpose differential at corresponding basepoints. Apply the inverse for equality.

For every analytic local diffeomorphism f and distribution w on its target one has WF_A(f*w)={(x,(Df_x)ᵀξ) : (f(x),ξ)∈WF_A(w)}.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Prove preservation of regular directions for a local pullback, then reverse the map on the image open set. Adapt `Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback` and its cutoff argument (paper/sections/02-preliminaries.tex:249–256 and overleaf/sections/02-preliminaries.tex:276–281).

### Step 1: Localize the distributional identity

Justification: Put q=e(p), A=De(p), B=D(e⁻¹)(q). Differentiate both inverse identities to get A*B*=B*A*=I for real adjoints. Zero covectors are excluded on both sides. For ξ₀≠0 suppose η₀=B*ξ₀ is regular for w. By the defining Fourier criterion of [GE-D2-wave](GE-D2-wave.md) take witnesses wⱼ equal to w on one neighborhood of q, with common compact support, uniform order m, polynomial Fourier growth C(1+|η|)ᵐ and analytic estimates in an open cone Γ about η₀. Shrink a ball about p inside U so its image lies there and e is analytic on a neighborhood of its closure.

### Step 2: Separate the possible stationary frequencies

Justification: Write d for the dimension and L=N+m+d+1. Choose cutoffs χ_L in the ball equal to one on a common smaller ball, with uniformly bounded derivatives through m and bounds C(CL)ʲ for j≤L. Convolve one fixed inner cutoff with L unit-mass mollifiers of radii ε/L, placing at most one derivative on each mollifier for the latter bound. The distributions χ_L u have uniformly bounded order and support. Fourier inversion for the smooth pushed test gives their Fourier transforms, up to the fixed normalization, as the integral of ŵ_L(η) times the integral over x of χ_L(x) exp(i〈e(x),η〉−i〈x,ξ〉). The inverse Jacobian of scalar pullback cancels in this change of integration variable. For ξ in a small cone about ξ₀ the phase gradient De(x)*η−ξ has norm ≥c(|η|+|ξ|) except when η∈Γ and a|ξ|≤|η|≤b|ξ|. Indeed normalize the pair by the sum of lengths and use compactness, since the only zeros at p have η=B*ξ.

### Step 3: Estimate the two frequency regions

Justification: For |ξ|≥1 on the exceptional region use the bounded kernel and the order-L estimate on ŵ_L. Its volume is O(|ξ|ᵈ), giving at most C(CL)ᴸ|ξ|^{d−L}. Elsewhere divide the phase by λ=|η|+|ξ|. Its gradient divided by its squared norm is uniformly analytic on the compact support by the lower bound and compactness of normalized frequencies. Integrate by parts L times with that vector field divided by iλ. To see the bound, each adjoint step differentiates a product of a coefficient and the previous amplitude. On complex neighborhoods shrinking by a fixed radius divided by L, Cauchy estimates charge CL per derivative on analytic factors. For derivatives on χ_L use the preceding order bounds, keeping terms grouped by the derivative on χ_L. Each step branches into at most 2d terms. This gives C(CL)ᴸλ⁻ᴸ. Integrating against polynomial growth gives C(CL)ᴸ|ξ|^{m+d−L}. Fixed extra powers of N absorb into an exponential in N. For |ξ|≤1 use uniform finite order. These are the required bounds C(C(N+1))ᴺ|ξ|⁻ᴺ for the local witnesses, proving regularity at (p,ξ₀).

### Step 4: Reverse the implication on the correct domains

Justification: The open image V=e(U) lies in the domain of w. Pull the restricted identity back by e⁻¹ on V. Composition on tests cancels the two absolute Jacobians and gives w restricted to V as the pullback of u. Apply Steps 1–3 to this identity using analyticity of the inverse germ at q. The covector sent back is A*η₀=ξ₀. The cutoffs have support strictly inside the respective open sets and can be extended by zero, so these conclusions concern the ambient distributions. Negate regularity on both sides to obtain the stated equivalence.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization. Proved directly in `GrassmannianYangyang.Provider.Paper.AnalyticMap` without wrapping `Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback`, rewriting the separated-cone, lattice-expansion, nonstationary-phase pullback, and inverse-chart reversal directly for `analyticWaveFront`.

- Adapts `GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:74` at `836d63c` (and `Pullback.lean`) directly into `GrassmannianYangyang.Provider.analyticMap`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_40dcd2d61c14 | scope: statement | verdict: pass | campaign/reviews/fourier-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_5baa391d0d84 | scope: acceptance | verdict: pass | campaign/reviews/fourier-wf-map-acceptance-v1.md
