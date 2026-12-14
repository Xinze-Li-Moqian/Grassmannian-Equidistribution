---
id: GE-S3-gap
kind: step
status: statement-frozen
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:24-44 · paper/sections/03-conjugate-points.tex:22-48"
package: support
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-area, GE-D1-normal]
proof_inputs: [GE-S2-disint, GE-L2.7]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.gapIdentity
lean_module: GrassmannianYangyang.Frozen.Paper.GapIdentity
lean_fingerprint: n1:0000000035cc083f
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

Outline. Pass from the given real-angle conditional law to the circle before using the gap estimate (paper/sections/03-conjugate-points.tex:22–48 and overleaf/sections/03-conjugate-points.tex:24–44). Rewrite `Surface.pairing_on_gap`, `angularIntegral_distribution_eq` and `Surface.derivative_pairing_on_gap` for the stated local disintegration.

### Step 1: Remove the entire periodic gap from the conditionals

Justification: Let q:ℝ→ℝ/(2πℤ) be the quotient, G=q(J) open, νₓ=q_*κₓ and rₓ the angular parametrization based at e(x). On U this gives a continuous trivialization by the circle, so W corresponds to U×G. The assumed equality on continuous real tests identifies two finite Borel measures on the compact bundle and hence holds on Borel sets. Apply it to W. Its mass is zero by disjointness from the support and second countability. Thus ∫_U νₓ(G) d(areaProbability)=0, giving νₓ(G)=0 almost everywhere in U. In particular κₓ(J)=0, even if q is many-to-one on J. Normalizing area does not change null sets.

### Step 2: Identify the radial representatives

Justification: Use [GE-S2-disint](GE-S2-disint.md) to express the bundle conditional probabilities. On U they agree almost everywhere with (rₓ)_*νₓ by uniqueness: test against a countable dense set of continuous bundle functions multiplied by arbitrary base Borel indicators, then use uniform approximation. Thus all angular moments agree simultaneously. In the recOn witness move the factor two outside each finite sum. This is exactly the series premise of [GE-L2.7](GE-L2.7.md). Its radial density at rₓ(θ) is therefore the νₓ-integral of (1+z)/(1−z) with z=r exp(i(θ−φ)), and the densities converge distributionally to the witness. This equality uses only fiber rotation and is independent of the choice of angular origin.

### Step 3: Take the boundary value on the open gap

Justification: For any compact subset of G, [GE-L2.7](GE-L2.7.md) gives uniform convergence of the kernel and its angular derivative there against φ outside G. The bound passes to every probability integral on the common full-measure base set. Each smooth test compactly supported in W has angular projection compact in G by continuity of the inverse trivialization. Integrate the uniform error against its absolute value and Liouville probability. The resulting limit equals the distribution paired with the test, hence the pairing with F by recOn. Therefore F equals the boundary integral Liouville-almost everywhere on W by local uniqueness of locally integrable representatives. No smoothness of the moving section e in the base is used.

### Step 4: Upgrade to every angle before differentiating

Justification: In this trivialization Liouville probability is normalized area times uniform angular probability since changing the frame rotates each fiber. By Fubini, for almost every x∈U equality holds for almost every angle of G. Both sides are continuous there, the integral locally by separation on compact subarcs. Every nonempty open subarc has positive Haar mass, so equality holds throughout G for that same x. On a smaller neighborhood of each angle the derivative is uniformly bounded off G, justifying differentiation under the integral. At r=1 the kernel is i cot((θ−φ)/2) and the derivative is −i/(2 sin²((θ−φ)/2)). Both are periodic and the possible poles have zero conditional mass. Pull the integrals back to κₓ and use the rotation group law to identify the derivative with the vertical derivative of F. Restriction to K⊆J gives both formulas on one full-measure base set.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Surface.pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:99` at `836d63c`.
- Import `GrassmannianEquidistribution.angularIntegral_distribution_eq` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/BoundaryValue.lean:104` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.derivative_pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/FiberIntegration.lean:76` at `836d63c`.

## Open issues

- [note] Use test-pairing convergence and the first derivative directly. The all-orders formulation of Lemma 2.7 is a separate target.

## Review log
- 2026-12-13 | reviewer: ctx_ea8b13a4ec25 | scope: statement | verdict: pass | campaign/reviews/support-gap-statement-v1.md
- 2026-12-14 | reviewer: ctx_38d962167b85 | scope: expansion | verdict: fail | campaign/reviews/support-gap-expansion-v1.md
