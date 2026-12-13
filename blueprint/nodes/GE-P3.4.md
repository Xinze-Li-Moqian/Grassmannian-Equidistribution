---
id: GE-P3.4
kind: proposition
status: scaffold
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · overleaf/sections/03-conjugate-points.tex:93-98 · paper/sections/03-conjugate-points.tex:159-164 · paper/sections/03-conjugate-points.tex:166-199"
package: analytic
statement_inputs: [GE-D2-index, GE-D2-KS, GE-D1-admissible, GE-D1-liouville, GE-D1-metric]
proof_inputs: [GE-S3-saturate, GE-S3-transverse, GE-S3-factor, GE-S3-continue, GE-S2-liouville]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-P3.4: Proposition 3.4 · Analytic rigidity

## Statement

Let $g$ be a real-analytic metric on a closed connected oriented
surface. Suppose its geodesic flow has a hyperbolic periodic orbit
$\Gamma$ admitting a negative compactly supported index variation
and a transverse homoclinic. Then $\mathcal P_g=\{\mathfrak{m}_{g}\}$.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-index](GE-D2-index.md), [GE-D2-KS](GE-D2-KS.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S3-saturate](GE-S3-saturate.md), [GE-S3-transverse](GE-S3-transverse.md), [GE-S3-factor](GE-S3-factor.md), [GE-S3-continue](GE-S3-continue.md), [GE-S2-liouville](GE-S2-liouville.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:166-199.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.proposition34` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Proof.lean:40` at `836d63c`.
- Adapt `ExternalInputs.proposition34` from `formalization/ExternalInputs/AnalyticApplications.lean:117` at `836d63c`.

Registered scope of the proposed route includes `ExternalInputs.abbondandoloMajer`, `ExternalInputs.blpExpansion`, `ExternalInputs.blpSmoothProjection`, `ExternalInputs.blpSzego`, `ExternalInputs.liouville`, `ExternalInputs.strohmaierWitten`, `ExternalInputs.symplecticReturn`.

## Open issues



## Review log
