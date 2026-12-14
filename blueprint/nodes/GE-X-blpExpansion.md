---
id: GE-X-blpExpansion
kind: theorem
status: statement-frozen
source: "BLP §2.1.2 after (2.5), arXiv 2301.07391v3 p. 8 · overleaf/sections/02-preliminaries.tex:146-157 · paper/sections/02-preliminaries.tex:89-100"
package: literature
statement_inputs: [GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalModeExpansion
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalModeExpansion
lean_fingerprint: n1:000000000a0a8a9d
---

# GE-X-blpExpansion: BLP §2.1.2 after (2.5), arXiv 2301.07391v3 p. 8

## Statement

[BLP, 2301.07391v3, §2.1.2 after (2.5), p. 8](https://arxiv.org/pdf/2301.07391v3#page=8)

> “More generally, the expansion (2.4) holds for any distribution $u\in\mathcal D'(SM)$ by writing $u=\sum_k u_k$, where $u_k\in\mathcal D'(M,\Omega_k)\subset\mathcal D'(SM)$ is defined by setting: $\forall\phi\in C^\infty(SM),\ \langle u_k,\phi\rangle:=\langle u,\phi_k\rangle$.”

Let (M,g) be a smooth closed oriented Riemannian surface, SM its unit tangent bundle, V the positive rotation generator and Ωₖ(x)=ker(V−ik) on smooth complex functions on SₓM (BLP pp. 7–8). Identify sections with their fibre evaluations on SM. For every complex distribution u∈D′(SM) and every k∈ℤ the degree k distribution uₖ is given by ⟨uₖ,φ⟩=⟨u,φₖ⟩ for every smooth test φ. It belongs to D′(M,Ωₖ) under the embedding of p. 8, and u=∑_{k∈ℤ}uₖ distributionally.

## Conventions

In the draft the conjugation is on the test only. The sum over ℤ against each fixed smooth test can be read unconditionally. Repeated integration by parts in rotation gives rapid decay of the projected tests in every fixed smooth seminorm on the compact bundle. Applying a finite-order distribution therefore gives an absolutely summable scalar series with the same symmetric sums (BLP §2.1.2, p. 8).

Read the displayed pairing sesquilinearly, linear in u and conjugate-linear in the test, as for the orthogonal projection. Convergence means convergence against each smooth test, using symmetric partial sums. No pointwise convergence is asserted.

**Project application outside the stub.** For GE-S2-Fourier set B(u,φ)=⟨u,conj φ⟩. Since (conj φ)ₖ=conj(φ₋ₖ), B(uₖ,φ)=⟨u,(conj φ)ₖ⟩=B(u,φ₋ₖ). Thus the project’s complex-bilinear tests take the opposite degree without changing the sign of the mode of u.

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

The p. 8 display gives the same test index but does not spell out scalar linearity in each slot. The pairing convention here is the one compatible with the stated orthogonal projection.

## Review log
- 2026-12-13 | reviewer: ctx_29d951274ecd | scope: statement | verdict: pass | campaign/reviews/literature-seven-statement-v2.md
