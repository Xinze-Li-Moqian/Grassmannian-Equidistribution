---
id: GE-X-morse-ThinPolygons
kind: lemma
status: statement-frozen
source: "Gromov_Hyperbolicity.thy, thin_triangles1, thin_triangles and thin_quadrilaterals"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-SegmentBetween, GE-X-morse-Geodesic]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.thinPolygons
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ThinPolygons
lean_fingerprint: n1:00000000e5722b0f
---

# GE-X-morse-ThinPolygons: Thin triangles and quadrilaterals

## Statement

Gromov_Hyperbolicity.thy, thin_triangles1, thin_triangles and thin_quadrilaterals. Two or three covering sides at radii 4δ and 8δ. [AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L248).

```lean
theorem thinPolygons {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y z u : X, ∀ A B C : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C x z → u ∈ C →
      Metric.infDist u (A ∪ B) ≤ 4 * δ) ∧
    (∀ x y z t u : X, ∀ A B C D : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C z t →
      SegmentBetween D x t → u ∈ D → Metric.infDist u (A ∪ B ∪ C) ≤ 8 * δ)
```

## Conventions

Each side is a specified segment. The diagonal needed for the quadrilateral is arbitrary, supplied by ambient geodesicity.

## Proof

Outline. Compare equal-distance points on the parts of two sides that precede the appropriate Gromov product. Use the triangle result twice across a chosen diagonal.

### Step 1: Compare the initial parts of two geodesics from the same vertex

Justification: Let $x$ be the common initial vertex and $y,z$ the terminal vertices. For $0\le s\le (y,z)_x$, let $u,v$ be the points at parameter $s$ on the two given sides. The parameter condition and the product upper bounds ensure that both points exist. The segment identities give $(u,y)_x=(z,v)_x=s$. Apply the product inequality along the chain $u,y,z,v$ twice. Since all three successive products are at least $s$, we get $(u,v)_x\ge s-2\delta$. Expanding this product and using $d(x,u)=d(x,v)=s$ gives $d(u,v)\le4\delta$.

### Step 2: Cover an entire third side

Justification: On a side from $x$ to $z$, let $w$ have parameter $s$. If $s\le(y,z)_x$, Step 1 bounds its distance to the side from $x$ to $y$. In the other case let $s'=d(x,z)-s$. The product identity $(y,z)_x+(x,y)_z=d(x,z)$ gives $s'\le(x,y)_z$. Reverse the two relevant segment parametrizations and apply Step 1 from $z$ to compare $w$ to the side from $z$ to $y$. Each witness yields the triangle distance bound to the prescribed union.

### Step 3: Cut a quadrilateral along a diagonal

Justification: For the chain $x,y,z,t$, use ambient geodesicity to choose a diagonal from $x$ to $z$. A point on $[x,t]$ is within $4\delta$ of the union of that diagonal and $[z,t]$ by Step 2, which supplies an actual witness. If the witness lies on $[z,t]$, it is already on the three-side union. Otherwise apply Step 2 to its position on the diagonal and obtain a witness on $[x,y]\cup[y,z]$ within another $4\delta$. The triangle inequality proves the $8\delta$ infimum bound. [AFP Gromov_Hyperbolicity.thy, thin_triangles and thin_quadrilaterals](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L248).

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 220 Lean lines. Planned dependencies are [SegmentGeometry](GE-X-morse-SegmentGeometry.md), [FourPoint](GE-X-morse-FourPoint.md), [Geodesic](GE-X-morse-Geodesic.md).

## Open issues

- [note] The statement is frozen and the provider proof remains open.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
