---
id: GE-X-morse-FrameExists
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local proofs through Rec (1268–1539)"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-Frame]
proof_inputs: [GE-X-morse-TriangleSide, GE-X-morse-SegmentGeometry, GE-X-morse-ProjectionFirstCrossing, GE-X-morse-ProjectionBounds, GE-X-morse-QuasiconvexThickening, GE-X-morse-SegmentBetween, GE-X-morse-SegmentMap, GE-X-morse-Projection, GE-X-morse-Quasiconvex]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.existsMorseFrame
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.FrameExists
lean_fingerprint: n1:000000003b55924d
provider_target: GrassmannianYangyang.Hyperbolic.Provider.existsMorseFrame
provider_module: GrassmannianYangyang.Library.Hyperbolic.FrameExists
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-FrameExists: Existence of a connector for large Gromov products

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local proofs through Rec (1268–1539). Choose both outer subintervals and compare products. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1268).

```lean
theorem existsMorseFrame {X : Type*} [MetricSpace X] {δ η u z v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f : ℝ → X} (hz : z ∈ Icc u v) (hf : ContinuousOn f (Icc u v))
    (hlarge : 18 * η < Metric.gromovProduct (f z) (f u) (f v)) :
    ∃ l r : ℝ, ∃ p : ℝ → X, ∃ H : Set X, ∃ m : X, MorseFrame η u l z r v f p H m
```

## Conventions

η is the strictly enlarged constant. A large product of f(u), f(v) at f(z) enables the geometric construction on the contained interval [u,v].

## Proof

Outline. Construct the connector at the tripod coordinate of the large product. Use first crossing from each outer endpoint to obtain the frame, and compare the products by a chain through the two projections.

### Step 1: Construct the short end of the connector and choose projections

Justification: Write $P=(f(u),f(v))_{f(z)}>18\eta$. On a segment from $f(u)$ to $f(v)$ take $m$ at parameter $(f(z),f(v))_{f(u)}$, which lies on that segment by the product bounds. TriangleSide gives $P\le d(f(z),m)\le P+2\delta$. Choose a connector $H$ from $f(z)$ to $m$ and let $\pi$ have parameter $P$ on it. The connector is compact and nonempty, so for each parameter choose a point $p(t)$ realizing the distance from $f(t)$ to $H$. In particular $p(z)=f(z)$. Write $\alpha_t=d(f(z),p(t))$ for the connector coordinate of the projection.

### Step 2: Bound the endpoint coordinates and take the two crossings

Justification: The projection comparison with $m$ gives $d(f(u),p(u))\le d(f(u),m)$. By the triangle inequality from $f(u)$ to $f(z)$ this implies
$\alpha_u\ge d(f(u),f(z))-d(f(u),m)=P$,
where the equality uses the chosen parameter and the product formula. At the other endpoint, use $d(m,f(v))=d(f(u),f(v))-d(f(u),m)$ to obtain $\alpha_v\ge P$ by the same comparison. Apply ProjectionFirstCrossing with threshold $18\eta+\alpha_u-P$ on the left interval $[u,z]$. This threshold is at least $4\eta$ and at most $d(p(u),p(z))=\alpha_u$. Here the connector is zero-quasiconvex. This produces $l\in[u,z]$ with gap at least $14\eta$. For the right interval reflect the parameter so that $v$ is its starting point and use threshold $18\eta+\alpha_v-P$. This produces $r\in[z,v]$ with the same gap.

### Step 3: Bound the projection coordinates on both outer intervals

Justification: On each outer prefix the distance of a projection from the corresponding endpoint projection is at most the crossing threshold. Since distance along $H$ is the absolute difference of its initial coordinates, this gives $\alpha_t\ge P-18\eta$. The total connector length gives $\alpha_t\le P+2\delta$. Thus the distance between the projections of any point of $[u,l]$ and any point of $[r,v]$ is at most $18\eta+2\delta\le20\eta$.

### Step 4: Compare the Gromov products for an arbitrary replacement pair

Justification: For any $s\in[u,l]$, the along-projection inequality on the zero-quasiconvex connector, directed toward $f(z)$, gives
$d(f(s),p(s))+\alpha_s\le d(f(s),f(z))+4\delta$.
Expanding the product gives $(f(s),p(s))_{f(z)}\ge\alpha_s-2\delta\ge P-18\eta-2\delta$. The corresponding product for $p(t),f(t)$ has the same lower bound for $t\in[r,v]$. The product at $f(z)$ of $p(s),p(t)$ is the smaller of their two coordinates, at least $P-18\eta$. Apply the product inequality twice along $f(s),p(s),p(t),f(t)$. It gives $(f(s),f(t))_{f(z)}\ge P-18\eta-4\delta\ge P-22\eta$. The connector, projections, crossings and this comparison furnish every frame conjunct. [AFP Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1268).

## Lean correspondence

The provider `GrassmannianYangyang.Hyperbolic.Provider.existsMorseFrame` applies [ProjectionFirstCrossing](GE-X-morse-ProjectionFirstCrossing.md) on the left interval and on the reflection of the right interval. It negates the reflected crossing parameter and compares pairs of projections to obtain the two bounds required by [Frame](GE-X-morse-Frame.md).

## Open issues

- [note] The provider uses the original frozen statement.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
- 2026-12-14 | reviewer: ctx_88aa860e1817 | scope: expansion | verdict: pass | campaign/reviews/lead-10-morse-frame-expansion-review.md
- 2026-12-14 | reviewer: ctx_d517003ade85 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-frame-acceptance.md
