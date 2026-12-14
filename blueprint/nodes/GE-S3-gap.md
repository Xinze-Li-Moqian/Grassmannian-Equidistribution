---
id: GE-S3-gap
kind: step
status: audited
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:24-44 · paper/sections/03-conjugate-points.tex:22-48"
package: support
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-area, GE-D1-normal]
proof_inputs: [GE-S2-disint, GE-L2.7, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.gapIdentity
lean_module: GrassmannianYangyang.Frozen.Paper.GapIdentity
lean_fingerprint: n1:0000000035cc083f
provider_target: GrassmannianYangyang.Provider.gapIdentity
provider_module: GrassmannianYangyang.Provider.Paper.GapIdentity
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-gap: Boundary value on a support gap

## Statement

On a product gap the conditionals give the angular interval zero mass almost everywhere. Away from its ends the Abel integral identifies F with the integral of i cot((θ−φ)/2), with vertical derivative obtained under the integral.

In any product gap U×J where F is smooth, for each J′ compactly contained in J, F(x,θ)=i∫cot((θ−φ)/2)dμ_x(φ) for almost every x∈U and all θ∈J′, also after one angular derivative.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Pass from the given real-angle conditional law to the circle before using the gap estimate (paper/sections/03-conjugate-points.tex:22–48 and overleaf/sections/03-conjugate-points.tex:24–44). Identify the fixed conditional kernel before taking the Abel limit. Adapt the distributional uniqueness argument of `angularIntegral_distribution_eq` to Liouville probability and differentiate the resulting fiber identity directly.

### Step 1: Remove the entire periodic gap from the conditionals

Justification: Let q:ℝ→ℝ/(2πℤ) be the quotient, G=q(J) open, νₓ=q_*κₓ and rₓ the angular parametrization based at e(x). On U this gives a continuous trivialization by the circle, so W corresponds to U×G. The assumed equality on continuous real tests identifies two finite Borel measures on the compact bundle and hence holds on Borel sets. Apply it to W. Its mass is zero by disjointness from the support and second countability. Thus ∫_U νₓ(G) d(areaProbability)=0, giving νₓ(G)=0 almost everywhere in U. In particular κₓ(J)=0, even if q is many-to-one on J. Normalizing area does not change null sets.

### Step 2: Identify the specific kernel of the radial density

Justification: Write π for the bundle projection, m for area probability and Pₓ for the kernel supplied by [GE-S2-disint](GE-S2-disint.md). Separately set Qₓ=`fiberKernel g.base μ x`, the conditional distribution of the identity given π used by `SmoothMetric.modeDensity`. To see why this specific kernel works, the bundle is standard Borel and π measurable, so the defining conditional distribution identity gives m(dx)Qₓ(dz)=(π,id)_*μ since π_*μ=m. Its second marginal is μ and its mass off the Borel graph π(z)=x is zero. This proves the binding and fiber concentration used in `SmoothMetric.disintegrate_admissible` and `SmoothMetric.conditional_admissible` directly. For P the same joint law follows by integrating any rectangle A×B: concentration turns the integral of 1_A(x)Pₓ(B) into μ(B∩π⁻¹A). For A⊆U the local law from Step 1 gives the same integral for (rₓ)_*νₓ. For each B in a countable generating intersection-stable family containing the whole bundle, equality for every Borel A⊆U gives equality of the three conditional masses almost everywhere in U. Discard the countable union of exceptional sets and use probability uniqueness. Thus Qₓ=Pₓ=(rₓ)_*νₓ as measures simultaneously for every subsequent test.

### Step 3: Substitute the moments with the correct character sign

Justification: For m′=k+1, k≥0, evaluate the mode density at rₓ(θ). The integrating point is rₓ(φ) by Step 2. Applying `angleCharacter_turn` in the second argument and `angleCharacter_from_turn` in the first gives exp(i m′θ) exp(−i m′φ). Integration yields angularVector(θ)^(k+1) times angularMoment(νₓ,k+1) for every θ and k on that same base set. Move the factor two outside each finite recOn sum and unfold the dual modes to obtain the series premise of [GE-L2.7](GE-L2.7.md). Its distributional convergence now applies to the densities whose sums agree by the fiber formula with the νₓ-integrals of (1+z)/(1−z), z=r exp(i(θ−φ)). The constant mode one is retained.

### Step 4: Take the boundary value on the open gap

Justification: For any compact subset of G, [GE-L2.7](GE-L2.7.md) gives uniform convergence of the kernel and its angular derivative there against φ outside G. The bound passes to every probability integral on the common full-measure base set. Each smooth test compactly supported in W has angular projection compact in G by continuity of the inverse trivialization. Integrate the uniform error against its absolute value and Liouville probability. The resulting limit equals the distribution paired with the test, hence the pairing with F by recOn. Therefore F equals the boundary integral Liouville-almost everywhere on W by local uniqueness of locally integrable representatives. No smoothness of the moving section e in the base is used.

### Step 5: Upgrade to every angle before differentiating

Justification: In this trivialization Liouville probability is normalized area times uniform angular probability since changing the frame rotates each fiber. By Fubini, for almost every x∈U equality holds for almost every angle of G. Both sides are continuous there, the integral locally by separation on compact subarcs. Every nonempty open subarc has positive Haar mass, so equality holds throughout G for that same x. On a smaller neighborhood of each angle the derivative is uniformly bounded off G, justifying differentiation under the integral. At r=1 the kernel is i cot((θ−φ)/2) and the derivative is −i/(2 sin²((θ−φ)/2)). Both are periodic and the possible poles have zero conditional mass. Pull the integrals back to κₓ and use the rotation group law to identify the derivative with the vertical derivative of F. Restriction to K⊆J gives both formulas on one full-measure base set.

## Lean correspondence

Adapt the following arguments. Step 2 uses the binding and concentration calculations for the particular conditional distribution. Step 4 uses local uniqueness of the distribution represented by a function with the positive Liouville density in place of Euclidean volume. Step 5 differentiates the pointwise identity on the open gap.

- Adapt `GrassmannianEquidistribution.SmoothMetric.disintegrate_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:46` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.conditional_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:61` at `836d63c`.
- Adapt `GrassmannianEquidistribution.angularIntegral_distribution_eq` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/BoundaryValue.lean:104` at `836d63c`.
- `GrassmannianYangyang.Provider.gapIdentity` identifies the restricted joint laws by their graph and second marginal. It applies [GE-S2-disint](GE-S2-disint.md) and uses uniqueness for the conditional kernel in the radial density. It excludes the full inverse image of the circle gap before taking the Abel limit.
- The provider applies [GE-L2.7](GE-L2.7.md) for the radial test limit and uniform kernel convergence. Local uniqueness for smooth compactly supported tests works with Liouville probability. Haar disintegration and continuity establish the identity at every angle of the gap on a single full-measure base set. Differentiation on that open gap uses the uniform bound on the first angular derivative.

## Open issues

- [note] Use test-pairing convergence and the first derivative directly. The all-orders formulation of Lemma 2.7 is a separate target.

## Review log
- 2026-12-13 | reviewer: ctx_ea8b13a4ec25 | scope: statement | verdict: pass | campaign/reviews/support-gap-statement-v1.md
- 2026-12-14 | reviewer: ctx_38d962167b85 | scope: expansion | verdict: fail | campaign/reviews/support-gap-expansion-v1.md
- 2026-12-14 | reviewer: ctx_521c0721ae9a | scope: expansion | verdict: pass | campaign/reviews/support-gap-expansion-v2.md
- 2026-12-14 | reviewer: ctx_938cb80ebfc0 | scope: acceptance | verdict: pass | campaign/reviews/support-gap-acceptance-v1.md
