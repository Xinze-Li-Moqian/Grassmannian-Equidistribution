---
id: GE-S5-residual
kind: step
status: scaffold
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:205-219"
package: selection
statement_inputs: [GE-D1-region, GE-D2-ref, GE-D1-liouville, GE-D4-chi]
proof_inputs: [GE-P5.3, GE-S5-move, GE-S2-cont]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-residual: Open dense weak approximation sets for χ<0

## Statement

For χ<0 the metrics in O admitting a single orbit within 1/k of their own Liouville probability form an open dense set for each k≥1. Intersect and choose witnesses to obtain individual weak convergence.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-region](GE-D1-region.md), [GE-D2-ref](GE-D2-ref.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D4-chi](GE-D4-chi.md).

## Proof

Outline. Use [GE-P5.3](GE-P5.3.md), [GE-S5-move](GE-S5-move.md), [GE-S2-cont](GE-S2-cont.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:205-219.

## Lean correspondence

Reduction. The remaining manuscript premises are open.

- Adapt `GrassmannianEquidistribution.residual_individual_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Residual.lean:40` at `836d63c`.
- Adapt `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.

## Open issues



## Review log
