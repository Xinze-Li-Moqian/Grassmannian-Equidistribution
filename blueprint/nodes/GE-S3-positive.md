---
id: GE-S3-positive
kind: step
status: accepted
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:144-151"
package: analytic
statement_inputs: [GE-D2-wave, GE-D1-flow, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-area]
proof_inputs: [GE-S3-cone, GE-L2.9, GE-S2-WF-X, GE-L2.5]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.strictPositive
lean_module: GrassmannianYangyang.Frozen.Paper.StrictPositive
lean_fingerprint: n1:000000001871d692
provider_target: GrassmannianYangyang.Provider.strictPositive
provider_module: GrassmannianYangyang.Provider.Paper.StrictPositive
layer: paper
---

# GE-S3-positive: Strict positivity after transport

## Statement

Analytic transport invariance gives ξ(X)=0 and j(t)=ξₜ(V)≥0 for all t. A zero forces j′=0 there, impossible for a nonzero characteristic covector.

For every (z,ξ)∈WF_A(u) one has ξ(X_z)=0 and ξ_t(V)>0 for every real t under inverse-transpose flow transport.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Prove the characteristic constraint, transport the chart wavefront and then exclude zero vertical components by the Jacobi equation (paper/sections/03-conjugate-points.tex:144–151). Rewrite `Microlocal.MotionAtlas.analytic_time_maps`, `Microlocal.FlowAtlas.waveFront_bound` and `Microlocal.OrbitCharts.waveFront_bound` with the given angular charts.

### Step 1: Distinguish the chart pairing from the scalar distribution

Justification: For each chart c let v_c act by applying u to the chart test extended by zero. The positive expansion gives a distribution here: on a fixed compact chart support, two angular integrations by parts give a summable constant times k⁻² times the order-two seminorm, as in [GE-S3-cone](GE-S3-cone.md). Hence this construction works also in every destination chart. The supplied law identifies v with v_c. In the chart the invariant Liouville density is ρ_c(x)=√det(gᵢⱼ(x))/(2π area_g(M)), analytic and positive. Write w_c=ρ_c⁻¹ v_c for the scalar distribution. Invariance of the density follows in cotangent coordinates from the Hamiltonian flow preserving the canonical volume and energy, restricting the volume divided by the energy differential to the regular unit level. Equivalently div(ρ_c X_c)=0 for the chart generator X_c.

### Step 2: Check invariance of analytic directions under a nonvanishing analytic factor

Justification: For clarity, take a regular sequence v_L for one direction in the criterion of [GE-L2.9](GE-L2.9.md), with common order m, chart dimension d and L=N+m+d+1. On a compact ball of agreement take plateaux b_L equal to one on a smaller ball, with derivatives uniformly bounded through m and bounded by C(CL)^j through L, by convolving a fixed plateau with L mollifiers of radius ε/L. For an analytic multiplier a on the ball the same bounds hold for a b_L by Leibniz and factorial derivative estimates. Thus a b_L v_L is bounded with the required local agreement. In the Fourier convolution at ξ in a smaller cone, split at |η−ξ|≤ε′|ξ| for small ε′. There η stays in the original cone with |η| comparable to |ξ|, and the multiplier transform is bounded uniformly by its spatial L¹ norm. The volume costs O(|ξ|^d). Outside, |η−ξ| controls |η|+|ξ|, so L integrations by parts on the multiplier give C(CL)^L(|η|+|ξ|)^(−L). Integrating against C(1+|η|)^m costs at most C′(C′L)^L |ξ|^(m+d−L) for |ξ|≥1. Fixed extra powers of N absorb into an exponential and bounded frequencies use uniform order. This proves the regular sequence estimate. Apply also to 1/a when a is nowhere zero. In particular w_c and v_c have the same wavefront.

### Step 3: Pass from weak invariance to scalar transport

