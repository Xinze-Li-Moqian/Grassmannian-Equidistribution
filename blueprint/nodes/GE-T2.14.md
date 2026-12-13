---
id: GE-T2.14
kind: theorem
status: statement-frozen
source: "§2 thm:homoclinic (overleaf/sections/02-preliminaries.tex:350) · overleaf/sections/02-preliminaries.tex:349-354 · paper/sections/02-preliminaries.tex:161-166"
package: dynamics
statement_inputs: [GE-D2-KS, GE-D1-orbit, GE-D1-metric, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-X-contrerasOliveira]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.homoclinicPoint
lean_module: GrassmannianYangyang.Frozen.Paper.HomoclinicPoint
lean_fingerprint: n1:000000007f6cac65
---

# GE-T2.14: Theorem 2.14 · Homoclinic point

## Statement

For a smooth Kupka--Smale metric on a closed oriented surface,
every hyperbolic periodic orbit $\Gamma$ has a homoclinic point
outside $\Gamma$.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-KS](GE-D2-KS.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Reference argument (paper/sections/02-preliminaries.tex:161–166).

~~~tex
The exclusion of roots of unity and the intersection condition give
the Kupka--Smale property of Contreras and Oliveira
\cite[p.~2]{CO}. For a smooth Kupka--Smale metric on a closed
oriented surface, their Theorem~A gives a homoclinic point off each
hyperbolic periodic orbit. The transversality of this intersection
follows from the case $\Gamma=\Delta$ above.
~~~

Use [GE-X-contrerasOliveira](GE-X-contrerasOliveira.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:161-166.

## Lean correspondence

Frozen statement candidate `GrassmannianYangyang.homoclinicPoint` in `GrassmannianYangyang.Frozen.Paper.HomoclinicPoint` (with `[Fact (finrank ℝ B = 2)]` per GE-D2-return advisory A1 and `MarkedOrbit` per advisory A2).

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.transverse_homoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section02/Theorem_2_14/Proof.lean:24` at `836d63c`.

## Open issues

- [note] The registered strong-phase assertion implies the stated weak homoclinic existence. Transversality follows separately from the diagonal condition.

## Review log
- 2026-12-13 | reviewer: ctx_07e88afaa711 | scope: statement | verdict: pass | campaign/reviews/dynamics-wave3-statement-v1.md
