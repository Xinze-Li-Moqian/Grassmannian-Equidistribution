---
id: GE-S3-Gdelta
kind: step
status: scaffold
source: "§3 thm:rigidity (overleaf/sections/01-introduction.tex:97) · paper/sections/03-conjugate-points.tex:331-345"
package: density
statement_inputs: [GE-D1-admissible, GE-D1-liouville]
proof_inputs: [GE-S2-graph, GE-S2-cont]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-Gdelta: Singleton admissible locus is Gδ

## Statement

The exact singleton fibre condition is Gδ by compactness and closed graph. Use a closed membership condition and countably many tests excluding competitors at distance ≥1/n.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Use [GE-S2-graph](GE-S2-graph.md), [GE-S2-cont](GE-S2-cont.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:331-345.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.uniqueness_metrics_isGδ` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean:35` at `836d63c`.

## Open issues



## Review log
