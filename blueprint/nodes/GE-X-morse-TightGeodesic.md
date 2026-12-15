---
id: GE-X-morse-TightGeodesic
kind: lemma
status: audited
source: "Lang Prop"
package: literature
statement_inputs: [GE-X-morse-TightFunction]
proof_inputs: [GE-X-morse-TightMetric, GE-X-morse-TightRetraction]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.tightGeodesic
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TightGeodesic
lean_fingerprint: n1:00000000d602922c
provider_target: GrassmannianYangyang.Library.Hyperbolic.tightGeodesic
provider_module: GrassmannianYangyang.Library.Hyperbolic.TightGeodesic
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-TightGeodesic: Geodesic parametrizations in the tight span

## Statement

Any two tight functions admit an isometric parametrization on the full interval from zero to their sup distance, as in the geodesic-space instance of the AFP extension. [Lang, Propositions 3.1 and 3.8](https://arxiv.org/pdf/1107.5971v2), [AFP Bonk_Schramm_Extension.thy, geodesic_space instance using complete_with_middles_imp_geodesic](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Bonk_Schramm_Extension.thy#L963).

```lean
theorem tightGeodesic {X : Type*} [MetricSpace X] [Nonempty X]
    {f g : X → ℝ} (hf : IsTightFunction f) (hg : IsTightFunction g) :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    ∃ c : ℝ → X → ℝ, c 0 = f ∧ c (D f g) = g ∧ (∀ t : ℝ, IsTightFunction (c t)) ∧
      ∀ s t : ℝ, s ∈ Icc 0 (D f g) → t ∈ Icc 0 (D f g) →
        D (c s) (c t) = |s-t|
```

## Conventions

D is the real sup distance between tight functions. The conclusion includes D(f,g)=0 and gives tight values also outside the parameter interval by a totalized map.

## Proof

Outline. Take affine interpolants between the tight endpoints and send them back to the tight span by the same retraction.

### Step 1: The sup distance on tight functions is a metric

Justification: Apply the uniform coordinate criterion of TightMetric. The absolute value gives symmetry and nonnegativity. If the distance is zero every coordinate agrees. The pointwise triangle inequality bounds the distance through a third tight function. The distance of a function to itself is zero, including the constant-path case.

### Step 2: Project the affine path and obtain its upper speed

Justification: Let $L=D(f,g)$. If $L=0$, then $f=g$ and the constant path works. Assume $L>0$. For $0\le t\le L$ take the admissible function $(1-t/L)f+(t/L)g$ and apply the retraction from TightRetraction. Admissibility follows by the two input inequalities and the nonnegative coefficients summing to one. Use the constant value $f$ outside the interval. At $0$ and $L$ the retraction fixes the given endpoints. The pointwise difference of the affine functions at $s,t$ is bounded in absolute value by $(|s-t|/L)D(f,g)=|s-t|$, so the retraction and the uniform criterion bound $D(c(s),c(t))$ by $|s-t|$.

### Step 3: The endpoint equality forces unit speed

Justification: For $0\le s\le t\le L$, the triangle inequality through both intermediate points gives $L\le D(f,c(s))+D(c(s),c(t))+D(c(t),g)\le s+D(c(s),c(t))+L-t$. Rearranging gives $t-s\le D(c(s),c(t))$, and the corresponding estimate in reverse order follows by symmetry. [Lang, Propositions 3.1 and 3.8](https://arxiv.org/pdf/1107.5971v2).

## Lean correspondence

The library provider `GrassmannianYangyang.Library.Hyperbolic.tightGeodesic` implements Steps 1–3 directly from `GrassmannianYangyang.Hyperbolic.tightMetricBounds` and `GrassmannianYangyang.Hyperbolic.existsTightRetraction` against `GrassmannianYangyang.Hyperbolic.IsTightFunction`. Private helpers establish the metric properties of the supremum distance on tight functions and admissibility of convex combinations on $[0,L]$; projecting the affine path handles $L>0$, the constant path handles $L=0$, and the triangle inequality through the endpoints forces unit speed.

## Open issues

- [note] The expanded proof uses the frozen tight-function convention of Lang’s construction.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
- 2026-12-14 | reviewer: ctx_f6b372e985de | scope: acceptance | verdict: pass | campaign/reviews/lead-17-tight-geodesic-acceptance.md
