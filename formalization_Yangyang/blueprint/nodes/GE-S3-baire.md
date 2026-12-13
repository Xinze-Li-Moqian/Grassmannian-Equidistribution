---
id: GE-S3-baire
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:209-214 · paper/sections/06-conclusion.tex:36-41"
package: density
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-baire: Baire space of smooth metrics

## Statement

Smooth metrics form a completely metrizable Baire space. Any nonempty open set meets each residual set.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. The source argument is located at paper/sections/06-conclusion.tex:36-41. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.smoothMetric_completelyMetrizable` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Topology.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.smoothMetric_baire` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Topology.lean:44` at `836d63c`.

## Open issues



## Review log
