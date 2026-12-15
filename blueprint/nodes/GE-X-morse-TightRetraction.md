---
id: GE-X-morse-TightRetraction
kind: lemma
status: audited
source: "Lang §3, Prop"
package: literature
statement_inputs: [GE-X-morse-TightFunction]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.existsTightRetraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TightRetraction
lean_fingerprint: n1:00000000da319b4f
provider_target: GrassmannianYangyang.Library.Hyperbolic.existsTightRetraction
provider_module: GrassmannianYangyang.Library.Hyperbolic.TightRetraction
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-TightRetraction: Nonexpansive retraction onto tight functions

## Statement

The pointwise averaged-dual retraction fixes tight functions and preserves coordinate uniform bounds. This is the tight-span construction used to supply the ambient extension for the AFP's Morse_Gromov_theorem'. [Lang, Proposition 3.1](https://arxiv.org/pdf/1107.5971v2#page=10), [AFP Bonk_Schramm_Extension.thy, Morse_Gromov_theorem'](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Bonk_Schramm_Extension.thy#L1300).

```lean
theorem existsTightRetraction {X : Type*} [MetricSpace X] [Nonempty X] :
    let A : (X → ℝ) → Prop := fun f => ∀ x y : X, dist x y ≤ f x + f y
    ∃ P : (X → ℝ) → (X → ℝ),
      (∀ f : X → ℝ, A f → IsTightFunction (P f)) ∧
      (∀ f : X → ℝ, IsTightFunction f → P f = f) ∧
      ∀ f g : X → ℝ, ∀ r : ℝ, A f → A g →
        (∀ x : X, |f x - g x| ≤ r) → ∀ x : X, |P f x - P g x| ≤ r
```

## Conventions

Admissible means d(x,y)≤f(x)+f(y) for all pairs. The retraction has a single choice on the whole admissible cone and is nonexpansive whenever the input difference admits the stated finite uniform bound.

## Proof

Outline. Average each function successively with its metric dual and take the pointwise decreasing infimum. This is Lang's tight-span construction for the ambient-extension step used in the AFP's `Morse_Gromov_theorem'`.

### Step 1: The dual is finite, reverses order, and preserves uniform error

Justification: Write $A(f)$ for pairwise domination and put $f^*(x)=\sup_y(d(x,y)-f(y))$. If $A(f)$ holds, the set of terms is nonempty because $X$ is inhabited, and $f(x)$ is an upper bound by admissibility. Thus $f^*(x)\le f(x)$. If admissible $f,g$ satisfy $f\le g$, comparison of the supremum terms gives $g^*\le f^*$. If their pointwise absolute difference is at most $r$, then $d(x,y)-f(y)\le d(x,y)-g(y)+r\le g^*(x)+r$ for every $y$. Taking the supremum gives $f^*(x)\le g^*(x)+r$, and the opposite estimate follows by exchanging $f$ and $g$.

### Step 2: Averaging preserves admissibility and decreases pointwise

Justification: Put $B(f)=(f+f^*)/2$. Both $f(x)+f^*(y)$ and $f^*(x)+f(y)$ are at least $d(x,y)$, by taking the coordinate $x$ or $y$ in the relevant supremum. Averaging gives $A(B(f))$. The inequality $f^*\le f$ gives $B(f)\le f$. Diagonal admissibility gives nonnegativity at every point. Averaging also preserves the uniform error bound $r$, by the triangle inequality on the two coordinates and the bound for the dual.

### Step 3: The decreasing infimum is admissible and fixed by the dual

Justification: For admissible $f$, let $f_n=B^n(f)$ and $P(f)(x)=\inf_n f_n(x)$. Each coordinate of the sequence is bounded below by zero. For arbitrary $m,n$, use admissibility of $f_{\max(m,n)}$ and pointwise decrease to obtain $d(x,y)\le f_n(x)+f_m(y)$. Taking the two infima separately establishes $A(P(f))$. Therefore $P(f)^*\le P(f)$. Since $P(f)\le f_n$, order reversal gives $f_n^*\le P(f)^*$. Now $P(f)(x)\le f_{n+1}(x)=(f_n(x)+f_n^*(x))/2$ shows $2P(f)(x)-P(f)^*(x)\le f_n(x)$ for every $n$. Taking the infimum in $n$ gives $P(f)\le P(f)^*$.

### Step 4: The same retraction fixes tight functions and is nonexpansive

Justification: If $f$ is tight, $B(f)=f$ and hence $P(f)=f$. For admissible $f,g$ within $r$, induction gives $f_n(x)\le g_n(x)+r$ and $g_n(x)\le f_n(x)+r$. For each $n$ we have $P(f)(x)-r\le g_n(x)$, so $P(f)(x)-r\le P(g)(x)$. Apply the symmetric estimate to obtain the requested absolute error. The pointwise infimum formula defines a total $P$ on all functions. Its stated properties are on admissible inputs. [Lang, Proposition 3.1](https://arxiv.org/pdf/1107.5971v2#page=10).

## Lean correspondence

The reusable provider `GrassmannianYangyang.Library.Hyperbolic.existsTightRetraction` has the frozen type and uses [TightFunction](GE-X-morse-TightFunction.md). The private definitions `dual`, `averageDual`, `averagedIterate`, and `retract` implement the dual, the average, its iterates, and their pointwise infimum. The proof uses the indexed supremum and infimum API for conditionally complete lattices in Mathlib.

## Open issues

- [filled] Lang's pointwise limit is expressed as an infimum. Step 3 uses a common later index to preserve pairwise domination and an explicit lower bound for the infimum to prove the fixed-dual equation.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
- 2026-12-14 | reviewer: ctx_d255b21a6baa | scope: expansion | verdict: pass | campaign/reviews/lead-10-tight-retraction-expansion-review.md
- 2026-12-14 | reviewer: ctx_952fdeeef653 | scope: acceptance | verdict: pass | campaign/reviews/lead-20-tight-retraction-acceptance.md
