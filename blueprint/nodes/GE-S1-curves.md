---
id: GE-S1-curves
kind: step
status: statement-frozen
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

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.trajectory_isClosedGeodesic` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.lift_trajectory` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_trajectory_of_closed` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:51` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_50421e8a8b40 | scope: statement | verdict: fail | campaign/reviews/main-pair-statement-v1.md
- 2026-12-13 | reviewer: ctx_4e2dc582367f | scope: statement | verdict: pass | campaign/reviews/main-curves-statement-v2.md
