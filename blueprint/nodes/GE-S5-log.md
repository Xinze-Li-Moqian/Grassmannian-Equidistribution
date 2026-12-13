---
id: GE-S5-log
kind: step
status: scaffold
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:143-154"
package: selection
statement_inputs: [GE-D5-conformal, GE-D4-length]
proof_inputs: [GE-L5.1, GE-S4-crofton, GE-S5-exist]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-log: Log comparison in a fixed conformal family

## Statement

For positive weighted single-class lengths in a closed conformal ball in O, abs(log Fₙ(g_t)−log Fₙ(g_a))≤‖Σ(tᵢ−aᵢ)fᵢ‖∞ by testing each minimizer at the other metric.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md).

## Proof

Outline. Use [GE-L5.1](GE-L5.1.md), [GE-S4-crofton](GE-S4-crofton.md), [GE-S5-exist](GE-S5-exist.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:143-154.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.conformal_traversal_length` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Length.lean:73` at `836d63c`.

## Open issues



## Review log
