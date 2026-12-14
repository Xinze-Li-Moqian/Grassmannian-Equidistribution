---
id: GE-S3-family
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-274"
package: density
statement_inputs: [GE-D2-return, GE-D2-radial, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.smoothReturnFamily
lean_module: GrassmannianYangyang.Frozen.Paper.SmoothReturnFamily
lean_fingerprint: n1:000000004a49a8d9
---

# GE-S3-family: Continuation in a fixed section

## Statement

Along a smooth one-parameter family on the oriented surface continue the marked saddle, corrected period and return derivative in a common radial section. Retain hyperbolicity.

The continued hyperbolic mark and return time vary smoothly in a smooth family, and the return maps converge in C¹ on a common smaller disk.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-return](GE-D2-return.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:267–274).

~~~tex
Only the marked hyperbolic orbit, its strict index inequality and
this transverse intersection are needed from now on. All three persist
under sufficiently small $C^2$ perturbations downstairs. Pullback to
the fixed cover is continuous. By the geodesic equation the vector
fields vary in $C^1$, and so do the return maps on fixed transverse
sections by the implicit function theorem. On a section at the
mark the hyperbolic fixed point continues, retaining the strict
inequality.
~~~

Use [GE-X-symplecticReturn](GE-X-symplecticReturn.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:267-274.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.smooth_ambientMotion` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialFamily.lean:48` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.geodesic_section` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/TransverseDisk.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean:53` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.hyperbolic` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Variation.lean:55` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
