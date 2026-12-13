---
id: GE-S3-positive
kind: step
status: scaffold
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:144-151"
package: analytic
statement_inputs: [GE-D2-wave, GE-D1-flow]
proof_inputs: [GE-S3-cone, GE-L2.9, GE-S2-WF-X, GE-L2.5]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-positive: Strict positivity after transport

## Statement

Analytic transport invariance gives ξ(X)=0 and j(t)=ξₜ(V)≥0 for all t. A zero forces j′=0 there, impossible for a nonzero characteristic covector.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Use the pullback clause of GE-L2.9 for the analytic flow maps, the direct vector-field characteristic proof GE-S2-WF-X, then GE-S3-cone and the GE-L2.5 Jacobi transport formula. This uses no general PDE beyond transport.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.MotionAtlas.analytic_time_maps` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.FlowAtlas.waveFront_bound` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.waveFront_bound` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:70` at `836d63c`.

## Open issues



## Review log
