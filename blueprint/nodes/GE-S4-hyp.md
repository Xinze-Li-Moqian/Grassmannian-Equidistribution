---
id: GE-S4-hyp
kind: step
status: statement-specified
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:3-6 · paper/sections/04-currents.tex:9-13"
package: currents
statement_inputs: [GE-D4-chi, GE-D1-metric]
proof_inputs: [GE-S6-GB]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: [Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale]
---

# GE-S4-hyp: Auxiliary hyperbolic model

## Statement

When χ(M)<0 choose a hyperbolic metric, identify its simply connected cover with the hyperbolic plane, and identify the ideal boundary circle equivariantly for all comparisons.

The deck action is free, properly discontinuous and cocompact by hyperbolic isometries, including orientation-reversing elements when necessary.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use uniformization in negative Euler characteristic, then the complete simply connected constant-curvature model. Boundary points are asymptotic classes of hyperbolic rays.

Apply GE-S6-GB to a smooth metric. Negative Euler characteristic gives negative total scalar curvature. Convert through WithMetric.integral_comp_ofWithMetric and apply Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale at dimension two. Lift the complete hyperbolic metric and use geodesic polar coordinates with angular coefficient sinh r to identify the simply connected cover. Deck isometries then act on the ideal circle.

## Lean correspondence

Open. No complete provider identified for this scope.

Upstream candidate Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale in Tau Ceti Geometry/Manifold/Riemannian/Hyperbolic/ClosedSurface.lean at c7c4564a2d2b.

## Open issues

- [doubt] The paper takes the model for granted. Tau Ceti has existence from negative total scalar curvature. The universal-cover and boundary identifications still need to be supplied.

## Review log
