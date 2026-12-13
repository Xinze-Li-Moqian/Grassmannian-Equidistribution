---
id: GE-S5-penalty
kind: step
status: scaffold
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:158-170"
package: selection
statement_inputs: [GE-D5-conformal, GE-D4-length, GE-D1-area]
proof_inputs: [GE-S5-uniform, GE-L4.2, GE-S4-crofton]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-penalty: Interior maximizing parameters tend to zero

## Statement

Subtract ∫exp(Σ tᵢfᵢ)dA_g and ‖t‖² from Fₙ(g_t). The limiting function is at most −‖t‖² and equals zero at zero. Any maximizers converge to zero and eventually lie in the interior.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Use [GE-S5-uniform](GE-S5-uniform.md), [GE-L4.2](GE-L4.2.md), [GE-S4-crofton](GE-S4-crofton.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:158-170.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
