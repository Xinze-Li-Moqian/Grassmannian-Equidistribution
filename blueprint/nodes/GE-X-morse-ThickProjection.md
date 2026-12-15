---
id: GE-X-morse-ThickProjection
kind: lemma
status: audited
source: "Isometries.thy, proj_set_geodesic_same_basepoint and proj_set_thickening'"
package: literature
statement_inputs: [GE-X-morse-SegmentMap, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.thickProjection
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ThickProjection
lean_fingerprint: n1:000000000c4ce4c8
provider_target: GrassmannianYangyang.Hyperbolic.Provider.thickProjection
provider_module: GrassmannianYangyang.Library.Hyperbolic.ThickProjection
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-ThickProjection: Projections onto closed-ball thickenings

## Statement

Isometries.thy, proj_set_geodesic_same_basepoint and proj_set_thickening'. Projection from a later point on the same radial segment. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L840).

```lean
theorem thickProjection {X : Type*} [MetricSpace X] {G : Set X} {x p : X}
    (hp : IsProjection G x p) {c : ℝ → X} (hc : SegmentMap c p x)
    {D E : ℝ} (hD : 0 ≤ D) (hDE : D ≤ E) (hE : E ≤ dist p x) :
    IsProjection (⋃ g ∈ G, Metric.closedBall g D) (c E) (c D) ∧
      Metric.infDist (c E) (⋃ g ∈ G, Metric.closedBall g D) = E - D
```

## Conventions

The closed-ball thickening is the union over all centers in G. The width restriction keeps both points on the specified segment. The choice of radial segment is arbitrary.

## Proof

Outline. Use the distance identities on the supplied radial segment to transfer the
nearest-point bound at the endpoint. Subtract the ball radius and realize the resulting
bound at the point of parameter D. The two triangle inequalities are the estimates
behind the transfer and thickening in the AFP proof.
[AFP Isometries, projection and thickening lemmas](https://isa-afp.org/browser_info/current/AFP/Gromov_Hyperbolicity/Isometries.html)

### Step 1: The point of parameter D belongs to the thickening

Justification: Put L = d(p,x) and let T be the union of the closed balls of radius
D centered at points of G. The inequalities give 0 ≤ D ≤ E ≤ L. The definition of
[SegmentMap](GE-X-morse-SegmentMap.md) gives c(0) = p, c(L) = x, and
d(c(s),c(t)) = |s − t| for s,t in [0,L]. Thus d(c(D),p) = D and c(D) is in T,
using p ∈ G from [IsProjection](GE-X-morse-Projection.md).
The same identities give d(x,c(E)) = L − E and d(c(E),c(D)) = E − D.

### Step 2: Distance to every center at parameter E is at least E

Justification: For any g ∈ G, the projection identity
d(x,p) = infDist(x,G) gives L ≤ d(x,g). The triangle inequality yields
d(x,g) ≤ d(x,c(E)) + d(c(E),g) = L − E + d(c(E),g).
Cancel L − E to obtain E ≤ d(c(E),g). This is the triangle comparison used
by the AFP same-basepoint lemma at c(E).

### Step 3: The infimum on the thickening is E − D and is attained at c(D)

Justification: For any y ∈ T, take a center g ∈ G with d(y,g) ≤ D.
Then E ≤ d(c(E),g) ≤ d(c(E),y) + d(y,g) ≤ d(c(E),y) + D,
so E − D ≤ d(c(E),y). Since c(D) ∈ T, the lower bound passes to the infimum
over the nonempty set T. Evaluating at c(D) gives the upper bound
infDist(c(E),T) ≤ d(c(E),c(D)) = E − D. Therefore the infimum equals
E − D, and membership and this distance equality give the projection.
All estimates are non-strict and apply also when D = E or L = 0.

## Lean correspondence

The library provider uses the frozen [SegmentMap](GE-X-morse-SegmentMap.md) and
[IsProjection](GE-X-morse-Projection.md) definitions and the two Mathlib infimum
inequalities for nonempty sets and their members. The segment parametrization gives
the distance to the projection explicitly, supplying the additional infimum
identity in the Lean statement.

## Open issues

- [filled] AFP's primed thickening lemma states projection membership. The explicit
  infimum value in the frozen Lean statement follows by evaluating the distance to
  that projection with the segment isometry, as in Step 3.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
- 2026-12-14 | reviewer: ctx_31ae6fe19173 | scope: acceptance | verdict: pass | campaign/reviews/lead-14-thick-projection-acceptance.md
