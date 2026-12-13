---
id: GE-S3-model
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:306-313"
package: density
statement_inputs: [GE-D1-metric]
proof_inputs: [GE-X-whitneyEmbedding, GE-X-whitneyApproximation]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-model: Compatible analytic model

## Statement

Choose a compatible real-analytic model with an analytic Euclidean embedding and transport the smooth metric problem to it.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-X-whitneyEmbedding](GE-X-whitneyEmbedding.md), [GE-X-whitneyApproximation](GE-X-whitneyApproximation.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:306-313.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.exists_analytic_model` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/AnalyticModel.lean:26` at `836d63c`.
- Import `GrassmannianEquidistribution.density_of_analytic_models` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Density.lean:30` at `836d63c`.

## Open issues



## Review log
