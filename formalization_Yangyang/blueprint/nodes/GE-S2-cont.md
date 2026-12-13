---
id: GE-S2-cont
kind: step
status: scaffold
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:29-33 · paper/sections/02-preliminaries.tex:4-9"
package: measures
statement_inputs: [GE-D1-normal, GE-D1-area, GE-D1-liouville, GE-D2-radial]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-cont: Weak continuity of area and Liouville laws

## Statement

On the fixed reference unit bundle the Liouville law depends continuously on the smooth metric, as do area and normalized area on the base.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-normal](GE-D1-normal.md), [GE-D1-area](GE-D1-area.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. The source argument is located at paper/sections/02-preliminaries.tex:4-9. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.continuous_liouville_reference` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Liouville.lean:88` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.continuous_area` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.continuous_areaProbability` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean:57` at `836d63c`.

## Open issues



## Review log
