---
id: GE-X-morse-TightMetric
kind: lemma
status: audited
source: "Lang §3, (3.1)–(3.2)"
package: literature
statement_inputs: [GE-X-morse-TightFunction]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.tightMetricBounds
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TightMetric
lean_fingerprint: n1:0000000080595fc3
provider_target: GrassmannianYangyang.Library.Hyperbolic.tightMetricBounds
provider_module: GrassmannianYangyang.Library.Hyperbolic.TightMetric
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-TightMetric: Sup distance and coordinate bounds for tight functions

## Statement

For tight functions, the sup distance has the evaluation and cross-coordinate formulas below. These identities supply the tight-span analogue of the isometric embedding in the AFP extension. [Lang, §3 (3.1)–(3.2) and proof of Proposition 1.3](https://arxiv.org/pdf/1107.5971v2), [AFP Bonk_Schramm_Extension.thy, to_Bonk_Schramm_extension_isometry](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Bonk_Schramm_Extension.thy#L1000).

```lean
theorem tightMetricBounds {X : Type*} [MetricSpace X] [Nonempty X] :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    (∀ x : X, IsTightFunction (dist x)) ∧
    (∀ f : X → ℝ, IsTightFunction f → ∀ x : X, D f (dist x) = f x) ∧
    (∀ f g : X → ℝ, IsTightFunction f → IsTightFunction g →
      BddAbove (Set.range (fun x : X => |f x - g x|)) ∧
      ∀ r : ℝ, (D f g ≤ r ↔ ∀ x : X, |f x - g x| ≤ r) ∧
        (D f g ≤ r ↔ ∀ x y : X, dist x y - f x - g y ≤ r))
```

## Conventions

D is the sup distance on tight functions, which is finite by the shared basepoint bound. The distance functions are y ↦ d(x,y). The independent cross-coordinate characterization will be used twice in the four-point transfer.

## Proof

Outline. Use admissibility and the fixed-dual equality to derive the metric identities in coordinates.

### Step 1: Distance functions are tight, and every tight function is one-Lipschitz

Justification: For the function $y\mapsto d(x,y)$, admissibility is the triangle inequality. The dual at $z$ has every term at most $d(x,z)$ and achieves that value at $y=x$. For a tight $f$, the inequality $d(x,y)-f(y)\le d(x,z)+d(z,y)-f(y)$ for every $y$ gives $f(x)\le d(x,z)+f(z)$ after taking the supremum. This proves the one-sided Lipschitz estimate, whose symmetric form follows by exchanging $x,z$.

### Step 2: The sup distance is finite and evaluates against the embedded points

Justification: Choose a point $o\in X$. The Lipschitz estimate for $f$ and admissibility of $g$ give $f(x)-g(x)\le f(o)+d(o,x)-g(x)\le f(o)+g(o)$. The same upper bound holds for $g(x)-f(x)$. This bounds the range of the absolute difference, and nonemptiness then gives the equivalence between $D(f,g)\le r$ and the pointwise uniform bound. Taking $g=d(x,\cdot)$, the Lipschitz and admissibility inequalities for $f$ bound $|f(y)-d(x,y)|$ by $f(x)$ for all $y$. At $y=x$ the absolute difference equals $f(x)$ by diagonal admissibility. Thus $D(f,d(x,\cdot))=f(x)$.

### Step 3: Replace a sup distance bound by the equivalent two-coordinate bound

Justification: If $D(f,g)\le r$, admissibility of $f$ gives $d(x,y)-f(x)-g(y)\le f(y)-g(y)\le r$. Conversely, if that two-coordinate bound holds for all $x,y$, then $d(x,y)-g(y)\le f(x)+r$. Taking the supremum in $y$ yields $g(x)\le f(x)+r$ by tightness of $g$. Swap the coordinate order in the hypothesis, use symmetry of distance, and take the other dual supremum to get $f(x)\le g(x)+r$. These two inequalities give the uniform absolute bound. [Lang, §3 and proof of Proposition 1.3](https://arxiv.org/pdf/1107.5971v2).

## Lean correspondence

The library provider `GrassmannianYangyang.Library.Hyperbolic.tightMetricBounds` in `GrassmannianYangyang.Library.Hyperbolic.TightMetric` proves the frozen theorem `GrassmannianYangyang.Hyperbolic.tightMetricBounds` using only the frozen definition `GrassmannianYangyang.Hyperbolic.IsTightFunction` from [TightFunction](GE-X-morse-TightFunction.md) and Mathlib (`ciSup_le`, `le_ciSup`, `dist_triangle`, `dist_comm`, `dist_self`, `abs_sub_le_iff`, `abs_of_nonneg`, `linarith`). Private helper lemmas implement Step 1 (tightness of `dist x`, diagonal nonnegativity, and the one-sided Lipschitz bound `f x ≤ dist x z + f z`), Step 2 (the basepoint upper bound `BddAbove` and evaluation `D f (dist x) = f x`), and Step 3 (equivalence between uniform pointwise bounds and the cross-coordinate inequality `dist x y - f x - g y ≤ r`).

## Open issues

- [note] The expanded proof uses the frozen tight-function convention of Lang’s construction.
- [filled] Explicit `BddAbove` witnesses for `le_ciSup` and diagonal nonnegativity `0 ≤ f x` from `dist x x ≤ f x + f x` are supplied in the Lean proof; the exact supremum equivalence in Step 3 avoids approximate maximizers.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
- 2026-12-14 | reviewer: ctx_ba8e909d9d7a | scope: acceptance | verdict: pass | campaign/reviews/lead-19-tight-metric-acceptance.md
