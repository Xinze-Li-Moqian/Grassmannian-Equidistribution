---
id: GE-S3-J
kind: step
status: accepted
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:52-61"
package: support
statement_inputs: [GE-D2-index, GE-D1-admissible, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-jacobi]
proof_inputs: [GE-S3-sign, GE-L2.5, GE-L2.4, GE-S3-regular, GE-S2-disint, GE-D1-area, GE-D1-normal, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.positiveJacobi
lean_module: GrassmannianYangyang.Frozen.Paper.PositiveJacobi
lean_fingerprint: n1:000000008152ffa5
provider_target: GrassmannianYangyang.Provider.positiveJacobi
provider_module: GrassmannianYangyang.Provider.Paper.PositiveJacobi
layer: paper
---

# GE-S3-J: Positive global Jacobi contradiction

## Statement

The negative vertical derivative of Im F along the entire orbit solves the scalar Jacobi equation and is at least 1/2, contradicting the negative compact test.

For every direction z outside supp μ with conjugate points, the resulting solution satisfies j(t)≥1/2 for all real t, an impossibility.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-index](GE-D2-index.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Follow paper/sections/03-conjugate-points.tex:15–24,40–61. Rewrite the orbit argument of `GrassmannianEquidistribution.SmoothMetric.lemma31_oriented` and the derivative calculation of `GrassmannianEquidistribution.Surface.jacobi_on_regular_locus` using the frozen local representatives and chart transport.

### Step 1: Identify the supplied representative on an open orbit neighborhood

Justification: Write q(t)=φₜz. Apply [GE-S3-regular](GE-S3-regular.md) to admissibility, the conjugate points and the support exclusion. It gives an open W₀ containing every q(t), disjoint from support, and a representative F₀ there with XF₀=0. Set N=W∩W₀. For each smooth test the two recOn witnesses are limits of exactly the same sequence, including constant term and factor two. Uniqueness of limits gives equality on these tests. Thus the smooth difference F−F₀ pairs to zero against every smooth test compactly supported in N. If nonzero somewhere, rotate it by a constant phase so the real part is positive on a smaller patch and integrate against a nonzero nonnegative bump there. Liouville measure has positive smooth density, a contradiction. Hence F=F₀ and XF=0 on N. Restricting recOn to smaller open sets keeps the same distribution witness.

### Step 2: Construct the angular law on each box

Justification: Fix any t. Choose a smooth oriented orthonormal frame over an open U around πq(t), with first vector e, and an open angle interval J of length less than 2π so the image D of U×J under (x,θ)↦turn(θ,e(x)) contains q(t) and lies in N. This is possible by the local circle trivialization, which also makes D open. Extend e outside U by z. Apply [GE-S2-disint](GE-S2-disint.md) with nonemptiness witnessed by πz to obtain the Markov kernel P. On π⁻¹U take the principal argument of the two frame components of a unit vector and extend by zero elsewhere. This function a is Borel even at the argument cut. Set κₓ=a_*Pₓ, a measurable probability family since evaluation on each Borel set is evaluation of Pₓ on its Borel preimage. For normalized-area almost every x∈U, Pₓ is concentrated on π⁻¹{x}, where turn(a(w),e(x))=w. Disintegrate the bounded test 1_{π⁻¹U} f for arbitrary continuous real f. Concentration changes the indicator to 1_U(x) and the inner integral to the κₓ integral of f(turn(θ,e(x))). This gives exactly the required local equality.

### Step 3: Obtain the pointwise bound

Justification: Apply [GE-S3-sign](GE-S3-sign.md) to this box, κ and F restricted to D. Disjointness follows from D⊆W₀. Evaluating at the coordinates of q(t) gives j(t)=−Im(VF(q(t)))≥1/2. The construction works for each real t. Smoothness of F on N, the rotation generator and the orbit gives smoothness of j locally at every t, hence ContDiff of order ∞ globally.

### Step 4: Transport the differential with its sign

Justification: Set h=Im F. In every angular chart on N its local expression is smooth and its derivative on X equals Im(XF)=0 by the chain rule along the flow. Choose a chart c at z and a chart d(t) at each q(t). Use the second assertion of [GE-L2.5](GE-L2.5.md) on N with ξ the negative chart differential of h at z. The transported pairing with (0,1) is exactly j(t), since this coordinate differentiates positive rotation. Its first assertion gives j″(t)=−K_g(πq(t))j(t). Substitute K_g=scalarCurvature/2 and move the product to the left. This and Step 3 give the frozen conclusion for the specified F.

### Step 5: Exclude the hypothesized direction

Justification: Use [GE-L2.4](GE-L2.4.md) with the C² restriction of Step 3, strict positivity from the lower bound and the equation in Step 4. Its square identity gives nonnegative index for every compactly supported smooth scalar test, excluding a negative variation. Its no-conjugate-points conclusion directly contradicts the hypothesis on z. The frozen target records the solution before this final contradiction.

## Lean correspondence

Adapt the transport argument to the chart formula of GE-L2.5 and the oriented support argument to the given representative and the quantitative bound.

The provider equates the two reconstructions on smooth tests and applies local representative uniqueness. It uses the rotation graph to choose a Borel real angle on each fibre and pushes the disintegration kernel to that angle. The bound then comes from GE-S3-sign. The negative differential of the imaginary part gives the transport pairing in GE-L2.5, and smoothness of the angular derivative gives the full regularity along the orbit. GE-L2.4 is the final downstream contradiction after the positive Jacobi field supplied by this interface.

- Adapt `GrassmannianEquidistribution.Surface.jacobi_on_regular_locus` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/StrongTransport.lean:78` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.lemma31_oriented` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Oriented.lean:38` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ea8b13a4ec25 | scope: statement | verdict: pass | campaign/reviews/support-gap-statement-v1.md
- 2026-12-14 | reviewer: ctx_e40002fd1924 | scope: expansion | verdict: pass | campaign/reviews/support-J-expansion-v1.md
- 2026-12-14 | reviewer: ctx_ad420130c589 | scope: acceptance | verdict: pass | campaign/reviews/support-J-acceptance-v1.md
