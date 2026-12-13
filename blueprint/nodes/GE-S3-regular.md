---
id: GE-S3-regular
kind: step
status: scaffold
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:10-62 · paper/sections/03-conjugate-points.tex:14-20"
package: support
statement_inputs: [GE-D1-admissible, GE-D2-mode, GE-D2-index, GE-D1-metric]
proof_inputs: [GE-L2.6, GE-T2.8, GE-L2.3]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-regular: Smooth locus along a missing orbit

## Statement

For a conjugate direction outside the support the entire orbit avoids the support and the positive-mode reconstruction F is smooth near every point of that orbit.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-mode](GE-D2-mode.md), [GE-D2-index](GE-D2-index.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-L2.6](GE-L2.6.md), [GE-T2.8](GE-T2.8.md), [GE-L2.3](GE-L2.3.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:14-20.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.admissible_regular` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/RegularLocus.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.support_flow_iff` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:78` at `836d63c`.

## Open issues



## Review log
