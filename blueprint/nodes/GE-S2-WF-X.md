---
id: GE-S2-WF-X
kind: step
status: scaffold
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:281-284 · paper/sections/02-preliminaries.tex:253-257 · paper/sections/03-conjugate-points.tex:144-147"
package: fourier
statement_inputs: [GE-D2-wave, GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: [GrassmannianEquidistribution.Microlocal.SolvesAnalyticTransport.characteristic]
---

# GE-S2-WF-X: Transport characteristic set

## Statement

For the homogeneous analytic vector field equation Xu=0, each analytic wavefront covector annihilates X.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Localize the X equation with analytic coefficients in each chart. Apply the strict characteristic theorem to annihilate the field. This proves the first-order homogeneous case of SW App. C p. 35 directly.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.inner_eq_zero_of_analytic_vector_field` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean:159` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.SolvesAnalyticTransport.characteristic` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean:181` at `836d63c`.

## Open issues



## Review log
