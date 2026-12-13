---
id: GE-S2-cross
kind: step
status: scaffold
source: "§2 thm:homoclinic (overleaf/sections/02-preliminaries.tex:350) · overleaf/sections/02-preliminaries.tex:356-358 · paper/sections/02-preliminaries.tex:161-166 · paper/sections/03-conjugate-points.tex:261-265"
package: dynamics
statement_inputs: [GE-D2-KS]
proof_inputs: [GE-T2.14]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-cross: Homoclinic transversality

## Statement

The off-orbit point belongs to both weak branches. Taking the same orbit twice in the Kupka–Smale condition gives a transverse intersection.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Use [GE-T2.14](GE-T2.14.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:261-265.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.transverse_homoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section02/Theorem_2_14/Proof.lean:24` at `836d63c`.

## Open issues



## Review log
