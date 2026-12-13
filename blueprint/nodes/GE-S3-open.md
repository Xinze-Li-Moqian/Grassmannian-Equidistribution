---
id: GE-S3-open
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-304"
package: density
statement_inputs: [GE-D2-KS, GE-D2-index, GE-D2-cover]
proof_inputs: [GE-S3-C2]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
---

# GE-S3-open: Open marked property downstairs

## Statement

For smooth nearby metrics the existence of a hyperbolic mark with a negative test and transverse homoclinic on the chosen oriented surface persists, including continuous pullback from downstairs.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-KS](GE-D2-KS.md), [GE-D2-index](GE-D2-index.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Use GE-S3-C2 and continuity of the identity from the smooth topology to the C² topology, including pullback on the fixed cover. The existing smooth-family argument is an alternative if only smooth openness is needed.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.continued_homoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.isOpen_markedHomoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:84` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23` at `836d63c`.

## Open issues

- [note] Smooth openness suffices for Proposition 3.5. See GE-S3-C2 for the stronger assertion in the reference proof.

## Review log
