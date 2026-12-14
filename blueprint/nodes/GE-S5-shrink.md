---
id: GE-S5-shrink
kind: step
status: statement-frozen
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:41-48"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region, GE-D5-conformal, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: [GE-L5.1]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.sameTrace
lean_module: GrassmannianYangyang.Frozen.Paper.SameTrace
lean_fingerprint: n1:00000000d99eae59
---

# GE-S5-shrink: Coincidence of traces

## Statement

At a metric in O two representatives have equal periods and traces. A nonnegative bump away from the second trace would shorten the first in the same class while preserving the second.

Both representatives are unit-speed and belong to the same nontrivial free class.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Compare marked lengths twice and shrink a short piece of a putative excess trace (paper/sections/05-selection.tex:41–48). Adapt `SmoothMetric.same_period`, `SmoothMetric.conformal_same_orbit`, `SmoothMetric.traversal_lt_of_shrink` and `SmoothMetric.trace_subset` to the unoriented class.

### Step 1: Orient competitors consistently and compare periods

Justification: Let c and d be the traversals of γ and β, with periods T and S. These smooth loops on [0,1] have constant speeds T and S because their times are sT and sS. Each monodromy is δ or δ⁻¹. When comparing with γ, reverse d by s↦1−s if necessary. A lift from y to αy reverses to a lift from αy to y with deck element α⁻¹, and reversing preserves length by substitution. Thus [GE-L5.1](GE-L5.1.md) at g∈N bounds T by S. Interchange the roles, reversing the competitor as needed, to obtain S≤T. In both uses compare finite extended lengths via ENNReal.ofReal on nonnegative reals. Set L=T=S.

### Step 2: Separate an excess point from the other full trace

Justification: By the marked return, both traversals are 1-periodic, so each range over ℝ equals its compact image of [0,1]. Suppose c meets the complement of the range of d. This is an open set. Choose a smooth nonnegative function f supported in a relatively compact coordinate ball in this complement and positive at such a point, using a Euclidean bump extended by zero. Then f vanishes on an open neighborhood of the entire second trace. By continuity and periodicity there is a closed subinterval of (0,1) of positive length on which f∘c≥b for some b>0, even if the original point was a seam point.

### Step 3: The changed metric retains the second marked orbit

Justification: Take h=exp(−2εf)g. All chart derivatives converge on compact subsets to those of g as ε→0, so smooth openness of O allows a sufficiently small ε>0 with h∈O⊆N. On the open neighborhood from Step 2 the two metrics and connections agree. The entire second unit-speed trajectory therefore solves the h-geodesic equation with unchanged velocity. Its initial vector is h-unit and uniqueness gives the same projected curve and velocity at all times, including the marked return at L. This defines an h-marked orbit with traversal d and the same deck element.

### Step 4: The first traversal is a strictly shorter competitor

Justification: The smooth path c is still a competitor, since its lift and monodromy are independent of the metric. Its h-length is L∫₀¹exp(−ε f(c(s))) ds. The factor is at most one everywhere and at most exp(−ε b)<1 on the interval from Step 2. Since L>0 the length is strictly below L. Reverse c if the second orbit has the opposite marking. [GE-L5.1](GE-L5.1.md) at h now forces this same length to be at least L, a contradiction. This proves range c⊆range d. Interchanging the marks proves the reverse inclusion, giving the asserted pair of equalities without replacing either period by a primitive one.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.trace_subset` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Trace.lean:59` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.traversal_lt_of_shrink` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Trace.lean:39` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.conformal_same_orbit` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:29` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.same_period` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:69` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_a222261f9c01 | scope: statement | verdict: pass | campaign/reviews/geodesics-bridges-statement-v1.md
