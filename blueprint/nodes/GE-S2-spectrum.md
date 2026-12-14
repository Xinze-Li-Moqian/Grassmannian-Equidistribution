---
id: GE-S2-spectrum
kind: step
status: statement-frozen
source: "§2 lem:kupka-smale (overleaf/sections/02-preliminaries.tex:331) · overleaf/sections/02-preliminaries.tex:331-335 · paper/sections/02-preliminaries.tex:153-159"
package: dynamics
statement_inputs: [GE-D2-return, GE-D1-metric, GE-D1-orbit]
proof_inputs: [GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.simpleReturns_spectrum
lean_module: GrassmannianYangyang.Frozen.Paper.SimpleSpectrum
lean_fingerprint: n1:00000000ccf6b36b
---

# GE-S2-spectrum: Simple iterates rule out roots of unity

## Statement

A root of unity gives a power with a repeated multiplier 1 since the two multipliers have product one. The remaining real or nonreal reciprocal pair gives hyperbolicity or irrational ellipticity.

For a real symplectic plane map with simple spectrum for every positive power, no power has eigenvalue one. The original map is hyperbolic or irrationally elliptic.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Reference argument (paper/sections/02-preliminaries.tex:153–159).

~~~tex
The latter is a condition on the $3$-jet, read by truncation as
on p.~768. In particular the multipliers are simple for every
iterate. The linearized return is symplectic of dimension two, so
its multipliers are reciprocal. A root of unity would give a
repeated eigenvalue $1$ for some power. In the elliptic
case the nonsingular twist matrix of \cite[(4)]{Contreras} is a
nonzero scalar.
~~~

Use [GE-X-symplecticReturn](GE-X-symplecticReturn.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:153-159.

## Lean correspondence

Frozen statement candidate `GrassmannianYangyang.simpleReturns_spectrum` in `GrassmannianYangyang.Frozen.Paper.SimpleSpectrum` (surface dimension hypothesis `[Fact (Module.finrank ℝ B = 2)]` per GE-D2-return advisory A1, quantifying over `MarkedOrbit g` per advisory A2).

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.multiplier_power` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Iteration.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.nonresonant_of_simple` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.return_dichotomy` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:59` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_e16f155b6c8f | scope: statement | verdict: pass | campaign/reviews/dynamics-wave4-statement-v1.md
