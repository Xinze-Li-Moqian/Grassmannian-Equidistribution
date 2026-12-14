---
id: GE-S3-transverse
kind: step
status: formalized
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:186-192"
package: analytic
statement_inputs: [GE-D2-KS, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-X-symplecticReturn, GE-X-abbondandoloMajer]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.crossings
lean_module: GrassmannianYangyang.Frozen.Paper.Crossings
provider_target: GrassmannianYangyang.Provider.crossings
provider_module: GrassmannianYangyang.Provider.Paper.Crossings
layer: paper
lean_fingerprint: n1:00000000af8c524b
---

# GE-S3-transverse: Accumulating transverse returns

## Statement

The forward homoclinic tail gives distinct crossings of the stable graph by global unstable arcs converging to the saddle, including the case of negative multipliers.

For an off-orbit transverse homoclinic, there exist distinct nonzero x_n→0 with unstable arcs through (x_n,0) transverse to y=0 in the stable chart.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Expand paper/sections/03-conjugate-points.tex:176–192. Adapt `GrassmannianEquidistribution.FlowCoordinates.frequent_marks` in both time directions and extract the geometry behind `GrassmannianEquidistribution.constant_at_transverse`. The probe in TransverseBranches detects a velocity at a single parameter. Recover a smooth arc carrying that velocity before projecting to the supplied section.

### Step 1: Work in the given chart

Justification: Let p=a.point, T=a.period, Γ its orbit, s=e.slice and P=e.poincare T. The local map (τ,y)↦φ_τ s(y) is analytic by the analytic slice and analytic geodesic ODE. Its derivative at zero is invertible. Indeed the differentiable ambient extension of e.project in ReturnChart is a left inverse on slice velocities and kills the flow direction, which is nonzero by unit speed. These three independent directions span the tangent space of the analytic unit bundle. Thus e is analytic locally by inversion, including its clock. The germ P fixes zero and represents return with time T minus the box clock, between T/2 and 2T after shrinking. Projecting the time −T flow gives its inverse germ by the flow law and invariance of projection under small time shifts.

### Step 2: Produce local stable and unstable graphs

Justification: For the section σ and return Q from [GE-X-symplecticReturn](GE-X-symplecticReturn.md), H=e.project∘σ has invertible derivative at zero. The horizontal and covariant vertical images of Dσ form the normal data plane complementary to the flow line. As the hitting time tends to T and the clock of σ tends to zero, projection absorbs both small time corrections and HQ=PH locally. Thus DP(0) has determinant one by symplecticity of DQ(0). Hyperbolicity applied to the given ReturnChart excludes modulus one. The roots are distinct real reciprocals since a repeated or nonreal pair would have modulus one. In eigenbasis coordinates with the contracting factor first, apply [GE-X-abbondandoloMajer](GE-X-abbondandoloMajer.md) at analytic order to the local analytic diffeomorphism P and separately to P⁻¹ with factors exchanged. Both stable and inverse unstable operator norms are below one. In each case take a sufficiently small closed maximum-norm ball inside the coordinate domain. On its trapped graph the stable coordinate contracts locally by a fixed factor below one by the derivative at zero. Restrict to a smaller graph segment where this bound holds, so all subsequent iterates stay there and converge uniformly. In forward time choose the ball so small that its image in the given coordinates lies inside the radius r of he and its germ neighborhood. Thus the forward graph lies in y=0 by he. As a regular curve in that line it contains a neighborhood of zero in the line by the one-variable inverse theorem.

### Step 3: Justify trapping at late visits

Justification: Use either time direction with the associated section return. A sufficiently small closed section disk meets Γ only at p. Indeed Γ is an embedded circle, since the stabilizer is a discrete closed subgroup containing T by local injectivity in flow time, and the induced injective immersion of its compact quotient is embedded. Choose a closed ball B in the eigenbasis as in Step 2 so its return lies in this section disk. The compact image of B under return followed by s, excluding the open interior of s(B) in the section, misses Γ. Choose an open tube of Γ avoiding that compact set. A section visit inside B followed by a tail entirely in the tube stays inside B at every successive section return by induction. If the trajectory approaches Γ, those marks tend to zero, since the return times add to infinity and every compact portion of s(B) away from p misses Γ. Thus the graph criterion applies. Conversely the small graph segments in Step 2 give approach uniformly in the segment. Between consecutive returns use continuity on the bounded time interval [0,2T] and compactness to keep the flow from sufficiently small marks inside any prescribed tube. The uniform upper return-time bound turns uniform convergence of iterates into uniform tail entry.

