---
id: GE-S5-continue
kind: step
status: scaffold
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:97-104"
package: selection
statement_inputs: [GE-D5-class, GE-D2-return, GE-D1-region, GE-D1-metric, GE-D1-orbit]
proof_inputs: [GE-L5.2]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
---

# GE-S5-continue: Continuation at a prescribed period

## Statement

Continue a marked orbit by the section implicit function theorem near its given period, also for powers. Obtain continuity in the smooth topology and smooth dependence on each finite-dimensional smooth family. The class is locally constant.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Apply the implicit function theorem to a fixed transverse section at the prescribed return. Retain the marked loop by a short homotopy in local charts, then use continuity in the smooth topology.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean:53` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23` at `836d63c`.

## Open issues

- [doubt] Proposed for all surfaces using the library generalization of Lemma 5.2. The earlier one-parameter saddle work does not establish this full smooth marked-class assertion. Specialize to §5 without choosing a global phase.

## Review log
