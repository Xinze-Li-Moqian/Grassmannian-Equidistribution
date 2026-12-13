---
id: GE-S3-trace
kind: step
status: scaffold
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:233-246"
package: cycles
statement_inputs: [GE-D2-return]
proof_inputs: [GE-S3-action]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-trace: Sign of a nondegenerate crossing

## Statement

The determinant of the iterate minus identity is −Θₛδ′. At a crossing with negative determinant the trace exceeds two. Nondegeneracy and a signed extremum of the primitive supply this sign. Hyperbolicity descends to the least period.

## Conventions

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Use [GE-S3-action](GE-S3-action.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:233-246.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Elliptic.crossing_identity` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.Elliptic.action_minimum` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.Elliptic.derivative_hyperbolic` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:28` at `836d63c`.

## Open issues



## Review log
