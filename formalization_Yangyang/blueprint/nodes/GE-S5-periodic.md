---
id: GE-S5-periodic
kind: step
status: scaffold
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:78-95"
package: geodesics
statement_inputs: [GE-D2-return, GE-D1-region]
proof_inputs: [GE-S5-Fermi, GE-L5.1]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-periodic: Periodic normal-field contradiction

## Statement

A degenerate iterate has a nonzero periodic normal Jacobi field. Cancellation also holds for antiperiodic scalar coefficients on a one-sided loop. The bumped periodic index is −ε∫χ‖J‖²<0, contradicting minimality.

## Conventions

Alternative manuscript route for Lemma 5.2 only. The chosen proof uses the prime return argument.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Use [GE-S5-Fermi](GE-S5-Fermi.md), [GE-L5.1](GE-L5.1.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:78-95.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [note] Alternative manuscript proof, not an additional dependency of the return-perturbation proof.

## Review log
