---
id: GE-D4-mass
kind: definition
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:31-35 · paper/sections/04-currents.tex:130-134"
package: currents
statement_inputs: [GE-D1-area, GE-D1-liouville, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.unnormalizedLiouville
lean_module: GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
lean_fingerprint: n1:0000000086b59cac:00000000cfc7b352
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D4-mass: Unnormalized Liouville measure

## Statement

Multiply Liouville probability by total area, so its footpoint measure is dA_g.

In angular coordinates dL_g=dA_g dθ/(2π), with L_g(S_gM)=A_g.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-area](GE-D1-area.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

`GrassmannianYangyang.unnormalizedLiouville` scales the frozen Liouville probability's `toFiniteMeasure` by the frozen area's `mass`. Its coercion to a measure is the area-scaled Liouville measure in paper/sections/04-currents.tex:130–134.

The original `GrassmannianEquidistribution.SmoothMetric.unnormalizedLiouville` in `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Unnormalized.lean:29` defines the same total-area multiple. This project spells out the scalar multiplication with its frozen area, probability and sphere interfaces.

```lean consumer-uses
noncomputable section
open MeasureTheory Module
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M)
example : NNReal := (unnormalizedLiouville g).mass
example : Measure (UnitSphere g) := (unnormalizedLiouville g : Measure (UnitSphere g))
example (f : UnitSphere g → ℝ) : ℝ :=
  ∫ z, f z ∂(unnormalizedLiouville g : Measure (UnitSphere g))
end
```

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_eefd31081690 | scope: statement | verdict: pass | campaign/reviews/currents-mass-minimization-statement-v1.md
- 2026-12-14 | reviewer: ctx_508d9bdbe1d6 | scope: acceptance | verdict: pass | campaign/reviews/currents-definitions-boundary-acceptance-v1.md
