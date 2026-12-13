---
id: GE-D5-class
kind: definition
status: scaffold
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:3-4 · paper/sections/04-currents.tex:24-26 · paper/sections/05-selection.tex:3-7"
package: geodesics
statement_inputs: [GE-D1-orbit, GE-D1-base]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D5-class: Free classes and multiplicities

## Statement

Represent a class by monodromy δ with arbitrary initial lift. Allow δ or its inverse when comparing. Parametrize one entire marked period over [0,1] without division by its multiplicity.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.represents` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.traversal` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.loopLength` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:47` at `836d63c`.

## Open issues



## Review log
