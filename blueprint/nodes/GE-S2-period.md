---
id: GE-S2-period
kind: step
status: statement-frozen
source: "§2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:245-251"
package: dynamics
statement_inputs: [GE-D2-cover, GE-D1-orbit, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.primePeriodsUpstairs
lean_module: GrassmannianYangyang.Frozen.Paper.PrimePeriodsUpstairs
lean_fingerprint: n1:000000001ab20046
---

# GE-S2-period: Prime periods upstairs

## Statement

A prime T downstairs gives two T-orbits or one 2T-orbit by the action on the two lifts. Every lifted orbit projects and returns conjugate locally to the first or second power.

Every upstairs periodic orbit is of this form and its prime return germ is locally conjugate to the corresponding first or second downstairs return.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-cover](GE-D2-cover.md), [GE-D1-orbit](GE-D1-orbit.md).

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

The source argument is located at paper/sections/03-conjugate-points.tex:245-251.

## Lean correspondence

Frozen statement candidate `GrassmannianYangyang.primePeriodsUpstairs` in `GrassmannianYangyang.Frozen.Paper.PrimePeriodsUpstairs`. Packages projected periodic trajectories, deck invariance of minimal periods, the prime-period dichotomy (`T` vs `2T`), and lifted regular transverse return germs (matching the first and second iterates).

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.OrientationLift.projected_trajectory` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Local.lean:56` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.period_deck` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean:50` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.prime_period` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean:83` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.lifted_return` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Returns.lean:35` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_417ab2f3ab49 | scope: statement | verdict: pass | campaign/reviews/dynamics-period-statement-v1.md
