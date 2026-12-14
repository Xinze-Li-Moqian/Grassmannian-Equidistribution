---
id: GE-S5-periodicJacobi
kind: step
status: formalized
source: "Periodic index argument · paper/sections/05-selection.tex:62–95"
package: geodesics
statement_inputs: [GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D1-base, GE-D2-return, GE-D1-jacobi]
proof_inputs: [GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.periodicJacobi
lean_module: GrassmannianYangyang.Frozen.Paper.PeriodicJacobi
lean_fingerprint: n1:00000000372e1e97
provider_target: GrassmannianYangyang.Provider.periodicJacobi
provider_module: GrassmannianYangyang.Provider.Paper.PeriodicJacobi
layer: paper
---

# GE-S5-periodicJacobi: Fixed marked return data give a periodic normal Jacobi field

## Statement

For every smooth metric g and γ:MarkedOrbit g, assume g.HasMultiplier γ.point T 1. Then there exist a real σ∈{−1,1}, a smooth parallel unit normal N along c and a C∞ function y:ℝ→ℝ with (y(0),y′(0))≠(0,0) such that for all real t,

* N(t+T)=σN(t), y(t+T)=σy(t), y′(t+T)=σy′(t),
* y″(t)+K_g(c(t))y(t)=0.

In particular J(t)=y(t)N(t) is a nonzero normal Jacobi field with periodic value and covariant derivative.

## Conventions

Work on a closed connected smooth surface of arbitrary Euler characteristic, without an orientation choice. For a marked unit orbit γ write T=γ.period>0 and c(t)=π(φ_t γ.point). A smooth parallel unit normal N is a section t↦N(t)∈T_{c(t)}M whose total-space map is C∞, with DₜN=0, ⟨N,c′⟩=0 and ⟨N,N⟩=1 at every real time. Compare values at t+T and t by transport along the equality c(t+T)=c(t). Use K=scalarCurvature/2. Use the complex multiplier of [GE-D2-return](GE-D2-return.md) at the full marked hit. No minimal period hypothesis is imposed.

## Proof

Outline. Transfer the fixed vector to the actual normal return in Contreras §2, pp. 766–767 and solve the scalar initial value problem (paper/sections/05-selection.tex:78–85).

### Step 1: Extract a real fixed vector on the normal slice

Justification: The given chart has a complex fixed vector. Either its real or its imaginary part gives a nonzero real fixed vector, equivalently det(DP−Id)=0 over ℝ. Take the slice and germ of [GE-X-symplecticReturn](GE-X-symplecticReturn.md) at γ and identify its normal-data domain with ℝ² by a unit normal at time zero. The horizontal and covariant velocity derivatives of this slice identify the two normal lines, complementary in the sphere tangent to the flow direction. Adjoin flow time and apply the inverse function theorem for flow coordinates. The transverse projection extends smoothly to TM locally by unit normalization. Thus the box is regular. The supplied germ with return time tending to T equals its marked return by uniqueness in the box. Transition between regular slices is locally inverted by the reverse transition and intertwines the two marked returns by the flow law. Differentiating transports the fixed vector to nonzero data (u,v) on the normal slice.

### Step 2: Construct the normal field before using the derivative identity

Justification: Parallel transport the chosen initial normal along c on the real line. The connection is metric and c′ is parallel, so it stays unit and normal. Write u=y₀N(0) and v=y₁N(0). Solve the scalar linear equation with initial data (y₀,y₁) globally by existence and uniqueness on each compact time interval. Smooth coefficients give smoothness. Since the surface curvature operator on the normal line is multiplication by K_g, the field yN satisfies the vector Jacobi equation with these initial data and has derivative y′N. Thus it meets the field hypotheses in the cited return identity.

### Step 3: Use the marked holonomy sign

Justification: At T the normal is σN(0) for a sign σ because both base point and velocity return. The derivative identity gives terminal data (u,v), so y(T)=σy₀ and y′(T)=σy₁. Parallel uniqueness applied to N(t+T) and σN(t) identifies them. Periodicity of the coefficient gives the same uniqueness argument for y(t+T) and σy(t). The signs cancel in the field and its derivative. This uses the marked period even when it is a multiple of a shorter period.

## Lean correspondence

Suggested target `periodicJacobi`. Quantify N as a dependent function and require smoothness of its tangent-bundle lift. Use `deriv` twice on y and explicitly retain the twisted identities on ℝ. The vector-field conclusion follows by the product rule.

Provider `GrassmannianYangyang.Provider.periodicJacobi` is proved with zero `sorry` across two modules under `GrassmannianYangyang/Provider/Paper/`:
- `PeriodicJacobi/NormalSliceFixed.lean` (`GrassmannianYangyang.Provider.PeriodicJacobi.exists_fixed_normal_data`): constructs a smooth regular surface flow box via the orientation double cover, conjugates the normal-slice return map of `GrassmannianYangyang.externalSymplecticReturn` (`GE-X-symplecticReturn`) to the flow-box Poincaré map, and transports a nonzero real fixed vector from `HasMultiplier` at `1` to a nonzero fixed normal initial-data pair `w₀`.
- `PeriodicJacobi.lean` (`GrassmannianYangyang.Provider.periodicJacobi`): constructs the parallel unit normal frame `N` and its holonomy sign `σ ∈ {-1, 1}` via `parallel_tangent_frame`, solves for the global normal Jacobi field `J` along `c` with initial data `w₀` via `IsGeodesicCurveOn.exists_isJacobiFieldOn`, projects `y(t) = ⟨J(t), N(t)⟩` to obtain `C^∞` regularity and the scalar Jacobi equation `y'' + (scalarCurvature / 2) y = 0`, and deduces twisted periodicity of `y` and `deriv y` from Jacobi uniqueness (`IsJacobiFieldOn.eq_of_eq_of_alongCurveWithin_eq`) and the return identity.

## Open issues

## Review log
- 2026-12-14 | reviewer: ctx_f5ace7c946d1 | scope: statement | verdict: pass | campaign/reviews/geodesics-periodic-statement-v1.md
- 2026-12-14 | reviewer: ctx_6d7a44327257 | scope: expansion | verdict: pass | campaign/reviews/geodesics-periodic-children-expansion-v1.md
- 2026-12-14 | reviewer: ctx_08e628b3f11a | scope: acceptance | verdict: pass | campaign/reviews/lead2-periodic-jacobi-acceptance-v1.md
