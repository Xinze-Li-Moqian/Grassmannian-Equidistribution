---
id: GE-S4-hyp
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:3-6 · paper/sections/04-currents.tex:9-13"
package: currents
statement_inputs: [GE-D4-chi, GE-D1-metric]
proof_inputs: [GE-S6-GB]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: [Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale]
lean_target: GrassmannianYangyang.auxiliaryHyperbolicModel
lean_module: GrassmannianYangyang.Frozen.Paper.AuxiliaryHyperbolicModel
lean_fingerprint: n1:000000002fe19901
---

# GE-S4-hyp: Auxiliary hyperbolic model

## Statement

When χ(M)<0 choose a hyperbolic metric, identify its simply connected cover with the hyperbolic plane, and identify the ideal boundary circle equivariantly for all comparisons.

The deck action is free, properly discontinuous and cocompact by hyperbolic isometries, including orientation-reversing elements when necessary.

## Conventions

Use one chosen curvature −1 metric h and the circle compactification of its lifted disk for every comparison. Equivariance means that the same isometry identifying the cover with the disk conjugates every deck transformation, including reflections of orientation, to its disk action.

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Proposed project helper GE-S4-disk. For any complete simply connected surface of curvature −1 an orthonormal frame at a point determines a pointed isometry from the hyperbolic plane. In exponential coordinates Gauss lemma and the normal Jacobi solution sinh r give the polar metric dr²+sinh²r dθ². The radial map from the plane is a local isometry also at zero by the frame derivative. Completeness of the domain makes it a covering by lifting radial segments in normal balls, hence an isometry by simple connectivity. Disk isometries extend to the circle by the Möbius formula and conjugation. Deck freeness and proper discontinuity come from the universal cover, cocompactness from compactness of M.

Use uniformization in negative Euler characteristic, then the complete simply connected constant-curvature model. Boundary points are asymptotic classes of hyperbolic rays.

Apply GE-S6-GB to a smooth metric. Negative Euler characteristic gives negative total scalar curvature. Convert through WithMetric.integral_comp_ofWithMetric and apply Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale at dimension two. Lift the complete hyperbolic metric and use geodesic polar coordinates with angular coefficient sinh r to identify the simply connected cover. Deck isometries then act on the ideal circle.

## Lean correspondence

Candidate `GrassmannianYangyang.auxiliaryHyperbolicModel` uses the pinned based universal cover and its canonical `FundamentalGroup` deck action. Scalar curvature −2 is Gaussian curvature −1 in dimension two. A single disk homeomorphism identifies the pulled-back metric distance with Poincaré distance and conjugates the deck action. The action on the closed disk restricts to the specified action on the boundary circle. The theorem includes deck freeness, proper discontinuity and cocompactness.

Upstream candidate Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale in Tau Ceti Geometry/Manifold/Riemannian/Hyperbolic/ClosedSurface.lean at c7c4564a2d2b.

## Open issues

The proposed disk helper and the conversion to the Tau Ceti metric interface remain internal proof work. No boundary identification for a variable metric is assumed.

## Review log

- 2026-12-13 | reviewer: ctx_da88faa6f78e | scope: statement | verdict: pass | campaign/reviews/currents-boundary-model-statement-v1.md
