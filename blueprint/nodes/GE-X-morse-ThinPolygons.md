---
id: GE-X-morse-ThinPolygons
kind: lemma
status: formalized
source: "Gromov_Hyperbolicity.thy, thin_triangles1, thin_triangles and thin_quadrilaterals"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-SegmentBetween, GE-X-morse-Geodesic]
proof_inputs: [GE-X-morse-SegmentMap]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.thinPolygons
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ThinPolygons
lean_fingerprint: n1:00000000e5722b0f
provider_target: GrassmannianYangyang.Library.Hyperbolic.thinPolygons
provider_module: GrassmannianYangyang.Library.Hyperbolic.ThinPolygons
layer: library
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

Outline. First compare equal-distance points on the initial parts of two unit-speed geodesic segments issuing from a common vertex up to the Gromov product of their terminal endpoints, using two applications of `ProductBound`. Split a third side of a triangle at that Gromov product and reverse parametrizations on the second half to obtain an explicit witness within $4\delta$ of the other two sides. Finally, insert a diagonal supplied by `HasSegments` and apply the triangle witness lemma twice to obtain an explicit witness within $8\delta$ of the three remaining sides of a quadrilateral.

### Step 1: Compare the initial parts of two geodesics from the same vertex

Justification: Let $c_1, c_2 : \mathbb{R} \to X$ satisfy `SegmentMap` from $x$ to $y$ and from $x$ to $z$, respectively, and let $0 \le s \le (y, z)_x$. By `Metric.gromovProduct_le_dist_left` and `Metric.gromovProduct_le_dist_right`, $s$ lies in both $[0, d(x, y)]$ and $[0, d(x, z)]$. Let $u = c_1(s)$ and $v = c_2(s)$. The unit-speed identities give $d(x, u) = s$, $d(u, y) = d(x, y) - s$, $d(x, v) = s$, and $d(v, z) = d(x, z) - s$, whence $(u, y)_x = s$ and $(z, v)_x = s$ by `Metric.gromovProduct_eq`. Applying `ProductBound` at basepoint $x$ to $(y, z, v)$ yields $(y, v)_x \ge \min((y, z)_x, (z, v)_x) - \delta \ge s - \delta$. Applying `ProductBound` at basepoint $x$ to $(u, y, v)$ together with $0 \le \delta$ yields $(u, v)_x \ge \min((u, y)_x, (y, v)_x) - \delta \ge s - 2\delta$. Expanding $(u, v)_x = (s + s - d(u, v)) / 2$ gives $d(u, v) \le 4\delta$, matching *thin_triangles1* in [AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L248).

### Step 2: Cover an entire third side with an explicit witness

