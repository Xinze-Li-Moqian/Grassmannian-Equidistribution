---
id: GE-S5-match
kind: step
status: statement-frozen
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:56-60"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-reverse, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: [GE-S5-shrink, GE-S5-exist]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.matchClass
lean_module: GrassmannianYangyang.Frozen.Paper.MatchClass
lean_fingerprint: n1:00000000b99038eb
---

# GE-S5-match: Trace determines the marked geodesic

## Statement

If the traces agree, compare short meetings in exponential coordinates and match velocities up to sign. Flow uniqueness gives the same orbit up to shift and reversal. Equal length fixes multiplicity.

For every g∈O each nontrivial class therefore has exactly one unit-speed representative up to time shift and reversal, including the prescribed multiplicity.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-reverse, GE-D1-region](GE-D1-reverse.md).

## Proof

Outline. Take points approaching one point on a short embedded arc. Choose matching times on the second trace and extract a convergent subsequence modulo its period. Normalized secants in a chart limit to the same unoriented tangent on both curves.

Use [GE-S5-shrink](GE-S5-shrink.md), [GE-S5-exist](GE-S5-exist.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:56-60.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.line_eq_of_meet` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:28` at `2341bde`.
- Import `GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:70` at `2341bde`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_unique_geodesic` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:127` at `2341bde`.

## Open issues

- [note] The proof by accumulating meetings bypasses the separate self-crossing lemma.

## Review log

- 2026-12-13 | reviewer: ctx_a222261f9c01 | scope: statement | verdict: pass | campaign/reviews/geodesics-bridges-statement-v1.md
