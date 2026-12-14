---
id: GE-L3.3
kind: lemma
status: formalized
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · overleaf/sections/03-conjugate-points.tex:74-90 · paper/sections/03-conjugate-points.tex:84-103 · paper/sections/03-conjugate-points.tex:105-157"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-mode, GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-area]
proof_inputs: [GE-S3-positive, GE-S3-clear]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticBound
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticBound
provider_target: GrassmannianYangyang.Provider.analyticBound
provider_module: GrassmannianYangyang.Provider.Paper.AnalyticBound
layer: paper
lean_fingerprint: n1:00000000fad7723f
---

# GE-L3.3: Lemma 3.3 · One-sided analytic wavefront

## Statement

Let $g$ be a real-analytic metric on a closed oriented surface.
Suppose that $Xu=0$ and that in every local oriented analytic
angular chart
$$
 u(x,\theta)=\sum_{k\ge1}a_k(x)e^{ik\theta},
 \qquad \sup_{k\ge1}\|a_k\|_{L^\infty(K)}<\infty
$$
for each compact subset $K$ of the base chart. Then
$$
 \mathrm{WF}_A(u)\subseteq
 \bigl\{((x,v),\xi)\in T^*(S_gM)\setminus 0 :
   \xi(X_{(x,v)})=0,\ \xi(V_{(x,v)})>0\bigr\}.
$$
Moreover, $u$ is analytic near every $(x,v)\in S_gM$ for which
$\gamma_{x,v}$ admits a negative compactly supported index variation.

## Conventions

Use the pushforward of the test pairing in an analytic chart e, so L(ψ)=u(ψ∘e) on compactly supported tests extended by zero. With dm_g=ρ(x) dx dθ the Euclidean scalar distribution is ψ↦L(ψ/ρ). Multiplication by ρ and by 1/ρ are analytic order-zero operators, so both readings have the same analytic wavefront set. Transport covectors by the transpose of the inverse flow derivative. Test the angular sign against ∂θ in each oriented chart (paper/sections/03-conjugate-points.tex:88–102, 143–163).

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Combine the two conclusions of paper/sections/03-conjugate-points.tex:88–103, proved at lines 105–151 and 153–156. Adapt the conjunction in `GrassmannianEquidistribution.lemma33` to the chart pairings and retain the full transported inequality.

### Step 1: Use a single expansion hypothesis

Justification: Fix g, the orientation, the analytic structure and u. Introduce H : Expansion u none once. Its coefficient a k belongs to frequency k+1. For each compact base patch the essential bound is simultaneous in k, and the condition none = some b is impossible, so no common bound across patches is required. The weak transport equation and convergence on smooth tests supported in the angular chart are exactly those in both child premises. The charts in both use the same identification L with the Euclidean product.

### Step 2: Keep the transported part of the cone bound

Justification: Apply [GE-S3-positive](GE-S3-positive.md) to H. For any analytic angular chart c take any distribution v satisfying lawOn, namely the pairing obtained by extending the pulled-back test by zero. This is the chart pushforward with its density already included. No further division by density occurs in the child application. At each wavefront pair the child gives annihilation of the chart velocity and strict positivity on L(0,1), the chart vertical vector. Its third conjunct pairs the original frequency with the derivative of c∘φ_{−t}∘d⁻¹ on L(0,1) at d(φₜz). By transpose duality this is precisely the transported covector evaluated on the new vertical vector. Keep that inequality for every t and every chart d containing φₜz. Together these assertions give Pos u.

### Step 3: Extract the analytic representative for each negative test

Justification: Given z and a smooth compactly supported b with normalIndex g z b < 0, apply [GE-S3-clear](GE-S3-clear.md) to the same H, z, b and these three test hypotheses. Its open neighborhood V contains z. Its function f represents u relative to Liouville probability there and is analytic in every analytic angular chart at every point of the overlap. These are exactly the two clauses of RegularOn. Return V and f for this test, then pair this universally quantified implication with Pos u from Step 2.

## Lean correspondence

The global scalar-distribution conclusion of `GrassmannianEquidistribution.lemma33` omits positivity after arbitrary cotangent transport. The frozen target `GrassmannianYangyang.analyticBound` pairs `strictPositive` and `clear` under the same `Expansion u none` premise.

Provider implementation: `GrassmannianYangyang.Provider.analyticBound` in `GrassmannianYangyang.Provider.Paper.AnalyticBound` directly assembles the conjunction of `GrassmannianYangyang.strictPositive` (Step 2) and `GrassmannianYangyang.clear` (Step 3) under the shared `Expansion u none` hypothesis (Step 1).

- Adapt `GrassmannianEquidistribution.lemma33` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Analytic.lean:38` at `836d63c`.

## Open issues

- [note] The proof uses the transport specialization of Lemma 2.9 and the strict square identity. It does not require a general analytic PDE theorem.

## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_e56e0a2df639 | scope: expansion | verdict: pass | campaign/reviews/analytic-L33-expansion-v1.md
- 2026-12-14 | reviewer: ctx_ef3813143c30 | scope: acceptance | verdict: pass | campaign/reviews/lead2-l33-acceptance-v1.md
