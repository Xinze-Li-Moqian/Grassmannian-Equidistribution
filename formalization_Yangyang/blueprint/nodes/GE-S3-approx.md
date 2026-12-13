---
id: GE-S3-approx
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:306-322"
package: density
statement_inputs: [GE-D1-metric, GE-D2-cover]
proof_inputs: [GE-S3-model, GE-X-whitneyApproximation]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-approx: Approximate in the chosen finite orders

## Statement

Inside any smooth neighborhood choose finite derivative controls, approximate symmetric coefficient functions analytically and preserve positivity. The pullback to the orientation cover is analytic in its lifted atlas.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Use [GE-S3-model](GE-S3-model.md), [GE-X-whitneyApproximation](GE-X-whitneyApproximation.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:306-322.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.analytic_metric_density` from `formalization/GrassmannianEquidistribution/Paper/External/Whitney.lean:54` at `836d63c`.
- Import `GrassmannianEquidistribution.proposition35_on_analytic_model` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Approximation.lean:56` at `836d63c`.

## Open issues



## Review log
