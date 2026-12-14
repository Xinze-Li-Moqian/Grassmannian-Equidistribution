---
id: GE-X-symplecticReturn
kind: theorem
status: statement-frozen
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
lean_target: GrassmannianYangyang.externalSymplecticReturn
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalSymplecticReturn
lean_fingerprint: n1:000000003044540c
---

# GE-X-symplecticReturn: Contreras §2 pp. 766–767

## Statement

[Contreras, Annals 172 (2010), §2, pp. 766–767](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=8)

> “The canonical symplectic form $\omega:=d\lambda$ is invariant under the geodesic flow and nondegenerate on $N(\theta)$. We choose the local hypersurface $\Sigma$ above such that $T_\theta\Sigma=N(\theta)$. The linearized Poincaré map $P_g(\theta):=d_\theta P_g(\Sigma,\theta)$ is an $\omega$-symplectic linear map on $N(\theta)$ and $P_g(J(0),\dot J(0))=(J(a),\dot J(a))$, where $J$ is a normal Jacobi field along the geodesic $\pi\circ\gamma$ and $\dot J$ denotes the covariant derivative along the geodesic.”

Let g be a smooth Riemannian metric on a closed (n+1)-manifold M, θ∈SM and a>0 with φₐθ=θ. For a local transverse hypersurface Σ through θ choose the return branch near a. On neighborhoods of θ in Σ it has differentiable return time δ with δ(θ)=a and is a local diffeomorphism P(ϑ)=φ_{δ(ϑ)}ϑ. Choose TθΣ=ker λθ. Then ω=dλ is nondegenerate on ker λθ and DθP is symplectic on that space. For every normal Jacobi field J along t↦πφₜθ, DθP(J(0),DₜJ(0))=(J(a),DₜJ(a)).

## Conventions

Contreras §2, last two paragraphs of p. 766 and first paragraph of p. 767, before the jet definition. This is an unnumbered construction. The Levi-Civita horizontal and vertical splitting gives λθ(h,v)=g(θ,h) and ker λθ=θ⊥⊕θ⊥ inside TθSM. The flow preserves λ and dλ. No prime-period or genericity condition is imposed.

**Project application outside the stub.** In dimension two, shrink Σ so that the restriction of dλ stays nondegenerate by continuity. For a tangent vector v at ϑ, DP(v)=Dφ_{δ(ϑ)}(v)+dδ(v)X(P(ϑ)). The flow generator X lies in the kernel of dλ on SM, so the time-correction terms vanish when pairing two such derivatives. Flow invariance yields P*(dλ|Σ)=dλ|Σ. See paper/sections/03-conjugate-points.tex:231–234 and the last sentence before the jet definition on Contreras p. 767. Choose local section coordinates centered at θ and build the regular flow box separately. Conjugate the derivative and pull back the nonzero alternating form to the coordinate plane. Its preservation yields determinant one. The time and map need only be defined as germs.

Checked PDF SHA-256 `6bfa8dfc42bebb98f9590907f4ec6f5e5a078b1b08cf18bf0ce8bd8a47731be0`.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Frozen external stub candidate `GrassmannianYangyang.externalSymplecticReturn` in `GrassmannianYangyang.Frozen.Paper.ExternalSymplecticReturn` (revision 3, addressing `ctx_3201aa5fe0af` after Option B `msg_9f24e35baa8a`). States solely the cited Contreras §2 pp. 766–767 construction: an open neighborhood `U` of `0` in `ker λ_θ = θ⊥ ⊕ θ⊥`, a `C^∞` local transverse hypersurface `σ : ker λ_θ → S_gM` on `U` matching the Levi-Civita horizontal-vertical splitting at `0`, a local return diffeomorphism `(P, Q)` with differentiable hitting time `δ` near `γ.period` on neighborhoods of `0`, preservation of the canonical symplectic form `ω = dλ` (`⟨v₁, h₂⟩ - ⟨h₁, v₂⟩`) on `ker λ_θ` by `D_0 P`, and the normal Jacobi-field identity `D_0 P(J(0), D_t J(0)) = (J(a), D_t J(a))`. Drops the bundled `FlowCoordinates` and ambient tangent-bundle projection extension (which remain internal project work).

Registered external obligation. The strict predicate in `../formalization` (below, retained for reference) bundled `FlowCoordinates`; `GrassmannianYangyang.externalSymplecticReturn` implements the stricter Option B boundary without `FlowCoordinates`.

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

None concerning the cited statement. The project application remains to be verified separately.

## Review log
- 2026-12-13 | reviewer: ctx_1da7bf969964 | scope: statement | verdict: fail | campaign/reviews/dynamics-symplectic-return-statement-v1.md
- 2026-12-13 | reviewer: ctx_3201aa5fe0af | scope: statement | verdict: fail | campaign/reviews/dynamics-symplectic-return-statement-v2.md
- 2026-12-13 | reviewer: ctx_3541524a39d7 | scope: statement | verdict: pass | campaign/reviews/dynamics-symplectic-return-statement-v3.md
