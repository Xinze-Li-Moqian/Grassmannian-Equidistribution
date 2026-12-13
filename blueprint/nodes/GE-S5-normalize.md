---
id: GE-S5-normalize
kind: step
status: scaffold
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:200-202"
package: selection
statement_inputs: [GE-D1-sym, GE-D1-liouville, GE-D4-mass, GE-D2-ref, GE-D1-metric]
proof_inputs: [GE-S5-limit]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-normalize: Remove the positive weights

## Statement

Divide by the mass converging to A_g>0. The factors wₙℓₙ cancel and the individual symmetrized probabilities converge on every fixed reference bundle.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D4-mass](GE-D4-mass.md), [GE-D2-ref](GE-D2-ref.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S5-limit](GE-S5-limit.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:200-202.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
