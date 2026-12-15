---
id: GE-X-morse-ReplacementInterpolation
kind: lemma
status: statement-frozen
source: "Isometries.thy, quasi_geodesic_made_lipschitz (2381–2394, 2643–2696)"
package: literature
statement_inputs: [GE-X-morse-Geodesic]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.existsReplacementInterpolation
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReplacementInterpolation
lean_fingerprint: n1:00000000cd010cd0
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

Justification: For $i<n$ choose a unit-speed parametrization of the segment from $f(p_i)$ to $f(p_{i+1})$. On $[p_i,p_{i+1}]$, evaluate it at $D_i(t-p_i)/(p_{i+1}-p_i)$ where $D_i=d(f(p_i),f(p_{i+1}))$. The width is strictly positive. The new parameter lies in $[0,D_i]$, where its distances are absolute differences; this gives the exact slope formula and the two knot values. It also covers $D_i=0$.

### Step 2: Glue across endpoints by selecting any containing cell

Justification: Positive widths give strict increase through knot $n$. Consequently two distinct cell intervals can intersect only at their common boundary knot, where the local interpolants agree with $f$. Define $g$ at a parameter in any cell by choosing one containing cell and taking its local value. Give $g$ an arbitrary value $f(p_0)$ outside the union. On every cell, agreement at intersections makes $g$ equal to its local interpolation. Each knot lies on at least one cell because $n>0$, including both mesh endpoints. Thus the chosen $g$ agrees at every knot and satisfies the stated equality on every cell. [AFP Isometries.thy, quasi_geodesic_made_lipschitz](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2643).

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 155 Lean lines. Planned dependencies are [Geodesic](GE-X-morse-Geodesic.md).

## Open issues

- [note] The statement is frozen and the provider proof remains open.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
