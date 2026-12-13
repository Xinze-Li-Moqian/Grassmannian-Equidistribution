---
id: GE-S3-descend
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:324-329"
package: density
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D2-cover, GE-D1-metric]
proof_inputs: [GE-P3.4, GE-L2.2]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-descend: Analytic rigidity descends

## Statement

For a metric analytic on the chosen model with the marked property upstairs, push the unique lifted admissible probability back to obtain uniqueness downstairs.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D2-cover](GE-D2-cover.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-P3.4](GE-P3.4.md), [GE-L2.2](GE-L2.2.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:324-329.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.rigidity_of_marked` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Analytic.lean:37` at `836d63c`.

## Open issues



## Review log
