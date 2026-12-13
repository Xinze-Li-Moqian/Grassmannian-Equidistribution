---
id: GE-S3-resonance
kind: step
status: scaffold
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:215-220"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: [GE-S3-iterate]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-resonance: Periodic angular closing graph

## Statement

Choose p with signed phase error in [2π,4π]. The angular displacement equation has one smooth periodic graph h since the derivative in s has sign b and the endpoint values have opposite signs.

## Conventions

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Use [GE-S3-iterate](GE-S3-iterate.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:215-220.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.periodic_zero_graph` from `formalization/GrassmannianEquidistribution/Analysis/Calculus/PeriodicImplicit.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.Elliptic.fixed_point_in_band` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Graph.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.Elliptic.profile_has_twist` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Resonance.lean:71` at `836d63c`.

## Open issues



## Review log
