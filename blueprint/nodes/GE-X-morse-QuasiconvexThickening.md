---
id: GE-X-morse-QuasiconvexThickening
kind: lemma
status: formalized
source: "Morse_Gromov_Theorem.thy, quasiconvex_of_geodesic and quasiconvex_thickening"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Quasiconvex]
proof_inputs: [GE-X-morse-SegmentGeometry, GE-X-morse-SegmentMap, GE-X-morse-ThinPolygons]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.quasiconvexThickening
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexThickening
lean_fingerprint: n1:00000000fc440042
provider_target: GrassmannianYangyang.Library.Hyperbolic.quasiconvexThickening
provider_module: GrassmannianYangyang.Library.Hyperbolic.QuasiconvexThickening
layer: library
---

# GE-X-morse-QuasiconvexThickening: Quasiconvexity of segments and their thickenings

## Statement

Morse_Gromov_Theorem.thy, quasiconvex_of_geodesic and quasiconvex_thickening. Zero for a segment, loss 8δ for the union of closed balls. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L41).

```lean
theorem quasiconvexThickening {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y : X, ∀ G : Set X, SegmentBetween G x y → IsQuasiconvex 0 G) ∧
    (∀ K r : ℝ, ∀ G : Set X, IsQuasiconvex K G → 0 ≤ r →
      IsQuasiconvex (K + 8 * δ) (⋃ g ∈ G, Metric.closedBall g r))
```

## Conventions

Use exactly the union of closed balls, including radius zero. The first conclusion holds for a segment with the supplied endpoints.

## Proof

Outline. A segment contains its subsegments. For the thickening of a quasiconvex set, compare a segment between thickened points to the two radial sides and a quasiconvex witness segment.

### Step 1: Prove zero quasiconvexity of the specified segment

Justification: If both points lie on a supplied segment, SegmentGeometry gives a subsegment joining them contained in that segment. Every point of the subsegment has distance zero to the original segment, which gives zero quasiconvexity.

### Step 2: Construct a quadrilateral for two thickened points

Justification: The radius $K+8\delta$ is nonnegative because both $K$ and $\delta$ are. Let $y,z$ lie in the union $V$ of closed radius-$r$ balls centered in $G$. Choose centers $p,q\in G$ with $d(y,p),d(z,q)\le r$. Quasiconvexity gives a witness side $[p,q]$ whose points have infimum distance at most $K$ to $G$. By ambient geodesicity choose sides from $y$ to $p$, $q$ to $z$, and $y$ to $z$. For an oriented segment of length $L$, the distance of the point at parameter $s\in[0,L]$ to its first endpoint is $s$, and its distance to the second is $L-s$. Both are at most $L$. Hence the side from $y$ to $p$ is in the ball about $p$ and the side from $q$ to $z$ is in the ball about $q$. This argument also covers coincident endpoints.

### Step 3: Use thinness to verify the chosen side

Justification: For any point $w$ on $[y,z]$, ThinPolygons bounds its infimum distance to the union of the three other sides by $8\delta$. SegmentGeometry makes each side compact and puts $y$ in the first side. The union therefore has a nearest point $u$ with $d(w,u)\le8\delta$. If $u$ lies on a radial side, its distance to $V$ is zero. If it lies on the middle side, its infimum distance to $V$ is at most its distance to $G$, which is at most $K$. Here $G$ is nonempty because it contains $p$, and $G\subseteq V$ since each center belongs to its own ball for $r\ge0$. The infimum-distance triangle inequality gives $d(w,V)\le d(u,V)+d(w,u)\le K+8\delta$. If $G$ is empty the endpoint conditions are vacuous. [AFP Morse_Gromov_Theorem.thy, quasiconvex_of_geodesic and quasiconvex_thickening](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L41).

## Lean correspondence

The reusable provider `GrassmannianYangyang.Library.Hyperbolic.quasiconvexThickening` uses the frozen [ThinPolygons](GE-X-morse-ThinPolygons.md) and [SegmentGeometry](GE-X-morse-SegmentGeometry.md) lemmas. It reads the unit-speed identity from [SegmentMap](GE-X-morse-SegmentMap.md) to bound both endpoint distances on the radial sides.

## Open issues

- [filled] The other three sides form a compact nonempty union, so the witness attaining the infimum distance does not require a proper ambient space. Infimum-distance monotonicity uses the selected center to witness nonemptiness of the original set.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
