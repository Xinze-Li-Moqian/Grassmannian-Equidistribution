---
id: GE-X-morse-SegmentExpContraction
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Projection]
proof_inputs: [GE-X-morse-DyadicContraction, GE-X-morse-SegmentGeometry]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.segmentExpContraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.SegmentExpContraction
lean_fingerprint: n1:0000000097dc49ed
provider_target: GrassmannianYangyang.Hyperbolic.Provider.segmentExpContraction
provider_module: GrassmannianYangyang.Library.Hyperbolic.SegmentExpContraction
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-SegmentExpContraction: Exponential contraction of segment projections

## Statement

Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting. Partition into equal subintervals and use dyadic blocks, retaining the sharp 5δ branch. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L629).

```lean
theorem segmentExpContraction {X : Type*} [MetricSpace X] {δ η a b L C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hab : a ≤ b) (hL : 0 ≤ L) (hC : 0 ≤ C) (hD : 15 * η / 2 + C / 2 ≤ D)
    {G : Set X} {g₀ g₁ pa pb : X} (hG : SegmentBetween G g₀ g₁)
    {f : ℝ → X} (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s-t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G) :
    dist pa pb ≤ max (5 * δ)
      (4 * Real.exp (Real.log 2 / 2) * L * (b-a) *
        Real.exp (-(D - C / 2) * Real.log 2 / (5 * η)))
```

## Conventions

The path hypothesis is only an upper quasi-geodesic estimate. The lower distance to the specified segment holds everywhere on the interval.

## Proof

Outline. Choose the maximum usable dyadic depth from the lower distance bound. Sample the path on an equal partition and apply DyadicContraction to one block or to a sequence of equal blocks.

### Step 1: Choose the block length allowed by the depth

Justification: Put $T=\lambda(b-a)$, $A=T/(10\eta)$ and $R=(D-C/2)/(5\eta)$. The assumptions give $\eta>0$ and $R\ge3/2$. Set $k=\lfloor R-3/2\rfloor_+$ and $m=2^k$. The floor gives $5\eta k+15\eta/2+C/2\le D$ and $R-5/2<k$. Thus any chain of $m$ links with the required step size and whose points lie on the given path meets the depth hypotheses of DyadicContraction.

### Step 2: Sample the parameter interval and keep the specified end projections

Justification: For any positive integer $H$ with $A\le H$, take parameters $t_j=a+(b-a)j/H$ for $0\le j\le H$. The endpoints are $a,b$, all parameters lie in $[a,b]$ and adjacent image distances are at most $T/H+C\le10\eta+C$. The segment is compact and nonempty, so choose projections for all sampled points, taking the already given projections at indices $0$ and $H$. Their distances realize the infimum and therefore are at least $D$. Even when the original interval is a point, $H>0$ permits the two endpoint choices at distinct indices.

### Step 3: Bound the projection gap in the short and long cases

Justification: If $A\le m$, take $H=m$ and one dyadic block, giving the $5\delta$ branch. If $m<A$, take $n$ with $2^n\le A<2^{n+1}$ and put $N=n+1$, $H=2^N$. The powers satisfy $k<N$ and $A\le H\le2A$. Split the $H$ links into $B=2^{N-k}$ consecutive blocks of $m$ links, since $mB=H$. Apply DyadicContraction to each block, reindexing from its initial vertex, and sum the projected distances through the block endpoints. The result is at most $5\delta B\le5\eta B\le T/m$. The pinned partition report identifies the exact natural-power rounding and triangle-sum declarations.

### Step 4: Rewrite the long-case factor

Justification: From $R-5/2<k$ and $\log 2>0$ we obtain $-k\log 2\le(5/2-R)\log 2$. Exponentiating yields $1/2^k\le4\exp((\log 2)/2)\exp(-(D-C/2)\log 2/(5\eta))$. Multiply by $T\ge0$ to get the second branch. The two cases give the stated maximum without any lower quasi-geodesic inequality. [AFP Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L629).

## Lean correspondence

The provider `GrassmannianYangyang.Hyperbolic.Provider.segmentExpContraction` uses compactness from [SegmentGeometry](GE-X-morse-SegmentGeometry.md) to sample projections while retaining the prescribed endpoints. It applies [DyadicContraction](GE-X-morse-DyadicContraction.md) on successive blocks, then bounds the reciprocal block length in terms of depth.

## Open issues

- [note] The frozen theorem calls the library provider directly.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_2d89ce08c118 | scope: expansion | verdict: pass | campaign/reviews/lead-10-morse-contraction-expansion-review.md
- 2026-12-14 | reviewer: ctx_cd119bdcbf91 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-exponential-acceptance.md
