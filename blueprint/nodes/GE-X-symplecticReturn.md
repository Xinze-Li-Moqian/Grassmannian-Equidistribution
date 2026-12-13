---
id: GE-X-symplecticReturn
kind: theorem
status: statement-specified
source: "Contreras §2 pp. 766–767 · overleaf/sections/02-preliminaries.tex:299-305 · paper/sections/02-preliminaries.tex:155-157 · paper/sections/03-conjugate-points.tex:231-237"
package: literature
statement_inputs: [GE-D2-return]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
---

# GE-X-symplecticReturn: Contreras §2 pp. 766–767

## Statement

[Contreras, Annals 172 (2010), §2, pp. 766–767](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=8)

> “The canonical symplectic form $\omega:=d\lambda$ is invariant under the geodesic flow and nondegenerate on $N(\theta)$. We choose the local hypersurface $\Sigma$ above such that $T_\theta\Sigma=N(\theta)$. The linearized Poincaré map $P_g(\theta):=d_\theta P_g(\Sigma,\theta)$ is an $\omega$-symplectic linear map on $N(\theta)$ and $P_g(J(0),\dot J(0))=(J(a),\dot J(a))$, where $J$ is a normal Jacobi field along the geodesic $\pi\circ\gamma$ and $\dot J$ denotes the covariant derivative along the geodesic.”

## Conventions

**Normalization.** Use a smooth local flow box, the time correction with value the marked period, and the induced nonzero alternating form on the transverse plane. Its preservation gives determinant one. Compositions handle iterates, with no generic-jet hypothesis.

Checked PDF SHA-256 `6bfa8dfc42bebb98f9590907f4ec6f5e5a078b1b08cf18bf0ce8bd8a47731be0`.

The quotation uses the cited edition with mathematical typography normalized. The specialization in the registered predicate is the external obligation.

See [GE-D2-return](GE-D2-return.md).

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
  [CompactSpace M] [T2Space M] [Fact (Module.finrank ℝ B = 2)]
variable (B M) in
theorem symplecticReturn : External.SymplecticReturn B M
```

Predicate body in its original local context.

```lean
def External.SymplecticReturn : Prop :=
  ∀ (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory),
    ∃ (e : FlowCoordinates g.flow γ.point P) (G : P → P) (δ : P → ℝ),
      e.Regular (IB).tangent (fun w ↦ (w.val : TM)) ∧ G 0 = 0 ∧
      DifferentiableAt ℝ G 0 ∧ δ 0 = γ.period ∧ DifferentiableAt ℝ δ 0 ∧
      (∀ᶠ y in 𝓝 0, e.slice (G y) = g.flow (δ y) (e.slice y)) ∧
      ∃ Ω : AlternatingMap ℝ P ℝ (Fin 2), Ω ≠ 0 ∧
        ∀ v : Fin 2 → P, Ω (fderiv ℝ G 0 ∘ v) = Ω v
```

- Adapt `ExternalInputs.symplecticReturn` from `formalization/ExternalInputs/SymplecticReturn.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.External.SymplecticReturn` from `formalization/GrassmannianEquidistribution/Paper/External/SymplecticReturn.lean:34` at `836d63c`.

## Open issues



## Review log
