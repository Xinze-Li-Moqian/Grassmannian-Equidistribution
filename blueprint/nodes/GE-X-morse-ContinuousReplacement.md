---
id: GE-X-morse-ContinuousReplacement
kind: lemma
status: audited
source: "Isometries.thy, quasi_geodesic_made_lipschitz"
package: literature
statement_inputs: [GE-X-morse-Geodesic, GE-X-morse-Quasi]
proof_inputs: [GE-X-morse-ReplacementInterpolation, GE-X-morse-ReplacementLower, GE-X-morse-ReplacementMesh, GE-X-morse-ReplacementUpper]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.continuousReplacement
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ContinuousReplacement
lean_fingerprint: n1:000000008fae08e1
provider_target: GrassmannianYangyang.Hyperbolic.Provider.continuousReplacement
provider_module: GrassmannianYangyang.Library.Hyperbolic.ContinuousReplacement
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-ContinuousReplacement: Lipschitz replacement with additive constant 4C

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz. Includes C=0, short parameter interval, endpoints, and all constants needed in the sequel. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2324). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem continuousReplacement {X : Type*} [MetricSpace X] (hX : HasSegments X)
    {a b L C : ℝ} {f : ℝ → X} (hf : QuasiGeodesicOn a b L C f)
    (hsep : 2*C ≤ dist (f a) (f b)) :
    ∃ g : ℝ → X, ContinuousOn g (Icc a b) ∧ g a = f a ∧ g b = f b ∧
      (∀ t : ℝ, t ∈ Icc a b → dist (f t) (g t) ≤ 4*C) ∧
      QuasiGeodesicOn a b L (4*C) g ∧ LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b) ∧
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2*C
```

## Conventions

The conclusion with image loss 2C is separate from the pointwise loss 4C. At C=0 take g=f. The endpoint separation assumption is exactly 2C≤d(f(a),f(b)).

## Proof

Outline. Use the original path when $C=0$. If $C>0$, divide by parameter span into a one-cell replacement and a mesh replacement.

### Step 1: Handle zero additive error and short parameter spans

Justification: If $C=0$, the original upper estimate is a Lipschitz bound with constant $\lambda$, so take $g=f$ and use $\lambda\le2\lambda$ for the requested Lipschitz norm. For $C>0$ put $h=C/\lambda$. If $b-a\le2h$, the assumed endpoint separation and the original upper estimate at $a,b$ give $2C\le d(f(a),f(b))\le\lambda(b-a)+C$, hence $h\le b-a$. In particular the one-cell interpolation is valid. Use ReplacementInterpolation on the single cell. Its speed is at most $\lambda+C/(b-a)\le2\lambda$. Its upper bound has error at most $C$ using $|t-s|\le b-a$, and the lower bound with error $4C$ holds because $|t-s|/\lambda\le2C/\lambda^2\le2C$.

### Step 2: Control the one-cell image error and handle longer spans

Justification: For one cell choose the nearer endpoint of each parameter. Its parameter difference is at most $(b-a)/2\le h$, so the original and interpolated images are each within $2C$ of the common endpoint image. This gives the Hausdorff estimate $2C$ and the pointwise estimate $4C$. If $b-a>2h$, use ReplacementMesh and ReplacementInterpolation. Apply ReplacementUpper for the Lipschitz, upper quasi-geodesic, image, and pointwise bounds, and ReplacementLower for the additive $4C$ lower bound. Endpoint agreement follows at the initial and final knots. In both cases the Lipschitz bound gives continuity on the interval. [AFP Isometries.thy, quasi_geodesic_made_lipschitz](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2324).

## Lean correspondence

The library provider `GrassmannianYangyang.Hyperbolic.Provider.continuousReplacement` takes the original map when the additive error vanishes. On a short interval it uses [ReplacementInterpolation](GE-X-morse-ReplacementInterpolation.md) with one cell. On a longer interval it uses [ReplacementMesh](GE-X-morse-ReplacementMesh.md) and the same interpolation, then combines [ReplacementUpper](GE-X-morse-ReplacementUpper.md) and [ReplacementLower](GE-X-morse-ReplacementLower.md). The image bound is twice the additive error, while the pointwise bound is four times that error.

## Open issues

- [note] The frozen theorem calls the library provider directly.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_4eeda3e68c7d | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-continuous-replacement-acceptance.md
