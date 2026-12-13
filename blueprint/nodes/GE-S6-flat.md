---
id: GE-S6-flat
kind: step
status: scaffold
source: "§6 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/06-conclusion.tex:8-13"
package: conclusion
statement_inputs: [GE-D5-conformal, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S6-flat: Flat metrics have empty smooth interior

## Statement

Conformally perturb a flat metric by a smooth nonconstant f. The curvature is −ε exp(−2εf)Δf with Δ=div grad. Compact connectedness implies Δf is not identically zero and the perturbations tend smoothly to the original.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. The source argument is located at paper/sections/06-conclusion.tex:8-13. Expansion is pending.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.continuous_conformal_ray` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:68` at `836d63c`.

## Open issues



## Review log
