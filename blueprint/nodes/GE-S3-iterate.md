---
id: GE-S3-iterate
kind: step
status: audited
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:199-213"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: [GE-S3-scale]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.annularIteration
lean_module: GrassmannianYangyang.Frozen.Paper.AnnularIteration
lean_fingerprint: n1:00000000aa07d090
provider_target: GrassmannianYangyang.Provider.annularIteration
provider_module: GrassmannianYangyang.Provider.Paper.AnnularIteration
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-iterate: Uniform control of all prefixes

## Statement

From s∈[π/abs(b),5π/abs(b)] all prefixes up to q stay in a larger compact annulus. The q-step map differs in C¹ from (θ+qα+bs,s) by O(q^(-1/2)) for large q.

On ℝ×J, Φ_q^q=(θ+qα+bs,s)+O_{C¹}(q^(−1/2)), with every prefix in a fixed slightly larger annulus for sufficiently large q.

## Conventions

Constants depend on the fixed enlarged annulus and the smooth germ, independently of q and of the prefix length j≤q.

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Control the iterates of any prescribed lift by first identifying it with the lift from [GE-S3-scale](GE-S3-scale.md) on the interior of the enlarged strip (paper/sections/02-preliminaries.tex:199–213). Adapt `Elliptic.twist_estimate` and `uniform_iteration` with explicit bounds on the affine shear and derivative errors.

### Step 1: Choose a common threshold independent of the lift

Justification: Write J=[π/|b|,5π/|b|] and J⁺=[π/(2|b|),6π/|b|]. The distance from J to the complement of the interior of J⁺ is d=π/(2|b|)>0. Apply [GE-S3-scale](GE-S3-scale.md) on J⁺. For all sufficiently large q≥1 there is a lift G₀ with value and derivative errors at most η=C₀/(q√q) relative to H(θ,s)=(θ+a+bs/q,s). Increase the threshold so qη<d. Only now take an arbitrary lift G satisfying the frozen conditions.

### Step 2: Transfer the estimate to every allowed branch

Justification: At each point of the strip both images have positive second coordinate and the same polar chart image. Its squared norm determines the second coordinate because q>0. Dividing out the common positive radius gives equality of angular exponentials. Both angles lie strictly between θ+a−π and θ+a+π, so their difference is a multiple of 2π of absolute value less than 2π and hence zero. Thus G=G₀ on the strip. At every interior point the germs coincide, giving the derivative estimate there without a boundary differentiability argument.

### Step 3: Keep all prefixes inside the open enlargement

Justification: Starting at p with second coordinate s∈J put pⱼ=G^[j](p). Inductively |(pⱼ)₂−s|≤jη for j≤q. This is zero initially. At each stage jη≤qη<d places pⱼ strictly inside the strip, where the next radial displacement is at most η because H preserves s. This proves the induction and guarantees that the chain rule applies at every prefix. Repeated application of the lift equality also identifies the chart images with the corresponding F iterates.

### Step 4: Bound the matrix products uniformly

Justification: Let A=DH=[[1,b/q],[0,1]]. In the product maximum norm ‖A‖≤1+|b|/q. For j≤q the powers Aʲ and the derivatives Bⱼ=D(G^[j])(p) have norms at most M=exp(|b|+C₀). Indeed B₀=Id and Bⱼ₊₁=DG(pⱼ)Bⱼ with factor norm ≤1+|b|/q+η. Use (1+x)^j≤exp(jx) and qη≤C₀.

### Step 5: Sum the two recurrences

Justification: Write R=G−H. The value errors eⱼ=pⱼ−H^[j](p) and derivative errors Dⱼ=Bⱼ−Aʲ vanish initially. Affineness gives eⱼ₊₁=Aeⱼ+R(pⱼ) and Dⱼ₊₁=ADⱼ+DR(pⱼ)Bⱼ. Expanding the sums bounds their norms by jMη and jM²η respectively. At j=q the model is (θ+qa+bs,s) with derivative A^q. The sum of errors is at most C₀(M+M²)/√q, with a positive constant independent of p, q and the chosen lift.

## Lean correspondence

Provider: `GrassmannianYangyang.Provider.annularIteration` in
`GrassmannianYangyang.Provider.Paper.AnnularIteration`. The proof is native
and unconditional (axioms `propext`, `Classical.choice`, `Quot.sound` only,
importing only the frozen `GE-S3-scale` theorem
`GrassmannianYangyang.annularScaling` and no `Section*` modules),
implementing Steps 1–5 directly via lift uniqueness on `large`, open-strip
germ transfer, and simultaneous prefix-containment and `C¹` error induction.

Earlier ingredient references at `836d63c`:
- `GrassmannianEquidistribution.Elliptic.twist_estimate` (`formalization/GrassmannianEquidistribution/Dynamics/Iteration/TwistEstimate.lean:52`).
- `GrassmannianEquidistribution.uniform_iteration` (`formalization/GrassmannianEquidistribution/Dynamics/Iteration/Uniform.lean:20`).

## Open issues

Use the quantitative argument here when claiming the source rate. Qualitative convergence suffices for the cycle application.

## Review log
- 2026-12-13 | reviewer: ctx_82d0d730fc0b | scope: statement | verdict: pass | campaign/reviews/cycles-estimates-statement-v1.md
- 2026-12-14 | reviewer: ctx_70b3703d3b81 | scope: expansion | verdict: pass | campaign/reviews/cycles-iterate-expansion-v1.md
- 2026-12-14 | reviewer: ctx_563dd2656077 | scope: acceptance | verdict: pass | campaign/reviews/cycles-iterate-acceptance-v1.md
