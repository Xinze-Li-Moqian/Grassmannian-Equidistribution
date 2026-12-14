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

Outline. Minimize the times of projected minimizing segments, then rule out a corner at the seam. This implements paper/sections/05-selection.tex:33–39 using the compact parameter space from `SmoothMetric.exists_representative`. Rewrite its argument retaining the minimum. The comparison in `lemma51` assumes no conjugate points and cannot justify this general case.

### Step 1: Every displacement gives an admissible segment

Justification: Give the universal cover the pullback metric. It is complete because a geodesic projects to a geodesic on the compact base and the complete projected path lifts for all time. For each x upstairs, Hopf–Rinow gives a shortest segment to δx. Its length d(x,δx) is positive since a nonidentity deck transformation has no fixed point. The projection at unit speed is a geodesic with the required monodromy ([GE-D5-class](GE-D5-class.md)). Fix one such length R as an upper bound.

### Step 2: The shortest return time in the marked class is attained

Justification: For z in the compact unit sphere bundle and 0≤T≤R consider t↦πφ_{tT}z on [0,1]. This family is jointly continuous. The condition that a lift joins x to δx for some x is closed here. Indeed, a uniform limit of loops is a loop, and uniformly close loops are freely homotopic by the unique short joining segments inside the positive injectivity radius. Lift this homotopy starting with the marked lift. The two endpoint paths over the same base path continue to differ by δ by path lifting uniqueness. Thus the allowable pairs form a nonempty compact set, as in `UnitTangent.minimal_segment`. Minimize T there. A constant path has trivial monodromy, so T>0. Step 1 gives T≤d(y,δy) for every y, including displacements larger than R.

### Step 3: The same time bounds all piecewise C¹ competitors

Justification: Lift each competitor using its given monodromy. Length is unchanged by local isometry, by subdivision into evenly covered chart intervals. Its length is at least the distance between its endpoints y and δy, hence at least T. Apply the order-preserving map ENNReal.ofReal for the frozen inequality. The chosen projected unit segment has length T, so it realizes this lower bound.

### Step 4: The projected unit segment closes with matching velocity

Justification: If the final and initial velocities disagree, a short subarc across the seam is broken in a strongly convex normal ball. Replace it by the unique minimizing chord. Equality of lengths would force the broken path to be a single smooth minimizing geodesic, so this strictly shortens it. The replacement stays freely homotopic inside the ball, including after any cyclic change of starting point, contradicting Step 3. This is the argument of `UnitTangent.minimal_no_corner`. Equality of the base point and velocity gives φ_T z=z. Unit speed excludes stationarity. Bundle z and T as the marked orbit with its original monodromy, retaining T even for a power.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.exists_representative` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Existence.lean:28` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.minimal_no_corner` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Corner.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.minimal_segment` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Minimum.lean:33` at `836d63c`.

## Open issues

- [note] The paper uses compactness of loops. The library realizes a shortest displacement instead.

## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
