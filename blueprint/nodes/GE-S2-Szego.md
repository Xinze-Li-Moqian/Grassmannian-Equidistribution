---
id: GE-S2-Szego
kind: step
status: accepted
source: "§2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:205-220 · paper/sections/02-preliminaries.tex:118-134"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-liouville, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-Fourier, GE-X-blpSmoothProjection, GE-X-blpExpansion, GE-X-liouville]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.szego
lean_module: GrassmannianYangyang.Frozen.Paper.Szego
lean_fingerprint: n1:000000008b40c4e6
provider_target: GrassmannianYangyang.Provider.szego
provider_module: GrassmannianYangyang.Provider.Paper.Szego
layer: paper
---

# GE-S2-Szego: Reconstruction and invariant positive part

## Statement

A real invariant u with modes 1 and 0 in degrees 0 and 1 respectively admits F=1+2Σₖ₊uₖ with Re F=u, XF=0 and the same low modes. Use u₋₁=0 and the invariant constant term.

For any real invariant distribution w with w₀=1,w₁=0, the distribution F=1+2∑_{k≥1}w_k satisfies XF=0, Re F=w, F₀=1 and F₁=0.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Construct the positive sum on bilinear tests, reconstruct the real part, and check transport mode by mode (overleaf/sections/02-preliminaries.tex:205–220 and paper/sections/02-preliminaries.tex:118–134). Adapt `Surface.negative_first_zero` and `Surface.IsSzego.reconstruct`. Replace the extra commutator premise of `SmoothMetric.positive_modes` and `ExternalInputs.positive_modes` by the transport recurrence.

### Step 1: The positive series defines a continuous distribution

Justification: Write Pⱼ for the smooth degree-j projection from [GE-X-blpSmoothProjection](GE-X-blpSmoothProjection.md). Then uₖ(f)=u(P₋ₖ f). For any smooth test f, integrating by parts three times in the rotation variable gives k²P₋ₖ f→0 in the smooth test topology. Indeed, differentiate f(Rₜz) in any fixed compact chart to any fixed order first. On the circle times that compact set, finitely many target charts control the resulting derivatives and three further t-derivatives. There are no endpoint terms. The same estimates hold uniformly for any test-null sequence fₙ, since its derivatives are bounded on each of these finitely many compact sets. Consequently sup over n,k≥1 of k²|u(P₋ₖ fₙ)| is finite. Otherwise take a diverging subsequence of values. For bounded k use a fixed k and continuity, and for k→∞ use test-nullity of k²P₋ₖ fₙ along that subsequence. The same reasoning applies to a single fixed f. Thus F(f)=m_g(f)+2∑ₖ₌₁^∞uₖ(f) converges absolutely and tends to zero on test-null sequences by the summable k⁻² majorant. Linearity is termwise. This proves the required partial-sum limit.

### Step 2: Reality reconstructs the missing half

Justification: Conjugate a distribution by ū(f)=conj(u(conj f)). Conjugation reverses projected degrees, so ūₖ in the sense of the conjugate of uₖ equals u₋ₖ and u₋₁=0. Orthogonality PᵢPⱼ=0 for i≠j and idempotence give F₀=m_g, Fₖ=2uₖ for k>0 and zero for k<0. Here m_g is rotation invariant by its Haar-fibre definition. In particular F₁=0. [GE-X-blpExpansion](GE-X-blpExpansion.md) applied to u gives (F+F̄)/2=u on every test, since u₀=m_g.

### Step 3: The constant distribution contributes no ladder term

Justification: By [GE-X-liouville](GE-X-liouville.md) the integral of f∘φₜ is constant. Differentiate under the integral on the compact bundle to obtain m_g(Xf)=0. Use [GE-S2-Fourier](GE-S2-Fourier.md) for m_g at degrees 1 and −1. Its only mode is degree zero, so the two equations separately give m_g(η₊f)=m_g(η₋f)=0.

### Step 4: All transport equations for F vanish

Justification: Use the test form of [GE-S2-Fourier](GE-S2-Fourier.md). At output degree k≥2 the two neighboring modes are twice those of u and their sum vanishes by weak invariance. At k=1 the term from degree 2 vanishes by the equation for u and Step 3. The degree-zero contribution vanishes separately. At k=0 both neighbors vanish. At k=−1 only the constant could contribute and Step 3 kills it. Lower degrees have zero neighbors. The converse direction of [GE-S2-Fourier](GE-S2-Fourier.md) now gives weak invariance of F.

## Lean correspondence

The provider uses the two-sided distribution expansion to obtain convergence
on each fixed test. For continuity it differentiates the angular integral
in each angular chart and uses compactness to control the translated
iterated derivatives uniformly in the mode. Every sequence of modes
therefore sends a test-null sequence to another test-null sequence.
Apply that estimate to two vertical derivatives of the tests and use
periodic integration by parts twice. The resulting summable inverse-square
majorant gives continuity of the positive sum.

Conjugation of the positive coefficients reconstructs the negative
coefficients. Orthogonality gives the projected modes of the new
distribution. The Haar average gives the Liouville zero mode, and flow
invariance gives the constant's two vanishing ladder terms. The frozen
transport recurrence then gives weak invariance in each degree.

The reconstruction adapts the original Lemma 2.6 conjugation argument.
The Liouville calculation uses the lower-level angular average and
integration identities. The formal proof uses the frozen Fourier
projection, mode expansion, Liouville invariance and transport results.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_5dd555bf6c72 | scope: statement | verdict: pass | campaign/reviews/fourier-positive-statement-v1.md
- 2026-12-14 | reviewer: ctx_7988ccda79f2 | scope: acceptance | verdict: pass | campaign/reviews/fourier-szego-acceptance-v1.md
