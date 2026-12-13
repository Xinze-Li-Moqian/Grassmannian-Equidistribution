---
id: GE-X-primeReturnPerturbation
kind: theorem
status: scaffold
source: "Contreras-Barandiarán–Paternain §4 Cor. 4.2, proof of Thm. 4.1 pp. 14–25 (24)–(26),(31) · paper/sections/05-selection.tex:62-95"
package: literature
statement_inputs: [GE-D2-return, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
---

# GE-X-primeReturnPerturbation: Contreras-Barandiarán–Paternain §4 Cor. 4.2, proof of Thm. 4.1 pp. 14–25 (24)–(26),(31)

## Statement

Fixed-prime trace perturbation in every smooth neighborhood by sufficiently small left rotations. The uniform C² statement alone does not give this.

## Conventions

Use exactly the registered binders and strict predicate below. The file header gives the cited edition and specialization.

See [GE-D2-return](GE-D2-return.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open GrassmannianEquidistribution
open scoped ContDiff Manifold
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [ConnectedSpace M] [Fact (Module.finrank ℝ B = 2)]
variable (B M) in
theorem primeReturnPerturbation : External.PrimeReturnPerturbation B M
```

Predicate body in its original local context.

```lean
def PrimeReturnPerturbation : Prop :=
  ∀ (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory),
    γ.period = g.flow.minimalPeriod γ.point →
    ∀ U ∈ 𝓝 g, ∃ τ κ : ℝ, g.HasReturnTrace γ τ ∧
      ∀ᶠ r : P in 𝓝 (1,0), r.1 ^ 2 + r.2 ^ 2 = 1 →
        ∃ h ∈ U, ∃ β : h.flow.PeriodicTrajectory, h.HasReturnTrace β (r.1 * τ + r.2 * κ)
```

- Adapt `ExternalInputs.primeReturnPerturbation` from `formalization/ExternalInputs/GeodesicReturn.lean:50` at `2341bde`.
- Import `GrassmannianEquidistribution.External.PrimeReturnPerturbation` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean:43` at `2341bde`.

## Open issues



## Review log
