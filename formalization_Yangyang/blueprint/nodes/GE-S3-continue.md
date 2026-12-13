---
id: GE-S3-continue
kind: step
status: scaffold
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:194-198"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-mode, GE-D1-admissible]
proof_inputs: [GE-S3-realize, GE-T2.10]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-continue: Global continuation and recovery of the measure

## Statement

If the positive part equals a constant on an open flow box, subtract it on the connected analytic unit bundle. The wavefront contains no opposite pair, hence the difference vanishes globally. The zeroth mode and conjugation determine μ.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Use [GE-S3-realize](GE-S3-realize.md), [GE-T2.10](GE-T2.10.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:194-198.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.constant_of_one_sided_waveFront` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Continuation.lean:24` at `836d63c`.
- Import `GrassmannianEquidistribution.probability_eq_of_constant` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/MeasureIdentity.lean:28` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.liouville_of_patch` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Patch.lean:42` at `836d63c`.

## Open issues



## Review log
