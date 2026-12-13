---
id: GE-S3-realize
kind: step
status: scaffold
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:167-170 · paper/sections/02-preliminaries.tex:106-134"
package: analytic
statement_inputs: [GE-D1-admissible, GE-D2-wave, GE-D2-mode]
proof_inputs: [GE-L2.6, GE-L3.3]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-realize: Realize the positive spectrum on the analytic bundle

## Statement

Take the strictly positive part of μ−m_g. In analytic angular charts its mode densities are uniformly bounded, and weak transport gives the analytic wavefront bound and regularity near the marked orbit.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Use [GE-L2.6](GE-L2.6.md), [GE-L3.3](GE-L3.3.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:106-134.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.Surface.positiveAngularSpectrum_of_weakLimit` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/PositiveSeries.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.analytic_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Admissible.lean:48` at `836d63c`.

## Open issues



## Review log
