---
id: GE-S3-family
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-274"
package: density
statement_inputs: [GE-D2-return, GE-D2-radial]
proof_inputs: [GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
---

# GE-S3-family: Continuation in a fixed section

## Statement

Along a smooth one-parameter family on the oriented surface continue the marked saddle, corrected period and return derivative in a common radial section. Retain hyperbolicity.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-return](GE-D2-return.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Use [GE-X-symplecticReturn](GE-X-symplecticReturn.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:267-274.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.smooth_ambientMotion` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialFamily.lean:48` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.geodesic_section` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/TransverseDisk.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean:53` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.hyperbolic` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Variation.lean:55` at `836d63c`.

## Open issues



## Review log
