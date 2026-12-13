module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Distribution
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Regular
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.WeakLimit
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.LocalModes
import TauCeti.MeasureTheory.Function.LocallyIntegrable

/-! # Proposition 3.4. The positive spectrum of the weak limit -/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology Distributions

namespace GrassmannianEquidistribution.Surface

open Microlocal AngularFrame ScalarDistribution Distribution

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)

variable [MeasurableSpace E] [BorelSpace E] [MeasurableSpace B] [BorelSpace B] [T2Space M] [CompactSpace M]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (e : (B × ℝ) ≃L[ℝ] E)

theorem positiveAngularSpectrum_of_weakLimit
    (A : ℕ → SM → ℂ) (hm : ∀ k, Measurable (A k))
    (hb : ∀ k z, ‖A k z‖ ≤ 2)
    (ht : ∀ k z (s : Θ), A k (turn o s z) = AddCircle.fourier ((k : ℤ)+1) s * A k z) :
    letI := AngularFrame.chartedSpace o e
    letI := AngularFrame.isManifold o e
    letI := UnitTangent.compactSpace IB M
    ∀ u : ScalarDistribution E SM,
    (∀ ρ, Tendsto (fun n ↦ regular E (fun z ↦ ∑ k ∈ Finset.range n, A k z) ρ)
      atTop (𝓝 (u ρ))) → PositiveAngularSpectrum o e u := by
  let := AngularFrame.chartedSpace o e
  let := AngularFrame.isManifold o e
  let := UnitTangent.compactSpace IB M
  intro u h c
  obtain ⟨a,ha,hr⟩ := c.read_modes e A hm hb ht
  refine ⟨a,ha,fun φ ↦ ?_⟩
  have hc : c.chart e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ SM :=
    IsManifold.subset_maximalAtlas ⟨c,rfl⟩
  refine (weak_limit_complex _ (u := u) h hc φ).congr' (Eventually.of_forall fun n ↦ ?_)
  have hm' := Finset.measurable_fun_sum (Finset.range n) (fun i _ ↦ hm i)
  have hb' (z : SM) : ‖∑ k ∈ Finset.range n, A k z‖ ≤ ∑ _k ∈ Finset.range n, (2 : ℝ) :=
    (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ ↦ hb i z)
  erw [inChart_regular hm' hb' hc, complexPairing_ofFun (Ω := ⟨c.target e,c.open_target e⟩)
    (bounded_chart_integrable hm' hb' (c.chart e) _)]
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum]
  · refine Finset.sum_congr rfl fun k _ ↦ integral_congr_ae (ae_of_all _ fun w ↦ ?_)
    by_cases hφ : φ w = 0
    · simp [hφ]
    · exact (congrArg (φ w * ·) (hr k w (φ.tsupport_subset (subset_tsupport φ hφ)))).trans (mul_comm ..)
  · intro k _
    exact (bounded_chart_integrable (hm k) (hb k) (c.chart e) volume
      |>.integrable_smul_left_of_hasCompactSupport φ.continuous.continuousOn
          φ.hasCompactSupport φ.tsupport_subset)

end GrassmannianEquidistribution.Surface