### Step 4: Recover an unstable arc at the homoclinic point

Justification: Take the off-orbit q, scalar probe L and reverse BranchCurve d at q from ht. Its probe derivative is nonzero, whereas every forward BranchCurve at q has zero probe derivative. The reverse trajectory of q visits arbitrarily close to p at arbitrarily late reverse times. Indeed a subsequential limit along times tending to infinity lies in Γ by compactness and approach, and a fixed time shift takes that limit to p. Choose such a reverse visit after the common tube-entry time from StableGerm for the reverse branch, with a margin for the bounded clock correction. Continuity at zero places the shifted d parameters near zero in the same box with projected points interior to B. Their corrected section times still exceed the common entry time. Each approaches Γ in reverse, so Step 3 puts every projected point on the local inverse stable graph. Choose the central visit close enough to use its contracting segment. Hence d near zero lies in the smooth surface obtained by flowing this graph for a small clock interval and undoing the fixed reverse shift. Its two parameters, clock and graph coordinate, are differentiable at zero by the ambient differentiability of d and the local analytic coordinates. Replace both parameter functions by their affine first jets and compose back. This gives a smooth arc D through q with the same velocity and nonzero probe derivative, whose nearby points approach Γ at negative infinity.

### Step 5: Project at forward visits and prove transversality

Justification: Take arbitrarily late forward visits of q near p by the same compactness argument. Project to the section by removing the clock. Step 3 puts these marks on the small forward graph, hence at (x,0) with x→0. No x is zero since q is off Γ. For each fixed such visit time t the arc c(u)=e.project(φₜD(u)) is smooth near zero, centered at (x,0). Its section points still approach Γ backwards since each differs by a finite time shift. If the second velocity component vanished, replace the projected arc by (c₁(u),0), retaining its velocity. Restore the original varying clock and undo time t. This yields a smooth arc through q with the same velocity as D. It is a forward BranchCurve by the uniform forward graph estimate in Step 3, preserved under locally bounded time corrections. Its probe derivative must vanish, contradicting differentiability of L and the unchanged velocity. Thus c has the required nonzero second derivative component of its velocity, namely (deriv c 0).2≠0.

### Step 6: Select the sequence

Justification: Choose successive marks with 0<|xₙ|<1/(n+1) and, after the first, |xₙ|<|xₙ₋₁|/2. The available arbitrarily small nonzero marks ensure existence. This gives injectivity and convergence independently of multiplier signs. Extend each local arc arbitrarily outside its parameter neighborhood, preserving every required germ property.

## Lean correspondence

Adapt `frequent_marks` to trap a whole reversed branch germ at one late visit. `constant_at_transverse` concludes constancy. Here retain the transverse velocities and construct C¹ arcs at the individual marks.

- Adapt `GrassmannianEquidistribution.FlowCoordinates.frequent_marks` from `formalization/GrassmannianEquidistribution/Dynamics/Flow/HomoclinicReturns.lean:43` at `836d63c`.
- Adapt `GrassmannianEquidistribution.constant_at_transverse` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Transverse.lean:23` at `836d63c`.
- Provider implementation: `GrassmannianYangyang.Provider.crossings` in `GrassmannianYangyang.Provider.Paper.Crossings`, supported by `GrassmannianYangyang.Provider.Paper.Crossings.Trapping` (`GrassmannianYangyang.Provider.Crossings.trapped_of_stableBranch`, `GrassmannianYangyang.Provider.Crossings.exists_late_trapped_visit`) and `GrassmannianYangyang.Provider.Paper.Crossings.SmoothBox` (`GrassmannianYangyang.Provider.Crossings.smooth_ambient_extensions`, `GrassmannianYangyang.Provider.Crossings.hyperbolic_saddle_diagonalization`, `GrassmannianYangyang.Provider.Crossings.unstable_graph_of_hyperbolic`, `GrassmannianYangyang.Provider.Crossings.stable_graph_of_hyperbolic`), proving the result via `GE-X-symplecticReturn` and `GE-X-abbondandoloMajer`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
- 2026-12-14 | reviewer: ctx_d675dda62ac4 | scope: expansion | verdict: pass | campaign/reviews/analytic-transverse-expansion-v1.md
- 2026-12-14 | reviewer: ctx_c1dac309137c | scope: acceptance | verdict: pass | campaign/reviews/lead2-transverse-acceptance-v1.md
