---
id: GE-D1-lines
kind: definition
status: audited
source: "§1 sec:intro (overleaf/sections/01-introduction.tex:1) · overleaf/sections/01-introduction.tex:3-7 · paper/sections/01-introduction.tex:12-15"
package: geometry
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.TangentLines
lean_module: GrassmannianYangyang.Frozen.Geometry.TangentLines
lean_fingerprint: n1:0000000024192452:0000000026261f4f
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D1-lines: Unoriented line bundle

## Statement

The real projective tangent bundle consists of (x,P) with P a one-dimensional unoriented subspace of TₓM, with the bundle topology and Borel sets. The parameter g fixes a model while the line stays unoriented.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Project representation. The metric fixes a projective frame model for the bundle of unoriented lines. The identification with the metric-independent bundle sends each line to itself in its tangent space. Projective changes of frame give continuous inverse maps in local trivializations. Transport the tests and pushforward law by this identification.

Frozen `GrassmannianYangyang.TangentLines` in `GrassmannianYangyang.Frozen.Geometry.TangentLines`. Reused by a transparent abbreviation. The bundle of unoriented tangent lines.

- Import `GrassmannianEquidistribution.SmoothMetric.Grassmannian` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.Lines` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Lines.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.linesMeasurable` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.linesBorel` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:47` at `836d63c`.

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
    (g : SmoothMetric B M) : TopologicalSpace (TangentLines g) := inferInstance
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] (g : SmoothMetric B M) (H : C(TangentLines g, ℝ)) :
    Continuous (H.comp g.line) := (H.comp g.line).continuous
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
