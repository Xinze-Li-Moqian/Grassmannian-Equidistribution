---
id: GE-S5-exist
kind: step
status: statement-frozen
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:33-39"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.classMinimizer
lean_module: GrassmannianYangyang.Frozen.Paper.ClassMinimizer
lean_fingerprint: n1:00000000f0d24a00
---

# GE-S5-exist: Existence in a nontrivial class

## Statement

Every nontrivial class at a compact connected metric has a closed geodesic representative. A shortest deck displacement yields a minimizing segment with no corner at the seam.

Equivalently, the infimum of lengths in each such class is attained by a nonconstant smooth closed geodesic.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Take a constant-speed minimizing sequence and extract a uniform limit by compactness. Short joining segments preserve the class, lower semicontinuity gives minimality, and local shortening across every point including the seam gives a geodesic after arclength parametrization.

The source argument is located at paper/sections/05-selection.tex:33-39.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.exists_representative` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Existence.lean:28` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.minimal_no_corner` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Corner.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.minimal_segment` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Minimum.lean:33` at `836d63c`.

## Open issues

- [note] The paper uses compactness of loops. The library realizes a shortest displacement instead.

## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
