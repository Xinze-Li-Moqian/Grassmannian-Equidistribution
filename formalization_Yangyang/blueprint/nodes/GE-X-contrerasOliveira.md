---
id: GE-X-contrerasOliveira
kind: theorem
status: scaffold
source: "Contreras–Oliveira Thm. A, arXiv 2205.14848v2 p. 2 · overleaf/sections/02-preliminaries.tex:349-354 · paper/sections/02-preliminaries.tex:161-166 · paper/sections/03-conjugate-points.tex:261-265"
package: literature
statement_inputs: [GE-D2-KS, GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
---

# GE-X-contrerasOliveira: Contreras–Oliveira Thm. A, arXiv 2205.14848v2 p. 2

## Statement

Off-orbit homoclinic existence via asymptotic phases on an oriented smooth Kupka–Smale surface.

## Conventions

Use exactly the registered binders and strict predicate below. The file header gives the cited edition and specialization.

See [GE-D2-KS](GE-D2-KS.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology
open GrassmannianEquidistribution
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [Fact (Module.finrank ℝ B = 2)]
local notation "IB" => 𝓘(ℝ, B)
variable (B M) in
theorem contrerasOliveira : External.ContrerasOliveira B M
```

Predicate body in its original local context.

```lean
def External.ContrerasOliveira : Prop :=
  ∀ (_ : TauCeti.Manifold.Orientation IB M (Fin 2)) (g : SmoothMetric B M),
    g.KupkaSmale → ∀ γ : g.flow.PeriodicTrajectory,
      g.HyperbolicReturn γ.point γ.period →
      ∃ q, q ∉ g.flow.orbit γ.point ∧ AsymptoticPhase g.flow γ.point q atTop ∧
        AsymptoticPhase g.flow γ.point q atBot
```

- Adapt `ExternalInputs.contrerasOliveira` from `formalization/ExternalInputs/ContrerasOliveira.lean:35` at `836d63c`.
- Import `GrassmannianEquidistribution.External.ContrerasOliveira` from `formalization/GrassmannianEquidistribution/Paper/External/ContrerasOliveira.lean:27` at `836d63c`.

## Open issues



## Review log
