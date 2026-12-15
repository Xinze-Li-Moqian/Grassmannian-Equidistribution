---
id: GE-X-morse-ProjectionBounds
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, dist_along_quasiconvex and both proj_along_quasiconvex_contraction lemmas"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Quasiconvex, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.projectionBounds
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds
lean_fingerprint: n1:00000000adb520ae
---

# GE-X-morse-ProjectionBounds: Additive bounds for quasiconvex projections

## Statement

Morse_Gromov_Theorem.thy, dist_along_quasiconvex and both proj_along_quasiconvex_contraction lemmas. Additive and max bounds. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L139).

```lean
theorem projectionBounds {X : Type*} [MetricSpace X] {δ K : ℝ}
    (hδ : ProductBound X δ) {G : Set X} (hG : IsQuasiconvex K G)
    {x y px py : X} (hx : IsProjection G x px) (hy : IsProjection G y py) :
    (∀ q : X, q ∈ G → dist x px + dist px q ≤ dist x q + 4 * δ + 2 * K) ∧
    (dist px py ≤ dist x y + 4 * δ + 2 * K) ∧
    (dist px py ≤ max (5 * δ + 2 * K)
      (dist x y - dist x px - dist y py + 10 * δ + 4 * K))
```

## Conventions

The set G can be arbitrary. Only the listed nearest points are assumed to exist. The two projections are taken to the same quasiconvex set.

## Proof

Outline. A triangle-side point gives the additive estimate for going through a nearest point. Apply that estimate to one or both endpoints to obtain the two projection bounds.

### Step 1: Bound the route through a projection

Justification: For $q\in G$ choose the quasiconvex witness side from $p_x$ to $q$. TriangleSide gives a point $m$ on it with $d(x,m)\le(p_x,q)_x+2\delta$. As $d(m,G)\le K$ and $d(x,G)=d(x,p_x)$, the triangle inequality with infimum distance gives $d(x,p_x)\le d(x,m)+K$. Expand the Gromov product and rearrange to obtain $d(x,p_x)+d(p_x,q)\le d(x,q)+4\delta+2K$.

### Step 2: Obtain the additive estimate

Justification: If $d(y,p_y)\le d(x,p_x)$, use Step 1 with $q=p_y$ and $d(x,p_y)\le d(x,y)+d(y,p_y)$. Subtract $d(x,p_x)$ to get the additive projection bound. If the two depth inequalities are ordered the other way, exchange the two points.

### Step 3: Obtain the maximum estimate

Justification: Apply Step 1 at $x$ with $q=p_y$ and at $y$ with $q=p_x$, and add. FourPoint bounds the cross sum $d(x,p_y)+d(y,p_x)$ by $2\delta$ plus the maximum of $d(x,y)+d(p_x,p_y)$ and $d(x,p_x)+d(y,p_y)$. After adding back the two errors and rearranging, the first maximum branch gives projected gap at most $d(x,y)-d(x,p_x)-d(y,p_y)+10\delta+4K$. The second branch gives projected gap at most $5\delta+2K$. [AFP Morse_Gromov_Theorem.thy, dist_along_quasiconvex and both projection contractions](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L139).

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 175 Lean lines. Planned dependencies are [Quasiconvex](GE-X-morse-Quasiconvex.md), [TriangleSide](GE-X-morse-TriangleSide.md), [SegmentGeometry](GE-X-morse-SegmentGeometry.md), [FourPoint](GE-X-morse-FourPoint.md), [Projection](GE-X-morse-Projection.md).

## Open issues

- [note] The statement is frozen and the provider proof remains open.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
