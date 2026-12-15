---
id: GE-X-morse-RadialContraction
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting_aux"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Projection, GE-X-morse-SegmentMap]
proof_inputs: [GE-X-morse-FourPoint, GE-X-morse-ProjectionBounds, GE-X-morse-Quasiconvex, GE-X-morse-QuasiconvexThickening, GE-X-morse-ThickProjection]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.radialContraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.RadialContraction
lean_fingerprint: n1:00000000f0473fc9
provider_target: GrassmannianYangyang.Library.Hyperbolic.radialContraction
provider_module: GrassmannianYangyang.Library.Hyperbolic.RadialContraction
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-RadialContraction: Contraction at equal depth along projection segments

## Statement

Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting_aux. Equal-radius points on two projection fibers are at most 5η apart. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L488).

```lean
theorem radialContraction {X : Type*} [MetricSpace X] {δ η C M : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ ≤ η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ x y px py : X} (hG : SegmentBetween G g₀ g₁)
    (hx : IsProjection G x px) (hy : IsProjection G y py)
    {c d : ℝ → X} (hc : SegmentMap c px x) (hd : SegmentMap d py y)
    (hxy : dist x y ≤ 10 * η + C) (hM : 15 * η / 2 ≤ M)
    (hMx : M + 5 * η + C / 2 ≤ dist px x) (hMy : M + 5 * η + C / 2 ≤ dist py y) :
    dist (c M) (d M) ≤ 5 * η
```

## Conventions

G is a specified segment with endpoint witnesses g₀,g₁. Both radial maps are specified; the conclusion holds for any such choices.

## Proof

Outline. Bound the distance between the projections, use product inequalities along both lifted radial segments, and apply the four-point inequality to their points of common depth.

### Step 1: Bound the separation of the two projections

Justification: The given target segment is zero-quasiconvex. Apply ProjectionBounds with zero quasiconvex constant to the given nearest points. The larger-distance branch is at most $10\delta-2M$ since the two depths sum to at least $2M+10\eta+C$ and $d(x,y)\le10\eta+C$. As $M\ge15\eta/2$ and $\delta\le\eta$, both branches are at most $5\eta$. Hence $d(p_x,p_y)\le5\eta\le2M-10\eta$.

### Step 2: Bound products at each of the two basepoints

Justification: Put $x'=c(M)$, $y'=d(M)$. The parameter and depth hypotheses put both points on their chosen radial segments, and $d(p_x,x')=d(p_y,y')=M$. The projections $p_x,p_y$ remain nearest to $G$ from their respective radial points, by ThickProjection at radius zero. The segment additivity gives $(x',x)_{p_x}=(y,y')_{p_y}=M$. At base $p_y$, the two distances to $x',x$ are at least their distances to $p_x$ by nearest-point minimality. Therefore $(x',x)_{p_y}\ge M$. Exchanging the roles gives $(y,y')_{p_x}\ge M$. The two original depths minus $d(x,y)$ sum to at least $2M$. Using nearest-point minimality to replace one of these distances in each case gives $(x,y)_{p_x}\ge M$ and $(x,y)_{p_y}\ge M$.

### Step 3: Apply the product inequality twice and the four-point inequality once

Justification: At each basepoint apply the product inequality twice along $x',x,y,y'$. The resulting lower bound for $(x',y')$ is $M-2\delta\ge M-2\eta$. Expanding at $p_x$ and at $p_y$ and using the radial depths gives
$d(p_x,y')\ge M-4\eta+d(x',y')$ and $d(p_y,x')\ge M-4\eta+d(x',y')$.
Write $R=d(x',y')$. Apply FourPoint to the sum of these crossed distances. After bounding its error by $2\eta$ and subtracting it, we get $2M-10\eta+2R\le\max(d(p_x,p_y)+R,2M)$. If the first branch gives the maximum, Step 1 implies $R\le0$. In the other branch $2R\le10\eta$. Both give $R\le5\eta$. [AFP Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting_aux](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L488).

## Lean correspondence

The library provider follows Sébastien Gouëzel's AFP proof and supports the quantitative Morse bound of Gouëzel–Shchur. The first step uses [QuasiconvexThickening](GE-X-morse-QuasiconvexThickening.md) and [ProjectionBounds](GE-X-morse-ProjectionBounds.md) to bound the separation directly by $2M-10\eta$. The second step uses the parameter identities of [SegmentMap](GE-X-morse-SegmentMap.md) and [ThickProjection](GE-X-morse-ThickProjection.md) at radius zero to bound each adjacent product from either projection basepoint. The last step combines these products using the defining product inequality and applies [FourPoint](GE-X-morse-FourPoint.md) to the crossed distances. The closed intervals and weak inequalities allow zero radius and either branch in a tie. [AFP proof](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L488-L615), [Gouëzel–Shchur](https://arxiv.org/abs/1810.04579).

## Open issues

- [note] The frozen theorem calls the library provider directly. Scoped integration passed with no external assumptions.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_2d89ce08c118 | scope: expansion | verdict: pass | campaign/reviews/lead-10-morse-contraction-expansion-review.md
- 2026-12-14 | reviewer: ctx_58a0ec6de3b3 | scope: acceptance | verdict: pass | campaign/reviews/lead-23-radial-contraction-acceptance-v1.md
