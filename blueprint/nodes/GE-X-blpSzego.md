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

Let (M,g) be a smooth closed oriented Riemannian surface, SM its unit tangent bundle, V the positive rotation generator and Ωₖ(x)=ker(V−ik) on smooth complex functions on SₓM (BLP pp. 7–8). Identify sections with their fibre evaluations on SM. For S the orthogonal projection onto the closed sum of degrees k≥0, every smooth f satisfies (SX−XS)f=η₊f₋₁−η₋f₀. In the distributional setting of Theorem 4.1, p. 16, if φ∈C∞(M), u∈D′(SM), every mode of u is smooth, and $(X+\pi^*\phi)u$ is smooth, [equation (4.1)](https://arxiv.org/pdf/2301.07391v3#page=16) gives $(X+\pi^*\phi)Su=S((X+\pi^*\phi)u)+\eta_-u_0-\eta_+u_{-1}$.

## Conventions

Here X is the geodesic generator, H=[V,X], η±=(X∓iH)/2 and $\pi^*\phi$ denotes multiplication by the pullback from the base. The nonnegative-mode sum includes degree zero. In the proof of (4.1) all modes are smooth under condition (ii).

**Project application outside the stub.** GE-S2-Szego uses GE-S2-Fourier directly. For the alternative commutator argument set φ=0 and Xu=0. Check the required mode regularity and pass from the sum including zero to the strictly positive sum by subtracting u₀. Transpose X with a minus sign for Liouville bilinear tests.

Checked PDF SHA-256 `897afa2d1b5176f5194d1662d98d43592178cf92311795536bd84e382e2cb774`.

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

Equation (4.1) occurs in the proof under the smooth-mode hypothesis. For use beyond that setting, justify the distributional commutator by testing (2.8) by duality.

## Review log