Justification: Given `SegmentBetween` for $A$ from $x$ to $y$, $B$ from $y$ to $z$, and $C$ from $x$ to $z$, and a point $u = c_C(s) \in C$ with $s \in [0, d(x, z)]$, split on whether $s \le (y, z)_x$:
- If $s \le (y, z)_x$, unpack $c_A$ witnessing $A$. Then $s \in [0, d(x, y)]$, so $v = c_A(s) \in A \subseteq A \cup B$, and Step 1 applied to $c_A$ and $c_C$ gives $d(u, v) \le 4\delta$.
- If $s > (y, z)_x$, set $s' = d(x, z) - s \ge 0$. Expanding with `Metric.gromovProduct_eq` gives $(y, z)_x + (y, x)_z = d(x, z)$, so $s' \le (y, x)_z$. Reversing the parametrizations $c_B$ and $c_C$ via $r \mapsto c_B(d(y, z) - r)$ and $r \mapsto c_C(d(x, z) - r)$ gives unit-speed segment maps from $z$ to $y$ and from $z$ to $x$, with the reversed $c_C$ mapping $s'$ to $c_C(s) = u$. Since $s' \le (y, x)_z \le d(y, z)$, the point $v = c_B(d(y, z) - s')$ lies in $B \subseteq A \cup B$, and Step 1 from basepoint $z$ gives $d(u, v) \le 4\delta$.

In either branch, `Metric.infDist_le_dist_of_mem` turns the witness $v \in A \cup B$ into `Metric.infDist` at $u$ to $A \cup B$ being at most $4\delta$, matching *thin_triangles* ([AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L283)).

### Step 3: Cut a quadrilateral along a diagonal

Justification: Given `SegmentBetween` for $A$ from $x$ to $y$, $B$ from $y$ to $z$, $C$ from $z$ to $t$, and $D$ from $x$ to $t$, and $u \in D$, use `HasSegments` at $(x, z)$ to choose a diagonal segment $E$ with `SegmentBetween` from $x$ to $z$. Applying the witness form of Step 2 to the triangle $(x, z, t)$ with sides $E, C, D$ yields $v \in E \cup C$ with $d(u, v) \le 4\delta$.
- If $v \in C$, then $v \in A \cup B \cup C$ and $d(u, v) \le 4\delta \le 8\delta$ since $0 \le \delta$.
- If $v \in E$, applying the witness form of Step 2 to the triangle $(x, y, z)$ with sides $A, B, E$ yields $w \in A \cup B \subseteq A \cup B \cup C$ with $d(v, w) \le 4\delta$, so $d(u, w) \le d(u, v) + d(v, w) \le 8\delta$ by `dist_triangle`.

Applying `Metric.infDist_le_dist_of_mem` yields the $8\delta$ `Metric.infDist` bound for $A \cup B \cup C$, matching *thin_quadrilaterals* ([AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L474)).

## Lean correspondence

- Frozen statement: `GrassmannianYangyang.Hyperbolic.thinPolygons` in `GrassmannianYangyang.Frozen.Hyperbolic.ThinPolygons`.
- Library provider: `GrassmannianYangyang.Library.Hyperbolic.thinPolygons` in `GrassmannianYangyang.Library.Hyperbolic.ThinPolygons` (layer `library`).
- Exported library API: `GrassmannianYangyang.Library.Hyperbolic.dist_le_four_mul_of_segmentMap`, `GrassmannianYangyang.Library.Hyperbolic.exists_mem_union_dist_le_four_mul`, `GrassmannianYangyang.Library.Hyperbolic.infDist_union_le_four_mul`, `GrassmannianYangyang.Library.Hyperbolic.exists_mem_union_dist_le_eight_mul`, `GrassmannianYangyang.Library.Hyperbolic.infDist_union_le_eight_mul`, and `GrassmannianYangyang.Library.Hyperbolic.thinPolygons`.
- Proof dependencies: uses the frozen statement inputs `GrassmannianYangyang.Hyperbolic.ProductBound`, `GrassmannianYangyang.Hyperbolic.SegmentBetween`, and `GrassmannianYangyang.Hyperbolic.HasSegments`, together with their underlying frozen definition `GrassmannianYangyang.Hyperbolic.SegmentMap` (`GE-X-morse-SegmentMap`, required in `proof_inputs` because unfolding `SegmentBetween` and `HasSegments` introduces `SegmentMap` in the proof term), and Mathlib's `Metric.gromovProduct_eq`, `Metric.gromovProduct_le_dist_left`, `Metric.gromovProduct_le_dist_right`, and `Metric.infDist_le_dist_of_mem`. (names-exception)
- Upstream candidate: all exported component lemmas are general Gromov-hyperbolic metric-space lemmas reusable across hyperbolic geometry.

## Open issues

- [note] Unfolding `SegmentBetween` and `HasSegments` introduces the already-frozen definition `SegmentMap` (`GE-X-morse-SegmentMap`) into the proof term; `check_blueprint.py --lean` therefore requires `GE-X-morse-SegmentMap` in `proof_inputs` (owned by the coordinator). (names-exception)
- [note] The earlier planned dependencies on `GE-X-morse-FourPoint` and `GE-X-morse-SegmentGeometry` are unnecessary: `ProductBound` supplies the Gromov-product inequality used by *thin_triangles1* directly, and retaining the explicit witness `v ∈ A ∪ B` in `exists_mem_union_dist_le_four_mul` proves *thin_quadrilaterals* directly without invoking compactness of segments to attain the infimum distance. (names-exception)

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
