-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/BoundedFamily.lean (last changed d40ad8a472, sha256 d0073386c72c23cd57b9e7d039a3434160bc9c4beb8a67255d0aed54d0a6c353).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.Basic
import TauCeti.Analysis.Calculus.ContDiff.Bounds

/-!
# Boundedness of compactly supported witnesses

With common compact support, pointwise boundedness on real test functions
is equivalent to a uniform finite order estimate on a possibly larger
compact subset. The reverse implication uses Tau Ceti's Banach–Steinhaus
estimate at frequency zero.
-/

public section

open Filter Set TopologicalSpace TestFunction Distribution
open scoped Distributions Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω : Opens E} {v : ℕ → 𝓓'(Ω, ℂ)}

theorem UniformlySupported.pointwise_bounded {K : Compacts E} (hb : UniformlySupported v K) :
    ∀ φ : 𝓓(Ω, ℝ), BddAbove ((fun T : 𝓓'(Ω, ℂ) ↦ ‖T φ‖) '' range v) := by
  intro φ
  obtain ⟨m, C, _, h⟩ := hb.order
  let ψ := postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ
  obtain ⟨M, hM, hh⟩ := ψ.hasCompactSupport.exists_bound_iteratedFDeriv_of_contDiff
    (ψ.contDiff.of_le (m := m) (by simp))
  refine ⟨C * M, ?_⟩
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  change ‖v n φ‖ ≤ _
  rw [← Distribution.complexPairing_postcompCLM_ofRealCLM]
  exact h n ψ M hM (fun i hi z _ ↦ hh i hi z)

variable [FiniteDimensional ℝ E]

/-- K can be enlarged inside the chart. This matters for a derivative
bound stated directly on K rather than on tests supported in K. -/
theorem exists_uniformlySupported_iff :
    (∃ K, UniformlySupported v K) ↔
      (∃ K : Compacts E, (K : Set E) ⊆ Ω ∧ ∀ n, dsupport (v n) ⊆ K) ∧
      ∀ φ : 𝓓(Ω, ℝ), BddAbove ((fun T : 𝓓'(Ω, ℂ) ↦ ‖T φ‖) '' range v) := by
  constructor
  · rintro ⟨K, h⟩
    exact ⟨⟨K, h.subset, h.support⟩, h.pointwise_bounded⟩
  rintro ⟨⟨K, hK, hs⟩, hb⟩
  obtain ⟨χ, hχ, -⟩ := exists_complex_cutoff_tsupport_subset (Ω := Ω) (n := ⊤)
    K.isCompact Ω.isOpen hK subset_rfl
  let L : Compacts E := ⟨tsupport χ, χ.hasCompactSupport⟩
  have hL : (L : Set E) ⊆ Ω := χ.tsupport_subset
  have hKL : (K : Set E) ⊆ L := fun x hx ↦ subset_tsupport _ (show χ x ≠ 0 from
    ((hχ.filter_mono (nhds_le_nhdsSet hx)).self_of_nhds).trans_ne one_ne_zero)
  obtain ⟨m, C, hC, h⟩ := exists_forall_norm_localFourier_le_of_bddAbove hb hL
  obtain ⟨A, hA, ha⟩ := χ.hasCompactSupport.exists_bound_iteratedFDeriv_of_contDiff
    (χ.contDiff.of_le (m := m) (by simp))
  refine ⟨L, hL, fun n ↦ (hs n).trans hKL, m, C * 2 ^ m * A, by positivity, ?_⟩
  intro n φ B hB hφ
  let ψ := bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ) φ.contDiff χ
  have he : (ψ : E → ℂ) = fun x ↦ φ x * χ x := by ext x; simp [ψ, mul_comm]
  have hψ : tsupport ψ ⊆ L := by
    rw [he]
    exact tsupport_mul_subset_right
  have hpair : (v n).complexPairing φ = (v n).localFourier ψ 0 := by
    rw [localFourier_at_zero]
    apply Distribution.complexPairing_eq_of_eventuallyEq
    refine Filter.EventuallyEq.filter_mono ?_ (nhdsSet_mono (hs n))
    rw [he]
    filter_upwards [hχ] with x hx
    simp [hx]
  rw [hpair]
  refine (h _ (mem_range_self n) ψ hψ (2 ^ m * B * A) ?_ 0).trans_eq ?_
  · intro i hi x
    rw [he]
    refine (TauCeti.norm_iteratedFDeriv_mul_le_of_tsupport_subset isOpen_univ
      (subset_univ _) φ.contDiff.contDiffOn χ.contDiff (K := (L : Set E)) subset_rfl
      (n := i) (by simp) hB (fun j hj ↦ hφ j (hj.trans hi)) (fun j hj ↦ ha j (hj.trans hi))
      x).trans ?_
    gcongr
    norm_num
  · simp only [norm_zero, add_zero, one_pow, mul_one]; ring

end GrassmannianEquidistribution.Microlocal
