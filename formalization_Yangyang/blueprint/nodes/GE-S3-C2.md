---
id: GE-S3-C2
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-304"
package: density
statement_inputs: [GE-D1-metric, GE-D2-KS, GE-D2-index, GE-D2-cover, GE-D2-return]
proof_inputs: [GE-S3-cross, GE-S2-persist, GE-S3-sequences]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-C2: Persistence in the C² topology

## Statement

At a smooth metric with a hyperbolic periodic orbit carrying a strict negative index test and an off-orbit transverse homoclinic on the designated oriented surface, these three properties persist for all smooth metrics sufficiently close in C² downstairs, using the fixed pullback if needed.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md), [GE-D2-KS](GE-D2-KS.md), [GE-D2-index](GE-D2-index.md), [GE-D2-cover](GE-D2-cover.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Extend GE-S3-cross to a C² neighborhood via continuous C¹ dependence of local returns and the parameter argument of GE-S3-sequences. Track the strict test of GE-S2-persist using continuity of curvature in C². The smooth-family result alone leaves this extension open.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.continued_homoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:32` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.isOpen_markedHomoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:84` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23` at `836d63c`.

## Open issues

- [doubt] The reference asserts C² persistence. The smooth-family argument establishes smooth openness only. C¹ dependence of the return maps in a C² metric neighborhood and persistence of the index witness in that topology require separate verification.

## Review log
