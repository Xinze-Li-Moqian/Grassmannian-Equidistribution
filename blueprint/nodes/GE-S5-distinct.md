---
id: GE-S5-distinct
kind: step
status: scaffold
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:218-224"
package: selection
statement_inputs: [GE-D1-sym, GE-D1-liouville, GE-D1-base, GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-distinct: Extract distinct geometric images

## Statement

From any sequence converging individually to Liouville, extract one with injective base traces. A trace misses an open set of positive area, so Portmanteau precludes infinitely many repeats.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-base](GE-D1-base.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. The source argument is located at paper/sections/05-selection.tex:218-224. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.distinct_subsequence` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:68` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.trace_ne_univ` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.base_orbit_zero` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:55` at `836d63c`.

## Open issues

- [note] Taking primitive representatives is optional for the stated conclusion. The paper also mentions singularity, stronger than the open-complement argument.

## Review log
