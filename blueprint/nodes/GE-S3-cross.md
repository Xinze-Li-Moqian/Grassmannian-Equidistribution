---
id: GE-S3-cross
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:300-304"
package: density
statement_inputs: [GE-D2-KS]
proof_inputs: [GE-S3-family, GE-S3-sequences]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.persistentCrossing
lean_module: GrassmannianYangyang.Frozen.Paper.PersistentCrossing
lean_fingerprint: n1:00000000e0af5256
---

# GE-S3-cross: Persistence on the chosen branches

## Statement

Finite time transport of the local arcs and an implicit transverse crossing give an intersection that remains off the continued orbit.

For C¹-close local returns and transported arcs, the continued intersection remains transverse in a section disjoint from the periodic orbit.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:300–304).

~~~tex
In a section through the homoclinic point disjoint from the orbit,
the two crossing arcs are obtained by following
pieces of these local manifolds for finite forward and backward times
and projecting along the flow. Their transverse crossing persists
away from the continued orbit.
~~~

Use [GE-S3-family](GE-S3-family.md), [GE-S3-sequences](GE-S3-sequences.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:300-304.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.branch_graph` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/BranchGraph.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.tangent_arc` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Tangent.lean:36` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.crossing` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Crossing.lean:49` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.off_orbit` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Homoclinic.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.persistence` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Persistence.lean:32` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: fail | campaign/reviews/density-statement-v2.md
- 2026-12-13 | reviewer: ctx_83eb2eb00707 | scope: statement | verdict: pass | campaign/reviews/density-crossing-statement-v3.md
