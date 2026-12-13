---
id: GE-S2-WF-map
kind: step
status: scaffold
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:276-281 · paper/sections/02-preliminaries.tex:249-256"
package: fourier
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: [GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback]
---

# GE-S2-WF-map: Analytic pullback covariance

## Statement

A local analytic diffeomorphism carries analytic wavefront by the transpose differential at corresponding basepoints. Apply the inverse for equality.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Apply the strict chart equivalence to the local pullback identity and its inverse. The forward transform uses the adjoint of the inverse derivative. This proves the local diffeomorphism case of SW App. C p. 34.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:74` at `836d63c`.

## Open issues



## Review log
