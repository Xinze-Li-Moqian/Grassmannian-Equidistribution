module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Segment.lean.

public import GrassmannianYangyang.Library.Jacobi.NormalFrame
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.Segment
import GrassmannianYangyang.Library.Jacobi.ClosedGeodesics

/-!
# From the strict Morse index on a segment to the normal test in `eq:index`
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Jacobi

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open TopologicalSpace MeasureTheory BoundedContinuousFunction CovariantDerivative
open scoped InnerProductSpace Distributions


variable [T2Space M] [CompactSpace M] [Fact (Module.finrank ℝ B = 2)] (g : SmoothMetric B M)

theorem interior_conjugate_iff_negative_test (hm : External.MorseIndex B M)
    (z : g.Sphere) (a b : ℝ) (hab : a < b) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    (∃ t ∈ Ioo a b, IsConjugateOn IB (fun u ↦ g.base (g.flow u z)) (Icc a t) a t) ↔
      ∃ f : 𝓓((⟨Ioo a b,isOpen_Ioo⟩ : Opens ℝ), ℝ), g.normalIndex z f < 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let γ : ℝ → M := fun t ↦ g.base (g.flow t z)
  have hγ : IsGeodesicCurve IB γ := isGeodesicCurveOn_univ.mp
    (UnitTangent.geodesic z).isGeodesicCurveOn
  have hvel (t : ℝ) : ‖curveVelocity IB γ t‖ = 1 := by
    have h := (g.flow t z).property
    rw [(flow_is_velocity g)] at h
    exact h
  obtain hd : Module.finrank ℝ B = 2 := Fact.out
  obtain ⟨P, hp, hpar, ho⟩ := parallel_tangent_frame hγ (hvel 0) hd
  let K := (mkOfCompact (⟨fun x ↦ g.scalarCurvature x / 2,
    g.continuous_scalarCurvature.div_const 2⟩ : C(M, ℝ))).compContinuous
      ⟨γ,hγ.contMDiff_infty.continuous⟩
  let C : Fin 2 → Fin 2 → ℝ →ᵇ ℝ := ![![0,0],![0,K]]
  have hc (i j : Fin 2) (t : ℝ) (_ : t ∈ Icc a b) :
      C i j t = ⟪(leviCivitaConnection IB M).curvatureTensor (γ t) (P i t)
        (curveVelocity IB γ t) (curveVelocity IB γ t), P j t⟫_ℝ := by
    rw [← hp]
    have hx := normal_curvature_matrix hd g (γ t) (fun i ↦ P i t) (ho t) i j
    fin_cases i <;> fin_cases j <;> exact hx
  exact (hm hd g γ hγ hvel a b hab P (fun i t _ ↦ hpar i t) (fun t _ ↦ ho t) C hc).trans
    (negative_segment_index_iff ⟨Ioo a b,isOpen_Ioo⟩ K)

end GrassmannianYangyang.Library.Jacobi
