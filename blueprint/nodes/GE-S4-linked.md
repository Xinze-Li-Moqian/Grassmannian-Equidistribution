---
id: GE-S4-linked
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:91-102"
package: currents
statement_inputs: [GE-D4-intersection, GE-D1-region, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-reverse, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-diverge, GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.linkedCrossingCriterion
lean_module: GrassmannianYangyang.Frozen.Paper.LinkedCrossingCriterion
lean_fingerprint: n1:000000009235c8d9
provider_target: GrassmannianYangyang.Provider.linkedCrossingCriterion
provider_module: GrassmannianYangyang.Provider.Paper.LinkedCrossingCriterion
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-linked: Linked endpoints characterize crossings

## Statement

Distinct lifted g-lines cross transversely at most once. They cross precisely when their endpoints alternate, by separation of the disk by a simple arc.

In particular for distinct lines of the same g∈N a crossing occurs iff their unordered endpoint pairs are linked.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Minimization and uniqueness of initial data make a meeting unique and transverse. Compactify the arcs and use Jordan separation to relate that meeting to alternation on the ideal circle. This expands paper/sections/04-currents.tex:91–102.

### Step 1: Prove crossing uniqueness and transversality

Justification: Lift the unit-speed flow lines to geodesics in the pulled-back metric by the local Riemannian isometry of the projection. [GE-S4-min](GE-S4-min.md) gives distance equal to elapsed absolute time along either line. Each is therefore injective. If they met at two different points, orient the subsegments in the same direction between these points. Both lengths are their common endpoint distance. The two velocity vectors multiplied by that distance have the same image under the lifted exponential at the first point. The exponential is injective by GE-S4-min, so the unit directions at the first point coincide. Uniqueness of the geodesic initial-value problem would then identify the two complete line ranges, contrary to the assumption. Hence there is at most one crossing point and at most one pair of crossing parameters. At any meeting coincident or opposite unit directions would likewise identify the ranges, so the meeting is transverse. The differential of the local Riemannian covering is invertible, so comparison of the projected unit vectors and their reversals detects the same transversality.

### Step 2: Extend both lines to simple disk arcs

Justification: Each supplied endpoint coefficient pair is the monic quadratic whose roots are its two distinct unit circle values. The two given complex limits with those coefficients are exactly these roots. Compactify the real parameter by adjoining the two ends, for example by first identifying it with the interior of a closed interval. The prescribed limits give a continuous extension and injectivity in the interior follows from Step 1. The endpoints are distinct on the boundary and disjoint from the open-disk image, so each extended path is a simple arc. If the lines meet, [GE-S4-diverge](GE-S4-diverge.md) makes their endpoint sets disjoint.

### Step 3: Compare crossing parity with alternation

Justification: Join the first extended arc to one of the two closed circle subarcs between its endpoints. The union is a Jordan curve. The bounded and unbounded components of its complement have this curve as their common frontier, by the planar Jordan separation theorem in `TauCeti.Analysis.Complex.PlaneSeparation.JordanCurve`. Near an interior point of the chosen circle subarc, the inward side of the circle is on the bounded side of the Jordan curve: the outward side leads to infinity, and the two local sides of the arc are in different components. Near the complementary circle subarc the disk is on the unbounded side, since a neighborhood there avoids the curve and meets the exterior. Thus alternating endpoints put the two ends of the second arc on opposite sides. A connected path between these sides has a meeting with the Jordan curve. In the open disk that meeting lies on the first line.

Conversely, at a transverse meeting the second path locally changes sides of the first arc in a smooth chart of the universal cover. This local side change is topological and is preserved by the disk homeomorphism. Both Jordan components meet each neighborhood of the crossing, so these two local sides are the two global components. By Step 1 there is no other meeting. By Step 2 the ideal ends of the second path avoid the first ideal ends. They must therefore lie on opposite boundary subarcs. On unit-circle points this is exactly the negative product of determinants in the frozen linked predicate, because the two subarcs lie on opposite sides of the chord of the first pair. This proves the equivalence and the stated crossing conclusions.

## Lean correspondence

The candidate connects existence of a meeting of two distinct lifted lines to the frozen linked predicate. It states uniqueness for the two arclength parameters. At a meeting the compared vectors are at the same base point, and transversality is expressed by excluding equality with either orientation of the second unit vector.

The provider applies `GrassmannianYangyang.universalCoverMinimization` to the lifted unit-speed geodesics. At a meeting, the global exponential chart sends the two trajectories to independent lines. Its second coordinate vanishes exactly on the first trajectory and equals the centered parameter on the second. Uniqueness of a covering lift compares the projected directions in both orientations.

The coefficient identity fixes the two ideal endpoints up to order. The compactified first trajectory is a disk crosscut. The pinned Tau Ceti decomposition supplies the two connected cells and their closed hulls. The determinant sign is constant on each open boundary arc and differs between the arcs. The second trajectory approaches the cell of each of its endpoints. When it meets the first trajectory, the exponential coordinate forces its tails into different cells. When its tails lie in different cells, connectedness forces a meeting. The provider uses `GrassmannianYangyang.intersectingLinesDisjointEndpoints` at a meeting to exclude shared ideal endpoints.

The reuse map lists no original declaration for the boundary alternation criterion. The provider proves the criterion from the named project inputs and the pinned Jordan separation API.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
- 2026-12-13 | reviewer: ctx_373ec3301142 | scope: expansion | verdict: pass | campaign/reviews/currents-cutoff-and-crossing-count-expansion.md
- 2026-12-14 | reviewer: ctx_f31ad5c159d5 | scope: acceptance | verdict: pass | campaign/reviews/currents-linked-acceptance-v1.md
