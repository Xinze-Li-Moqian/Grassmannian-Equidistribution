module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Normal.lean.

public import GrassmannianEquidistribution.Paper.External.MorseIndex
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.ParallelNormal
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Polarization

/-!
# Normal reduction of the strict index in `lem:index-criterion`

In a parallel frame whose first vector is the velocity the curvature
matrix has only its bottom right entry. The derivative energy of the
tangential component is nonnegative.
-/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution

namespace GrassmannianYangyang.Library.Jacobi

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open TopologicalSpace MeasureTheory BoundedContinuousFunction CovariantDerivative
open scoped InnerProductSpace Distributions

theorem normal_segment_index {Ω : Opens ℝ} (K : ℝ →ᵇ ℝ) (V : Fin 2 → W1p0 volume Ω 2) :
    External.segmentIndex ![![0,0],![0,K]] V =
      ‖W1p.gradient (V 0).val‖ ^ 2 + dirichletIndex K (V 1).val := by
  simp [External.segmentIndex, Fin.sum_univ_two, dirichletIndex]
  ring

theorem negative_segment_index_iff (Ω : Opens ℝ) (K : ℝ →ᵇ ℝ) :
    (∃ V : Fin 2 → W1p0 volume Ω 2, External.segmentIndex ![![0,0],![0,K]] V < 0) ↔
      ∃ b : 𝓓(Ω, ℝ), (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) < 0 := by
  rw [← dirichletIndex_neg_iff]
  constructor
  · rintro ⟨V,hV⟩
    rw [normal_segment_index] at hV
    exact ⟨V 1, lt_of_le_of_lt (le_add_of_nonneg_left (sq_nonneg _)) hV⟩
  · rintro ⟨b,hb⟩
    exact ⟨![0,b], by simpa [normal_segment_index] using hb⟩

variable [T2Space M]

theorem normal_curvature_matrix (hd : Module.finrank ℝ B = 2) (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (x : M) (e : Fin 2 → TangentSpace IB x), Orthonormal ℝ e →
    ∀ i j, (![![0,0],![0,g.scalarCurvature x / 2]] : Fin 2 → Fin 2 → ℝ) i j =
      ⟪(leviCivitaConnection IB M).curvatureTensor x (e i) (e 0) (e 0), e j⟫_ℝ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro x e he i j
  have hdim : Module.finrank ℝ (TangentSpace IB x) = 2 :=
    (TauCeti.finrank_tangentSpace x).trans hd
  rw [(leviCivitaConnection IB M).curvatureTensor_eq_scalarCurvature_div_two_smul
    (isMetricCompatible_leviCivitaConnection IB) hdim]
  have ho := orthonormal_iff_ite.mp he
  fin_cases i <;> fin_cases j <;>
    simp [ho, he.norm_eq_one, real_inner_smul_left, g.scalarCurvature_def]

end GrassmannianYangyang.Library.Jacobi
