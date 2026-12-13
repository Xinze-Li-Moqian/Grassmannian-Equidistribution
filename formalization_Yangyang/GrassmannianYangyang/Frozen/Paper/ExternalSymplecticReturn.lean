module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Basic

@[expose] public noncomputable section

open Bundle CovariantDerivative Filter Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang

universe u v

/-- Contreras, *Annals of Mathematics* 172 (2010), §2, pp. 766–767. For every
smooth Riemannian metric `g` on a closed surface (`finrank ℝ B = 2`) and every
marked periodic trajectory `γ` with initial unit vector `θ = γ.point` and
period `a = γ.period`, there exist an open neighborhood `U` of `0` in
`ker λ_θ = θ⊥ ⊕ θ⊥`, a `C^∞` local transverse hypersurface `σ : ker λ_θ → S_gM`
on `U` (matching the Levi-Civita horizontal-vertical splitting at `0`), and a
local return diffeomorphism `(P, Q)` with differentiable hitting time `δ` near
`a` on neighborhoods of `0` such that `D_0 P` preserves the canonical symplectic
form `ω = dλ` (`(h₁, v₁), (h₂, v₂) ↦ ⟨v₁, h₂⟩ - ⟨h₁, v₂⟩`) on `ker λ_θ` and
sends `(J(0), D_t J(0))` to `(J(a), D_t J(a))` for every normal Jacobi field
`J` along `t ↦ π(φ_t θ)`. Regular flow-box and ambient projection extensions
remain project work outside this stub (coordinator Option B, `msg_9f24e35baa8a`). -/
theorem externalSymplecticReturn
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] :
    ∀ (g : GrassmannianEquidistribution.SmoothMetric B M)
      (γ : g.flow.PeriodicTrajectory),
      letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨g.toRiemannianMetric⟩
      let θ : g.Sphere := γ.point
      let a : ℝ := γ.period
      let c : ℝ → M := fun t ↦ (g.flow t θ).val.proj
      let Nθ : Type u :=
        (Submodule.span ℝ ({θ.val.snd} : Set (TangentSpace 𝓘(ℝ, B) θ.val.proj)))ᗮ ×
        (Submodule.span ℝ ({θ.val.snd} : Set (TangentSpace 𝓘(ℝ, B) θ.val.proj)))ᗮ
      ∃ (U : Set Nθ) (σ : Nθ → g.Sphere) (P : Nθ → Nθ) (δ : Nθ → ℝ) (Q : Nθ → Nθ),
        IsOpen U ∧ (0 : Nθ) ∈ U ∧
        σ 0 = θ ∧
        ContMDiffOn 𝓘(ℝ, Nθ) (𝓘(ℝ, B)).tangent ∞ (fun u : Nθ ↦ (σ u).val) U ∧
        (∀ (u : Nθ),
          mfderiv 𝓘(ℝ, Nθ) 𝓘(ℝ, B) (fun w : Nθ ↦ (σ w).val.proj) 0 u = u.1.val) ∧
        (∀ (u : Nθ),
          alongCurve (leviCivitaConnection 𝓘(ℝ, B) M)
            (fun t : ℝ ↦ (σ (t • u)).val.proj)
            (fun t : ℝ ↦ (σ (t • u)).val.snd) 0 = u.2.val) ∧
        P 0 = 0 ∧ (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), DifferentiableAt ℝ P u) ∧
        Q 0 = 0 ∧ (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), DifferentiableAt ℝ Q u) ∧
        (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), Q (P u) = u) ∧
        (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), P (Q u) = u) ∧
        δ 0 = a ∧ (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), DifferentiableAt ℝ δ u) ∧
        (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), σ (P u) = g.flow (δ u) (σ u)) ∧
        (∀ (w₁ : Nθ) (w₂ : Nθ),
          inner ℝ (fderiv ℝ P 0 w₁).2.val (fderiv ℝ P 0 w₂).1.val -
            inner ℝ (fderiv ℝ P 0 w₁).1.val (fderiv ℝ P 0 w₂).2.val =
          inner ℝ w₁.2.val w₂.1.val - inner ℝ w₁.1.val w₂.2.val) ∧
        (∀ (J : ∀ (t : ℝ), TangentSpace 𝓘(ℝ, B) (c t)),
          IsJacobiFieldOn 𝓘(ℝ, B) c J univ →
          (∀ (t : ℝ), inner ℝ (curveVelocity 𝓘(ℝ, B) c t) (J t) = 0) →
          ∀ (w₀ : Nθ) (wₐ : Nθ)
            (h0 : c 0 = θ.val.proj) (ha : c a = θ.val.proj),
            h0 ▸ J 0 = w₀.1.val →
            h0 ▸ alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) c J 0 = w₀.2.val →
            ha ▸ J a = wₐ.1.val →
            ha ▸ alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) c J a = wₐ.2.val →
            fderiv ℝ P 0 w₀ = wₐ) := by sorry

end GrassmannianYangyang
