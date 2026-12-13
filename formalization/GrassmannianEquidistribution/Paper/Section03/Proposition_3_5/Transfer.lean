module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.ChangeAtlas
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.TransferIndex

/-! # Returning from the analytic model to the prescribed manifold (`prop:density`) -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Module TopologicalSpace MeasureTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution.ChangeAtlas

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M N : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ,B) ∞ M] [TopologicalSpace N] [ChartedSpace B N]
  [IsManifold 𝓘(ℝ,B) ∞ N]

local notation "IB" => 𝓘(ℝ,B)
open SmoothMetric UnitTangent
variable (Φ : M ≃ₘ^∞⟮𝓘(ℝ,B), 𝓘(ℝ,B)⟯ N)
variable [CompactSpace M] [T2Space M] [CompactSpace N] [T2Space N]
variable [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M]
  [MeasurableSpace N] [BorelSpace N] [SecondCountableTopology N]
  [Nonempty M] [Nonempty N]
variable [Fact (finrank ℝ B = 2)]

local notation "CM" => (Set.ofPred fun k : SmoothMetric B M ↦ k.noConjugatePoints)ᶜ
local notation "CN" => (Set.ofPred fun k : SmoothMetric B N ↦ k.noConjugatePoints)ᶜ

include Φ in
theorem density (hm : External.MorseIndex B M) (hn : External.MorseIndex B N)
    (hd : Dense {h : ↥CN | h.val.admissible = {h.val.liouville}}) :
    Dense {k : ↥CM | k.val.admissible = {k.val.liouville}} := by
  apply dense_iff_inter_open.mpr
  rintro W hW ⟨k,hk⟩
  let e := Φ.pullbackMetricHomeomorph ⊤
  have hop : IsOpen CM := (isClosed_noConjugatePoints hm).isOpen_compl
  let U := (fun h : ↥CN ↦ e h.val) ⁻¹' (Subtype.val '' W)
  have hu : IsOpen U := (hop.isOpenMap_subtypeVal W hW).preimage
    (e.continuous.comp continuous_subtypeVal)
  have hi : e.symm k.val ∈ CN := by
    intro h
    apply k.property
    have hc := (ChangeAtlas.noConjugatePoints Φ (e.symm k.val) hm hn).mpr h
    change SmoothMetric.noConjugatePoints (e (e.symm k.val)) at hc
    rwa [e.apply_symm_apply] at hc
  have hnU : U.Nonempty := ⟨⟨e.symm k.val,hi⟩,k,hk,(e.apply_symm_apply _).symm⟩
  obtain ⟨h,⟨w,hw,he⟩,hr⟩ := dense_iff_inter_open.mp hd U hu hnU
  refine ⟨w,hw,?_⟩
  change SmoothMetric.admissible w.val = {SmoothMetric.liouville w.val}
  rw [he]
  exact ChangeAtlas.rigidity Φ h.val hr

end GrassmannianEquidistribution.ChangeAtlas
