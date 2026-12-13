---
id: GE-X-blpExpansion
kind: theorem
status: statement-specified
source: "BLP §2.1.2 after (2.5), arXiv 2301.07391v3 p. 8 · overleaf/sections/02-preliminaries.tex:146-157 · paper/sections/02-preliminaries.tex:89-100"
package: literature
statement_inputs: [GE-D2-mode]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
---

# GE-X-blpExpansion: BLP §2.1.2 after (2.5), arXiv 2301.07391v3 p. 8

## Statement

[BLP, 2301.07391v3, §2.1.2 after (2.5), p. 8](https://arxiv.org/pdf/2301.07391v3#page=8)

> “More generally, the expansion (2.4) holds for any distribution $u\in\mathcal D'(SM)$ by writing $u=\sum_k u_k$, where $u_k\in\mathcal D'(M,\Omega_k)\subset\mathcal D'(SM)$ is defined by setting: $\forall\phi\in C^\infty(SM),\ \langle u_k,\phi\rangle:=\langle u,\phi_k\rangle$.”

## Conventions

**Normalization.** The project uses complex-linear testing with negative phase for coefficients. Convert the dual pairing to opposite test mode and take symmetric partial sums on each test. No pointwise convergence is implied.

Checked PDF SHA-256 `897afa2d1b5176f5194d1662d98d43592178cf92311795536bd84e382e2cb774`.

The quotation uses the cited edition with mathematical typography normalized. The specialization in the registered predicate is the external obligation.

See [GE-D2-mode](GE-D2-mode.md).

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
theorem blpExpansion : External.BLPExpansion B M
```

Predicate body in its original local context.

```lean
def BLPExpansion : Prop :=
  ∀ (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation IB M (Fin 2)),
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ u : (g.Sphere → ℂ) → ℂ, IsDistribution o u →
      ∀ f, SmoothTest o f →
        Tendsto (fun n : ℕ ↦ u (dualMode o 0 f) + ∑ k ∈ range n,
          (u (dualMode o ((k : ℤ) + 1) f) + u (dualMode o (-((k : ℤ) + 1)) f)))
          atTop (𝓝 (u f))
```

- Adapt `ExternalInputs.blpExpansion` from `formalization/ExternalInputs/BLP.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.External.BLPExpansion` from `formalization/GrassmannianEquidistribution/Paper/External/BLP.lean:53` at `836d63c`.

## Open issues



## Review log
