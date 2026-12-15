---
id: GE-X-morse-ProjectionBounds
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, dist_along_quasiconvex and both proj_along_quasiconvex_contraction lemmas"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Quasiconvex, GE-X-morse-Projection]
proof_inputs: [GE-X-morse-FourPoint, GE-X-morse-SegmentBetween, GE-X-morse-SegmentMap, GE-X-morse-TriangleSide]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.projectionBounds
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds
lean_fingerprint: n1:00000000adb520ae
provider_target: GrassmannianYangyang.Library.Hyperbolic.projectionBounds
provider_module: GrassmannianYangyang.Library.Hyperbolic.ProjectionBounds
layer: library
audited_by: 20261215T0519Z-ddfa5701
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

Justification: For $q\in G$, quasiconvexity supplies a side from $p_x$ to $q$ and bounds its points' infimum distances to $G$ by $K$. In its unit-speed parametrization $c$, the point $m=c((x,q)_{p_x})$ belongs to the side since $0\le (x,q)_{p_x}\le d(p_x,q)$. TriangleSide bounds $d(x,m)$ by $(p_x,q)_x+2\delta$. The projection equality and the triangle inequality for infimum distance give $d(x,p_x)=d(x,G)\le d(m,G)+d(x,m)\le K+(p_x,q)_x+2\delta$. Expanding $2(p_x,q)_x=d(x,p_x)+d(x,q)-d(p_x,q)$ gives $d(x,p_x)+d(p_x,q)\le d(x,q)+4\delta+2K$. In the AFP proof, a nearest point on the witness side and approximation within $G$ establish the same inequalities. [AFP Morse_Gromov_Theorem.thy, lines 139–170](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L139)

### Step 2: Obtain the additive estimate

Justification: If $d(y,p_y)\le d(x,p_x)$, use Step 1 with $q=p_y$ and $d(x,p_y)\le d(x,y)+d(y,p_y)$. Subtract $d(x,p_x)$ to get the additive projection bound. In the other case, use Step 1 at $y$ with $q=p_x$ and $d(y,p_x)\le d(y,x)+d(x,p_x)$. The symmetry of distance gives the same bound. [AFP Morse_Gromov_Theorem.thy, lines 209–227](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L209)

### Step 3: Obtain the maximum estimate

Justification: Apply Step 1 at $x$ with $q=p_y$ and at $y$ with $q=p_x$, and add. FourPoint applied to $(x,y,p_y,p_x)$ bounds the cross sum $d(x,p_y)+d(y,p_x)$ by $2\delta$ plus the maximum of $d(x,y)+d(p_x,p_y)$ and $d(x,p_x)+d(y,p_y)$. Combining the inequalities bounds $d(x,p_x)+d(y,p_y)+2d(p_x,p_y)$ by that maximum plus $10\delta+4K$. If the first expression is maximal, cancel one projected distance and subtract both depths. If the second is maximal, cancel the two depths and divide by two. These are the two alternatives in the desired bound. [AFP Morse_Gromov_Theorem.thy, lines 177–205](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L177)

## Lean correspondence

The library provider is `GrassmannianYangyang.Library.Hyperbolic.projectionBounds`. Its local route estimate takes the explicit center from [TriangleSide](GE-X-morse-TriangleSide.md) on a [SegmentBetween](GE-X-morse-SegmentBetween.md) witness. It then uses Mathlib's infimum-distance triangle inequality. The two projection estimates apply the route inequality at both points and use [FourPoint](GE-X-morse-FourPoint.md) for the cross sum.

## Open issues

- [filled] The explicit triangle-side center and the infimum-distance triangle inequality give the route bound for arbitrary $G$ with the supplied projections.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
- 2026-12-14 | reviewer: ctx_0a79d2c97d45 | scope: acceptance | verdict: pass | campaign/reviews/lead-22-projection-bounds-acceptance.md