Justification: The weak equation gives v_c(X_c f)=0 for every compactly supported chart test f. Since div(ρ_c X_c)=0, div(f X_c)/ρ_c=X_c(f/ρ_c). Hence w_c(div(f X_c))=0, exactly the weak scalar equation in constant coordinate directions with analytic coefficients. Apply [GE-S2-WF-X](GE-S2-WF-X.md) to w_c to obtain ξ(X_c)=0 at the given wavefront point. Here X_c is the derivative at zero of the charted orbit. Globally differentiate t↦u(f∘φ_t). On the compact bundle the test curve is differentiable in all finite smooth seminorms, so the distribution pairs its derivative with u. That derivative is X(f∘φ_t) and gives zero. Therefore u is invariant for every t.

### Step 4: Transport to each angular chart along the orbit

Justification: The analytic geodesic equation gives analytic time maps by local analytic ODE dependence composed over a finite time interval, with inverse time −t. In a destination chart d containing φ_t z let e=d∘φ_t∘c⁻¹ on a neighborhood of c(z). Invariance of u transports the chart pairing by pushforward, and ρ_c=(ρ_d∘e)|det De|. Thus w_c=e* w_d locally with the scalar pullback Jacobian. By [GE-L2.9](GE-L2.9.md) the destination covector (De⁻¹)ᵀξ lies in the wavefront of w_d and hence of v_d. Apply [GE-S3-cone](GE-S3-cone.md) there. Its value on the positive vertical direction L(0,1) is nonnegative. This value equals ⟨ξ,D(c∘φ_{−t}∘d⁻¹)L(0,1)⟩ at the destination, independently of the chosen oriented frame.

### Step 5: Turn the weak inequality into strict positivity

Justification: Every point of the orbit has an oriented analytic angular chart by local analytic orthonormalization and a choice of angle branch. Thus the transported vertical evaluation j(t) is nonnegative on all of ℝ. By [GE-L2.5](GE-L2.5.md) it is differentiable and cannot vanish together with its derivative since the initial covector is nonzero and annihilates X. A zero would be a minimum with derivative zero. Consequently j(t)>0 at every time. Taking t=0 and the original chart gives the initial strict inequality as well.

## Lean correspondence

Native provider implementation (no imports from `Paper.ConjugatePoints.*` or `Paper.Section03.*`), consuming all four registered proof inputs (`GrassmannianYangyang.cone`, `GrassmannianYangyang.analyticRules`, `GrassmannianYangyang.characteristic`, and `GrassmannianYangyang.jacobiCotangentTransport`):

- `GrassmannianYangyang.Provider.strictPositive` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive.lean`: assembles Steps 1–5 to prove the characteristic constraint, initial vertical positivity, and strict positivity along the full inverse-transpose geodesic flow.
- `GrassmannianYangyang.Provider.StrictPositive.frameDensity`, `GrassmannianYangyang.Provider.StrictPositive.frameDensity_change`, `GrassmannianYangyang.Provider.StrictPositive.div_frameDensity_mul_X`, and `GrassmannianYangyang.Provider.StrictPositive.frameDensity_smoothMotion_const` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/Density.lean`: intrinsic real-analytic Liouville chart density, overlap Jacobian law, exact divergence-free identity, and constancy along geodesic smooth motions.
- `GrassmannianYangyang.Provider.StrictPositive.analyticWaveFront_smulLeft_eq` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/Multiplier.lean`: invariance of `analyticWaveFront` under multiplication by a nowhere-zero real-analytic function via `GrassmannianYangyang.analyticRules`.
- `GrassmannianYangyang.Provider.StrictPositive.chartDist`, `GrassmannianYangyang.Provider.StrictPositive.solvesAnalyticTransport_scalarDist`, `GrassmannianYangyang.Provider.StrictPositive.global_flow_invariance`, and `GrassmannianYangyang.Provider.StrictPositive.analytic_and_pullback_timeMap` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/FlowInvariance.lean`: chart distribution construction, scalar transport equation, global flow invariance, and analyticity and pullback of geodesic time maps.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_ba574b0efbdc | scope: expansion | verdict: pass | campaign/reviews/analytic-positive-expansion-v1.md
- 2026-12-14 | reviewer: ctx_bdba771b57f1 | scope: acceptance | verdict: pass | campaign/reviews/analytic-positive-acceptance-v1.md
