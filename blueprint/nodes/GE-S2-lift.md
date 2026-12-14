---
id: GE-S2-lift
kind: step
status: accepted
source: "§2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:251-259"
package: dynamics
statement_inputs: [GE-D2-cover, GE-D2-KS, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-orbit, GE-D2-return]
proof_inputs: [GE-S2-period, GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.liftedSpectraTransversality
lean_module: GrassmannianYangyang.Frozen.Paper.LiftedSpectraTransversality
lean_fingerprint: n1:00000000e685012b
provider_target: GrassmannianYangyang.Provider.liftedSpectraTransversality
provider_module: GrassmannianYangyang.Provider.Paper.LiftedSpectraTransversality
layer: paper
---

# GE-S2-lift: Lifted spectra and transversality

## Statement

Nonresonance and hyperbolicity pass through the return covering and powers. Project immersed branches locally and apply downstairs transversality even for two lifts of one orbit.

Under the orientation double covering, hyperbolicity is equivalent upstairs and downstairs, and all weak stable and unstable intersections upstairs are transverse whenever they are downstairs.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-cover](GE-D2-cover.md), [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Fix a closed smooth surface `(M, g)` (`finrank ℝ B = 2`) and let `gu = OrientationLift.metric g` be the pullback metric on the orientation double cover with unit-sphere covering projection `πg`. First build a regular smooth flow box `e₀` around any periodic unit tangent vector on `M` and conjugate the linearized Poincaré map from the Option B external stub [GE-X-symplecticReturn](GE-X-symplecticReturn.md) into `e₀`, obtaining the symplectic return chart witness needed by the upstream section-2 lemmas. Then apply the lifted return-germ and period comparison of [GE-S2-period](GE-S2-period.md) together with the local diffeomorphism `πg` to establish multiplier equivalence, bidirectional hyperbolicity preservation, doubled-period hyperbolic lifts, and ascension of weak-branch transversality (including between distinct lifts projecting to the same orbit).

### Step 1: Internal smooth flow-box bridge from `GE-X-symplecticReturn`
From [GE-X-symplecticReturn](GE-X-symplecticReturn.md), derive an area-preserving regular flow-box return chart (`External.SymplecticReturn B M`) around every periodic unit tangent vector of `(M, g)`.

Justification: On the orientable double cover, construct a centered `C^∞` angular frame (`AngularFrame.exists_centered_of_order`), choose a transverse linear splitting (`transverse_frame`), and apply the inverse function theorem (`ContDiffAt.toOpenPartialHomeomorph`) to obtain a smooth flow box with ambient smooth extensions of both transverse projection and clock. Push this flow box down along the local diffeomorphism `πg` using `OrientationLift.ambient_inverse`, yielding a regular flow box `e₀` on `(M, g)` with differentiable `e₀.poincare` and `e₀.returnTime`. Composing `e₀.project` with the smooth transverse section `σ` from [GE-X-symplecticReturn](GE-X-symplecticReturn.md) gives a map `ψ : θ⊥ × θ⊥ → ℝ × ℝ` whose differential `Lψ = D_0 ψ` is injective (from the horizontal/vertical tangent conditions and orthogonality to the geodesic velocity) and hence a linear isomorphism by `finrank ℝ B = 2`. Differentiating the local flow-box conjugacy `ψ ∘ P = e₀.poincare a ∘ ψ` transports the canonical nonzero alternating 2-form `dλ` to a nonzero `D_0(e₀.poincare a)`-invariant 2-form on `ℝ × ℝ`. Implemented sorry-free in `GrassmannianYangyang.Library.Dynamics.symplecticReturn_of_external` (`filled`: builds the regular flow box and ambient extension outside the external stub per coordinator decision).

### Step 2: Multiplier equivalence and bidirectional hyperbolicity preservation
For every marked periodic orbit `γ` upstairs on `gu`, the set of return multipliers of `γ` at period `γ.period` equals the set of return multipliers of the projected orbit `πg γ.point` at the same period `γ.period`; consequently `gu.HyperbolicReturn γ.point γ.period ↔ g.HyperbolicReturn (πg γ.point) γ.period`.

Justification: Project `γ` downstairs as in [GE-S2-period](GE-S2-period.md) (`OrientationLift.projected_trajectory`), apply Step 1 (`SmoothMetric.exists_area_return`) to obtain a regular return chart `d` downstairs at `γ.period`, and lift `d` to a regular return chart `D` upstairs whose Poincaré germ agrees with `d` (`OrientationLift.lifted_return`). By chart independence of multipliers (`SmoothMetric.hasMultiplier_iff`), the derivatives at `0` agree and have identical eigenvalues (`OrientationLift.multiplier_iff`), and hyperbolicity follows immediately (`OrientationLift.hyperbolic_iff`).

### Step 3: Doubled-period hyperbolic lifts at any lifted mark
For every hyperbolic marked orbit `γ` downstairs and every lift `p` of `γ.point`, there is a marked periodic orbit `δ` upstairs with `δ.point = p`, `δ.period = 2 * γ.period`, and `gu.HyperbolicReturn δ.point δ.period`.

Justification: Because `πg` is a two-sheeted covering equivariant for the geodesic flow, the time-`γ.period` map permutes the two points of the fibre, so `2 * γ.period` is always a positive period of `p` (`OrientationLift.double_period`). By Step 1 and the iterate multiplier law (`SmoothMetric.hyperbolic_iterate_iff`), `g.HyperbolicReturn γ.point (2 * γ.period)` holds, and Step 2 transports hyperbolicity upstairs (`OrientationLift.hyperbolic_lift`).

### Step 4: Ascension of weak-branch transversality
If `z` approaches an upstairs marked periodic orbit `δ` in backward time and the projections `πg p`, `πg δ.point`, `πg z` satisfy downstairs weak-branch transversality `g.transverse (πg p) (πg δ.point) (πg z)`, then `gu.transverse p δ.point z` holds upstairs.

Justification: Because `πg` is a local diffeomorphism intertwining the geodesic flows and `δ` and its deck image have compact orbits, local stable and unstable leaves lift diffeomorphically along `πg` (`TransverseBranches.lift` via `OrientationLift.ambient_inverse`), preserving transversality of tangent spaces even when two distinct upstairs orbits project to the same downstairs orbit (`OrientationLift.transverse_lift`).

## Lean correspondence

Frozen theorem `GrassmannianYangyang.liftedSpectraTransversality` in `GrassmannianYangyang.Frozen.Paper.LiftedSpectraTransversality`, proved via provider `GrassmannianYangyang.Provider.liftedSpectraTransversality` in `GrassmannianYangyang.Provider.Paper.LiftedSpectraTransversality` using the internal Option B bridge `GrassmannianYangyang.Library.Dynamics.symplecticReturn_of_external` in `GrassmannianYangyang.Library.Dynamics.SymplecticFlowBox` (conditional only on frozen external stub `GE-X-symplecticReturn`).

- Reuse `GrassmannianEquidistribution.OrientationLift.multiplier_iff`, `hyperbolic_iff`, `hyperbolic_lift`, and `transverse_lift` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/{Returns,Branches,Proof}.lean` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_07e88afaa711 | scope: statement | verdict: pass | campaign/reviews/dynamics-wave3-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
- 2026-12-13 | reviewer: ctx_b12fab379210 | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v2.md
