---
id: GE-S3-transverse
kind: step
status: scaffold
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:186-192"
package: analytic
statement_inputs: [GE-D2-KS]
proof_inputs: [GE-S3-stable]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-transverse: Accumulating transverse returns

## Statement

The forward homoclinic tail gives distinct crossings of the stable graph by global unstable arcs converging to the saddle, including the case of negative multipliers.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Use [GE-S3-stable](GE-S3-stable.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:186-192.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.FlowCoordinates.frequent_marks` from `formalization/GrassmannianEquidistribution/Dynamics/Flow/HomoclinicReturns.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.constant_at_transverse` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Transverse.lean:23` at `836d63c`.

## Open issues



## Review log
