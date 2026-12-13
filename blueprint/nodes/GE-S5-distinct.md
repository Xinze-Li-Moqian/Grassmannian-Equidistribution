---
id: GE-S5-distinct
kind: step
status: statement-frozen
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:218-224"
package: selection
statement_inputs: [GE-D1-sym, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-orbit, GE-D1-reverse, GE-D1-sphere, GE-D1-region, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.distinctOrbitImages
lean_module: GrassmannianYangyang.Frozen.Paper.DistinctOrbitImages
lean_fingerprint: n1:00000000078457ea
---

# GE-S5-distinct: Extract distinct geometric images

## Statement

From any sequence converging individually to Liouville, extract one with injective base traces. A trace misses an open set of positive area, so Portmanteau precludes infinitely many repeats.

Every sequence of individual orbit probabilities converging to m_g has a subsequence with pairwise distinct geometric images.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-base](GE-D1-base.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Each previously selected image is compact and has zero area, hence its lift has Liouville mass zero. By the closed-set weak convergence bound a finite union of such lifts eventually has mass less than one. Choose the next index beyond that cutoff.

The source argument is located at paper/sections/05-selection.tex:218-224.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.distinct_subsequence` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:68` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.trace_ne_univ` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.base_orbit_zero` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:55` at `836d63c`.

## Open issues

- [note] Taking primitive representatives is optional for the stated conclusion. The paper also mentions singularity, stronger than the open-complement argument.

## Review log
- 2026-12-13 | reviewer: ctx_53f28653138d | scope: statement | verdict: pass | campaign/reviews/selection-statement-v1.md
