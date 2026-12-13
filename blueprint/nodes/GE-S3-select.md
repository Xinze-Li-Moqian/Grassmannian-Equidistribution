---
id: GE-S3-select
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:208-227"
package: density
statement_inputs: [GE-D1-region, GE-D2-index, GE-D2-KS, GE-D2-jet]
proof_inputs: [GE-S3-baire, GE-S1-generic, GE-C3.2, GE-T2.11, GE-L2.12, GE-L2.3, GE-S2-closed]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-select: Smooth generic selection with a fixed test

## Statement

In every nonempty relatively open set in C select a smooth metric with generic jets and transversality and a prime orbit with a negative compact test. Keep that test even when its support spans several periods.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-region](GE-D1-region.md), [GE-D2-index](GE-D2-index.md), [GE-D2-KS](GE-D2-KS.md), [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Use [GE-S3-baire](GE-S3-baire.md), [GE-S1-generic](GE-S1-generic.md), [GE-C3.2](GE-C3.2.md), [GE-T2.11](GE-T2.11.md), [GE-L2.12](GE-L2.12.md), [GE-L2.3](GE-L2.3.md), [GE-S2-closed](GE-S2-closed.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:208-227.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.generic_negative_orbit` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Selection.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.select_negative_orbit` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Selection.lean:56` at `836d63c`.

## Open issues



## Review log
