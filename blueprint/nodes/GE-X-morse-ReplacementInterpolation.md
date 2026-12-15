---
id: GE-X-morse-ReplacementInterpolation
kind: lemma
status: audited
source: "Isometries.thy, quasi_geodesic_made_lipschitz (2381–2394, 2643–2696)"
package: literature
statement_inputs: [GE-X-morse-Geodesic]
proof_inputs: [GE-X-morse-SegmentMap]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.existsReplacementInterpolation
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReplacementInterpolation
lean_fingerprint: n1:00000000cd010cd0
provider_target: GrassmannianYangyang.Library.Hyperbolic.existsReplacementInterpolation
provider_module: GrassmannianYangyang.Library.Hyperbolic.ReplacementInterpolation
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-ReplacementInterpolation: Constant-speed interpolation between mesh points

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz (2381–2394, 2643–2696). Affine-speed interpolation on adjacent cells with agreed endpoints. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2643). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem existsReplacementInterpolation {X : Type*} [MetricSpace X] (hX : HasSegments X)
    (f : ℝ → X) (n : ℕ) (p : ℕ → ℝ) (hn : 0 < n)
    (hp : ∀ i : ℕ, i < n → 0 < p (i+1) - p i) :
    ∃ g : ℝ → X, (∀ i : ℕ, i ≤ n → g (p i) = f (p i)) ∧
      ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
        t ∈ Icc (p i) (p (i+1)) →
        dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t|
```

## Conventions

The domain mesh is supplied, with strictly positive cell widths. Equal image endpoints give a constant interpolant on that cell. The total map agrees with the original at each knot.

## Proof

Outline. Choose an ambient segment for each pair of adjacent knot images. Rescale it to its parameter cell, then define the interpolant by a selected cell, with matching values at common endpoints.

### Step 1: Define the local interpolants

Justification: For $i<n$, choose a unit-speed segment from $f(p_i)$ to $f(p_{i+1})$ and write $D_i=d(f(p_i),f(p_{i+1}))$. On the cell, evaluate the segment at $q_i(t)=v_i(t-p_i)$ with $v_i=D_i/(p_{i+1}-p_i)$. The positive width gives $v_i\geq 0$, and $q_i(p_i)=0$ and $q_i(p_{i+1})=D_i$. Thus $q_i$ maps the entire cell into $[0,D_i]$. Segment distance is $|q_i(s)-q_i(t)|=v_i|s-t|$, including when $D_i=0$. This is the affine rescaling in the single-cell and adjacent-cell parts of the AFP proof. [AFP Isometries.thy, lines 2381–2394](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2381)

### Step 2: Glue across endpoints by selecting any containing cell

Justification: The knots through $n$ are strictly increasing. If cells $i<j$ contain the same $t$, then $p_j\le t\le p_{i+1}$, and strict increase forces $j=i+1$ and $t=p_j$. Both local interpolants take the value $f(p_j)$ there. Define $g(t)$ by choosing any containing cell when one exists and taking its local value. Set $g(t)=f(p_0)$ outside the cells. Agreement at intersections gives the local formula on each closed cell, the point also checked in the AFP construction using predecessor and successor in a finite set. For $i<n$ use cell $i$ to check knot $p_i$, and for $i=n$ use the right endpoint of cell $n-1$, which exists by $n>0$. The local distance computation then gives the stated formula for $g$. [AFP Isometries.thy, lines 2643–2696](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2643)

## Lean correspondence

The provider is `GrassmannianYangyang.Library.Hyperbolic.existsReplacementInterpolation` in the library module `GrassmannianYangyang.Library.Hyperbolic.ReplacementInterpolation`. The single-cell calculation uses [Geodesic](GE-X-morse-Geodesic.md), and the overlap calculation uses strict monotonicity of the finite list of knots. The proof uses [SegmentMap](GE-X-morse-SegmentMap.md) when it unpacks the parametrization supplied by `HasSegments`.

## Open issues

- [filled] The indexed-mesh gluing argument checks that the affine formulas agree at shared endpoints and gives a total map outside the mesh cells.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_332fa1f550b4 | scope: acceptance | verdict: pass | campaign/reviews/lead-22-replacement-interpolation-acceptance.md
