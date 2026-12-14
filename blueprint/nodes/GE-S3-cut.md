---
id: GE-S3-cut
kind: step
status: audited
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:105-118"
package: analytic
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularCutoffs
lean_module: GrassmannianYangyang.Frozen.Paper.AngularCutoffs
lean_fingerprint: n1:0000000072846e20
provider_target: GrassmannianYangyang.Provider.angularCutoffs
provider_module: GrassmannianYangyang.Provider.Paper.AngularCutoffs
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-cut: Angular cutoffs

## Statement

Localize with a fixed base cutoff and angular cutoffs ψ_N supported in a common compact interval, equal to one on a common neighborhood, uniformly bounded through order two and with derivative N+2 bounded by C(CN)^N, independent of N≥1.

For every angle in a chart there are ψ_N supported in one compact subinterval, equal to one near the angle on a common neighborhood, uniformly bounded in C² with ‖ψ_N^(N+2)‖∞≤C(CN)ᴺ for all N≥1.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Keep one fixed plateau and use N small convolutions to distribute the high derivatives (paper/sections/03-conjugate-points.tex:105–118). Adapt `Microlocal.exists_angular_cutoffs` with a separate value at index zero.

### Step 1: Choose the support and the plateau independently of N

Justification: Choose ε>0 so [a,b]=[x−4ε,x+4ε]⊆J. Take a smooth real cutoff χ supported in [x−3ε,x+3ε] and identically one on [x−2ε,x+2ε]. Fix a nonnegative smooth mollifier ρ of integral one supported in [−1,1]. Put ψ₀=χ. For N≥1 put δ=ε/N and convolve χ with N copies of ρδ(t)=δ⁻¹ρ(t/δ).

### Step 2: Verify the common neighborhood and the low-order bounds

Justification: The sum of all convolution shifts has absolute value at most Nδ=ε. Thus ψ_N is supported in [a,b], a closed interval, and equals one for |t−x|<ε because each factor has mass one. This includes N=0 by construction. All functions are smooth by differentiation under compactly supported integrals. For j≤2 place every derivative on χ. Convolution by a probability kernel contracts the uniform norm, giving the common bound max_{j≤2}‖χ⁽ʲ⁾‖∞.

### Step 3: Place one further derivative on each mollifier

Justification: Commutativity and the derivative identity for smooth compactly supported convolutions give ψ_N⁽ᴺ⁺²⁾ as χ″ convolved with N copies of ρδ′. The change of variables t=δs gives ‖ρδ′‖₁=N‖ρ′‖₁/ε. Iterating the uniform norm times L¹ norm estimate gives ‖χ″‖∞(N‖ρ′‖₁/ε)ᴺ. Choose C at least one, the low-order bound, and ‖ρ′‖₁/ε. This one positive constant works for every N≥1.

## Lean correspondence

The provider uses the fixed plateau and repeated normalized convolution from `GrassmannianEquidistribution.Microlocal.Mollification.plateau`. It proves the pointwise high-order derivative bound by assigning one derivative to each mollifier and bounding its L¹ mass after rescaling. Taking real parts preserves the common support and plateau and gives the required real-valued cutoffs.

- Adapt the construction in `GrassmannianEquidistribution.Microlocal.exists_angular_cutoffs` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Cutoff.lean:129` at `836d63c`. That declaration estimates Fourier decay. The provider establishes the pointwise derivative estimate in the frozen statement.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_33a48de9187f | scope: acceptance | verdict: pass | campaign/reviews/lead-3-cut-acceptance.md
