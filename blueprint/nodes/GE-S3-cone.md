---
id: GE-S3-cone
kind: step
status: scaffold
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:120-142"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-mode]
proof_inputs: [GE-S3-cut, GE-S2-WF-local]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-cone: Negative cone exclusion

## Statement

For the positive local expansion with uniformly bounded coefficients on compacts, the localized sequence is bounded by a fixed C² seminorm. In ξθ≤−c‖ξ‖ the Fourier transform is bounded by C(CN)^N(1+‖ξ‖)^(-N), with C depending on chart, coefficient bound and c>0.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Use [GE-S3-cut](GE-S3-cut.md), [GE-S2-WF-local](GE-S2-WF-local.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:120-142.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.analytic_estimate_of_positive_modes` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/PositiveModes.lean:76` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.HasPositiveAngularExpansion.nonneg_of_mem_chartAnalyticWaveFrontSet` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Angular.lean:23` at `836d63c`.

## Open issues



## Review log
