---
id: GE-S4-coverComparison
kind: step
status: audited
source: none
package: currents
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.coverComparison
lean_module: GrassmannianYangyang.Frozen.Paper.CoverComparison
provider_target: GrassmannianYangyang.Provider.coverComparison
provider_module: GrassmannianYangyang.Provider.Paper.CoverComparison
layer: paper
lean_fingerprint: n1:000000000d229b04
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-coverComparison: Uniform comparison of lifted metrics on the universal cover

## Statement

Let the base be a compact smooth surface, h a fixed smooth Riemannian metric, and K a compact family in the chart C∞ topology of smooth Riemannian metrics. On its common universal cover give each metric its pullback. There exists λ ≥ 1 such that for every g in K and all lifted points x and y, λ⁻¹ d_h(x,y) ≤ d_g(x,y) ≤ λ d_h(x,y). The same λ also bounds the pointwise norms in both directions.

## Conventions

All length distances are intrinsic to the common cover, and the pointwise norms use the same tangent bundle.

## Proof

Outline. Bound a varying norm on the compact reference unit sphere and transport the bounds to the common universal cover. Integration over paths gives the intrinsic distance comparison.

### Step 1: Bound norm evaluation uniformly

Justification: If $K$ is empty, use $lambda=1$. Otherwise take the product of $K$ with the reference unit sphere, which is compact because its base and fibers are compact. A tangent vector at the given base point supplies a point of that sphere. The function $(g,v)mapsto g(v,v)$ on this product is continuous. In each chart it is the evaluation of the zeroth chart metric derivative on the base point and the two vector coordinates. Compact-open evaluation is jointly continuous on the locally compact chart, and the chart expression agrees on overlaps. The smooth topology induces all the zeroth-order chart evaluations, so this holds jointly in the metric and the vector. The value is strictly positive because the reference norm of $v$ is one. Thus it has a positive minimum $m$ and finite maximum $M_0$ on the compact product.

### Step 2: Compare all tangent norms on the same cover

Justification: Set $lambda=max(1,sqrt{M_0},1/sqrt m)$. For a nonzero tangent vector normalize it by its reference norm and apply the two extremal bounds. Homogeneity of the norms gives $lambda^{-1}|v|_hle |v|_glelambda|v|_h$. For the zero vector both sides vanish. On the universal cover both norms are pulled back by the differential of the same projection, as given by `Bundle.ContMDiffRiemannianMetric.universalCover_inner`. Apply the base inequalities to that image tangent vector to obtain the same bounds upstairs.

### Step 3: Pass to the intrinsic distances

Justification: For each smooth enough path with the specified endpoints, apply Step 2 to its velocity and integrate the nonnegative speeds. The path length inequalities use the same positive factor and its reciprocal in the extended nonnegative range. Both path lengths are taken over the same set of paths and the same differentiability condition. Since the two factors are finite and nonzero, multiplication by either preserves infima. Taking the infimum in `Manifold.riemannianEDist` gives the two inequalities for every pair of points, with the same $lambda$ as in Step 2.

## Lean correspondence

The candidate quantifies over a compact set in the scoped chart smooth topology. It constructs the two pullback bundle structures on the same universal cover and compares their intrinsic extended path distances. The norm inequality uses each pulled-back inner product on the same tangent vector.

The provider bounds metric evaluation on the compact product of the family with the reference unit sphere bundle. It transports the resulting norm bounds through the cover projection, integrates them along each differentiable path and takes the two infima in the same extended nonnegative range.

## Open issues

None.

## Review log
- 2026-12-13 | reviewer: ctx_6270689aa859 | scope: statement | verdict: pass | campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-13 | reviewer: ctx_68b538106d9c | scope: acceptance | verdict: pass | campaign/reviews/currents-cover-comparison-acceptance-v1.md
