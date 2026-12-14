-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/LatticeExpansion.lean (last changed d40ad8a472, sha256 125edf8b199a33064bc03f87d33b5ec850486ef0c1c6513a3409fd348edcbbc9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.PhaseIntegral
public import TauCeti.Analysis.Distribution.WaveFrontSet.ChangeOfVariables
import TauCeti.Algebra.Module.ZLattice.Scaling
import TauCeti.Algebra.Module.ZLattice.Summable

/-!
# The Fourier expansion used in the analytic pullback estimate

A single lattice works for every member of the bounded sequence. Its
spacing only depends on the auxiliary cutoff on the target chart.
-/

public section

open Set TopologicalSpace TestFunction Distribution
open scoped Distributions ContDiff

namespace GrassmannianEquidistribution.Microlocal

universe u

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω U : Opens E} {e : OpenPartialHomeomorph E E}
  {he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source} {he' : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target}
  {hU : (U : Set E) ⊆ e.source} {hUΩ : MapsTo e U Ω}

theorem exists_lattice_expansion (χ : 𝓓(Ω, ℂ)) (hχ : ∀ x ∈ U, χ (e x) = 1) :
    ∃ (ι : Type u) (v : ι → E) (κ : ℂ),
      (Summable fun i ↦ ((1 + ‖v i‖) ^ (Module.finrank ℝ E + 1))⁻¹) ∧
      ∀ (T : 𝓓'(Ω, ℂ)) (φ : 𝓓(U, ℂ)) (η : E),
        HasSum (fun i ↦ (κ * phaseIntegral e φ (v i) η) • T.localFourier χ (v i))
          ((compCLMOfOpenPartialHomeomorph e he he' hU hUΩ T).localFourier φ η) := by
  let K : Compacts E := ⟨tsupport χ, χ.hasCompactSupport⟩
  have hK : (K : Set E) ⊆ Ω := χ.tsupport_subset
  obtain ⟨L, hd, hz, hl⟩ :=
    ZLattice.exists_forall_add_mem_eq_zero_of_isBounded K.isCompact.isBounded
  have hL : ∀ x ∈ K, ∀ ℓ : L, x + ℓ ∈ K → ℓ = 0 :=
    fun x hx ℓ h ↦ Subtype.ext (hl x hx ℓ ℓ.property h)
  let χK : 𝓓_{K}(E, ℂ) := ContDiffMapSupportedIn.of_support_subset χ.contDiff (subset_tsupport _)
  have heq : ofSupportedIn hK χK = χ := by ext; rfl
  refine ⟨ZLattice.dual L, fun m ↦ -(m : E), (ZLattice.covolume L : ℂ)⁻¹, ?_, ?_⟩
  · simp only [norm_neg]
    exact ZLattice.summable_one_add_norm_pow_inv (ZLattice.dual L)
      (by rw [ZLattice.rank ℝ]; omega)
  · intro T φ η
    have hχK : ∀ x ∈ tsupport φ, χK (e x) = 1 := fun x hx ↦ hχ x (φ.tsupport_subset hx)
    have h := hasSum_localFourier_compCLMOfOpenPartialHomeomorph
      (he := he) (he' := he') (hU := hU) (hUΩ := hUΩ) T hK L hL hχK η
    rw [heq] at h
    exact h

end GrassmannianEquidistribution.Microlocal
