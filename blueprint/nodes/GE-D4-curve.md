---
id: GE-D4-curve
kind: definition
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:16-16 · paper/sections/04-currents.tex:24-29"
package: currents
statement_inputs: [GE-D4-current, GE-D5-class, GE-D1-metric, GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.closedCurveCurrent
lean_module: GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
lean_fingerprint: n1:0000000000d4b6b5:00000000722ace88
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D4-curve: Closed-curve current

## Statement

Count distinct axes of the primitive hyperbolic geodesic with the traversal multiplicity of the given free class, up to inversion.

For a class represented by δ=δ₀ᵐ with primitive δ₀ and m≥1, put mass m on each point of the Γ-orbit of the unordered endpoints of the δ₀-axis.

## Conventions

Repeating a traversal n times multiplies the curve current by n (paper/sections/04-currents.tex:24–26,125–128).

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-current](GE-D4-current.md), [GE-D5-class](GE-D5-class.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Candidate `GrassmannianYangyang.closedCurveCurrent` counts the range of the primitive fixed-endpoint pair under the common boundary action. A repeated translate appears only once in this range. The counting measure is scaled by the positive traversal multiplicity, and the class representative can be inverted. The first projection is the graph on deck representatives. The second uses GE-D5-class to apply that graph to a marked orbit.

```lean consumer-uses
noncomputable section
open MeasureTheory GrassmannianYangyang Module
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M)
    (boundary : FundamentalGroup M o →*
      ((Metric.sphere (0 : ℂ) 1) ≃ₜ (Metric.sphere (0 : ℂ) 1)))
example (δ : FundamentalGroup M o) := (closedCurveCurrent g o boundary).1 δ
example (γ : MarkedOrbit g) := (closedCurveCurrent g o boundary).2 γ
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_e5459aab2bb6 | scope: statement | verdict: pass | campaign/reviews/currents-closed-curve-statement-v1.md
- 2026-12-14 | reviewer: ctx_508d9bdbe1d6 | scope: acceptance | verdict: pass | campaign/reviews/currents-definitions-boundary-acceptance-v1.md
