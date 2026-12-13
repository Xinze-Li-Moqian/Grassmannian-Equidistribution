---
id: GE-S5-variation
kind: step
status: scaffold
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:105-116"
package: selection
statement_inputs: [GE-D5-class, GE-D5-conformal, GE-D4-length, GE-D1-metric]
proof_inputs: [GE-S5-continue, GE-S4-crofton, GE-S5-exist]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-variation: Conformal first variation of marked length

## Statement

For each class separately on a conformal ball in O, ∂ᵢℓ_{g_t}(c)=∫_{γ_c(g_t)} fᵢ ds. The closed curve variation vanishes and the metric variation contributes fᵢ per unit arclength.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S5-continue](GE-S5-continue.md), [GE-S4-crofton](GE-S4-crofton.md), [GE-S5-exist](GE-S5-exist.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:105-116.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.conformal_traversal_length` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Length.lean:73` at `836d63c`.

## Open issues

- [doubt] The fixed-curve formula is insufficient on its own. No common continuation neighborhood over infinitely many classes is asserted.

## Review log
