---
id: GE-S2-lift
kind: step
status: statement-frozen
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

Outline. Reference argument (paper/sections/03-conjugate-points.tex:245–259).

~~~tex
If $M$ is nonorientable, pass to its connected orientation double
cover with the pullback of $g_0$. We check the Kupka--Smale property
for this particular metric. Over a prime orbit of period $T$ the
time-$T$ map permutes the two points above a mark. Thus there are
two lifts of prime period $T$ or one of prime period $2T$, and every
periodic orbit upstairs arises this way. The lifted return germs
are conjugate to the downstairs return or its square. No multiplier
upstairs is a root of unity, and hyperbolicity is preserved in both
directions. A hyperbolic return and its square have the same local
stable and unstable germs. Transport by the flow therefore identifies
the corresponding tangent planes under the covering on the global
manifolds. Transversality follows from Section~\ref{sec:inputs} even
for distinct lifts projecting to the same orbit. Choose a lift of
$\Gamma$ through a lift of its mark. Its index test is unchanged
by local isometry.
~~~

Use [GE-S2-period](GE-S2-period.md), [GE-X-symplecticReturn](GE-X-symplecticReturn.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:251-259.

## Lean correspondence

Frozen statement candidate `GrassmannianYangyang.liftedSpectraTransversality` in `GrassmannianYangyang.Frozen.Paper.LiftedSpectraTransversality` (with `[Fact (finrank ℝ B = 2)]` per GE-D2-return advisory A1 and `MarkedOrbit` per advisory A2).

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.OrientationLift.transverse_lift` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Branches.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.hyperbolic_lift` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Proof.lean:63` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.hyperbolic_iterate_iff` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Iteration.lean:26` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_07e88afaa711 | scope: statement | verdict: pass | campaign/reviews/dynamics-wave3-statement-v1.md
