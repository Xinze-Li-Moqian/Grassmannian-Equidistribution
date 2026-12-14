---
id: GE-D1-law
kind: definition
status: audited
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:12-23 · paper/sections/01-introduction.tex:17-28"
package: geometry
statement_inputs: [GE-D1-liouville, GE-D1-line, GE-D1-lines, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.lineProbability
lean_module: GrassmannianYangyang.Frozen.Geometry.LineProbability
lean_fingerprint: n1:00000000ca6c5850:00000000aa2a69c9
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-law: Grassmannian probability

## Statement

Push Liouville probability forward by the tangent-line map. The resulting conditional angle modulo π is dθ/π.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-line](GE-D1-line.md), [GE-D1-lines](GE-D1-lines.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Project representation. The metric fixes a projective frame model for the bundle of unoriented lines. The identification with the metric-independent bundle sends each line to itself in its tangent space. Projective changes of frame give continuous inverse maps in local trivializations. Transport the tests and pushforward law by this identification.

Frozen `GrassmannianYangyang.lineProbability` in `GrassmannianYangyang.Frozen.Geometry.LineProbability`. Reused by a transparent abbreviation. Pushforward of Liouville probability to unoriented lines.

- Import `GrassmannianEquidistribution.SmoothMetric.grassmannianProbability` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:42` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (H : C(TangentLines g, ℝ)) : ℝ :=
  ∫ P, H P ∂(lineProbability g : Measure (TangentLines g))
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
