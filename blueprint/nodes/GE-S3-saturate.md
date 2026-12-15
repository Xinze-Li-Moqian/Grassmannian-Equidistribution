---
id: GE-S3-saturate
kind: step
status: audited
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:168-174"
package: analytic
statement_inputs: [GE-D2-KS, GE-D2-wave, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-orbit, GE-D1-liouville, GE-D2-mode]
proof_inputs: [GE-S2-liouville]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.saturation
lean_module: GrassmannianYangyang.Frozen.Paper.Saturation
lean_fingerprint: n1:000000007a321d88
provider_target: GrassmannianYangyang.Provider.saturation
provider_module: GrassmannianYangyang.Provider.Paper.Saturation
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S3-saturate: Constancy on weak manifolds

## Statement

Analyticity propagates along flow saturation. The invariant representative equals its orbit value c on both weak manifolds by convergence in the two time directions.

For any invariant distribution analytic near Γ, its analytic representative on the saturation equals the constant orbit value on both weak manifolds.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-KS](GE-D2-KS.md), [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Follow paper/sections/03-conjugate-points.tex:168–174. Adapt `GrassmannianEquidistribution.Surface.analyticValue_flow` using test transport for arbitrary weak first integrals and the orbit-neighborhood argument of `GrassmannianEquidistribution.constant_at_homoclinic` for either time direction.

### Step 1: Integrate the weak equation on tests

Justification: Write φ for the geodesic flow and m for Liouville probability. Each time map is analytic by local analytic dependence for the analytic geodesic ODE composed over a finite time segment. For a smooth test ψ put ψₜ=ψ∘φₜ. The difference quotient at t converges to Xψₜ in the smooth test topology. Indeed the flow law gives this time derivative, and integrating the time derivative along a small time interval gives uniform convergence after every chart derivative on compact subpatches by joint smoothness. Compactness gives the global order-zero convergence. For any sequence of nonzero increments tending to zero the errors satisfy TestNull. Distributional continuity and linearity now give derivative u(Xψₜ)=0 for t↦u(ψₜ). Hence u(ψₜ)=u(ψ) for every t.

### Step 2: Transport the local representative

Justification: On Vₜ=φₜ(V) use fₜ=f∘φ_{−t}, analytic there by the chart composition rule. If ψ has closed support in Vₜ its pullback ψₜ has closed support in V. Thus u(ψ)=u(ψₜ)=∫ f ψₜ dm. By [GE-S2-liouville](GE-S2-liouville.md), m is admissible, hence invariant under every φₜ. Changing variables gives ∫ fₜ ψ dm. All products here are smooth on the relevant open set and zero near each point outside it by the support condition.

### Step 3: Glue and obtain pointwise invariance

Justification: Two of these representatives agree on overlaps. Otherwise rotate their difference by a constant phase to make its real part positive on a smaller open patch and test against a nonnegative nonzero smooth bump there. The positive local density of m contradicts equality of the pairings. Define F by these common values on W=⋃ₜVₜ and zero outside. Every point of W has an analytic representative F locally. For any smooth test supported in W, compactness of its support gives a finite subcover by Vₜ. A subordinate smooth partition with the complement of the support splits the test into pieces supported in these sets, proving RepresentsOn and hence RegularOn. For y=φₜx with x∈V, F(φₛy)=f(x)=F(y) by using V_{s+t}. In particular F=f on V and equals c=f(a.point) on the whole marked orbit.

### Step 4: Use convergence to the orbit as a set

Justification: For either filter atTop or atBot the Approaches hypothesis gives eventual membership of φₜz in every open neighborhood of the orbit. Taking W and using its flow invariance gives z∈W. For ε>0 the set of y∈W with |F(y)−c|<ε is open and contains the orbit. Eventually φₜz lies there. The filter is nontrivial, so invariance gives |F(z)−c|<ε. Since ε is arbitrary F(z)=c, with no choice of limiting phase needed.

## Lean correspondence

Native provider proof in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Saturation.lean` (`GrassmannianYangyang.Provider.saturation`) with helper `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Saturation/FlowTest.lean`, importing only the frozen statement inputs, `GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible` (`GE-S2-liouville`), and non-`Paper` library/Mathlib modules (no `Paper.Section03.*` imports).

- Step 1 (`Saturation/FlowTest.lean`, `GrassmannianYangyang.Provider.Saturation.global_flow_invariance` and `GrassmannianYangyang.Provider.Saturation.analytic_timeMap`): proves `SmoothTest` closure under geodesic flow precomposition, `TestNull` convergence of flow difference quotients via mean-value commutation of `deriv` and `iteratedFDeriv`, global flow invariance `u (fun z ↦ ψ (Φ t z)) = u ψ`, and real analyticity of the chart time map `AngularFrame.timeMap` via `SmoothMotion.analyticAt_nearby` and connectedness along `ℝ`.
- Step 2 (`Saturation.lean`): translates the local analytic representative `f` on `V` to `f ∘ Φ (-t)` on `Φ t '' V` via `analytic_timeMap`, `global_flow_invariance`, and Liouville flow invariance from `GrassmannianYangyang.liouvilleMemAdmissible`.
- Step 3 (`Saturation.lean`): proves overlap agreement of representatives on any open set using a nonnegative `ContDiffBump` chart bump and `SmoothMetric.liouville_open_pos`, glues `F` on `W = ⋃ t, Φ t '' V`, proves `RepresentsOn` on `W` via a finite bump partition of unity on `tsupport ψ`, and deduces analyticity and flow invariance of `F` on `W`.
- Step 4 (`Saturation.lean`): applies `GrassmannianEquidistribution.Approaches.value` for both the forward (`Filter.atTop`) and backward time filters to conclude `z ∈ W ∧ F z = f a.point`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_ac0e78be013d | scope: expansion | verdict: pass | campaign/reviews/analytic-saturate-expansion-v1.md
- 2026-12-14 | reviewer: ctx_d4d5f34d8519 | scope: acceptance | verdict: pass | campaign/reviews/analytic-saturate-acceptance-v1.md
