---
id: GE-X-liStaffa
kind: theorem
status: scaffold
source: "Li–Staffa Thm. 1.1, arXiv 2205.13694v3 pp. 1–2 · paper/sections/01-introduction.tex:5-8 · paper/sections/03-conjugate-points.tex:214-215 · paper/sections/06-conclusion.tex:19-23"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-curve, GE-D1-area]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
---

# GE-X-liStaffa: Li–Staffa Thm. 1.1, arXiv 2205.13694v3 pp. 1–2

## Statement

Generic base equidistribution with smooth tests.

## Conventions

Use exactly the registered binders and strict predicate below. The file header gives the cited edition and specialization.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-curve](GE-D1-curve.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M]
variable (B M) in
theorem liStaffa : External.LiStaffa B M
```

Predicate body in its original local context.

```lean
def LiStaffa : Prop :=
  finrank ℝ B = 2 →
  ∀ᶠ g in residual (SmoothMetric B M),
    ∃ (c : ℕ → ℝ → M) (ℓ : ℕ → ℝ), (∀ j, g.IsClosedGeodesic (c j) (ℓ j)) ∧
      ∀ F : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯,
        Tendsto (fun n ↦ (∑ j ∈ range (n+1), ∫ t in (0 : ℝ)..ℓ j, F (c j t)) /
          (∑ j ∈ range (n+1), ℓ j)) atTop (𝓝 (⨍ x, F x ∂(g.area : Measure M)))
```

- Adapt `ExternalInputs.liStaffa` from `formalization/ExternalInputs/LiStaffa.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.External.LiStaffa` from `formalization/GrassmannianEquidistribution/Paper/External/LiStaffa.lean:34` at `836d63c`.

## Open issues



## Review log
