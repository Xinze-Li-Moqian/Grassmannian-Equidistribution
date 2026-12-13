module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.BranchDensity
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.FiberAverage
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.SmoothDensity

/-! # Proposition 3.4. Local smooth density of Liouville probability -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ω M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open SmoothMetric Surface Real Microlocal
local notation "IB" => 𝓘(ℝ, B)

local notation "SM" => UnitTangent 𝓘(ℝ, B) M
namespace SmoothMetric

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  [MeasurableSpace B] [BorelSpace B]

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] (e : (B × ℝ) ≃L[ℝ] E)

/-- The Jacobian is the base volume density divided by area and by the
length of the angular circle. No choice of local phase changes it. -/
theorem liouville_density (he : MeasurePreserving e volume volume) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
    ∀ c : AngularFrame o, ∃ D : E → ℝ, ContDiffOn ℝ ∞ D (c.target e) ∧
      (∀ w ∈ c.target e, 0 < D w) ∧
      ((g.liouville : Measure g.Sphere).restrict c.source).map (c.chart e) =
        (volume.restrict (c.target e)).withDensity (fun w ↦ ENNReal.ofReal (D w)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  intro hg c
  have := g.continuous_metric
  have ha : HasSmoothPositiveDensity B (g.area : Measure M) :=
    TauCeti.hasSmoothPositiveDensity_riemannianVolume
  obtain ⟨ρ,hr,hp,hi⟩ := (hasSmoothPositiveDensity_iff.mp ha) (chartAt B c.center) (IsManifold.chart_mem_maximalAtlas _)
  let A := (g.area : Measure M).real univ
  have hA : 0 < A := by
    have := g.area_open_pos
    exact ENNReal.toReal_pos (isOpen_univ.measure_ne_zero _ univ_nonempty) (measure_ne_top _ _)
  let D (w : E) := A⁻¹ * (ρ (baseCoord e w) * (2 * π)⁻¹)
  have hd : ContDiffOn ℝ ∞ D (c.target e) := contDiffOn_const.mul
    ((hr.comp (baseCoord e).contDiff.contDiffOn (show MapsTo (baseCoord e) (c.target e) (chartAt B c.center).target from fun _ hw ↦ hw.1)).mul contDiffOn_const)
  have hpos (w) (hw : w ∈ c.target e) : 0 < D w := by
    have := hp _ hw.1
    unfold D
    positivity
  refine ⟨D,hd,hpos,?_⟩
  apply TauCeti.map_restrict_source_eq_withDensity_of_forall_integral_eq
    (e := c.chart e) hd.continuousOn (fun w hw ↦ (hpos w hw).le)
  intro F hf hk hs
  let H (x : M) := ∫ z, F z ∂(g.angular x : Measure g.Sphere)
  have hH : tsupport H ⊆ c.U := by
    intro x hx
    obtain ⟨z,hz,rfl⟩ := g.tsupport_angular_integral F hx
    exact (hs hz).1
  rw [g.liouville_complex_integral hf, hi H (g.continuous_angular_integral hf)
    (HasCompactSupport.of_compactSpace _) (hH.trans c.sub)]
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero
    (chartAt B c.center).open_target.measurableSet (show c.baseDomain ⊆ _ from inter_subset_left)]
  · have hr' : ContinuousOn ρ c.baseDomain := hr.continuousOn.mono inter_subset_left
    have hb := c.branch_integral e he hf hk hs hr'
    erw [hb]
    rw [← integral_smul]
    apply setIntegral_congr_fun (c.open_target e).measurableSet
    intro w _
    simp only [D, A, Complex.ofReal_mul, Complex.real_smul, mul_assoc]
  · rintro x ⟨hx,hn⟩
    exact mul_eq_zero_of_right _ (image_eq_zero_of_notMem_tsupport fun h ↦ hn ⟨hx,hH h⟩)

end SmoothMetric
end GrassmannianEquidistribution

