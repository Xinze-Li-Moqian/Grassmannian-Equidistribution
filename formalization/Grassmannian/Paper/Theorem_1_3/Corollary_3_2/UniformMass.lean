module
public import Grassmannian.Paper.Preliminaries.AdmissibleLimits
import Mathlib.Topology.UrysohnsLemma
import Mathlib.MeasureTheory.Measure.Prokhorov

/-! # A uniform version of the support argument

The lower bound is chosen before the sequence of orbits. It also applies
to a single invariant law whose projection belongs to a fixed weak neighborhood.
-/
@[expose] public section
open MeasureTheory Filter Set Grassmannian
open scoped Topology
namespace Grassmannian

theorem positive_near_fiber {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z] [T2Space Z]
    {C : Set X} (hc : IsCompact C) {p : X → Z} (hp : Continuous p)
    {f : X → ℝ} (hf : Continuous f) (hn : ∀ x ∈ C, 0 ≤ f x)
    {z : Z} (h : ∀ x ∈ C, p x = z → 0 < f x) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ U ∈ 𝓝 z, ∀ x ∈ C, p x ∈ U → ε ≤ f x := by
  let P := fun x ↦ (p x, f x)
  have hh : (z, (0:ℝ)) ∉ P '' C := by
    rintro ⟨x,hx,he⟩
    exact (h x hx (congrArg Prod.fst he)).ne' (congrArg Prod.snd he)
  have hm := (hc.image (hp.prodMk hf)).isClosed.isOpen_compl.mem_nhds hh
  rw [nhds_prod_eq] at hm
  obtain ⟨U,hu,V,hv,hs⟩ := mem_prod_iff.mp hm
  obtain ⟨ε,hε,hb⟩ := Metric.mem_nhds_iff.mp hv
  refine ⟨ε,hε,U,hu,fun x hx hux ↦ le_of_not_gt fun hlt ↦ ?_⟩
  have hvx : f x ∈ V := hb (by simpa [Metric.mem_ball, Real.dist_eq, abs_of_nonneg (hn x hx)])
  exact hs (show P x ∈ U ×ˢ V from ⟨hux,hvx⟩) ⟨x,hx,rfl⟩

variable {Y M : Type*} [TopologicalSpace Y] [TopologicalSpace M]
  [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace M] [BorelSpace M]
  [CompactSpace Y] [T2Space Y] [T2Space (ProbabilityMeasure Y)] [T2Space (ProbabilityMeasure M)]
  {φ : Flow ℝ Y} {R : C(Y,Y)} {π : C(Y,M)} {area : ProbabilityMeasure M}
  {z : Y} {U : Set Y}

/-- Every open neighborhood of a common support point receives a uniform
positive mass as soon as the projected probability is close enough to area. -/
theorem uniform_support (hs : ∀ μ, IsAdmissible φ R π area μ → z ∈ (μ : Measure Y).support)
    (ho : IsOpen U) (hz : z ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ V ∈ 𝓝 area, ∀ μ : ProbabilityMeasure Y,
      (∀ t, μ.map (φ t) = μ) → μ.map R = μ → μ.map π ∈ V →
      ε ≤ (μ : Measure Y).real U := by
  let C := {μ : ProbabilityMeasure Y | (∀ t, μ.map (φ t) = μ) ∧ μ.map R = μ}
  have hc : IsClosed C := by
    change IsClosed ({μ : ProbabilityMeasure Y | ∀ t, μ.map (φ t) = μ} ∩
      {μ : ProbabilityMeasure Y | μ.map R = μ})
    rw [Set.ofPred_forall]
    exact (isClosed_iInter fun t ↦ isClosed_eq
      (ProbabilityMeasure.continuous_map (φ.continuous_toFun t)) continuous_id).inter
      (isClosed_eq (ProbabilityMeasure.continuous_map R.continuous) continuous_id)
  obtain ⟨F,h₀,h₁,hI⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl
    (isClosed_singleton (x := z)) (by simpa using hz)
  let f := fun μ : ProbabilityMeasure Y ↦ ∫ y, F y ∂(μ : Measure Y)
  have hf : Continuous f := ProbabilityMeasure.continuous_integral_continuousMap F
  have hfi (μ : ProbabilityMeasure Y) : Integrable F (μ : Measure Y) :=
    F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hp (μ : ProbabilityMeasure Y) (hμ : μ ∈ C) (he : μ.map π = area) : 0 < f μ := by
    apply (integral_pos_iff_support_of_nonneg (fun y ↦ (hI y).1) (hfi μ)).mpr
    apply (Measure.mem_support_iff_forall _).mp (hs μ ⟨hμ.1,hμ.2,he⟩)
    exact F.continuous.continuousAt.eventually_ne
      ((show F z = 1 from h₁ (mem_singleton z)).trans_ne one_ne_zero)
  obtain ⟨ε,hε,V,hv,h⟩ := positive_near_fiber hc.isCompact
    (ProbabilityMeasure.continuous_map π.continuous) hf
    (fun _ _ ↦ integral_nonneg (fun y ↦ (hI y).1)) hp
  refine ⟨ε,hε,V,hv,fun μ ht hr hm ↦ (h μ ⟨ht,hr⟩ hm).trans ?_⟩
  have he : U.indicator F = F := by
    ext y
    by_cases hy : y ∈ U
    · simp [hy]
    · exact (indicator_of_notMem hy F).trans (h₀ hy).symm
  calc
    _ = ∫ y in U, F y ∂(μ : Measure Y) := by
      rw [← integral_indicator ho.measurableSet, he]
    _ ≤ ∫ _ in U, (1:ℝ) ∂(μ : Measure Y) :=
      integral_mono (hfi μ).integrableOn (integrable_const _) (fun y ↦ (hI y).2)
    _ = _ := by simp

theorem cumulative_support_bound [CompactSpace M]
    (hs : ∀ μ, IsAdmissible φ R π area μ → z ∈ (μ : Measure Y).support)
    (ho : IsOpen U) (hz : z ∈ U)
    (hi : Function.Involutive R) (hr : ∀ t y, φ t (R y) = R (φ (-t) y))
    (hp : ∀ y, π (R y) = π y) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ γ : ℕ → φ.PeriodicTrajectory,
      ProjectedEquidistributed γ π area → ∀ᶠ n in atTop,
        ε ≤ (cumulative (fun j ↦ (γ j).period_pos)
          (fun j ↦ symmetrizedOrbit R (γ j)) n : Measure Y).real U := by
  obtain ⟨ε,hε,V,hv,h⟩ := uniform_support hs ho hz
  refine ⟨ε,hε,fun γ hb ↦ ?_⟩
  let η := cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit R (γ j))
  have ht : Tendsto (fun n ↦ (η n).map π) atTop (𝓝 area) := by
    simp only [η, map_cumulative _ _ _ π.continuous.measurable]
    exact (lengthEquidistributed_iff _ _).mp ((projectedEquidistributed_iff γ R π hp area).mp hb)
  exact (ht.eventually hv).mono fun n hn ↦ h _ (fun t ↦ cumulative_invariant _ _
      (φ.continuous_toFun t).measurable (fun j ↦ symmetrizedOrbit_flow R (γ j) hr t) n)
    (cumulative_invariant _ _ R.continuous.measurable
      (fun j ↦ symmetrizedOrbit_reversal R (γ j) hi) n) hn
end Grassmannian
