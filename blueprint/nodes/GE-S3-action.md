---
id: GE-S3-action
kind: step
status: scaffold
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:219-231"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: [GE-S3-resonance]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-action: Radial displacement has a periodic primitive

## Statement

The area primitive extends over the disk. Exactness telescopes along all q steps, so the radial displacement on the closing graph has mean zero.

## Conventions

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Use [GE-S3-resonance](GE-S3-resonance.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:219-231.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Elliptic.disk_primitive` from `formalization/GrassmannianEquidistribution/Analysis/Calculus/AreaPrimitive.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.Elliptic.action_iterate` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Action.lean:28` at `836d63c`.
- Import `GrassmannianEquidistribution.Elliptic.action_derivative` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean:40` at `836d63c`.

## Open issues



## Review log
