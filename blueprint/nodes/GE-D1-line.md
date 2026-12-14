---
id: GE-D1-line
kind: definition
status: audited
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:12-15 · paper/sections/01-introduction.tex:17-20"
package: geometry
statement_inputs: [GE-D1-sphere, GE-D1-lines, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.lineProjection
lean_module: GrassmannianYangyang.Frozen.Geometry.LineProjection
lean_fingerprint: n1:00000000df14b13c:000000009d693721
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D1-line: Tangent-line map

## Statement

The map (x,v) ↦ (x,ℝv) is continuous and identifies exactly the two representatives v and −v in each unit fibre.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-sphere](GE-D1-sphere.md), [GE-D1-lines](GE-D1-lines.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.lineProjection` in `GrassmannianYangyang.Frozen.Geometry.LineProjection`. Reused by a transparent abbreviation. Forget the orientation of a unit vector.

- Import `GrassmannianEquidistribution.SmoothMetric.line` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:70` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.line` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Lines.lean:36` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) (z w : UnitSphere g) :
    lineProjection g z = lineProjection g w ↔ w = z ∨ w = g.reverse z :=
  g.line_eq_iff z w
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
