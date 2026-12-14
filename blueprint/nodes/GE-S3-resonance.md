---
id: GE-S3-resonance
kind: step
status: audited
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:215-220"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: [GE-S3-iterate]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.resonanceGraph
lean_module: GrassmannianYangyang.Frozen.Paper.ResonanceGraph
provider_target: GrassmannianYangyang.Provider.resonanceGraph
provider_module: GrassmannianYangyang.Provider.Paper.ResonanceGraph
layer: paper
lean_fingerprint: n1:00000000e60fc31a
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-resonance: Periodic angular closing graph

## Statement

Choose p with signed phase error in [2π,4π]. The angular displacement equation has one smooth periodic graph h since the derivative in s has sign b and the endpoint values have opposite signs.

For each large q choose an integer p with 2π≤sgn(b)(2πp−qα)≤4π. The entire zero set of Θ−θ−2πp on ℝ×J is a single smooth periodic graph h, with Θ_s of sign b throughout.

## Conventions

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Use paper/sections/02-preliminaries.tex:200–219. Adapt the signed twist test of `GrassmannianEquidistribution.Elliptic.profile_has_twist` and the graph construction of `GrassmannianEquidistribution.Elliptic.fixed_point_in_band` to the lifted angle, then rewrite `GrassmannianEquidistribution.periodic_zero_graph` on the closed strip using smooth local inverses.

### Step 1: Choose the integer before choosing a lift

Justification: Put σ=b/|b|∈{−1,1}. Take C and the eventual estimates from [GE-S3-iterate](GE-S3-iterate.md) with the given jet, smoothness and nonresonance hypotheses. Restrict to q>0 large enough that C/√q < min(π/2,|b|/2). For x=qα/(2π), let n=⌈σx⌉+1 and choose m=n if σ=1, m=−n otherwise. Then 1≤σ(m−x)=n−σx<2. Hence d=σ(2πm−qα) belongs to [2π,4π]. Neither m nor the threshold depends on G.

### Step 2: Show smoothness and translation covariance on the strip

Justification: Fix any allowed G and write (Θ,S)=G^[q]. Starting at (t,s) with s∈J, every prefix has second coordinate in the larger interval by Step 1. Compose the smooth germs of G at these finitely many points to get smoothness of the iterate at the starting point. For T(t,s)=(t+2π,s), inputs p and Tp in the larger strip have the same chart image. Their two G-images also have equal chart images, so their positive second coordinates agree by taking norms. The difference of their angular increments is a multiple of 2π and has absolute value strictly less than 2π by the two strict lift bounds around α. Thus GTp=TGp. Induction over the prefixes gives Θ(t+2π,s)=Θ(t,s)+2π for s∈J.

### Step 3: Establish a unique interior root at each angle

Justification: Define f(t,s)=σ(Θ(t,s)−t−2πm). The value estimate gives |f−(|b|s−d)|≤C/√q. Applying the derivative error to (0,1) and taking the first component gives |∂ₛΘ−b|≤C/√q. Therefore ∂ₛf>|b|/2 throughout J, including its endpoints, and b∂ₛΘ=|b|∂ₛf>0. At the lower endpoint the affine comparison is at most −π, and at the upper it is at least π. The strict signs persist. Continuity and the intermediate value theorem give a zero h(t) in the interior. Strict increase by the mean value theorem gives f(t,s)=0 iff s=h(t) on J. Since σ≠0 this is exactly the unsigned closing equation.

### Step 4: Patch the local graphs and recover the period

Justification: At (t,h(t)) the smooth map (x,y)↦(x,f(x,y)) has invertible derivative with determinant ∂ₛf>0. Restrict its local inverse to (x,0) for x near t. By continuity its second coordinate stays in the interior of J after shrinking, so uniqueness identifies that smooth function with h. This gives smoothness at every t without assuming prior continuity of h. Step 2 makes f(t+2π,h(t))=0, hence h(t+2π)=h(t) by uniqueness. This uses periodicity only at points of the strip and proves all graph clauses for the chosen G.

## Lean correspondence

`periodic_zero_graph` assumes global periodicity and gives differentiability. Here periodicity holds on the strip and the graph must be smooth and unique. Adapt the radial arguments of `fixed_point_in_band` and `profile_has_twist` to the signed lifted angle in area coordinates.

- Adapt `GrassmannianEquidistribution.periodic_zero_graph` from `formalization/GrassmannianEquidistribution/Analysis/Calculus/PeriodicImplicit.lean:42` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.fixed_point_in_band` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Graph.lean:41` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.profile_has_twist` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Resonance.lean:71` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_82d0d730fc0b | scope: statement | verdict: pass | campaign/reviews/cycles-estimates-statement-v1.md
- 2026-12-14 | reviewer: ctx_cf4bd5620342 | scope: expansion | verdict: pass | campaign/reviews/cycles-resonance-expansion-v1.md
- 2026-12-14 | reviewer: ctx_cd58123dfa05 | scope: acceptance | verdict: pass | campaign/reviews/cycles-resonance-acceptance-v1.md
