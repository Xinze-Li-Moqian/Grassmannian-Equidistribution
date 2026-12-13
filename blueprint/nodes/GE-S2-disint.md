---
id: GE-S2-disint
kind: step
status: scaffold
source: "§2 eq:disintegration (overleaf/sections/02-preliminaries.tex:9) · overleaf/sections/02-preliminaries.tex:5-16 · paper/sections/02-preliminaries.tex:106-117"
package: measures
statement_inputs: [GE-D1-admissible, GE-D1-angle, GE-D1-normal]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-disint: Disintegration with antipodal conditionals

## Statement

Every admissible probability has probability conditionals supported on the corresponding fibres and invariant under reversal almost everywhere for area.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-angle](GE-D1-angle.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. The source argument is located at paper/sections/02-preliminaries.tex:106-117. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.disintegrate_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:46` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.conditional_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:61` at `836d63c`.

## Open issues



## Review log
