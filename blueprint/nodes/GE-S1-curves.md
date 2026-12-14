---
id: GE-S1-curves
kind: step
status: audited
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:25-43 · overleaf/sections/02-preliminaries.tex:64-69 · paper/sections/01-introduction.tex:47-49"
package: main
statement_inputs: [GE-D1-curve, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.closedGeodesicOrbits
lean_module: GrassmannianYangyang.Frozen.Paper.ClosedGeodesicOrbits
lean_fingerprint: n1:0000000063961215
provider_target: GrassmannianYangyang.Provider.closedGeodesicOrbits
provider_module: GrassmannianYangyang.Provider.Paper.ClosedGeodesicOrbits
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S1-curves: Marked orbit and curve correspondence

## Statement

Each marked orbit gives a closed unit-speed geodesic with matching period and velocity lift. Conversely each such curve determines a marked orbit with that period.

If φ_T z=z, t↦πφ_t z descends to ℝ/Tℤ, has length T, and its arclength integral of each continuous base test equals the time integral over [0,T].

## Conventions

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-curve](GE-D1-curve.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. Use overleaf/sections/02-preliminaries.tex:64–69 and the multiplicity convention of paper/sections/01-introduction.tex:47–49. Rewrite `GrassmannianEquidistribution.SmoothMetric.trajectory_isClosedGeodesic`, `GrassmannianEquidistribution.SmoothMetric.lift_trajectory` and `GrassmannianEquidistribution.SmoothMetric.exists_trajectory_of_closed` with the total-space velocity equalities retained. Adapt the termwise substitution of `GrassmannianEquidistribution.arclength_conclusion` to one marked interval.

### Step 1: Project a marked trajectory

Justification: Write z=γ.point and T=γ.period>0. By the defining geodesic equation the complete curve c(t)=πφₜz is geodesic and the underlying tangent-bundle point of φₜz is (c(t),ċ(t)). This identity also identifies ‖ċ(t)‖ with one by membership in the unit sphere. The flow law gives φ_{t+T}z=φₜ(φ_T z)=φₜz. Projection gives periodicity, hence descent to ℝ/Tℤ. These facts supply all closed-geodesic clauses and the asserted velocity lift.

### Step 2: Recover the marked return from the curve

Justification: Given a closed geodesic c of period T, take z=(c(0),ċ(0)), using the unit-speed hypothesis. Uniqueness for the geodesic equation with these initial data identifies the projected complete trajectory with c as functions on ℝ. Rewrite the flow velocity identity by this function equality. To check the return in the dependent tangent bundle, the shifted curve s↦c(s+T) equals c as a function. Its total velocity at zero is (c(T),ċ(T)) by the chain rule for translation and also (c(0),ċ(0)) by function equality. Thus φ_T z=z by subtype extensionality. A stationary trajectory would have constant projection and zero velocity, contradicting unit speed. Together with the given positivity of T this defines a marked orbit with period exactly T.

### Step 3: Evaluate the marked integrals

Justification: In each direction the speed equals one pointwise, so its integral from zero to T equals T. For every continuous real base test f the integrand f(c(t))‖ċ(t)‖ is f(πφₜz) throughout the interval. Integral congruence gives the two test identities. Integrating over the given T counts each traversal even when a smaller positive return exists.

## Lean correspondence

Native provider proof in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ClosedGeodesicOrbits.lean` (`GrassmannianYangyang.Provider.closedGeodesicOrbits`), importing only the six frozen geometry modules (`GrassmannianYangyang.Frozen.Geometry.ClosedGeodesic`, `MarkedOrbit`, `GeodesicFlow`, `BaseProjection`, `SmoothMetric`, `UnitSphere`) and no `Paper.Section02.*` modules.

- Step 1 (marked orbit to closed geodesic and velocity lift): identifies `baseProjection g (geodesicFlow g t z)` with `TauCeti.Manifold.maximalGeodesic` via `GrassmannianEquidistribution.UnitTangent.velocity_lift`, deduces unit speed from membership in `UnitSphere g`, periodicity from the flow additive law and `γ.apply_period`, and the geodesic equation from `GrassmannianEquidistribution.UnitTangent.geodesic`.
- Step 2 (closed geodesic to marked orbit): builds `z : UnitSphere g` from `(c 0, curveVelocity IB c 0)`, proves `baseProjection g (geodesicFlow g · z) = c` via `TauCeti.Manifold.IsGeodesicCurveOnFrom.eq_maximalGeodesic_of_univ`, checks the return `geodesicFlow g T z = z` using `TauCeti.Manifold.curveVelocity_comp_add_right` and periodicity of `c`, and rules out stationarity by `GrassmannianEquidistribution.SmoothMetric.exists_flow_ne`.
- Step 3 (arclength and test-function integrals): rewrites `‖curveVelocity IB c t‖ = 1` pointwise inside the interval integrals on `[0, T]` (using `intervalIntegral.integral_const` for the length `T`).

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_50421e8a8b40 | scope: statement | verdict: fail | campaign/reviews/main-pair-statement-v1.md
- 2026-12-13 | reviewer: ctx_4e2dc582367f | scope: statement | verdict: pass | campaign/reviews/main-curves-statement-v2.md
- 2026-12-14 | reviewer: ctx_b771b35d95b4 | scope: acceptance | verdict: pass | campaign/reviews/main-curves-acceptance-v1.md
