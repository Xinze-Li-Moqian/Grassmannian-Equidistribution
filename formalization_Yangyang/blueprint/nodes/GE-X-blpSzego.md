---
id: GE-X-blpSzego
kind: theorem
status: scaffold
source: "BLP Def. 2.3, (2.8), (4.1), arXiv 2301.07391v3 pp. 9, 16 · overleaf/sections/02-preliminaries.tex:167-176 · paper/sections/02-preliminaries.tex:118-134"
package: literature
statement_inputs: [GE-D2-mode, GE-D1-liouville]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
---

# GE-X-blpSzego: BLP Def. 2.3, (2.8), (4.1), arXiv 2301.07391v3 pp. 9, 16

## Statement

Szegő identity for an invariant distribution with smooth modes 0, −1 and 1.

## Conventions

Use exactly the registered binders and strict predicate below. The file header gives the cited edition and specialization.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-liouville](GE-D1-liouville.md).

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
  [MeasurableSpace M] [BorelSpace M] [Fact (finrank ℝ B = 2)]
variable (B M) in
theorem blpSzego : External.BLPSzego B M
```

Predicate body in its original local context.

```lean
def BLPSzego : Prop :=
  ∀ (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation IB M (Fin 2)),
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (u : (g.Sphere → ℂ) → ℂ) (a b c : g.Sphere → ℂ),
      IsDistribution o u → WeakFirstIntegral o u →
      SmoothTest o a → SmoothTest o b → SmoothTest o c →
      HasMode o u 0 (functionPairing g.liouville a) →
      HasMode o u (-1) (functionPairing g.liouville b) →
      HasMode o u 1 (functionPairing g.liouville c) →
      ∃ S, IsSzego o u S ∧
      ∀ f, SmoothTest o f → -S (flowDerivative f) =
        functionPairing g.liouville
          (fun z ↦ (flowDerivative a z + Complex.I * horizontalDerivative o a z) / 2 -
                   (flowDerivative b z - Complex.I * horizontalDerivative o b z) / 2) f
```

- Adapt `ExternalInputs.blpSzego` from `formalization/ExternalInputs/BLP.lean:44` at `836d63c`.
- Import `GrassmannianEquidistribution.External.BLPSzego` from `formalization/GrassmannianEquidistribution/Paper/External/BLP.lean:63` at `836d63c`.

## Open issues



## Review log
