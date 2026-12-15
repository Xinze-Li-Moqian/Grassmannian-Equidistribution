---
id: GE-X-morse-CylinderSearch
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Ind_k in case 2.2"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Projection]
proof_inputs: [GE-X-morse-ProjectionBounds, GE-X-morse-ProjectionFirstCrossing, GE-X-morse-Quasiconvex, GE-X-morse-QuasiconvexExpContraction, GE-X-morse-QuasiconvexThickening, GE-X-morse-SegmentExpContraction, GE-X-morse-SegmentMap, GE-X-morse-ThickProjection]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.morseCylinderSearch
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.CylinderSearch
lean_fingerprint: n1:00000000fa14ed0a
provider_target: GrassmannianYangyang.Library.Hyperbolic.morseCylinderSearch
provider_module: GrassmannianYangyang.Library.Hyperbolic.CylinderSearch
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-CylinderSearch: Separation at a finite thickening radius

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Ind_k in case 2.2. Return the lower bound on separation at one finite radius. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1624). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem morseCylinderSearch {X : Type*} [MetricSpace X] {δ η L C u l d : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hL : 1 ≤ L) (hC : 0 ≤ C) (hul : u ≤ l) (hd : 55 * η + 4 * C ≤ d)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁) {f p : ℝ → X}
    (hf : ContinuousOn f (Icc u l))
    (hup : ∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc u l → dist (f s) (f t) ≤ L * |s-t| + C)
    (hp : ∀ t : ℝ, t ∈ Icc u l → IsProjection G (f t) (p t))
    (hfar : ∀ t : ℝ, t ∈ Icc u l → d ≤ Metric.infDist (f t) G)
    (hgap : 14 * η ≤ dist (p u) (p l)) :
    ∃ k : ℕ, ∃ s t : ℝ, s ∈ Icc u t ∧ t ∈ Icc u l ∧
      Metric.infDist (f s) G ≤ ((2 : ℝ) ^ (k+2) - 1) * d ∧
      5 * η ≤ 4 * Real.exp (Real.log 2 / 2) * L * (t-s) *
        Real.exp (-((2 : ℝ) ^ k * d - C / 2 - (if k = 0 then 0 else 8 * η)) *
          Real.log 2 / (5 * η))
```

## Conventions

The path is on the oriented outer interval [u,l]. d is its positive minimum distance to H in the application. At radius (2^k−1)d, the constant K is zero for k=0 and 8η for k>0. The returned bound excludes the small-distance branch because η>δ.

## Proof

Outline. Thicken the connector by radii that grow dyadically. Each unsuccessful level produces a prefix that stays farther from the connector and whose endpoint projections still have a prescribed gap.

### Step 1: Define the projection at each radius and the prefix invariant

Justification: Put $B_k=2^k d$, $r_k=B_k-d$, $V_k=\bigcup_{p\in G}\overline B(p,r_k)$, and $K_k=0$ for $k=0$ and $8\eta$ otherwise. We have $d>0$ from the depth assumption and $\eta>\delta\ge0$. At level zero $V_0=G$, which is zero-quasiconvex. At later levels the thickening lemma gives quasiconvexity with constant $8\delta\le8\eta$. For each parameter choose a segment from its projection on $G$ to its image. When the depth in $G$ is at least $r_k$, evaluate this segment at $r_k$ to obtain $q_k$, a nearest point on $V_k$. ThickProjection gives distance to $V_k$ equal to depth in $G$ minus $r_k$. The prefix invariant is a parameter $t\in[u,l]$ with depth at least $2B_k-d$ throughout $[u,t]$ and $d(q_k(u),q_k(t))\ge14\eta+7K_k$. At $k=0$, use $t=l$ and the original depth and gap hypotheses.

### Step 2: Find a first crossing inside the prefix

Justification: The threshold $9\eta+4K_k$ lies between $4\eta+2K_k$ and the endpoint gap. Apply ProjectionFirstCrossing to $q_k$ on $[u,t]$. It gives $w\in[u,t]$ with projected distance from $q_k(u)$ between $5\eta+2K_k$ and $9\eta+4K_k$, and keeps that distance at most $9\eta+4K_k$ throughout $[u,w]$.

### Step 3: If there is a point at depth at most $4B_k-d$, obtain the exit estimate

Justification: Suppose $s\in[u,w]$ has depth at most $4B_k-d$. The gap between $q_k(s)$ and $q_k(t)$ is at least $5\eta+3K_k$ by subtracting the upper bound from Step 2 from the invariant gap. On $[s,t]$ the distance to $V_k$ is at least $B_k$. At $k=0$, apply SegmentExpContraction; for $k>0$, apply QuasiconvexExpContraction with constant $K_k=8\eta$, whose additive loss $2K_k+8\eta$ equals $3K_k$. The depth hypothesis in either case follows from $B_k\ge55\eta+4C$. After removing the additive loss, the small maximum branch $5\delta$ is strictly below $5\eta$. Hence the exponential branch supplies the exact returned separation bound together with $k,s,t$.

### Step 4: If the prefix has no such point, pass to the next radius

Justification: Otherwise every point of $[u,w]$ has depth greater than $4B_k-d=2B_{k+1}-d$. The new radius exceeds the old one by $B_k$, so each of the two new lifted endpoints is exactly $B_k$ from its corresponding old projection. ThickProjection along the same radial segment shows that the old points $q_k(u),q_k(w)$ are projections of the new points onto $V_k$. The old gap is at least $5\eta+2K_k$, which excludes the $5\delta+2K_k$ small branch of ProjectionBounds. Its other branch gives new gap at least $2B_k-5\eta-2K_k\ge70\eta=14\eta+7K_{k+1}$. Use $w$ as the new prefix endpoint. If no exit ever occurs, induction gives the invariant at every natural $k$. This forces the fixed finite depth at $u$ to exceed the unbounded sequence $2^{k+1}d-d$, a contradiction. [AFP Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1624).

## Lean correspondence

The library provider `GrassmannianYangyang.Library.Hyperbolic.morseCylinderSearch` has the frozen type. It follows Sébastien Gouëzel's case 2.2 induction, returning the finite-level exit estimate used in the quantitative Morse bound of Gouëzel–Shchur. A single family of radial segment maps supplies compatible projections at all radii. The proof uses [ProjectionFirstCrossing](GE-X-morse-ProjectionFirstCrossing.md), [ThickProjection](GE-X-morse-ThickProjection.md), [ProjectionBounds](GE-X-morse-ProjectionBounds.md), [SegmentExpContraction](GE-X-morse-SegmentExpContraction.md), [QuasiconvexExpContraction](GE-X-morse-QuasiconvexExpContraction.md), and [QuasiconvexThickening](GE-X-morse-QuasiconvexThickening.md). The termination argument applies Mathlib's `pow_unbounded_of_one_lt` to the depth at the fixed left endpoint. [AFP, case 2.2](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1624) [Gouëzel–Shchur](https://arxiv.org/abs/1810.04579)

## Open issues

- [note] The independent statement review and freeze are complete.
- [note] Both exponential contraction theorems are linked. The proof uses the segment estimate at level zero and the quasiconvex estimate at positive levels.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_2d89ce08c118 | scope: expansion | verdict: pass | campaign/reviews/lead-10-morse-contraction-expansion-review.md
- 2026-12-14 | reviewer: ctx_14a7c28835db | scope: acceptance | verdict: pass | campaign/reviews/lead-24-cylinder-search-acceptance.md
