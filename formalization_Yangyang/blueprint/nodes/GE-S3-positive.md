---
id: GE-S3-positive
kind: step
status: scaffold
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:144-151"
package: analytic
statement_inputs: [GE-D2-wave, GE-D1-flow]
proof_inputs: [GE-S3-cone, GE-S2-WF-map, GE-S2-WF-X, GE-L2.5]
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

Outline. Use [GE-S3-cone](GE-S3-cone.md), [GE-S2-WF-map](GE-S2-WF-map.md), [GE-S2-WF-X](GE-S2-WF-X.md), [GE-L2.5](GE-L2.5.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:144-151.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.MotionAtlas.analytic_time_maps` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.FlowAtlas.waveFront_bound` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.waveFront_bound` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:70` at `836d63c`.

## Open issues



## Review log
