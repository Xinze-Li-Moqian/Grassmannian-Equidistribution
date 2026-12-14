---
id: GE-D1-reverse
kind: definition
status: audited
source: "§1 sec:intro (overleaf/sections/01-introduction.tex:1) · overleaf/sections/01-introduction.tex:75-76 · paper/sections/01-introduction.tex:139-140"
package: geometry
statement_inputs: [GE-D1-sphere, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.reversal
lean_module: GrassmannianYangyang.Frozen.Geometry.Reversal
lean_fingerprint: n1:00000000504ba6f7:00000000a3f60086
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D1-reverse: Velocity reversal

## Statement

The continuous involution R sends (x,v) to (x,−v).

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.reversal` in `GrassmannianYangyang.Frozen.Geometry.Reversal`. Reused by a transparent abbreviation. Negation in the tangent fibre.

- Import `GrassmannianEquidistribution.SmoothMetric.reverse` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:45` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.reversal` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean:31` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) : Function.Involutive (reversal g) := g.reverse_involutive
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
