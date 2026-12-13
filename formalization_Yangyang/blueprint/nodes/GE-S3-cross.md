---
id: GE-S3-cross
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:300-304"
package: density
statement_inputs: [GE-D2-KS]
proof_inputs: [GE-S3-family, GE-S3-sequences]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-cross: Persistence on the chosen branches

## Statement

Finite time transport of the local arcs and an implicit transverse crossing give an intersection that remains off the continued orbit.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Use [GE-S3-family](GE-S3-family.md), [GE-S3-sequences](GE-S3-sequences.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:300-304.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.branch_graph` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/BranchGraph.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.tangent_arc` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Tangent.lean:36` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.crossing` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Crossing.lean:49` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.off_orbit` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Homoclinic.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.persistence` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Persistence.lean:32` at `836d63c`.

## Open issues



## Review log
