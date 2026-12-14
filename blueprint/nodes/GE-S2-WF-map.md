---
id: GE-S2-WF-map
kind: step
status: statement-frozen
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:276-281 · paper/sections/02-preliminaries.tex:249-256"
package: fourier
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: [GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback]
lean_target: GrassmannianYangyang.analyticMap
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticMap
lean_fingerprint: n1:00000000ba872eac
---

# GE-S2-WF-map: Analytic pullback covariance

## Statement

A local analytic diffeomorphism carries analytic wavefront by the transpose differential at corresponding basepoints. Apply the inverse for equality.

For every analytic local diffeomorphism f and distribution w on its target one has WF_A(f*w)={(x,(Df_x)ᵀξ) : (f(x),ξ)∈WF_A(w)}.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Restrict to invertible analytic charts. Apply covariance in both directions and use that the transpose of the inverse is inverse to the transpose.

Apply the strict chart equivalence to the local pullback identity and its inverse. The forward transform uses the adjoint of the inverse derivative. This proves the local diffeomorphism case of SW App. C p. 34.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:74` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_40dcd2d61c14 | scope: statement | verdict: pass | campaign/reviews/fourier-wavefront-statement-v1.md
