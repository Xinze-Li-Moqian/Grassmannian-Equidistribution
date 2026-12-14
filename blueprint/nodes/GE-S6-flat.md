---
id: GE-S6-flat
kind: step
status: audited
source: "§6 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/06-conclusion.tex:8-13"
package: conclusion
statement_inputs: [GE-D1-metric]
proof_inputs: [GE-D5-conformal]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.existsNonflatMetricInNeighborhood
lean_module: GrassmannianYangyang.Frozen.Paper.NonflatMetricInNeighborhood
lean_fingerprint: n1:00000000b9092cac
provider_target: GrassmannianYangyang.Provider.existsNonflatMetricInNeighborhood
provider_module: GrassmannianYangyang.Provider.Paper.NonflatMetricInNeighborhood
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S6-flat: Flat metrics have empty smooth interior

## Statement

Conformally perturb a flat metric by a smooth nonconstant f. The curvature is −ε exp(−2εf)Δf with Δ=div grad. Compact connectedness implies Δf is not identically zero and the perturbations tend smoothly to the original.

For every flat g and every neighborhood of g in the smooth topology there is a nonflat metric in that neighborhood.

## Conventions

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Choose a smooth nonconstant scalar test on a closed connected surface with a flat metric and apply the conformal curvature formula along its ray. This follows paper/sections/06-conclusion.tex:8–13.

### Step 1: Some smooth test has nonzero Laplacian somewhere

Justification: A chart of a nonempty real two-dimensional manifold has at least two points since its image is open in the two-dimensional model. Choose distinct points and use smooth separation of their closed singleton sets to obtain a real smooth $f$ with values zero and one there. On the fixed compact connected manifold without boundary, a smooth function whose Laplace–Beltrami operator vanishes everywhere is constant. Apply this to the fixed metric $g$ with the divergence-of-gradient Laplacian. Since $f$ is nonconstant, choose $x$ with $\Delta_g f(x)\ne0$.

### Step 2: Every nonzero small conformal parameter gives a nonflat metric

Justification: Apply [GE-D5-conformal](GE-D5-conformal.md) to the single test $f$, with length exponent $t f$ and metric exponent $2t f$. The resulting metric is $g_t=e^{2tf}g$. In real dimension two its Gaussian curvature is $e^{-2tf}(K_g-\Delta_g(tf))$ for the stated Laplacian convention. Since $g$ is flat and $\Delta_g(tf)=t\Delta_g f$, at the point $x$ of Step 1 the curvature equals $-te^{-2tf(x)}\Delta_g f(x)$. All factors are nonzero for $t\ne0$.

### Step 3: An arbitrary smooth neighborhood contains such a parameter value

Justification: The conformal ray is continuous in the all-orders metric topology and takes value $g$ at $t=0$. Thus the preimage of any neighborhood of $g$ is a neighborhood of $0$ in $\mathbb R$ and contains a nonzero parameter. Use the corresponding $g_t$ from Step 2. It is in the given neighborhood and has nonzero scalar curvature divided by two at $x$.

## Lean correspondence

The provider specializes the frozen conformal family to a single smooth test. It adapts the chart-derivative continuity argument in `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Pullback/Parameter.lean:31–61` and the conformal-ray argument in `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:51–71`. At a point where the Laplacian of the test is nonzero, the surface conformal curvature equation rules out flatness for every nonzero parameter. A punctured neighborhood of zero supplies such a parameter.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
- 2026-12-13 | reviewer: ctx_74c87fce152d | scope: acceptance | verdict: pass | campaign/reviews/conclusion-flat-empty-acceptance.md
