---
id: GE-T2.8
kind: theorem
status: statement-specified
source: "§2 Theorem 2.8 · BLP Cor. 4.2, arXiv 2301.07391v3 p. 17 · thm:singular-support (overleaf/sections/02-preliminaries.tex:246) · overleaf/sections/02-preliminaries.tex:245-252 · paper/sections/02-preliminaries.tex:101-104"
package: literature
statement_inputs: [GE-D2-mode, GE-D1-liouville, GE-D1-jacobi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
---

# GE-T2.8: Theorem 2.8 · BLP Cor. 4.2, arXiv 2301.07391v3 p. 17

## Statement

[BLP, 2301.07391v3, Corollary 4.2, p. 17](https://arxiv.org/pdf/2301.07391v3#page=17)

> “Let $u\in\mathcal D'(SM)$ be such that $Xu=0$ and $u_0+u_1\in C^\infty(M,\Omega_0\oplus\Omega_1)$. Then the singular support of $u$ is a closed invariant set in $SM$ free of conjugate points.”

Let $(M,g)$ be a closed oriented Riemannian surface. If
$u\in\mathcal D'(S_gM)$ satisfies $Xu=0$ and its modes $u_0,u_1$
are smooth, then $\mathrm{sing\,supp} u$ is a closed invariant set and
$\gamma_{x,v}$ has no conjugate points for every
$(x,v)\in\mathrm{sing\,supp} u$.

## Conventions

**Normalization.** Use the smooth singular support, the full geodesic through each of its points and the two components of the smooth direct sum separately. The base is closed and oriented.

Checked PDF SHA-256 `897afa2d1b5176f5194d1662d98d43592178cf92311795536bd84e382e2cb774`.

The quotation uses the cited edition with mathematical typography normalized. The specialization in the registered predicate is the external obligation.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-jacobi](GE-D1-jacobi.md).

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
theorem blpSingularSupport : External.BLPSingularSupport B M
```

Predicate body in its original local context.

```lean
def BLPSingularSupport : Prop :=
  ∀ (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation IB M (Fin 2)),
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (u : (g.Sphere → ℂ) → ℂ) (a b : g.Sphere → ℂ),
      IsDistribution o u → WeakFirstIntegral o u → SmoothTest o a → SmoothTest o b →
      HasMode o u 0 (functionPairing g.liouville a) →
      HasMode o u 1 (functionPairing g.liouville b) →
      let S := singularSupport o g.liouville u
      IsClosed S ∧ (∀ (t : ℝ) (z : g.Sphere), g.flow t z ∈ S ↔ z ∈ S) ∧
        ∀ z ∈ S, ¬g.conjugateDirection z
```

- Adapt `ExternalInputs.blpSingularSupport` from `formalization/ExternalInputs/BLP.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.External.BLPSingularSupport` from `formalization/GrassmannianEquidistribution/Paper/External/BLP.lean:79` at `836d63c`.

## Open issues



## Review log
