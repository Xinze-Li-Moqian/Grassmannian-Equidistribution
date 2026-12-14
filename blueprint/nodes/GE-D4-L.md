---
id: GE-D4-L
kind: definition
status: audited
source: "§4 eq:liouville-current (overleaf/sections/04-currents.tex:32) · overleaf/sections/04-currents.tex:31-35 · paper/sections/04-currents.tex:130-134"
package: currents
statement_inputs: [GE-D4-push, GE-D4-mass, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.liouvilleCurrent
lean_module: GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
lean_fingerprint: n1:000000000f639e5c:00000000e826d4c7
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D4-L: Liouville current

## Statement

C_g is the current of unnormalized Liouville measure, retaining both orientations. The normalization is 2/π times the current with unit marked-length intersection.

Explicitly C_g=𝒞_g(L_g), with no additional scalar factor. The input is flow and flip invariant.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D4-mass](GE-D4-mass.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Candidate `GrassmannianYangyang.liouvilleCurrent` specializes the graph of GE-D4-push to the finite measure of GE-D4-mass. The graph retains the source invariance and no-conjugate-points conditions. The same push forgets orientation after taking the oriented transverse law. The real marked-length pairing normalization is supplied by GE-S4-crofton.

```lean consumer-uses
noncomputable section
open MeasureTheory Module GrassmannianYangyang
open scoped ContDiff Manifold
local notation "EndpointPairs" =>
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
example (α : Measure EndpointPairs) : Prop := liouvilleCurrent g p hp α
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_7c61c04af67c | scope: statement | verdict: pass | campaign/reviews/currents-liouville-current-statement-v1.md
- 2026-12-14 | reviewer: ctx_508d9bdbe1d6 | scope: acceptance | verdict: pass | campaign/reviews/currents-definitions-boundary-acceptance-v1.md
