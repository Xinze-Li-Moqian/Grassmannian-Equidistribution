-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/FourierConvention.lean (last changed d40ad8a47, sha256 82cb3662bb70d7d5e94703f72759c097af7f6800a9f86babe0a497f1bb9e5942).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Analysis.Distribution.WaveFrontSet.Localization
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The cutoff convention in the notes

The notes use angular frequencies and cutoffs identically one near the point.
Tau Ceti uses cycles per unit length and initially allows any cutoff nonzero
at the point. Localization gives the freedom to insist on a plateau.
-/

@[expose] public section

noncomputable section

open Filter TopologicalSpace
open scoped Distributions Topology RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {Ω : Opens E}

/-- Pairing with a cutoff times the plane wave of angular frequency ξ. -/
def cutoffFourier (T : 𝓓'(Ω, ℂ)) (φ : 𝓓(Ω, ℂ)) (ξ : E) : ℂ :=
  T.localFourier φ ((2 * Real.pi)⁻¹ • ξ)

/-- This choice of scale gives exactly the negative phase in the notes. -/
theorem cutoffFourier_eq (T : 𝓓'(Ω, ℂ)) (φ : 𝓓(Ω, ℂ)) (ξ : E) {ψ : 𝓓(Ω, ℂ)}
    (hψ : ∀ x, ψ x = φ x * Complex.exp (-Complex.I * ⟪x, ξ⟫)) :
    cutoffFourier T φ ξ = T.complexPairing ψ := by
  apply Distribution.localFourier_eq
  intro x
  rw [hψ, ← TauCeti.fourierAtom_eq_fourierChar, TauCeti.fourierAtom_apply, real_inner_smul_right]
  congr 2
  push_cast
  have hp : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  field_simp

private theorem scale_decay {f : E → ℂ} {Γ : Set E}
    (hΓ : ∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ)
    (hf : ∀ N : ℕ, ∃ C, ∀ η ∈ Γ, (1 + ‖η‖) ^ N * ‖f η‖ ≤ C)
    {t : ℝ} (ht : 0 < t) (N : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ η ∈ Γ, (1 + ‖η‖) ^ N * ‖f (t • η)‖ ≤ C := by
  obtain ⟨C, hC⟩ := hf N
  refine ⟨(1 + t⁻¹) ^ N * max 1 C, by positivity, fun η hη ↦ ?_⟩
  have h : 1 + ‖η‖ ≤ (1 + t⁻¹) * (1 + ‖t • η‖) := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos ht, add_mul, one_mul, mul_add, mul_one,
      inv_mul_cancel_left₀ ht.ne']
    linarith [inv_pos.mpr ht, mul_nonneg ht.le (norm_nonneg η)]
  refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) h N)
    (norm_nonneg _)).trans ?_
  rw [mul_pow, mul_assoc]
  exact mul_le_mul_of_nonneg_left ((hC _ (hΓ t ht η hη)).trans (le_max_right _ _))
    (by positivity)

/-- The definition of smooth microlocal regularity from the notes, including a
single cutoff and a single open cone working for all orders of decay. -/
theorem notMem_waveFrontSet_iff_cutoff [FiniteDimensional ℝ E] {T : 𝓓'(Ω, ℂ)}
    {x ξ : E} (hx : x ∈ Ω) (hξ : ξ ≠ 0) :
    (x, ξ) ∉ T.waveFrontSet ↔
      ∃ φ : 𝓓(Ω, ℂ), (∀ᶠ y in 𝓝 x, φ y = 1) ∧
      ∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧ (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) ∧
        ∀ N : ℕ, ∃ C : ℝ, 0 < C ∧ ∀ η ∈ Γ, ‖cutoffFourier T φ η‖ ≤ C / (1 + ‖η‖) ^ N := by
  have hp : 0 < 2 * Real.pi := by positivity
  constructor
  · intro hout
    obtain ⟨U, hU, Γ, ho, hξΓ, hΓ, hdecay⟩ :=
      (Distribution.isMicrolocallySmoothAt_of_notMem_waveFrontSet hx hξ hout).exists_nhds_cone
    obtain ⟨φ, V, hV, hxV, hφ, hs⟩ :=
      TestFunction.exists_eqOn_one_tsupport_subset (n := ⊤) (𝕜 := ℂ) hU hx
    refine ⟨φ, (hV.eventually_mem hxV).mono (fun _ hy ↦ hφ hy), Γ, ho, hξΓ, hΓ, fun N ↦ ?_⟩
    obtain ⟨C, hC, h⟩ := scale_decay hΓ (hdecay φ hs) (inv_pos.mpr hp) N
    refine ⟨C, hC, fun η hη ↦ (le_div_iff₀ (by positivity)).mpr ?_⟩
    rw [mul_comm]
    exact h η hη
  · rintro ⟨φ, hφ, Γ, ho, hξΓ, hΓ, h⟩
    have hd (N : ℕ) : ∃ C, ∀ η ∈ Γ, (1 + ‖η‖) ^ N * ‖cutoffFourier T φ η‖ ≤ C := by
      obtain ⟨C, -, hC⟩ := h N
      refine ⟨C, fun η hη ↦ ?_⟩
      rw [mul_comm]
      exact (le_div_iff₀ (by positivity)).mp (hC η hη)
    intro hw
    apply (Distribution.mem_waveFrontSet_iff.mp hw).2.2
    refine Distribution.isMicrolocallySmoothAt_iff.mpr
      ⟨φ, (hφ.self_of_nhds.trans_ne one_ne_zero), Γ, ho, hξΓ, hΓ, fun N ↦ ?_⟩
    obtain ⟨C, -, hC⟩ := scale_decay hΓ hd hp N
    exact ⟨C, fun η hη ↦ by simpa only [cutoffFourier, inv_smul_smul₀ hp.ne'] using hC η hη⟩

/-- Polynomial growth in physical frequency, with a single order on K. -/
theorem exists_cutoffFourier_bound (u : 𝓓'(Ω, ℂ)) {K : Compacts E} (hK : (K : Set E) ⊆ Ω) :
    ∃ (m : ℕ) (A : ℝ), 0 ≤ A ∧ ∀ φ : 𝓓(Ω, ℂ), tsupport φ ⊆ K → ∀ B : ℝ, 0 ≤ B →
      (∀ i ≤ m, ∀ x, ‖iteratedFDeriv ℝ i (φ : E → ℂ) x‖ ≤ B) →
      ∀ η : E, ‖cutoffFourier u φ η‖ ≤ A * B * (1 + ‖η‖) ^ m := by
  obtain ⟨m, A, hA, h⟩ := u.exists_forall_norm_localFourier_le hK
  refine ⟨m, A, hA, fun φ hs B hB hb η ↦ (h φ hs B hb ((2 * Real.pi)⁻¹ • η)).trans ?_⟩
  have hπ : (2 * Real.pi)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [Real.pi_gt_three])
  have ht : ‖(2 * Real.pi)⁻¹ • η‖ ≤ ‖η‖ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact mul_le_of_le_one_left (norm_nonneg _) hπ
  gcongr

end GrassmannianEquidistribution.Microlocal
