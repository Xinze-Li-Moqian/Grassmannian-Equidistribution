---
id: GE-X-morse-TriangleSide
kind: lemma
status: audited
source: "Gromov_Hyperbolicity.thy, dist_triangle_side_middle, infdist_triangle_side, dist_le_max_dist_triangle"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-SegmentMap]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.triangleSideBounds
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TriangleSide
lean_fingerprint: n1:0000000000f470f7
provider_target: GrassmannianYangyang.Library.Hyperbolic.triangleSideBounds
provider_module: GrassmannianYangyang.Library.Hyperbolic.TriangleSide
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-TriangleSide: Distance bounds for points on a triangle side

## Statement

Gromov_Hyperbolicity.thy, dist_triangle_side_middle, infdist_triangle_side, dist_le_max_dist_triangle. Upper/lower product comparison and max bound with δ. [AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L377).

```lean
theorem triangleSideBounds {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z : X} {c : ℝ → X} (hc : SegmentMap c x y) :
    let G : Set X := c '' Icc 0 (dist x y)
    (dist z (c (Metric.gromovProduct x z y)) ≤ Metric.gromovProduct z x y + 2 * δ) ∧
    (Metric.gromovProduct z x y ≤ Metric.infDist z G ∧
      Metric.infDist z G ≤ Metric.gromovProduct z x y + 2 * δ) ∧
    (∀ m : X, m ∈ G → dist m z ≤ max (dist x z) (dist y z) + δ)
```

## Conventions

The center lies at product distance from the segment’s initial endpoint. The comparison with infimum distance covers the whole specified segment, with no ambient geodesicity assumption.

## Proof

Outline. Derive endpoint-distance additivity on $G = c([0, d(x,y)])$ directly from `SegmentMap c x y`, then prove the midpoint upper bound by evaluating the Gromov product bound at the midpoint, deduce the two-sided `Metric.infDist` comparison from triangle inequalities and midpoint membership, and establish the maximum-endpoint bound by a four-way case split matching Gouëzel's `dist_le_max_dist_triangle`.

### Step 1: Parameter distances and additivity along the segment

Justification: Assume `hc : SegmentMap c x y`, so $c(0) = x$, $c(d(x,y)) = y$, and $d(c(s), c(t)) = |s - t|$ for all $s, t \in [0, d(x,y)]$. Since $0 \le d(x,y)$, both $0$ and $d(x,y)$ lie in $[0, d(x,y)]$, so $x = c(0) \in G$ and $G$ is nonempty. For any $t \in [0, d(x,y)]$, $d(x, c(t)) = d(c(0), c(t)) = |0 - t| = t$ and $d(c(t), y) = d(c(t), c(d(x,y))) = |t - d(x,y)| = d(x,y) - t$. Hence every $m \in G$ satisfies $d(x, m) + d(m, y) = d(x, y)$.

### Step 2: Upper bound at the Gromov-product center

Justification: Let $t = (z, y)_x$ and $m = c(t)$. By `Metric.gromovProduct_nonneg` and `Metric.gromovProduct_le_dist_right`, $t \in [0, d(x,y)]$, so $m \in G$, $d(x, m) = (z, y)_x$, and $d(m, y) = d(x,y) - (z, y)_x$. By `Metric.gromovProduct_eq` and distance symmetry, $(x, y)_m = (d(m,x) + d(m,y) - d(x,y))/2 = 0$, while both $(x, z)_m$ and $(z, y)_m$ equal $(d(z, m) - (x, y)_z)/2$. Applying `hδ.2 x z y m` gives $\min((x, z)_m, (z, y)_m) - \delta \le (x, y)_m$, hence $(d(z, m) - (x, y)_z)/2 - \delta \le 0$, which rearranges to $d(z, m) \le (x, y)_z + 2\delta$. This establishes `dist_triangle_side_middle` directly from `ProductBound` without passing through the four-point sum form ([AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L377)).

### Step 3: Lower and upper comparison with `Metric.infDist`

