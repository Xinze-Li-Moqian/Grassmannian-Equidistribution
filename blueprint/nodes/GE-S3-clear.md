---
id: GE-S3-clear
kind: step
status: accepted
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:153-156"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-index, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-area]
proof_inputs: [GE-S3-positive, GE-S2-square, GE-S2-WF-local, GE-L2.5]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.clear
lean_module: GrassmannianYangyang.Frozen.Paper.Clear
lean_fingerprint: n1:00000000733f7087
provider_target: GrassmannianYangyang.Provider.clear
provider_module: GrassmannianYangyang.Provider.Paper.Clear
layer: paper
---

# GE-S3-clear: Analyticity over negative directions

## Statement

Over a direction with a negative test the positive solution would violate the square identity. Closed conicity and compactness of the unit cosphere give absence over a neighborhood and an analytic representative.

For every z admitting a negative compact test there exists an open neighborhood of z where u is analytic.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Apply the negative test to a hypothetical transported wavefront direction, then recover a scalar representative (paper/sections/03-conjugate-points.tex:153–156). Adapt `Microlocal.OrbitCharts.no_waveFront_of_negative_index`, `Microlocal.OrbitCharts.analytic_of_negative_index` and `Microlocal.FlowAtlas.analytic_of_negative_index` to the stated angular frames.

### Step 1: Construct the chart distribution at z

Justification: Choose an oriented analytic angular chart c containing z by local analytic orthonormalization and an angle branch. Write p=c(z). Pair a real test on the target with u after pullback and extension by zero. Support compactly inside the chart guarantees smooth extension. This is real linear by the distribution hypothesis and continuous on each fixed compact support: the mode expansion there bounds the action by a constant times the order-two seminorm, by integrating each positive exponential twice in the angle and summing k⁻². The bound uses only the uniform base coefficient bound and the angle-independent Liouville density. The resulting chart distribution v has the required complex pairing by applying linearity to real and imaginary parts.

### Step 2: Recover a positive Jacobi solution from any singular covector

Justification: Suppose (p,ξ) belongs to the analytic wavefront of v. By [GE-S3-positive](GE-S3-positive.md) its transported vertical evaluations are strictly positive at every time in every destination chart. Choose one analytic frame dₜ about each orbit point and forget the extra regularity to obtain the smooth frames for [GE-L2.5](GE-L2.5.md). Use the real functional w↦⟨ξ,Lw⟩ on the product model, with L the linear identification with the Hilbert product in the statement. Each chart with L is the chart with the identity model followed by L. The chain rule therefore identifies the lemma’s vertical evaluation j(t) with the displayed positive pairing, since L sends (0,1) to the angular vector. The lemma gives C² regularity and j″=−Kj with K equal to half scalar curvature along the orbit. No regular choice of dₜ in t is required.

### Step 3: Eliminate the whole fiber

Justification: Apply [GE-S2-square](GE-S2-square.md) to this j and the given smooth compactly supported b. The resulting integral of j² times the square of (b/j)′ is nonnegative, contradicting the strict negative index. Thus every ξ is excluded, including zero by the punctured definition. The second clause of [GE-S2-WF-local](GE-S2-WF-local.md) gives an open neighborhood O of p inside the target and an analytic function H there representing v against Euclidean volume. This clause already supplies the neighborhood from the empty fiber.

### Step 4: Convert the measure and check every chart

Justification: In the c coordinates write dm_g=ρ(x) dx dθ with ρ=√det(gᵢⱼ)/(2π area_g(M)) relative to the orthonormal base coordinates. This density is analytic and strictly positive. Set V=c⁻¹(O) inside the chart source and f=(H/ρ)∘c there, extending by zero elsewhere. For each smooth test supported in V its chart expression extends by zero to a compactly supported test in O. Apply the representative identity to its real and imaginary parts, then change variables using ρ to obtain u(test)=∫ f test dm_g. At any point of V in a second angular chart, f in those coordinates is H/ρ composed with the analytic transition near the point. This proves the required analyticity in all frames, in particular smoothness on V, and hence both parts of RegularOn.

## Lean correspondence

Adapt the chart arguments below. Their analytic representative is relative to Euclidean volume. Step 4 converts it into the Liouville representative required here.

- Adapt `GrassmannianEquidistribution.Microlocal.OrbitCharts.no_waveFront_of_negative_index` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:76` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Microlocal.FlowAtlas.analytic_of_negative_index` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:47` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Microlocal.OrbitCharts.analytic_of_negative_index` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:86` at `836d63c`.

The provider constructs the chart distribution with the continuity of the global
distribution, via `GrassmannianYangyang.Provider.StrictPositive.chartDist` and
`GrassmannianYangyang.Provider.StrictPositive.chartDist_lawOn`. The positive-mode
expansion enters the frozen strict positivity theorem. The chart-model chain rule
identifies the transported positive evaluations with the Jacobi solution in
`GrassmannianYangyang.jacobiCotangentTransport`. The squared-index identity then
eliminates the wavefront fiber. The Liouville density comes from the analytic
Riemannian Jacobian of the inverse base chart, the angular branch integral, and
normalization by the total area.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_95130f41ac62 | scope: expansion | verdict: pass | campaign/reviews/analytic-clear-expansion-v1.md
- 2026-12-14 | reviewer: ctx_ff5ff51fdf61 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-clear-acceptance.md
