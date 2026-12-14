---
id: GE-S5-self
kind: step
status: statement-frozen
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:50-56"
package: geodesics
statement_inputs: [GE-D1-orbit, GE-D1-line, GE-D1-metric, GE-D1-flow, GE-D1-base, GE-D1-lines, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.selfPairs
lean_module: GrassmannianYangyang.Frozen.Paper.SelfPairs
lean_fingerprint: n1:00000000ae600ad8
---

# GE-S5-self: Finitely many transverse self-crossings of a prime orbit

## Statement

Coincident unit tangents give a shorter period and opposite tangents force zero midpoint velocity. Local embeddedness excludes the diagonal, so compactness and transverse isolation give finite self-pairs.

For every primitive closed unit geodesic the off-diagonal self-pairs modulo T₀ form a finite set, each with distinct tangent lines.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. This generalizes the standing hypothesis of paper/sections/05-selection.tex:3. The local self-intersection assertion uses primeness alone for every χ(M), by paper/sections/05-selection.tex:50–56. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-line](GE-D1-line.md).

## Proof

Outline. A common velocity gives a smaller period by flow uniqueness. Opposite velocities force equal opposite velocities at the midpoint. Transverse intersections are isolated and compactness with local embedding excludes accumulation at the diagonal.

The source argument is located at paper/sections/05-selection.tex:50-56.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_4ffc05e95680 | scope: statement | verdict: pass | campaign/reviews/geodesics-smooth-return-statement-v1.md
