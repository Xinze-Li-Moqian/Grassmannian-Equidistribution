---
id: GE-S3-hyper
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:229-243"
package: density
statement_inputs: [GE-D2-index, GE-D2-return]
proof_inputs: [GE-S3-select, GE-S3-disk, GE-L3-local, GE-S2-persist]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-hyper: Hyperbolic mark retaining the same variation

## Statement

Keep an already hyperbolic mark. Otherwise choose a sufficiently near hyperbolic cycle in the disk at the same metric, keeping the strict compact test.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-index](GE-D2-index.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Use [GE-S3-select](GE-S3-select.md), [GE-S3-disk](GE-S3-disk.md), [GE-L3-local](GE-L3-local.md), [GE-S2-persist](GE-S2-persist.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:229-243.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.hyperbolic_with_test` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Hyperbolic.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.TwistJet.hyperbolic_near` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Hyperbolic.lean:33` at `836d63c`.

## Open issues



## Review log
