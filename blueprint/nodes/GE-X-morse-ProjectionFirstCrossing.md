---
id: GE-X-morse-ProjectionFirstCrossing
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, both quasi_convex_projection_small_gaps lemmas"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Quasiconvex, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.projectionFirstCrossing
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ProjectionFirstCrossing
lean_fingerprint: n1:00000000cff8aba7
---

# GE-X-morse-ProjectionFirstCrossing: First approximate crossing for nearest-point projections

## Statement

Morse_Gromov_Theorem.thy, both quasi_convex_projection_small_gaps lemmas. First crossing up to 4η+2K, with prefix or suffix control. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L256).

```lean
theorem projectionFirstCrossing {X : Type*} [MetricSpace X] {δ η K a b d : ℝ}
    (hδ : ProductBound X δ) (hη : δ < η) {G : Set X} (hG : IsQuasiconvex K G)
    {f p : ℝ → X} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hp : ∀ t : ℝ, t ∈ Icc a b → IsProjection G (f t) (p t))
    (hd : d ∈ Icc (4 * η + 2 * K) (dist (p a) (p b))) :
    ∃ t : ℝ, t ∈ Icc a b ∧ dist (p a) (p t) ∈ Icc (d - 4 * η - 2 * K) d ∧
      ∀ s : ℝ, s ∈ Icc a t → dist (p a) (p s) ≤ d
```

## Conventions

The nearest-point selection p need not be continuous. η is strictly larger than δ. The reverse assertion is obtained by reflecting the parameter, so the prefix form suffices for freezing.

## Proof

Outline. Use the infimum of the strict superlevel set for projected distance. Approximate it from each side using continuity of the original path and the coarse additive projection bound.

### Step 1: Locate the first possible strict crossing

Justification: Put $F(t)=d(p(a),p(t))$ and let $S$ be the set of parameters in $[a,b]$ with $F(t)>d$. If $S$ is empty, $F(b)=d$ by the endpoint hypothesis and $t=b$ works. If $S$ is nonempty, let $t_0=\inf S$, which lies in $[a,b]$. ProjectionBounds gives $F(t)\le d(f(a),f(t))+4\delta+2K$. Because $d\ge4\eta+2K>4\delta+2K$, continuity of $f$ within the interval at $a$ gives a right-hand neighborhood of $a$ without points of $S$. Hence $t_0>a$.

### Step 2: Compare parameters close to the crossing

Justification: By continuity within the interval at $t_0$, choose $t<t_0$ in $[a,b]$ close enough to $t_0$ and $u\in S$ close enough to $t_0$ that $d(f(t),f(u))<4(\eta-\delta)$. The existence of the second choice follows from the infimum property, including the case $u=t_0$. Every parameter in $[a,t]$ is strictly below the infimum of $S$, so its projected distance is at most $d$. Conversely $d<F(u)\le F(t)+d(p(t),p(u))\le F(t)+d(f(t),f(u))+4\delta+2K<F(t)+4\eta+2K$. Thus $F(t)$ belongs to the stated interval and every parameter through $t$ has the claimed prefix bound. [AFP Morse_Gromov_Theorem.thy, quasi_convex_projection_small_gaps](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L256).

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 155 Lean lines. Planned dependencies are [ProjectionBounds](GE-X-morse-ProjectionBounds.md).

## Open issues

- [note] The statement is frozen and the provider proof remains open.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
