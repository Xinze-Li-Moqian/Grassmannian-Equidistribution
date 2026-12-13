---
id: GE-S5-match
kind: step
status: scaffold
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:56-60"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-reverse]
proof_inputs: [GE-S5-shrink, GE-S5-exist]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-match: Trace determines the marked geodesic

## Statement

If the traces agree, compare short meetings in exponential coordinates and match velocities up to sign. Flow uniqueness gives the same orbit up to shift and reversal. Equal length fixes multiplicity.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-reverse](GE-D1-reverse.md).

## Proof

Outline. Use [GE-S5-shrink](GE-S5-shrink.md), [GE-S5-exist](GE-S5-exist.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:56-60.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.line_eq_of_meet` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:28` at `2341bde`.
- Import `GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:70` at `2341bde`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_unique_geodesic` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:127` at `2341bde`.

## Open issues

- [note] The proof by accumulating meetings bypasses the separate self-crossing lemma.

## Review log
