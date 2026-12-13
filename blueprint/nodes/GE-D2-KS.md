---
id: GE-D2-KS
kind: definition
status: statement-specified
source: "§2 sec:dynamics (overleaf/sections/02-preliminaries.tex:297) · overleaf/sections/02-preliminaries.tex:307-316 · paper/sections/02-preliminaries.tex:140-166"
package: dynamics
statement_inputs: [GE-D2-return, GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D2-KS: Weak branches and Kupka–Smale condition

## Statement

Require nonresonance at every period and transverse intersection of all weak stable and unstable immersed branches for hyperbolic orbits, including the same orbit. Homoclinic points lie off the orbit.

Explicitly no transverse multiplier is a root of unity. At each meeting the two weak tangent planes together span the tangent space to the unit bundle.

## Conventions

All return conditions refer to the prime orbit and every positive iterate. Use local symplectic coordinates on a transverse disk.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-return](GE-D2-return.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.KupkaSmale` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:48` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.TransverseIntersections` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.HasTransverseHomoclinic` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:33` at `836d63c`.

## Open issues



## Review log
