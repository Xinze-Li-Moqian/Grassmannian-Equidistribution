---
id: GE-S5-Fermi
kind: step
status: audited
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:62-76"
package: geodesics
statement_inputs: [GE-D1-region, GE-D5-conformal, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.fermiControls
lean_module: GrassmannianYangyang.Frozen.Paper.FermiControls
lean_fingerprint: n1:000000004dd68760
provider_target: GrassmannianYangyang.Provider.fermiControls
provider_module: GrassmannianYangyang.Provider.Paper.FermiControls
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-Fermi: Curvature bump along one embedded arc

## Statement

On an isolated arc choose f=−r²χ(s)/2 near the trace, extended by cutoffs. The metric exp(2εf)g preserves speed and connection along the curve and increases curvature by εχ there.

Here χ≥0 is smooth, nonzero and compactly supported inside the arc, Δ=div grad, and χ is zero on the rest of the trace. The formula holds for every real ε. More generally, for any finite collection of such bumps and real coefficients εⱼ, exp(2Σεⱼfⱼ)g has the same first jet as g on the trace and curvature K_g+Σεⱼχⱼ there.

## Conventions

Take s to be unit arclength and r signed normal distance in a local choice of unit normal. The cutoff in r is identically one near zero. Reversing that normal does not change the second jet of −r²χ(s)/2. On the trace the value and gradient vanish and Δf=−χ, so the curvature increments add even when the supports overlap. The sign restriction belongs to the later index argument (paper/sections/05-selection.tex:62–95).

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

Use the isolated-arc calculation in paper/sections/05-selection.tex:62–76 also for the proposed smooth prime-return helper. The subsequent periodic index argument stays outside the project route.

For surface statements take M closed, connected and smooth of real dimension two. This local calculation is independent of χ(M). Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-region](GE-D1-region.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Construct the functions before choosing any coefficients, then compute their jets along the trace (paper/sections/05-selection.tex:50–56,62–76). Rewrite the conformal metric and orbit arguments of `SmoothMetric.conformal` and `SmoothMetric.conformal_same_orbit` for the signed finite family.

### Step 1: Separate the compact parameter supports from other visits

Justification: For a prime traversal [GE-S5-self](GE-S5-self.md) supplies isolated arcs by avoiding the finite projections of self-pairs. Here the hypothesis already supplies uniqueness at every s∈I, so the construction works without a further primeness assumption. Put S equal to the union of the finitely many closed supports in one period. Periodicity and exclusion of 0 from I exclude a neighborhood of the seam at both ends, making S compact inside I. If S is empty use zero functions. Otherwise cover S by finitely many intervals with closure inside I and merge overlaps, enlarging slightly within I to get disjoint intervals with disjoint closures. Choose smaller intervals still covering S. The curve on each larger closed interval is an injective immersion and hence embedded. Its smaller closed subarc has compact image disjoint from the image of the parameter circle outside the larger open interval, by uniqueness.

### Step 2: Choose normal coordinates on each arc

Justification: Along each larger interval transport a unit normal N parallel to the geodesic. Define F(s,r) by the base of the time-r geodesic flow from (c(s),N(s)). At r=0 the derivative columns are the unit tangent and N(s), so F is a local diffeomorphism. Shrinking the width gives injectivity over the closed interval. Otherwise two distinct preimages with normal coordinates tending to zero would have subsequential limits with equal base images, hence the same parameter, contradicting local injectivity there. Use a slight interval extension for endpoint charts. By compact separation shrink again so the tube over each smaller closed interval misses the trace outside the larger interval and the other such tubes. Inside the larger interval injectivity identifies every trace visit to this tube with r=0.

### Step 3: Extend the controls and check every real time

Justification: In each tube take fᵢ(F(s,r))=−r²χᵢ(s)ρ(r)/2 with a smooth normal cutoff supported inside the width and equal to one near zero. The parameter supports lie in the smaller intervals, so the pieces extend smoothly by zero and sum to a global fᵢ. Its support meets the trace only at parameters in the support of χᵢ modulo T. Outside that support χᵢ vanishes and fᵢ vanishes in a neighborhood of the trace point. At a support parameter, including a zero of χᵢ there, use the local formula with ρ=1. Translating the parameter by an integer multiple of T gives the required chart germ at any real time, with the same flow description and orthogonal unit normal derivative. No global choice of normal is required.

### Step 4: Compute the jets for arbitrary signed sums

Justification: At r=0 each fᵢ and its differential vanish. Its second derivatives in the tangential, mixed and normal directions are respectively 0, 0 and −χᵢ(s). The connection correction in the Hessian vanishes because dfᵢ=0. The two coordinate directions are orthonormal there, so Δ_g fᵢ=−χᵢ with Δ=div grad, also valid off the supports. For u=∑ εᵢfᵢ the value and differential vanish and Δ_g u=−∑ εᵢχᵢ. Thus exp(2u)=1 with zero differential on the trace. Differentiating the metric components in any chart gives the identical first jet, hence unchanged speed and Levi-Civita connection there.

### Step 5: Evaluate the exact curvature change

Justification: In a g-normal orthonormal chart at a trace point the conformal connection difference has components δᵏᵢuⱼ+δᵏⱼuᵢ−gᵢⱼuᵏ. These vanish at the point, so only derivatives of the difference enter the curvature change. The component pairing R(e₁,e₂)e₂ with e₁ changes by ∂₁(−u₁)−∂₂(u₂)=−Δ_g u there. The metric is unchanged at that point, and scalar curvature is twice Gaussian curvature in dimension two. Thus the new half scalar curvature is the old one plus ∑ εᵢχᵢ(t), with no restriction on signs or overlap.

## Lean correspondence

`GrassmannianYangyang.fermiControls` in `GrassmannianYangyang.Frozen.Paper.FermiControls`. The functions are chosen simultaneously before the signed coefficients. The arc is isolated among times in one half-open period. Periodic extension expresses the controls along the entire marked orbit. Equality of the metric components and their first derivatives fixes the speed and Levi-Civita connection along the trace. Gaussian curvature is half the scalar curvature.

The provider constructs a smooth normal flow, applies the inverse function theorem around the compact support in one period, and uses an ambient cutoff to exclude the complementary trace. It computes the Laplacian by the product rule and the unit gradient of the signed normal coordinate. Summing the jets before applying TauCeti's surface conformal-curvature formula proves the identity for arbitrary real coefficients.

## Open issues

- [note] For GE-S5-smoothReturn use the calculation directly for either sign of ε. At the trace f=df=0, so the exact formula reduces to K_new=K_g−εΔf=K_g+εχ for every real ε. Disjointly supported controls give the sum of the signed increments by linearity of Δ. No positivity hypothesis on the parameters is used.

## Review log
- 2026-12-14 | reviewer: ctx_4ffc05e95680 | scope: statement | verdict: pass | campaign/reviews/geodesics-smooth-return-statement-v1.md
- 2026-12-14 | reviewer: ctx_171a634cbfbf | scope: expansion | verdict: pass | campaign/reviews/geodesics-fermi-expansion-v1.md
- 2026-12-14 | reviewer: ctx_b8150a94c1c1 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-fermi-acceptance.md
