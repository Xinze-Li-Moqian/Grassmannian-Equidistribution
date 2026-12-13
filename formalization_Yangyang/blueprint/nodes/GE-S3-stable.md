---
id: GE-S3-stable
kind: step
status: scaffold
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:176-181"
package: analytic
statement_inputs: [GE-D2-return, GE-D2-KS]
proof_inputs: [GE-X-abbondandoloMajer, GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-stable: Analytic stable germ

## Statement

At the hyperbolic orbit pass to a regular analytic section with saddle return and straighten its analytic stable curve.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-return](GE-D2-return.md), [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Use [GE-X-abbondandoloMajer](GE-X-abbondandoloMajer.md), [GE-X-symplecticReturn](GE-X-symplecticReturn.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:176-181.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.hyperbolic_saddle` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Multipliers.lean:29` at `836d63c`.
- Import `GrassmannianEquidistribution.stableGraph_of_saddle` from `formalization/GrassmannianEquidistribution/Paper/External/AbbondandoloMajer.lean:61` at `836d63c`.

## Open issues



## Review log
