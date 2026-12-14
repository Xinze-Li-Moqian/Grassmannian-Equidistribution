---
id: GE-S1-pullback
kind: step
status: audited
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:77-86"
package: closing
statement_inputs: [GE-D1-flow, GE-D1-sphere, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.pullbackPeriodicMarks
lean_module: GrassmannianYangyang.Frozen.Paper.PullbackPeriodicMarks
lean_fingerprint: n1:00000000af2f8e8c
provider_target: GrassmannianYangyang.Provider.pullbackPeriodicMarks
provider_module: GrassmannianYangyang.Provider.Paper.PullbackPeriodicMarks
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S1-pullback: Pullback preserves the marked return

## Statement

Pullback by a smooth near-identity diffeomorphism realizing the mark preserves the return time, makes the original vector unit and preserves convergence of the metrics.

Given h_j→g, z_j→z, DΦ_j(z)=z_j and Φ_j→id, the metrics g_j=Φ_j* h_j converge to g. If z_j is periodic of period T_j at h_j then z is unit and periodic of that period at g_j.

## Conventions

These are auxiliary steps for the Overleaf closing corollary. Convergence of metrics and diffeomorphisms is smooth, and marked vectors converge in TM. A marked period is any positive return time.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Use the exact return argument of GrassmannianEquidistribution.SmoothMetric.return_pullback. Extend the convergence argument of GrassmannianEquidistribution.SmoothMetric.close_at_fixed_metric to the supplied sequences of metrics and diffeomorphisms (audit/CLOSING_LEMMA.md:77–86).

### Step 1: Prove smooth convergence for the given pullback identities

Justification: Fix a preferred chart $p$ and compact $A$ in its target. Choose a compact neighborhood $L$ of $A$ inside that open target. By the eventual chart inclusion and uniform order-zero convergence, $f_n=p∘F_n∘p^{-1}$ is eventually a chart expression near $A$ with $f_n(A)⊆L$. Indeed the positive margin around $A$ in $L$ absorbs the uniform displacement, and continuity makes the chart domain open. Denote the coordinate matrices of $h_n,g,k_n$ by $H_n,G,K_n$. The pointwise bilinear hypothesis in chart tangent frames gives locally
$$
 K_n(y)=(Df_n(y))^{\mathsf T} H_n(f_n(y)) Df_n(y).
$$
For each order $r$, derivatives of $H_n$ up to $r$ converge uniformly to those of $G$ on $L$. Evaluating these derivatives at $f_n(y)$ still gives the corresponding derivatives of $G$ at $y$ in the limit, by splitting off the uniform error on $L$ and using uniform continuity of the limit derivatives there. Derivatives of $f_n$ through order $r+1$ converge uniformly on $A$ to those of the identity. Apply the product and chain rules to order $r$. Each finite contraction of these uniformly bounded factors converges uniformly to its counterpart for the identity and $G$, so the resulting derivative converges to $D^rG$. This includes order zero. These tests give precisely smooth convergence of the metrics. For a different smooth chart use a finite cover of its compact test set by compact pieces in preferred charts and the same formula with fixed coordinate transitions.

### Step 2: Construct the unit mark without changing its velocity

Justification: For each $n$, the pullback identity applied to $z=(x,v)$ gives $k_{n,x}(v,v)=h_n(TF_n z,TF_n z)=1$, where the middle expression uses the base point $F_n(x)$ and the final equality uses the exact tangent equality with the given unit mark $a_n$. Bundle $z.val$ with this unit proof to form $w_n$ in the sphere of $k_n$. The restricted tangent map sends $w_n$ to $a_n$ by subtype extensionality and is injective since the tangent map of the inverse is a left inverse.

### Step 3: Transfer the prescribed return at its original time

Justification: The bilinear hypothesis makes $F_n$ an isometry from $k_n$ to $h_n$. Pulling back the Levi-Civita connection gives a torsion-free metric connection, hence the connection of $k_n$ by uniqueness. Consequently the image of the geodesic of $w_n$ has zero covariant acceleration and initial data $a_n$. Uniqueness and completeness identify its velocity with the flow of $a_n$ at every time. At $T_n$ the image is therefore $a_n$ again, and injectivity from Step 2 gives the return of $w_n$. This proof uses each exact tangent equality individually. Neither convergence of the marks nor any estimate uniform in the return times is needed for this step.

## Lean correspondence

- Provider: `GrassmannianYangyang.Provider.pullbackPeriodicMarks` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PullbackPeriodicMarks.lean` (native proof importing only `GrassmannianYangyang.Frozen.Geometry.*` and `TauCeti.*`, with no `GrassmannianEquidistribution.Paper.*` imports).
- Step 1 (smooth convergence of pullbacks): uses `ContMDiffRiemannianMetric.tendsto_chartCk_iff` and `ContMDiffRiemannianMetric.chartMetric_pullback` together with uniform `iteratedFDeriv` convergence under bilinear maps and composition with chart maps converging smoothly to `id`.
- Step 2 (unit norm and unit mark): uses the pointwise pullback inner-product identity and `ContMDiffRiemannianMetric.norm_sq` to form the `UnitSphere` element at `z.val`.
- Step 3 (return transfer): uses `ContMDiffRiemannianMetric.pullbackRiemannianIsometry`, `maximalGeodesic`, and `UnitTangent.velocity_lift` to identify the image geodesic velocity with `geodesicFlow` and deduce the return at `T n`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_f507c956cec4 | scope: statement | verdict: pass | campaign/reviews/closing-helpers-statement-v1.md
- 2026-12-14 | reviewer: ctx_9fb1b9bbd3fe | scope: acceptance | verdict: pass | campaign/reviews/closing-pullback-acceptance-v1.md
