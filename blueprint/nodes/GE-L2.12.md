---
id: GE-L2.12
kind: lemma
status: statement-frozen
source: "§2 lem:kupka-smale (overleaf/sections/02-preliminaries.tex:331) · overleaf/sections/02-preliminaries.tex:331-335 · paper/sections/02-preliminaries.tex:148-166"
package: dynamics
statement_inputs: [GE-D2-KS, GE-D2-jet, GE-D1-metric, GE-D1-orbit]
proof_inputs: [GE-S2-spectrum]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.lemma212
lean_module: GrassmannianYangyang.Frozen.Paper.Lemma212
lean_fingerprint: n1:00000000c22a5d63
---

# GE-L2.12: Lemma 2.12 · Generic metrics are Kupka–Smale

## Statement

The metrics in the residual set of Theorem `thm:generic-dynamics` are Kupka--Smale.
Every periodic orbit is hyperbolic or irrationally elliptic, and every
iterate is nondegenerate.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-KS](GE-D2-KS.md), [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Reference argument (paper/sections/02-preliminaries.tex:148–166).

~~~tex
Indeed, apply Contreras \cite[Theorem~C(i), p.~764]{Contreras}
with $k=\infty$. By the convention on p.~763, heteroclinic
intersections include homoclinic ones. The set $\mathcal G_0$
defined on pp.~769--770 imposes transversality and a condition on
the return jet of each closed geodesic and all its multiples.
The latter is a condition on the $3$-jet, read by truncation as
on p.~768. In particular the multipliers are simple for every
iterate. The linearized return is symplectic of dimension two, so
its multipliers are reciprocal. A root of unity would give a
repeated eigenvalue $1$ for some power. In the elliptic
case the nonsingular twist matrix of \cite[(4)]{Contreras} is a
nonzero scalar.

The exclusion of roots of unity and the intersection condition give
the Kupka--Smale property of Contreras and Oliveira
\cite[p.~2]{CO}. For a smooth Kupka--Smale metric on a closed
oriented surface, their Theorem~A gives a homoclinic point off each
hyperbolic periodic orbit. The transversality of this intersection
follows from the case $\Gamma=\Delta$ above.
~~~

Use [GE-S2-spectrum](GE-S2-spectrum.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:148-166.

## Lean correspondence

Frozen statement candidate `GrassmannianYangyang.lemma212` in `GrassmannianYangyang.Frozen.Paper.Lemma212` (with `[Fact (finrank ℝ B = 2)]` per GE-D2-return advisory A1 and `g.flow.PeriodicTrajectory` defeq to `MarkedOrbit g` per advisory A2).

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.lemma212` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:82` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.nondegenerate_of_simple` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:38` at `836d63c`.

## Open issues

- [note] Apply pointwise to the properties of the set in Theorem 2.11. Its residuality is used at metric selection.

## Review log
- 2026-12-13 | reviewer: ctx_e16f155b6c8f | scope: statement | verdict: pass | campaign/reviews/dynamics-wave4-statement-v1.md
