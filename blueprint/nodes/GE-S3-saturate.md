---
id: GE-S3-saturate
kind: step
status: scaffold
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:168-174"
package: analytic
statement_inputs: [GE-D2-KS, GE-D2-wave]
proof_inputs: [GE-S3-realize]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-saturate: Constancy on weak manifolds

## Statement

Analyticity propagates along flow saturation. The invariant representative equals its orbit value c on both weak manifolds by convergence in the two time directions.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-KS](GE-D2-KS.md), [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Use [GE-S3-realize](GE-S3-realize.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:168-174.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.Surface.analyticValue_flow` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/InvariantLocus.lean:39` at `836d63c`.
- Import `GrassmannianEquidistribution.constant_at_homoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Homoclinic.lean:25` at `836d63c`.

## Open issues



## Review log
