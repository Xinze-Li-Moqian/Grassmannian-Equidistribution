---
id: GE-X-blpSzego
kind: theorem
status: statement-specified
source: "BLP Def. 2.3, (2.8), (4.1), arXiv 2301.07391v3 pp. 9, 16 · overleaf/sections/02-preliminaries.tex:167-176 · paper/sections/02-preliminaries.tex:118-134"
package: literature
statement_inputs: [GE-D2-mode, GE-D1-liouville]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
---

# GE-X-blpSzego: BLP Def. 2.3, (2.8), (4.1), arXiv 2301.07391v3 pp. 9, 16

## Statement

[BLP, 2301.07391v3, Definition 2.3 and (2.8), p. 9, also (4.1), p. 16](https://arxiv.org/pdf/2301.07391v3#page=9)

> “The Szegő projector $S:L^2(SM)\to L^2(SM)$ is the $L^2$-orthogonal projector onto holomorphic functions, namely $S(\sum_k u_k)=\sum_{k\ge0}u_k$. We have the commutation formula: $[S,X]f=\eta_+ f_{-1}-\eta_- f_0$.”

The projector $S$ retains modes $k\ge0$. The commutator identity is $[S,X]f=\eta_+ f_{-1}-\eta_- f_0$. [Equation (4.1)](https://arxiv.org/pdf/2301.07391v3#page=16) gives $(X+\pi^*\phi)Su=S(X+\pi^*\phi)u+\eta_-u_0-\eta_+u_{-1}$.

## Conventions

**Normalization.** Set the potential to zero and Xu = 0, assume smooth low modes and write X acting by negative transpose. The source proof of the project application uses Fourier support instead.

Checked PDF SHA-256 `897afa2d1b5176f5194d1662d98d43592178cf92311795536bd84e382e2cb774`.

Optional project substitute for the elementary mode argument. GE-S2-Szego uses GE-S2-Fourier instead.

The quotation uses the cited edition with mathematical typography normalized. The specialization in the registered predicate is the external obligation.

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
