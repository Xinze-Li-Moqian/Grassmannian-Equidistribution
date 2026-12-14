-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/LocalExpansion.lean (last changed 7f9e95840c, sha256 431c5e50e02d6eb4fbf4a07f9a4df3bba22d14c1a77609304c7a8987bec5990e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.Series
import TauCeti.MeasureTheory.Function.Jacobian

/-!
# Fourier coefficients on an open base chart

The essential bound is uniform over the positive modes on each compact
set separately. Only the projection of a single test support is needed
to perform the two integrations in either order.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory TopologicalSpace
open scoped Distributions ContDiff Topology

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {e : (B × ℝ) ≃L[ℝ] E}
  {D : Set B} {a : ℕ → B → ℂ}

/-- The local L∞ condition on the coefficients. The coefficient with
index k is the coefficient of frequency k+1. Values off D do not matter. -/
def LocallyBoundedModes (D : Set B) (a : ℕ → B → ℂ) : Prop :=
  (∀ k, AEStronglyMeasurable (a k) (volume.restrict D)) ∧
  ∀ K : Set B, IsCompact K → K ⊆ D →
    ∃ A : ℝ, 0 ≤ A ∧ ∀ k, ∀ᵐ x ∂volume.restrict K, ‖a k x‖ ≤ A

namespace LocallyBoundedModes

variable (h : LocallyBoundedModes D a)

include h in
/-- A base change with differentiable inverse preserves the essential
bounds, as does a continuous phase of modulus one. -/
theorem rephase {U : Set B} (ho : IsOpen U)
    {τ : OpenPartialHomeomorph B B} (hi : DifferentiableOn ℝ τ.symm τ.target)
    (hs : U ⊆ τ.source) (hm : MapsTo τ U D) {r : B → ℂ}
    (hc : ContinuousOn r U) (hr : ∀ x ∈ U, ‖r x‖ = 1) :
    LocallyBoundedModes U (fun k x ↦ a k (τ x) * r x ^ (k+1)) := by
  constructor
  · intro k
    have ha := h.1 k
    have h₁ : AEStronglyMeasurable (fun x ↦ a k (τ x)) (volume.restrict U) := by
      have ht := (τ.continuousOn.mono hs).aemeasurable (μ := volume) ho.measurableSet
      have hf := ha.stronglyMeasurable_mk.measurable.comp_aemeasurable ht
      apply hf.aestronglyMeasurable.congr
      have he : ∀ᵐ y ∂volume.restrict (τ '' U), ha.mk (a k) y = a k y :=
        ae_restrict_of_ae_restrict_of_subset hm.image_subset ha.ae_eq_mk.symm
      exact ae_restrict_comp_of_leftInvOn volume ho.measurableSet
        (τ.isOpen_image_of_subset_source ho hs).measurableSet
        (hi.mono (image_subset_iff.mpr (τ.mapsTo.mono_left hs))) (mapsTo_image _ _)
        (fun _ hx ↦ τ.left_inv (hs hx)) he
    exact h₁.mul ((hc.pow _).aestronglyMeasurable ho.measurableSet)
  · intro K hk hku
    have hks := hku.trans hs
    have ht := hk.image_of_continuousOn (τ.continuousOn.mono hks)
    obtain ⟨A, ha, hb⟩ := h.2 _ ht (hm.mono_left hku).image_subset
    refine ⟨A, ha, fun k ↦ ?_⟩
    have he := ae_restrict_comp_of_leftInvOn volume hk.measurableSet ht.measurableSet
      (hi.mono (image_subset_iff.mpr (τ.mapsTo.mono_left hks))) (mapsTo_image τ K)
      (fun _ hx ↦ τ.left_inv (hks hx)) (hb k)
    filter_upwards [he, self_mem_ae_restrict hk.measurableSet] with x hx hxK
    simpa [norm_mul, norm_pow, hr x (hku hxK)] using hx

include h in
theorem truncate {K : Set B} (hk : IsCompact K) (hkd : K ⊆ D) :
    (∀ k, AEStronglyMeasurable (K.indicator (a k)) volume) ∧
    ∃ A : ℝ, 0 ≤ A ∧ ∀ k, ∀ᵐ x ∂volume, ‖K.indicator (a k) x‖ ≤ A := by
  obtain ⟨A, ha, hb⟩ := h.2 _ hk hkd
  refine ⟨fun k ↦ (aestronglyMeasurable_indicator_iff hk.measurableSet).mpr
    ((h.1 k).mono_measure (Measure.restrict_mono hkd le_rfl)), A, ha, fun k ↦ ?_⟩
  filter_upwards [(ae_restrict_iff' hk.measurableSet).mp (hb k)] with x hx
  by_cases h' : x ∈ K
  · simpa [h'] using hx h'
  · simpa [h'] using ha

omit [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B] in
private theorem restrict_to_test (φ : 𝓓(Ω, ℂ)) (k : ℕ) :
    (∫ z, angularTerm e a k z * φ z) =
      ∫ z, angularTerm e (fun i ↦ (baseCoord e '' tsupport φ).indicator (a i)) k z * φ z := by
  apply integral_congr_ae
  filter_upwards with z
  by_cases hz : z ∈ tsupport φ
  · simp [angularTerm, show baseCoord e z ∈ baseCoord e '' tsupport φ from mem_image_of_mem _ hz]
  · simp [image_eq_zero_of_notMem_tsupport hz]

include h in
/-- For locally uniformly bounded coefficients, ordinary convergence on a
test suffices for the unordered sum. Localize the twice-integrated series
to the projection of this particular test support. -/
theorem hasSum_iff_partialSums (he : MeasurePreserving e volume volume)
    (hD : MapsTo (baseCoord e) Ω D) (φ : 𝓓(Ω, ℂ)) (l : ℂ) :
    HasSum (fun k ↦ ∫ z, angularTerm e a k z * φ z) l ↔
      Tendsto (fun n ↦ ∑ k ∈ Finset.range n, ∫ z, angularTerm e a k z * φ z) atTop (𝓝 l) := by
  refine ⟨HasSum.tendsto_sum_nat, fun hl ↦ ?_⟩
  have hk := φ.hasCompactSupport.isCompact.image (baseCoord e).continuous
  obtain ⟨hm, A, _, hb⟩ := h.truncate hk (hD.mono_left φ.tsupport_subset).image_subset
  have hs := (hasSum_angularSeries he hm hb φ).congr_fun
    (fun k ↦ restrict_to_test (e := e) (a := a) φ k)
  exact tendsto_nhds_unique hs.tendsto_sum_nat hl ▸ hs

include h in
theorem integral_mode (he : MeasurePreserving e volume volume)
    (hD : MapsTo (baseCoord e) Ω D) (φ : 𝓓(Ω, ℂ)) (k : ℕ) :
    (∫ x : B, D.indicator (a k) x * ∫ t, mode k t * φ (e (x, t))) =
      ∫ z, angularTerm e a k z * φ z := by
  let K := baseCoord e '' tsupport φ
  have hk : IsCompact K := φ.hasCompactSupport.isCompact.image (baseCoord e).continuous
  have hkd : K ⊆ D := (hD.mono_left φ.tsupport_subset).image_subset
  obtain ⟨hm, A, _, hb⟩ := h.truncate hk hkd
  let b := fun i ↦ K.indicator (a i)
  rw [restrict_to_test φ k, angularTerm_integral he (a := b) hm hb]
  apply integral_congr_ae
  filter_upwards with x
  by_cases hx : x ∈ K
  · simp [b, hx, hkd hx]
  · have hz (t : ℝ) : φ (e (x, t)) = 0 := image_eq_zero_of_notMem_tsupport
      (fun h' ↦ hx ⟨_, h', baseCoord_apply e _ _⟩)
    simp [hz]

include h in
/-- Conversion from the weak series in Euclidean volume to iterated
angular pairings. No global bound on D is used. -/
theorem expansion {u : 𝓓'(Ω, ℂ)} (he : MeasurePreserving e volume volume)
    (ho : IsOpen D) (hD : MapsTo (baseCoord e) Ω D)
    (hu : ∀ φ : 𝓓(Ω, ℂ), HasSum (fun k ↦ ∫ z, angularTerm e a k z * φ z)
      (u.complexPairing φ)) :
    HasPositiveAngularExpansion u e (fun k ↦ D.indicator (a k)) := by
  refine ⟨fun k ↦ (aestronglyMeasurable_indicator_iff ho.measurableSet).mpr (h.1 k), ?_,
    fun φ ↦ (hu φ).congr_fun (h.integral_mode he hD φ)⟩
  intro K hk hs
  have hkd : K ⊆ D := by
    intro x hx
    obtain ⟨t, ht⟩ := hs x hx
    simpa only [baseCoord_apply] using hD ht
  obtain ⟨A, ha, hb⟩ := h.2 _ hk hkd
  refine ⟨A, ha, fun k ↦ ?_⟩
  filter_upwards [(ae_restrict_iff' hk.measurableSet).mp (hb k)] with x hx hxK
  simpa only [indicator_of_mem (hkd hxK)] using hx hxK

end LocallyBoundedModes

end GrassmannianEquidistribution.Microlocal
