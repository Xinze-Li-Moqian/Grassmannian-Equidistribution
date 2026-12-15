---
id: GE-X-morse-QuasiconvexThickening
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, quasiconvex_of_geodesic and quasiconvex_thickening"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Quasiconvex]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.quasiconvexThickening
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexThickening
lean_fingerprint: n1:00000000fc440042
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

Justification: Let $y,z$ lie in the union $V$ of closed radius-$r$ balls centered in $G$. Choose centers $p,q\in G$ within radius $r$ of $y,z$. Quasiconvexity gives a witness side $[p,q]$ whose points have infimum distance at most $K$ to $G$. By ambient geodesicity choose sides from $y$ to $p$, $q$ to $z$, and $y$ to $z$. Every point of the first or second radial side lies within $r$ of its center, by the segment coordinate identity, so these sides are contained in $V$.

### Step 3: Use thinness to verify the chosen side

Justification: For any point $w$ on $[y,z]$, ThinPolygons bounds its distance to the union of the three other sides by $8\delta$. Those sides are compact and their union is nonempty, so there is a nearest point realizing the bound. A point on a radial side belongs to $V$. A point on the middle side has infimum distance at most $K$ to $V$, because $G\subseteq V$ for $r\ge0$. The triangle inequality with infimum distance yields $d(w,V)\le8\delta+K$ in either case. [AFP Morse_Gromov_Theorem.thy, quasiconvex_of_geodesic and quasiconvex_thickening](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L41).

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 170 Lean lines. Planned dependencies are [Quasiconvex](GE-X-morse-Quasiconvex.md), [ThinPolygons](GE-X-morse-ThinPolygons.md), [SegmentGeometry](GE-X-morse-SegmentGeometry.md).

## Open issues

- [note] The statement is frozen and the provider proof remains open.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
