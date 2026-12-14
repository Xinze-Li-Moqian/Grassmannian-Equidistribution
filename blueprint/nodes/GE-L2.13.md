---
id: GE-L2.13
kind: lemma
status: accepted
source: "§2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:245-259"
package: dynamics
statement_inputs: [GE-D2-cover, GE-D2-KS, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-orbit]
proof_inputs: [GE-S2-period, GE-S2-lift, GE-D2-return]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.liftingPeriodicOrbits
lean_module: GrassmannianYangyang.Frozen.Paper.LiftingPeriodicOrbits
lean_fingerprint: n1:00000000739ac8e9
provider_target: GrassmannianYangyang.Provider.liftingPeriodicOrbits
provider_module: GrassmannianYangyang.Provider.Paper.LiftingPeriodicOrbits
layer: paper
---

# GE-L2.13: Lemma 2.13 · Lifting periodic orbits

## Statement

On a nonorientable surface the orientation lift of a Kupka--Smale
metric is Kupka--Smale, including transversality between distinct
lifts of the same hyperbolic orbit. A prime orbit of period $T$ lifts
to two prime orbits of period $T$ or one of period $2T$ according as
the time-$T$ map fixes or exchanges the lifts of a marked point.
The return germs are conjugate to $\Phi$ or $\Phi^2$, respectively,
and hyperbolicity is preserved.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-cover](GE-D2-cover.md), [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Assemble Lemma 2.13 (`lem:lifted-kupka-smale`) directly from the two frozen steps [GE-S2-period](GE-S2-period.md) (`GrassmannianYangyang.primePeriodsUpstairs`) and [GE-S2-lift](GE-S2-lift.md) (`GrassmannianYangyang.liftedSpectraTransversality`).

### Step 1: Nonresonance of lifted periodic orbits
Assuming `KupkaSmale g`, no periodic orbit `γ` upstairs has a root-of-unity return multiplier at `γ.period`.

Justification: By [GE-S2-lift](GE-S2-lift.md) (conjunct 1), any multiplier `z` of `γ` upstairs is a multiplier of `πg γ.point` downstairs at period `γ.period`. By [GE-S2-period](GE-S2-period.md) (conjunct 1), there is a downstairs `MarkedOrbit` `δ` with `δ.point = πg γ.point` and `δ.period = γ.period`. The first clause of `KupkaSmale g` rules out `z` being a root of unity.

### Step 2: Transversality of lifted weak stable and unstable manifolds
Assuming `KupkaSmale g`, for any two hyperbolic periodic orbits `γ`, `δ` upstairs (including distinct lifts of the same downstairs orbit) and any `z` approaching `γ` in forward time and `δ` in backward time, `gu.transverse γ.point δ.point z` holds.

Justification: By [GE-S2-lift](GE-S2-lift.md) (conjunct 2), the projected orbits `γ'`, `δ'` obtained from [GE-S2-period](GE-S2-period.md) (conjunct 1) are hyperbolic downstairs. Continuity and flow equivariance of `πg` (`OrientationLift.sphereProjection_flow`) project the forward and backward asymptotic approaches (`Approaches.project`) to `πg z` approaching `γ'` and `δ'`. The second clause of `KupkaSmale g` yields `g.transverse (πg γ.point) (πg δ.point) (πg z)`, and [GE-S2-lift](GE-S2-lift.md) (conjunct 4) lifts this transversality upstairs.

### Step 3: Hyperbolicity preservation, prime periods, and lifted return germs
Bidirectional hyperbolicity equivalence, existence of a doubled-period hyperbolic lift at any lifted mark, the prime-period dichotomy (`T` vs `2T`), and conjugacy of lifted return germs to the first or second iterate downstairs all hold.

Justification: Conjuncts 2 and 3 are directly conjuncts 2 and 3 of [GE-S2-lift](GE-S2-lift.md), while conjuncts 4 and 5 are directly conjuncts 3 and 4 of [GE-S2-period](GE-S2-period.md).

## Lean correspondence

Frozen theorem `GrassmannianYangyang.liftingPeriodicOrbits` in `GrassmannianYangyang.Frozen.Paper.LiftingPeriodicOrbits`, proved via provider `GrassmannianYangyang.Provider.liftingPeriodicOrbits` in `GrassmannianYangyang.Provider.Paper.LiftingPeriodicOrbits` purely from frozen `GrassmannianYangyang.primePeriodsUpstairs` (`GE-S2-period`) and frozen `GrassmannianYangyang.liftedSpectraTransversality` (`GE-S2-lift`), conditional only on `GE-X-symplecticReturn` via `GE-S2-lift`.

- Follows `GrassmannianEquidistribution.OrientationLift.lemma213` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Proof.lean:38` at `836d63c`, factoring through the frozen campaign interfaces.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_07e88afaa711 | scope: statement | verdict: pass | campaign/reviews/dynamics-wave3-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
- 2026-12-13 | reviewer: ctx_b12fab379210 | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v2.md
