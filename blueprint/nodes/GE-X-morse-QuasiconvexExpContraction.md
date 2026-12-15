---
id: GE-X-morse-QuasiconvexExpContraction
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, quasiconvex_projection_exp_contracting"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-Quasiconvex, GE-X-morse-Projection]
proof_inputs: [GE-X-morse-SegmentExpContraction, GE-X-morse-ProjectionBounds, GE-X-morse-SegmentGeometry, GE-X-morse-SegmentBetween]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.quasiconvexExpContraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexExpContraction
lean_fingerprint: n1:000000006d0838de
provider_target: GrassmannianYangyang.Hyperbolic.Provider.quasiconvexExpContraction
provider_module: GrassmannianYangyang.Library.Hyperbolic.QuasiconvexExpContraction
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-QuasiconvexExpContraction: Exponential contraction of quasiconvex projections

## Statement

Morse_Gromov_Theorem.thy, quasiconvex_projection_exp_contracting. Compare to a K-close witness segment at the two projected endpoints. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L960).

```lean
theorem quasiconvexExpContraction {X : Type*} [MetricSpace X] {δ η K a b L C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hab : a ≤ b) (hL : 0 ≤ L) (hC : 0 ≤ C) (hD : 15 * η / 2 + K + C / 2 ≤ D)
    {G : Set X} (hG : IsQuasiconvex K G) {pa pb : X} {f : ℝ → X}
    (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s-t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G) :
    dist pa pb ≤ 2 * K + 8 * η + max (5 * δ)
      (4 * Real.exp (Real.log 2 / 2) * L * (b-a) *
        Real.exp (-(D - K - C / 2) * Real.log 2 / (5 * η)))
```

## Conventions

The endpoint projections are given. The regularity of the path is the interval-local upper distance bound. The loss 2K+8η is outside the maximum.

## Proof

Outline. Replace the quasiconvex target by a witness segment connecting the supplied endpoint projections. Apply exponential contraction to this segment and compare the endpoint projections.

### Step 1: Compare depths relative to the witness segment

Justification: Quasiconvexity gives a segment $H$ from $p_a$ to $p_b$ with distance at most $K$ to $G$ at each point. For $t\in[a,b]$ and $h\in H$, the triangle inequality for infimum distance gives $D\le d(f(t),G)\le d(f(t),h)+K$. Thus the distance from $f(t)$ to $H$ is at least $D-K$. The depth threshold for SegmentExpContraction holds with that reduced depth.

### Step 2: Compare the projections at the two endpoints

Justification: Choose nearest points $q_a,q_b$ of the endpoint images on $H$, using compactness and nonemptiness of the segment. For endpoint $a$, the quasiconvex witness bound and the infimum triangle inequality give $d(f(a),p_a)\le d(f(a),q_a)+K$. Apply the along-projection estimate of ProjectionBounds to $H$ with quasiconvex constant zero, input $f(a)$, projection $q_a$, and point $p_a\in H$. It follows that $d(q_a,p_a)\le K+4\delta\le K+4\eta$. Use the same comparison at $b$.

### Step 3: Add the endpoint errors to the segment contraction

Justification: Apply SegmentExpContraction on $H$ with endpoint projections $q_a,q_b$ and depth $D-K$. The triangle inequality along $p_a,q_a,q_b,p_b$ adds at most $2K+8\eta$ to that bound. Its exponential argument is exactly $D-K-C/2$. [AFP Morse_Gromov_Theorem.thy, quasiconvex_projection_exp_contracting](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L960).

## Lean correspondence

The provider `GrassmannianYangyang.Hyperbolic.Provider.quasiconvexExpContraction` uses [SegmentGeometry](GE-X-morse-SegmentGeometry.md) on a witness segment between the projections. It invokes [SegmentExpContraction](GE-X-morse-SegmentExpContraction.md) at depth $D-K$ and [ProjectionBounds](GE-X-morse-ProjectionBounds.md) to transfer the estimate back at a cost of at most $K+4η$ per endpoint.

## Open issues

- [note] The frozen theorem calls the library provider directly.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
- 2026-12-14 | reviewer: ctx_cd119bdcbf91 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-exponential-acceptance.md
