---
id: GE-X-blpSmoothProjection
kind: theorem
status: statement-specified
source: "BLP §2.1.2 (2.4), arXiv 2301.07391v3 p. 8 · overleaf/sections/02-preliminaries.tex:146-157 · paper/sections/02-preliminaries.tex:89-100"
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

# GE-X-blpSmoothProjection: BLP §2.1.2 (2.4), arXiv 2301.07391v3 p. 8

## Statement

[BLP, 2301.07391v3, §2.1.2, (2.4)–(2.5), p. 8](https://arxiv.org/pdf/2301.07391v3#page=8)

> “More precisely, any $u\in C^\infty(SM)$ can be expanded as: $u=\sum_{k\in\mathbb Z}u_k$ with $u_k\in C^\infty(M,\Omega_k)$, $\Omega_k(x):=\ker(V-ik)|_{C^\infty(S_xM)}$.”

## Conventions

**Normalization.** Use the embedded smooth mode as a function on SM. In bilinear distribution pairing the dual test has opposite mode, obtained by replacing k with −k. Use probability Haar measure on each fibre.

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
theorem blpSmoothProjection : External.BLPSmoothProjection B M
```

Predicate body in its original local context.

```lean
def BLPSmoothProjection : Prop :=
  ∀ (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation IB M (Fin 2)),
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (f : g.Sphere → ℂ) (k : ℤ), SmoothTest o f → SmoothTest o (dualMode o k f)
```

- Adapt `ExternalInputs.blpSmoothProjection` from `formalization/ExternalInputs/BLP.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.External.BLPSmoothProjection` from `formalization/GrassmannianEquidistribution/Paper/External/BLP.lean:47` at `836d63c`.

## Open issues



## Review log
