---
id: GE-S3-hit
kind: step
status: audited
source: "§3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · paper/sections/03-conjugate-points.tex:74-80"
package: support
statement_inputs: [GE-D1-orbit, GE-D2-index, GE-D1-sym, GE-D1-jacobi, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse]
proof_inputs: [GE-L2.3, GE-D1-region, GE-D2-radial]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.conjugateHit
lean_module: GrassmannianYangyang.Frozen.Paper.ConjugateHit
lean_fingerprint: n1:0000000008adf1ed
provider_target: GrassmannianYangyang.Provider.conjugateHit
provider_module: GrassmannianYangyang.Provider.Paper.ConjugateHit
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S3-hit: A closed orbit meets the conjugate set

## Statement

If the support of a cluster of cumulative probabilities meets the open invariant reversal-stable conjugate set, some orbit in the sequence meets it.

More precisely the sequence consists of marked orbits at a fixed metric, and the cluster is a weak subsequential limit of their cumulative symmetrized time laws.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbit](GE-D1-orbit.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Use paper/sections/03-conjugate-points.tex:74–80. Rewrite `GrassmannianEquidistribution.orbit_hits_open_of_cluster_support` for the specified cumulative probabilities and adapt the final reversal and flow step of `GrassmannianEquidistribution.corollary32_of_support`.

### Step 1: Turn the subsequence into a cluster point

Justification: Let U be the set of directions whose complete geodesic has conjugate points. [GE-L2.3](GE-L2.3.md) gives openness and invariance under every flow time. Take the supplied z∈U∩supp μ and a strictly increasing k with avg(k(n))→μ. Since k(n)→∞, every neighborhood of μ contains avg(j) for arbitrarily large j, by taking j=k(n) sufficiently far out. This is the MapClusterPt hypothesis for the full sequence of weighted probabilities.

### Step 2: Find a contributing traversal

Justification: In the compact metrizable bundle choose continuous f with 0≤f≤1, f(z)=1 and f zero on the closed complement of U. The open neighborhood {f>1/2} of z has positive μ mass, so ∫f dμ>0. Integration against f is weakly continuous. Hence by Step 1 some avg(N) integrates f strictly positively. Its denominator is the positive sum of periods. Each numerator term is half the sum of the time integrals of f along an orbit and along its pointwise reversal, because multiplication by the period cancels normalization. If both trajectories avoided U at every time for every j≤N all terms would vanish. Thus for some j and t either w=φₜ(γⱼ.point) or ιw belongs to U.

### Step 3: Remove reversal and move to the marked point

Justification: If ιw∈U, take its smooth compact negative test b from the equivalence in [GE-L2.3](GE-L2.3.md). The projected geodesic of ιw at time s equals that of w at −s by uniqueness of the geodesic equation. The reflected test s↦b(−s) is smooth with compact support. Its squared derivative is b′(−s)² and changing variables s↦−s identifies its index at w with the negative index at ιw. Apply the converse criterion to put w in U. In either case the flow equivalence of Step 1 puts γⱼ.point in U, as claimed.

## Lean correspondence

Adapt the open-set argument after converting the subsequence to a `MapClusterPt`. A continuous separator has positive integral in some cumulative average. Expand that average with the weighted probability and symmetrized orbital integral identities. The negative-test reflection transfers the conjugate property from a possible reversed traversal, and GE-L2.3 moves it from the traversal to the marked point.

- Adapt `GrassmannianEquidistribution.orbit_hits_open_of_cluster_support` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:30` at `836d63c`.
- Adapt `GrassmannianEquidistribution.corollary32_of_support` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean:35` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
- 2026-12-14 | reviewer: ctx_df433d640929 | scope: expansion | verdict: pass | campaign/reviews/support-hit-expansion-v1.md
- 2026-12-14 | reviewer: ctx_e5da01163826 | scope: acceptance | verdict: pass | campaign/reviews/support-hit-acceptance-v1.md
