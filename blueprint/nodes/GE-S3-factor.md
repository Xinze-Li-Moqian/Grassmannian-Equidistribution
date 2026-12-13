---
id: GE-S3-factor
kind: step
status: scaffold
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:181-193"
package: analytic
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-factor: Analytic germ vanishes at accumulating crossings

## Statement

An analytic function vanishing on y=0 and on arcs crossing that axis transversely at distinct points tending to zero has zero germ. Divide by the least power of y and apply one-variable uniqueness to the remaining restriction.

## Conventions

Work in a real-analytic section with possibly complex values.

## Proof

Outline. The source argument is located at paper/sections/03-conjugate-points.tex:181-193. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.analytic_constant_at_crossings` from `formalization/GrassmannianEquidistribution/Analysis/Analytic/TransverseZeros.lean:112` at `836d63c`.
- Import `GrassmannianEquidistribution.analytic_constant_at_graph` from `formalization/GrassmannianEquidistribution/Analysis/Analytic/GraphCrossings.lean:16` at `836d63c`.

## Open issues



## Review log
