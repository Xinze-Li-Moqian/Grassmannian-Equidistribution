---
id: GE-S3-disk
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:229-240 · overleaf/sections/02-preliminaries.tex:299-305"
package: density
statement_inputs: [GE-D2-jet, GE-D2-return]
proof_inputs: [GE-L2.12]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-disk: Disk cycles are marked flow returns

## Statement

The area disk return in the jet data gives a positive total period for every local cycle, with derivative representing the transverse flow at that period. Every closing iterate is nondegenerate at the selected generic metric.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-jet](GE-D2-jet.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Use [GE-L2.12](GE-L2.12.md) for this implication. The detailed argument is located at overleaf/sections/02-preliminaries.tex:299-305.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn.area` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Cycles.lean:36` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn.flow_cycles` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Cycles.lean:46` at `836d63c`.

## Open issues

- [note] Registered linear symplecticity alone is insufficient for a nonlinear area germ. The generic twist data contain the disk.

## Review log