Justification: For the lower bound (`Gromov_product_le_infdist` in [AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L100)), since $G$ is nonempty, `Metric.le_infDist` reduces $(x, y)_z \le \mathrm{infDist}(z, G)$ to proving $(x, y)_z \le d(z, m)$ for each $m \in G$. Adding the triangle inequalities $d(z, x) \le d(z, m) + d(m, x)$ and $d(z, y) \le d(z, m) + d(m, y)$ and substituting $d(m, x) + d(m, y) = d(x, y)$ from Step 1 gives $d(z, x) + d(z, y) \le 2 d(z, m) + d(x, y)$, i.e. $(x, y)_z \le d(z, m)$. For the upper bound (`infdist_triangle_side`), since $m = c((z, y)_x) \in G$, `Metric.infDist_le_dist_of_mem` gives $\mathrm{infDist}(z, G) \le d(z, m) \le (x, y)_z + 2\delta$ by Step 2.

### Step 4: Maximum-endpoint distance bound along the segment

Justification: Let $m \in G$, so $d(x, m) + d(m, y) = d(x, y)$ by Step 1. Split into cases following `dist_le_max_dist_triangle` ([AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L413)):
- If $d(m, x) \le \delta$, then $d(m, z) \le d(m, x) + d(x, z) \le d(x, z) + \delta \le \max(d(x, z), d(y, z)) + \delta$.
- If $d(m, y) \le \delta$, then $d(m, z) \le d(m, y) + d(y, z) \le d(y, z) + \delta \le \max(d(x, z), d(y, z)) + \delta$.
- Otherwise $\delta \le d(m, x)$ and $\delta \le d(m, y)$. Applying `hδ.2 x m y z` yields $\min((x, m)_z, (m, y)_z) - \delta \le (x, y)_z$. If $(x, m)_z \le (m, y)_z$, then $(x, m)_z - \delta \le (x, y)_z$; expanding both Gromov products and substituting $d(x, m) - d(x, y) = -d(m, y)$ yields $d(m, z) \le d(y, z) - d(m, y) + 2\delta \le d(y, z) + \delta \le \max(d(x, z), d(y, z)) + \delta$. Symmetrically, if $(m, y)_z \le (x, m)_z$, expanding $(m, y)_z - \delta \le (x, y)_z$ and substituting $d(m, y) - d(x, y) = -d(m, x)$ yields $d(m, z) \le d(x, z) - d(m, x) + 2\delta \le d(x, z) + \delta \le \max(d(x, z), d(y, z)) + \delta$.

## Lean correspondence

- Frozen statement: `GrassmannianYangyang.Hyperbolic.triangleSideBounds` in `GrassmannianYangyang.Frozen.Hyperbolic.TriangleSide`.
- Library provider: `GrassmannianYangyang.Library.Hyperbolic.triangleSideBounds` in `GrassmannianYangyang.Library.Hyperbolic.TriangleSide` (`layer: library`).
- Exported library API: `GrassmannianYangyang.Library.Hyperbolic.dist_triangleSide_middle`, `GrassmannianYangyang.Library.Hyperbolic.gromovProduct_le_infDist_segment`, `GrassmannianYangyang.Library.Hyperbolic.infDist_segment_le_gromovProduct_add`, `GrassmannianYangyang.Library.Hyperbolic.dist_le_max_dist_triangle`, and `GrassmannianYangyang.Library.Hyperbolic.triangleSideBounds`.
- Proof dependencies: uses only the frozen statement inputs `GrassmannianYangyang.Hyperbolic.ProductBound` and `GrassmannianYangyang.Hyperbolic.SegmentMap` together with Mathlib's `Metric.gromovProduct` and `Metric.infDist` API; no extra frozen proof inputs are needed.
- Upstream candidate: all four component lemmas are general metric-space / Gromov-hyperbolicity lemmas suitable for Mathlib's `Topology.MetricSpace` namespace once a Gromov-hyperbolic predicate is upstreamed.

## Open issues

- [note] Proved directly from `ProductBound` and `SegmentMap` (matching `Gromov_Hyperbolicity.thy` lines 100–115 and 377–463); the earlier planned dependencies on `GE-X-morse-FourPoint` and `GE-X-morse-SegmentGeometry` are unnecessary because evaluating `ProductBound` at the segment midpoint directly gives the $2\delta$ midpoint bound and `SegmentMap` directly yields segment-distance additivity.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
- 2026-12-14 | reviewer: ctx_53b23515bcff | scope: acceptance | verdict: pass | campaign/reviews/lead-13-triangle-side-acceptance.md
