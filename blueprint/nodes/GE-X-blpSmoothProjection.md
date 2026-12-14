---
id: GE-X-blpSmoothProjection
kind: theorem
status: statement-frozen
source: "BLP §2.1.2 (2.4), arXiv 2301.07391v3 p. 8 · overleaf/sections/02-preliminaries.tex:146-157 · paper/sections/02-preliminaries.tex:89-100"
package: literature
statement_inputs: [GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalSmoothProjection
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalSmoothProjection
lean_fingerprint: n1:000000000d8d7899
---

# GE-X-blpSmoothProjection: BLP §2.1.2 (2.4), arXiv 2301.07391v3 p. 8

## Statement

[BLP, 2301.07391v3, §2.1.2, (2.4)–(2.5), p. 8](https://arxiv.org/pdf/2301.07391v3#page=8)

> “More precisely, any $u\in C^\infty(SM)$ can be expanded as: $u=\sum_{k\in\mathbb Z}u_k$ with $u_k\in C^\infty(M,\Omega_k)$, $\Omega_k(x):=\ker(V-ik)|_{C^\infty(S_xM)}$.”

Let (M,g) be a smooth closed oriented Riemannian surface, SM its unit tangent bundle, V the positive rotation generator and Ωₖ(x)=ker(V−ik) on smooth complex functions on SₓM (BLP pp. 7–8). Identify sections with their fibre evaluations on SM. For every u∈C∞(SM;ℂ), u=∑_{k∈ℤ}uₖ with uₖ∈C∞(M,Ωₖ). This is the orthogonal decomposition for the Liouville L² product. For every integer k the orthogonal projection onto degree $k$ is $\pi_k^*\circ\pi_{k*}$, where $\pi_k^*$ denotes section evaluation and $\pi_{k*}$ its adjoint.

## Conventions

On a fibre the degree k summand transforms by exp(ikθ) under rotation by θ. Use the normalized angular integral dθ/(2π) for orthogonal projection.

**Project application outside the stub.** Identify uₖ(z) with the integral of u(Rθz)exp(−ikθ) over normalized angle by orthogonality. If convergence in the full smooth test topology is required, bound differentiated tails by repeated integration by parts in the rotation parameter on compact charts.

Checked PDF SHA-256 `897afa2d1b5176f5194d1662d98d43592178cf92311795536bd84e382e2cb774`.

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

Equation (2.4) does not specify a seminorm estimate or a rate of smooth convergence.

## Review log
- 2026-12-13 | reviewer: ctx_29d951274ecd | scope: statement | verdict: pass | campaign/reviews/literature-seven-statement-v2.md
