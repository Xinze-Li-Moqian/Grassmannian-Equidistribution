---
id: GE-S3-clear
kind: step
status: statement-frozen
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:153-156"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-index, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-area]
proof_inputs: [GE-S3-positive, GE-S2-square, GE-S2-WF-local, GE-L2.5]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.clear
lean_module: GrassmannianYangyang.Frozen.Paper.Clear
lean_fingerprint: n1:00000000733f7087
---

# GE-S3-clear: Analyticity over negative directions

## Statement

Over a direction with a negative test the positive solution would violate the square identity. Closed conicity and compactness of the unit cosphere give absence over a neighborhood and an analytic representative.

For every z admitting a negative compact test there exists an open neighborhood of z where u is analytic.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:153–156).

~~~tex
Over a direction with a negative variation, such a solution is
impossible by \eqref{eq:positive-jacobi}. Hence there is no analytic
wavefront covector there. By closedness and conicity, the same
holds over a neighborhood, and $u$ is analytic on that neighborhood.
~~~

Use [GE-S3-positive](GE-S3-positive.md), [GE-S2-square](GE-S2-square.md), [GE-S2-WF-local](GE-S2-WF-local.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:153-156.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.no_waveFront_of_negative_index` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:76` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.FlowAtlas.analytic_of_negative_index` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.analytic_of_negative_index` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:86` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
