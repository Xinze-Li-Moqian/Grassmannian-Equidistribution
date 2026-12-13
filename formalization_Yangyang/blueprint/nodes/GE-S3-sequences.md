---
id: GE-S3-sequences
kind: step
status: scaffold
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:276-298"
package: density
statement_inputs: [GE-D2-return]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-sequences: Stable and unstable graphs with parameters

## Statement

In the space of null sequences solve the stable recurrence forward and unstable recurrence backward. Invert the derivative at the saddle and apply the implicit function theorem, also to the inverse return.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. The source argument is located at paper/sections/03-conjugate-points.tex:276-298. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Saddle.stable_sequences` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/StableSequences.lean:25` at `836d63c`.
- Import `GrassmannianEquidistribution.Saddle.stable_graph` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Graph.lean:54` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.flipped_saddle` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Reverse.lean:83` at `836d63c`.

## Open issues



## Review log
