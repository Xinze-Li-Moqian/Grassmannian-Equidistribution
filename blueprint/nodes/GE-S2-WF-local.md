---
id: GE-S2-WF-local
kind: step
status: statement-frozen
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:260-277 · paper/sections/02-preliminaries.tex:249-258"
package: fourier
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: [GrassmannianEquidistribution.Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs, GrassmannianEquidistribution.Microlocal.hasAnalyticRepresentative_of_no_waveFront]
lean_target: GrassmannianYangyang.analyticLocal
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticLocal
lean_fingerprint: n1:00000000afc50d26
---

# GE-S2-WF-local: Local cutoff criterion and analytic regularity

## Statement

Use a bounded compact-distribution sequence equal to u on a common neighborhood and one cone estimate with C independent of N and ξ. Absence of wavefront above an open set implies analyticity there.

Here the bound is |ξ|ᴺ|û_N(ξ)|≤C(C(N+1))ᴺ on one open cone for all N≥1, with a common equality neighborhood and C independent of N.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Apply the chart criterion to the common compact support and uniform distribution order. Project closed conic directions after intersecting with the unit cosphere to obtain openness of the analytic locus.

Use the bounded-sequence definition of analytic directions in each chart. Pass to cutoff representatives and apply the analytic representative theorem to the empty fibre. SW §2.3 p. 9 and Proposition B.2 p. 33 are the source conventions. GE-X-swCriterion records the independent comparison used in the full Lemma 2.9.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.hasAnalyticRepresentative_of_no_waveFront` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean:39` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_40dcd2d61c14 | scope: statement | verdict: pass | campaign/reviews/fourier-wavefront-statement-v1.md
