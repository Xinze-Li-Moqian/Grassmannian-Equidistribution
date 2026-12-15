---
id: GE-X-morse-DyadicContraction
kind: lemma
status: formalized
source: "Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting, local Main"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Projection]
proof_inputs: [GE-X-morse-ProjectionBounds, GE-X-morse-Quasiconvex, GE-X-morse-QuasiconvexThickening, GE-X-morse-RadialContraction, GE-X-morse-SegmentMap, GE-X-morse-ThickProjection]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.dyadicContraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.DyadicContraction
lean_fingerprint: n1:000000006d6d6ff2
provider_target: GrassmannianYangyang.Library.Hyperbolic.dyadicContraction
provider_module: GrassmannianYangyang.Library.Hyperbolic.DyadicContraction
layer: library
---

# GE-X-morse-DyadicContraction: Projection contraction for dyadic chains

## Statement

Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting, local Main. Control projection endpoints of a chain with 2^k links. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L629).

```lean
theorem dyadicContraction {X : Type*} [MetricSpace X] {δ η C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁)
    (k : ℕ) (g p : ℕ → X)
    (hp : ∀ i : ℕ, i ≤ 2 ^ k → IsProjection G (g i) (p i))
    (hfar : ∀ i : ℕ, i ≤ 2 ^ k → 5 * η * (k : ℝ) + 15 * η / 2 + C / 2 ≤ dist (p i) (g i))
    (hstep : ∀ i : ℕ, i < 2 ^ k → dist (g i) (g (i + 1)) ≤ 10 * η + C) :
    dist (p 0) (p (2 ^ k)) ≤ 5 * δ
```

## Conventions

There are exactly 2^k links, so the indexed points range from 0 through 2^k inclusive. The term 5ηk occurs in real arithmetic.

## Proof

Outline. Induct on the number of dyadic scales. Move each point toward its projection to remove one scale, then retain every other point.

### Step 1: Treat a chain with one link

Justification: For $k=0$, regard the given segment as zero-quasiconvex and apply the maximum estimate of ProjectionBounds at the two nearest points. Their individual depths are at least $15\eta/2+C/2$, and their image distance is at most $10\eta+C$. The second branch is therefore at most $10\delta-5\eta\le5\delta$, and the first branch is $5\delta$.

### Step 2: Move consecutive points to a common radial distance

Justification: For $k+1$, choose a segment from $p_i$ to $g_i$ for each chain point. Let $h_i$ be the point at distance $M=5\eta k+15\eta/2$ along it. This is an allowed parameter and RadialContraction bounds the distance between any consecutive $h_i,h_{i+1}$ by $5\eta$, because each original depth is at least $M+5\eta+C/2$. Each $p_i$ is still a nearest point to the original segment from $h_i$, either by the usual projection property along a segment toward a nearest point or by ThickProjection with radius zero.

### Step 3: Keep even indices and use the induction hypothesis

Justification: Use the chain $j\mapsto h_{2j}$ and projections $j\mapsto p_{2j}$ for $0\le j\le2^k$. Its successive distances are at most $10\eta$ by the triangle inequality through the intervening odd point. Its depths are exactly $M$. The induction hypothesis with additive parameter zero therefore gives projected endpoint distance at most $5\delta$. The endpoints of the retained chain have projections $p_0$ and $p_{2^{k+1}}$, so the bound is the desired one. [AFP Morse_Gromov_Theorem.thy, local Main in geodesic_projection_exp_contracting](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L659).

## Lean correspondence

The library provider `GrassmannianYangyang.Library.Hyperbolic.dyadicContraction` in `GrassmannianYangyang.Library.Hyperbolic.DyadicContraction` proves the frozen theorem `GrassmannianYangyang.Hyperbolic.dyadicContraction` by induction on `k` generalizing `C`, `g`, and `p`. The base case (`k = 0`) implements Step 1 using `GrassmannianYangyang.Hyperbolic.quasiconvexThickening` ([QuasiconvexThickening](GE-X-morse-QuasiconvexThickening.md)) and `GrassmannianYangyang.Hyperbolic.projectionBounds` ([ProjectionBounds](GE-X-morse-ProjectionBounds.md)). The inductive step (`k + 1`) implements Steps 2 and 3 using `GrassmannianYangyang.Hyperbolic.radialContraction` ([RadialContraction](GE-X-morse-RadialContraction.md)), `GrassmannianYangyang.Hyperbolic.thickProjection` ([ThickProjection](GE-X-morse-ThickProjection.md)) at radius `0` (via the private lemma identifying the radius-`0` closed-ball union with `G`), `GrassmannianYangyang.Hyperbolic.SegmentMap` ([SegmentMap](GE-X-morse-SegmentMap.md)), and the triangle inequality on even indices with additive constant `0`.

## Open issues

- [note] The independent statement review and freeze are complete.
- [note] Required `proof_inputs` edges detected by `check_blueprint.py --lean`: `[GE-X-morse-ProjectionBounds, GE-X-morse-Quasiconvex, GE-X-morse-QuasiconvexThickening, GE-X-morse-RadialContraction, GE-X-morse-SegmentMap, GE-X-morse-ThickProjection]`. Proof inputs `GE-X-morse-RadialContraction` and `GE-X-morse-QuasiconvexThickening` are currently `statement-frozen` while being proved in parallel; this provider compiles cleanly against their frozen statements and awaits their linking before final integration.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
