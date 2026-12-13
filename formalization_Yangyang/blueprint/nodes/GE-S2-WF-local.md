---
id: GE-S2-WF-local
kind: step
status: scaffold
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:260-277 · paper/sections/02-preliminaries.tex:249-258"
package: fourier
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-WF-local: Local cutoff criterion and analytic regularity

## Statement

Use a bounded compact-distribution sequence equal to u on a common neighborhood and one cone estimate with C independent of N and ξ. Absence of wavefront above an open set implies analyticity there.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. The source argument is located at paper/sections/02-preliminaries.tex:249-258. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.hasAnalyticRepresentative_of_no_waveFront` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean:39` at `836d63c`.

## Open issues



## Review log
