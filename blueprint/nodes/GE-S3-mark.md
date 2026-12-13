---
id: GE-S3-mark
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:245-265"
package: density
statement_inputs: [GE-D2-index, GE-D2-cover, GE-D2-KS]
proof_inputs: [GE-S3-hyper, GE-L2.13, GE-S2-cross, GE-S2-persist]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-mark: Off-orbit crossing on the prescribed surface

## Statement

Lift the chosen mark only if necessary, preserving its test. Use the lifted Kupka–Smale property on the prescribed pullback and obtain the transverse homoclinic.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-index](GE-D2-index.md), [GE-D2-cover](GE-D2-cover.md), [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Use [GE-S3-hyper](GE-S3-hyper.md), [GE-L2.13](GE-L2.13.md), [GE-S2-cross](GE-S2-cross.md), [GE-S2-persist](GE-S2-persist.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:245-265.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.homoclinic_or_lift` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Homoclinic.lean:39` at `836d63c`.
- Import `GrassmannianEquidistribution.smooth_marked_in_open` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Marked.lean:31` at `836d63c`.

## Open issues



## Review log
