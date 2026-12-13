---
id: GE-S2-lift
kind: step
status: scaffold
source: "§2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:251-259"
package: dynamics
statement_inputs: [GE-D2-cover, GE-D2-KS]
proof_inputs: [GE-S2-period, GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-lift: Lifted spectra and transversality

## Statement

Nonresonance and hyperbolicity pass through the return covering and powers. Project immersed branches locally and apply downstairs transversality even for two lifts of one orbit.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-cover](GE-D2-cover.md), [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Use [GE-S2-period](GE-S2-period.md), [GE-X-symplecticReturn](GE-X-symplecticReturn.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:251-259.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.OrientationLift.transverse_lift` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Branches.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.hyperbolic_lift` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Proof.lean:63` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.hyperbolic_iterate_iff` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Iteration.lean:26` at `836d63c`.

## Open issues



## Review log
