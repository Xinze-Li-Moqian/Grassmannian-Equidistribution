---
id: GE-X-morse-ProjectionFirstCrossing
kind: lemma
status: formalized
source: "Morse_Gromov_Theorem.thy, both quasi_convex_projection_small_gaps lemmas"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Quasiconvex, GE-X-morse-Projection]
proof_inputs: [GE-X-morse-ProjectionBounds, GE-X-morse-SegmentBetween]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.projectionFirstCrossing
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ProjectionFirstCrossing
lean_fingerprint: n1:00000000cff8aba7
provider_target: GrassmannianYangyang.Library.Hyperbolic.projectionFirstCrossing
provider_module: GrassmannianYangyang.Library.Hyperbolic.ProjectionFirstCrossing
layer: library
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

Outline. Take the infimum of the strict superlevel set for the projected distance. Apply continuity to the original path at that boundary and transfer its local distance estimate to the projections. The choice of witness depends on whether the boundary itself lies in the strict superlevel set.

### Step 1: Locate the first possible strict crossing

Justification: Write $F(t)=\operatorname{dist}(p(a),p(t))$ and $S=\{t\in[a,b]\mid F(t)>d\}$. The product bound gives $\delta\ge0$, quasiconvexity gives $K\ge0$, and $\eta>\delta$, so $4\eta+2K\ge0$ and hence $d\ge0$. If $S$ is empty, $F(s)\le d$ on all of $[a,b]$, and the hypothesis $d\le F(b)$ gives $F(b)=d$. Take $t=b$. If $S$ is nonempty, put $c=\inf S$. The left endpoint bounds $S$ below, so $a\le c$. Any member of $S$ lies above $c$ and at or below $b$, so $c\le b$. For $a\le s<c$, we have $s\in[a,b]$. The inequality $F(s)>d$ would put $s$ in $S$ and give $c\le s$. Thus every such $s$ satisfies $F(s)\le d$. The AFP source instead takes the supremum of parameters whose whole prefix satisfies the bound. [AFP Morse_Gromov_Theorem.thy, first crossing](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L256)

### Step 2: Bound the change in the projection near the boundary

Justification: Since $c\in[a,b]$ and $4(\eta-\delta)>0$, continuity within $[a,b]$ gives $r>0$ with $\operatorname{dist}(f(u),f(c))<4(\eta-\delta)$ whenever $u\in[a,b]$ and $|u-c|<r$. The additive part of [ProjectionBounds](GE-X-morse-ProjectionBounds.md) at $f(u)$ and $f(c)$, with the two supplied projections to $G$, gives $\operatorname{dist}(p(u),p(c))\le\operatorname{dist}(f(u),f(c))+4\delta+2K<4\eta+2K$.

### Step 3: Choose the last parameter needed for the prefix

Justification: If $F(c)\le d$, take $t=c$. The prefix follows from Step 1 for $s<c$ and the case hypothesis at equality. Since $r>0$, the infimum property gives $u\in S$ with $c\le u<c+r$, so $|u-c|<r$. Then $d<F(u)\le F(c)+\operatorname{dist}(p(u),p(c))<F(c)+4\eta+2K$, which gives the lower endpoint of the required distance interval. If $F(c)>d$, then $c>a$ because $F(a)=0\le d$. Put $e=\min(r/2,(c-a)/2)>0$ and $t=c-e$. The bounds $e\le(c-a)/2$ and $e\le r/2$ give $t\in[a,b]$, $t<c$ and $|t-c|<r$. The whole prefix through $t$ lies below $c$, so $F(t)\le d$ and the prefix bound holds. Also $d<F(c)\le F(t)+\operatorname{dist}(p(t),p(c))<F(t)+4\eta+2K$, giving the lower distance bound in this case.

### Step 4: Obtain suffix control by reversing the parameter

Justification: For the reverse source lemma, use $u\mapsto f(-u)$ and $u\mapsto p(-u)$ on $[-b,-a]$. Negation carries this interval to $[a,b]$, so the reflected map satisfies the same projection condition and is continuous there. Its initial projected point is $p(b)$, and symmetry of distance gives the same endpoint threshold. A reflected prefix $[-b,u]$ corresponds to $[-u,b]$, giving suffix control based at $p(b)$. The frozen theorem is the prefix assertion. [AFP Morse_Gromov_Theorem.thy, reflected crossing](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L429)

## Lean correspondence

The library provider `GrassmannianYangyang.Library.Hyperbolic.projectionFirstCrossing` uses the additive estimate from the frozen declaration [ProjectionBounds](GE-X-morse-ProjectionBounds.md). It applies `Metric.continuousOn_iff` to $f$ and uses the real infimum of the strict superlevel set to obtain the prefix bound for the selected projections. Projecting the nonnegativity field of `IsQuasiconvex` brings [SegmentBetween](GE-X-morse-SegmentBetween.md) into the elaborated proof through the definition's witness-segment clause.

## Open issues

- [note] The source uses the supremum of bounded prefixes. The infimum formulation checks membership at the boundary separately, so the argument applies to arbitrary nearest-point selections satisfying the frozen hypotheses.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
