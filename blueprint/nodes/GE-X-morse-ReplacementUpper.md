---
id: GE-X-morse-ReplacementUpper
kind: lemma
status: audited
source: "Isometries.thy, quasi_geodesic_made_lipschitz (2680–2909)"
package: literature
statement_inputs: [GE-X-morse-Quasi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.replacementUpper
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReplacementUpper
lean_fingerprint: n1:00000000c4052d11
provider_target: GrassmannianYangyang.Library.Hyperbolic.replacementUpper
provider_module: GrassmannianYangyang.Library.Hyperbolic.ReplacementUpper
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-ReplacementUpper: Upper, Lipschitz, and image bounds for the interpolant

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz (2680–2909). Global 2λ Lipschitz bound, upper quasi-geodesic bound, and image loss 2C. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2680). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem replacementUpper {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f g : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hC : 0 < C)
    {n : ℕ} {p : ℕ → ℝ} (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b)
    (hwidth : ∀ i : ℕ, i < n → C / L ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3 * (C/L) / 2)
    (hknots : ∀ i : ℕ, i ≤ n → g (p i) = f (p i))
    (hcells : ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
      t ∈ Icc (p i) (p (i+1)) →
      dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t|) :
    LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b) ∧
      (∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (g s) (g t) ≤ L * |s-t| + 3*C) ∧
      (∀ t : ℝ, t ∈ Icc a b → dist (f t) (g t) ≤ 4*C) ∧
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2*C
```

## Conventions

Bounds concern the full positive mesh. The image estimate uses a nearest knot as witness in both directions. For a shorter parameter interval the one-cell case is proved in ContinuousReplacement.

## Proof

Outline. The mesh covers the parameter interval, and the affine slope on each cell controls the two pieces of a general interval that meet its boundary. Use a nearest knot for the pointwise and Hausdorff estimates.

### Step 1: Establish coverage and the local slope bounds

Justification: Each width is positive because $C>0$ and $\lambda\ge1$. Thus the knots through $n$ are strictly increasing, and induction using adjacent closed interval unions covers $[a,b]$ by the cells. Write $w=p_{i+1}-p_i$ for a cell width. The quasi-geodesic upper bound gives its speed $d(f(p_i),f(p_{i+1}))/w\le\lambda+C/w\le2\lambda$. For two parameters in that cell the distance between their interpolated images is also at most $\lambda$ times their parameter distance plus $C$, since that distance in the parameter is at most $w$.

### Step 2: Compare ordered parameters in distinct cells

Justification: For $x\le y$ in cells $i<j$, pass through parameters $p_{i+1}$ and $p_j$. Apply the local bound on the first and last pieces and the quasi-geodesic upper bound on the middle piece, using the common images of the knots. The parameter lengths add to $y-x$, giving an error at most $3C$. For the Lipschitz bound use the local slope $2\lambda$ on the first and last pieces. The middle piece has length zero if its knots coincide, and otherwise length at least $C/\lambda$ by strict increase and the lower cell width bound. In either case its image distance is at most $2\lambda$ times its parameter length. Together with Steps 1 and 2 this handles all pairs, including boundary choices and the reversed order.

### Step 3: Use one nearby knot for both images

Justification: Every parameter lies within half a cell width of one of its boundary knots, so choose $u$ with $|x-u|\le C/\lambda$. The original path gives $d(f(x),f(u))\le2C$, and the new Lipschitz bound gives $d(g(x),g(u))\le2C$. As $g(u)=f(u)$, the triangle inequality gives the pointwise error $4C$. The common knot separately witnesses each image direction with radius $2C$ and therefore gives the asserted Hausdorff bound. [AFP Isometries.thy, quasi_geodesic_made_lipschitz](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2680).

## Lean correspondence

The library provider `GrassmannianYangyang.Library.Hyperbolic.replacementUpper` implements Steps 1–3 directly against `GrassmannianYangyang.Hyperbolic.QuasiGeodesicOn`. Private helpers establish knot monotonicity, knot separation by at least $C/L$, closed-cell coverage of $[a,b]$ by induction on the mesh size, local cell slope and upper bounds, ordered distinct-cell bounds via $p_{i+1}$ and $p_j$, and nearest-knot witnesses within $C/L$. The four conclusions follow by `lipschitzOnWith_iff_dist_le_mul`, symmetry on unordered pairs, the triangle inequality through the common knot, and `Metric.hausdorffDist_le_of_mem_dist`.

## Open issues

- [note] The proof uses the indexed version of the AFP mesh and its published quantitative constants.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
- 2026-12-14 | reviewer: ctx_4d2c448d9f38 | scope: acceptance | verdict: pass | campaign/reviews/lead-17-replacement-upper-acceptance.md
