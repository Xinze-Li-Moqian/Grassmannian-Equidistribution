module

public import Grassmannian.Paper.Closing.VariationEquation
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Uniqueness
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Reparametrization
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Smoothness
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Regularity
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Regularity

/-! Uniqueness of first variations from their forcing and initial jet. -/

@[expose] public noncomputable section

open Bundle CovariantDerivative Filter Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IBm" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "D" => leviCivitaConnection IBm M

set_option maxHeartbeats 850000 in
/-- The value and covariant derivative of an inhomogeneous Jacobi field
are determined by the forcing and the initial jet. -/
theorem eq_jet_of_eq_jacobi_forcing {γ : ℝ → M} (hγ : IsGeodesicCurve IBm γ)
    {a b : ℝ} (hab : a < b) (V W : ∀ t, TangentSpace IBm (γ t))
    (hV : ContMDiff IR (IBm).tangent 2 (fun t ↦ TotalSpace.mk' B (γ t) (V t)))
    (hW : ContMDiff IR (IBm).tangent 2 (fun t ↦ TotalSpace.mk' B (γ t) (W t)))
    (h0 : V a = W a) (h1 : alongCurve D γ V a = alongCurve D γ W a)
    (h : ∀ t ∈ Icc a b,
      alongCurve D γ (alongCurve D γ V) t +
        (D).curvatureTensor (γ t) (V t) (curveVelocity IBm γ t) (curveVelocity IBm γ t) =
      alongCurve D γ (alongCurve D γ W) t +
        (D).curvatureTensor (γ t) (W t) (curveVelocity IBm γ t) (curveVelocity IBm γ t)) :
    ∀ t ∈ Icc a b, V t = W t ∧ alongCurve D γ V t = alongCurve D γ W t := by
  let J := fun t ↦ V t - W t
  let s := Icc a b
  have hdiff : UniqueDiffOn ℝ s := uniqueDiffOn_Icc hab
  have hJ : ContMDiff IR (IBm).tangent 2 (fun t ↦ TotalSpace.mk' B (γ t) (J t)) :=
    hV.sub_sectionAlong hW
  have hdγ (t : ℝ) : MDifferentiableAt IR IBm γ t :=
    hγ.contMDiff_infty.mdifferentiable (by simp) t
  have hcoord {U : ∀ t, TangentSpace IBm (γ t)}
      (hU : ContMDiff IR (IBm).tangent 2 (fun t ↦ TotalSpace.mk' B (γ t) (U t))) (t : ℝ) :
      DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ U (γ t)) t :=
    differentiableAt_sectionCoord γ U (hU.mdifferentiable (by norm_num) t)
      (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IBm) (γ t))
  have hdc {U : ∀ t, TangentSpace IBm (γ t)}
      (hU : ContMDiff IR (IBm).tangent 2 (fun t ↦ TotalSpace.mk' B (γ t) (U t))) (t : ℝ) :
      DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ (alongCurve D γ U) (γ t)) t :=
    differentiableAt_sectionCoord_alongCurve_leviCivitaConnection hU.contMDiffAt
  have hsub (t : ℝ) : alongCurve D γ J t = alongCurve D γ V t - alongCurve D γ W t :=
    alongCurve_sub D γ V W (hcoord hV t) (hcoord hW t)
  have hrestrict {U : ∀ t, TangentSpace IBm (γ t)}
      (hU : ContMDiff IR (IBm).tangent 2 (fun t ↦ TotalSpace.mk' B (γ t) (U t)))
      {t : ℝ} (ht : t ∈ s) : alongCurveWithin D γ U s t = alongCurve D γ U t :=
    alongCurveWithin_eq_alongCurve D γ U (hdiff t ht) (hdγ t) (hcoord hU t)
  have hJ_eq : IsJacobiFieldOn IBm γ J s := by
    refine ⟨(isGeodesicCurveOn_univ.mpr hγ).mono hdiff (subset_univ _), hJ.contMDiffOn, ?_⟩
    intro t ht
    have hloc : ∀ᶠ r in 𝓝[s] t, alongCurveWithin D γ J s r = alongCurve D γ J r := by
      filter_upwards [self_mem_nhdsWithin (s := s) (a := t)] with r hr
      exact hrestrict hJ hr
    have hvel : curveVelocityWithin IBm γ s t = curveVelocity IBm γ t := by
      rw [curveVelocityWithin_subset (subset_univ _) (hdiff t ht) (hdγ t).mdifferentiableWithinAt,
        curveVelocityWithin_univ]
    rw [alongCurveWithin_congr D γ _ hloc (hrestrict hJ ht),
      alongCurveWithin_eq_alongCurve D γ _ (hdiff t ht) (hdγ t) (hdc hJ t),
      hvel, funext hsub,
      alongCurve_sub D γ _ _ (hdc hV t) (hdc hW t)]
    simp only [J, map_sub]
    change alongCurve D γ (alongCurve D γ V) t - alongCurve D γ (alongCurve D γ W) t +
      ((D).curvatureTensor (γ t) (V t) (curveVelocity IBm γ t) (curveVelocity IBm γ t) -
        (D).curvatureTensor (γ t) (W t) (curveVelocity IBm γ t) (curveVelocity IBm γ t)) = 0
    rw [sub_add_sub_comm, h t ht, sub_self]
  have ha : a ∈ s := ⟨le_rfl, hab.le⟩
  have hz (t : ℝ) (ht : t ∈ s) : J t = 0 :=
    hJ_eq.eq_zero_of_eq_zero_of_alongCurveWithin_eq_zero isPreconnected_Icc ha
      (sub_eq_zero.mpr h0) (by rw [hrestrict hJ ha, hsub, h1, sub_self]) ht
  intro t ht
  refine ⟨sub_eq_zero.mp (hz t ht), sub_eq_zero.mp ?_⟩
  have hloc : ∀ᶠ r in 𝓝[s] t, J r = 0 := by
    filter_upwards [self_mem_nhdsWithin (s := s) (a := t)] with r hr
    exact hz r hr
  rw [← hsub, ← hrestrict hJ ht,
    alongCurveWithin_congr D γ J hloc (hz t ht),
    alongCurveWithin_zero]

end Grassmannian
