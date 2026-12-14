---
id: GE-S2-cross
kind: step
status: statement-frozen
source: "§2 thm:homoclinic (overleaf/sections/02-preliminaries.tex:350) · overleaf/sections/02-preliminaries.tex:356-358 · paper/sections/02-preliminaries.tex:161-166 · paper/sections/03-conjugate-points.tex:261-265"
package: dynamics
statement_inputs: [GE-D2-KS, GE-D1-metric, GE-D1-orbit]
proof_inputs: [GE-T2.14]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.homoclinicTransversality
lean_module: GrassmannianYangyang.Frozen.Paper.HomoclinicTransversality
lean_fingerprint: n1:00000000bbef2c6a
---

# GE-S2-cross: Homoclinic transversality

## Statement

The off-orbit point belongs to both weak branches. Taking the same orbit twice in the Kupka–Smale condition gives a transverse intersection.

For a smooth Kupka–Smale metric on a closed oriented surface each hyperbolic periodic orbit has a transverse homoclinic point off the orbit.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:261–265).

~~~tex
On the resulting oriented surface, which is $M$ itself if orientable,
the metric is smooth and Kupka--Smale. Contreras and Oliveira
\cite[Theorem~A]{CO} give a homoclinic point off the chosen orbit.
The intersection is transverse by the equal-orbit case of the
Kupka--Smale condition.
~~~

Use [GE-T2.14](GE-T2.14.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:261-265.

## Lean correspondence

Frozen statement candidate `GrassmannianYangyang.homoclinicTransversality` in `GrassmannianYangyang.Frozen.Paper.HomoclinicTransversality` (with `[Fact (finrank ℝ B = 2)]` per GE-D2-return advisory A1 and `g.flow.PeriodicTrajectory` defeq to `MarkedOrbit g` per advisory A2).

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.transverse_homoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section02/Theorem_2_14/Proof.lean:24` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_e16f155b6c8f | scope: statement | verdict: pass | campaign/reviews/dynamics-wave4-statement-v1.md
