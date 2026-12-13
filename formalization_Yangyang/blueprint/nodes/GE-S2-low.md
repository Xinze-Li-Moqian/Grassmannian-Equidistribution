---
id: GE-S2-low
kind: step
status: scaffold
source: "§2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:178-204 · paper/sections/02-preliminaries.tex:106-123 · paper/sections/01-introduction.tex:114-117"
package: fourier
statement_inputs: [GE-D1-admissible, GE-D2-mode]
proof_inputs: [GE-S2-disint, GE-X-blpSmoothProjection, GE-S2-generator]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-low: Low modes of admissible measures

## Statement

Conditional probabilities have zeroth coefficient one, all coefficients bounded by one and all odd ones zero. The associated distribution is real and invariant.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Apply GE-S2-disint and GE-X-blpSmoothProjection to the angular coefficients. Reversal kills odd modes. Apply the forward implication of GE-S2-generator to express flow invariance as the distributional equation.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.zero_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:67` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.odd_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:75` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.firstIntegral_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:94` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.modeDensity_bound` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/ModeDensity.lean:39` at `836d63c`.

## Open issues



## Review log
