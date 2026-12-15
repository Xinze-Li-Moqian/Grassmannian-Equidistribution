module

public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
public import Grassmannian.Dynamics.Hyperbolicity.GenericJets
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.Riemannian.Reference
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
import Grassmannian.Paper.Theorem_1_3.Corollary_3_2.OrbitalIndicator
import Grassmannian.Paper.Preliminaries.GenericBase
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.GenericMetrics.SelectGenericJets
import Grassmannian.Geometry.Liouville.Reference
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
import Grassmannian.Geometry.Riemannian.Topology
public import Grassmannian.Paper.Preliminaries.AdmissibleLimits
import Mathlib.Topology.UrysohnsLemma
import Mathlib.MeasureTheory.Measure.Prokhorov

@[expose] public noncomputable section

open Bundle.ContMDiffRiemannianMetric Filter MeasureTheory Module Set TauCeti TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M

/-- A common support point for one metric suffices. Nearby admissible laws
need only meet the prescribed open set after radial transport. -/
theorem nearby_support_hit (k : G) (z : k.Sphere)
    (hs : ∀ μ ∈ admissible k, z ∈ (μ : Measure k.Sphere).support)
    {V : Set k.Sphere} (ho : IsOpen V) (hz : z ∈ V) :
    ∀ᶠ h : G in 𝓝 k, ∀ μ ∈ admissible h, ∃ y ∈ (μ : Measure h.Sphere).support,
      h.radial k y ∈ V := by
  obtain ⟨F,h₀,h₁,hI⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl
    (isClosed_singleton (x := z)) (by simpa using hz)
  let J := fun μ : ProbabilityMeasure k.Sphere ↦ ∫ y, F y ∂(μ : Measure k.Sphere)
  have hJ : Continuous J := ProbabilityMeasure.continuous_integral_continuousMap F
  let bad := {p : G × ProbabilityMeasure k.Sphere | p.2 ∈ k.referenceAdmissible p.1} ∩
    {p | J p.2 = 0}
  have hc : IsClosed (Prod.fst '' bad) := isClosedMap_fst_of_compactSpace _
    (k.reference_closed_graph.inter (isClosed_eq (hJ.comp continuous_snd) continuous_const))
  have hk : k ∉ Prod.fst '' bad := by
    rintro ⟨⟨g,μ⟩, ⟨hm,hzero⟩, heq⟩
    change g = k at heq
    subst g
    have hm' := k.reference_to_admissible k hm
    have he : μ.map (k.radial k) = μ := by
      apply ProbabilityMeasure.toMeasure_injective
      rw [ProbabilityMeasure.toMeasure_map, show ⇑(k.radial k) = id from funext k.radial_self,
        Measure.map_id]
    rw [he] at hm'
    apply ne_of_gt _ hzero
    apply (integral_pos_iff_support_of_nonneg (fun y ↦ (hI y).1)
      (F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).mpr
    apply (Measure.mem_support_iff_forall _).mp (hs μ hm')
    exact F.continuous.continuousAt.eventually_ne
      ((show F z = 1 from h₁ (mem_singleton z)).trans_ne one_ne_zero)
  filter_upwards [hc.isOpen_compl.mem_nhds hk] with h hh
  intro μ hm
  by_contra! hmiss
  apply hh
  refine ⟨(h, μ.map (h.radial k)), ⟨k.admissible_to_reference h hm, ?_⟩, rfl⟩
  change J (μ.map (h.radial k)) = 0
  rw [show J (μ.map (h.radial k)) = _ from integral_map_probability μ (h.radial k).toContinuousMap F]
  apply integral_eq_zero_of_ae
  filter_upwards [Measure.support_mem_ae (μ := (μ : Measure h.Sphere))] with y hy
  exact h₀ (hmiss y hy)

/-- A single supported conjugate direction is sufficient for nearby selection.
The nearby metric need not be analytic, and the mark need not be primitive. -/
theorem selectSupportedMark (U : Set G) (hu : IsOpen U) (k : G) (hk : k ∈ U)
    (z : k.Sphere) (hz : k.conjugateDirection z)
    (hs : ∀ μ ∈ admissible k, z ∈ (μ : Measure k.Sphere).support) :
    ∃ h : G, h ∈ U ∧ GenericJets h ∧ h.TransverseIntersections ∧
      ∃ (a : MarkedOrbit h) (b : ℝ → ℝ), ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧
        Grassmannian.SmoothMetric.normalIndex h a.point b < 0 := by
  have hindex := indexCriterion (B := B) (M := M)
  obtain ⟨b,hb,hc,hi⟩ := (hindex.1 k z).mp hz
  obtain ⟨W,hW,V,hV,hrect⟩ := @mem_nhds_prod_iff G k.Sphere (chartCkTopology 2) _ _ _ _
    |>.mp (hindex.2.1 k z b hb hc hi)
  have hW' : W ∈ 𝓝 k := nhds_mono chartCInftyTopology_le_chartC2Topology hW
  obtain ⟨A,hAV,hAo,hzA⟩ := mem_nhds_iff.mp hV
  obtain ⟨D,hD,hDo,hkD⟩ := mem_nhds_iff.mp
    (inter_mem (hu.mem_nhds hk) (inter_mem hW' (nearby_support_hit k z hs hAo hzA)))
  have := smoothMetric_baire B M
  have hd := dense_of_mem_residual (inter_mem (genericBase (B := B) (M := M))
    (selectGenericJets (B := B) (M := M)))
  obtain ⟨h,hh,⟨γ,hγ⟩,hj,ht⟩ := hd.inter_open_nonempty D hDo ⟨k,hkD⟩
  obtain ⟨hhU,hhW,hhS⟩ := hD hh
  obtain ⟨μ,hm,hcl⟩ := exists_admissible_cluster h.reverse_involutive h.flow_reverse h.base_reverse hγ
  obtain ⟨y,hy,hyA⟩ := hhS μ hm
  have hneg := hrect (a := (h,h.radial k y)) ⟨hhW,hAV hyA⟩
  change Grassmannian.SmoothMetric.normalIndex h (k.radial h (h.radial k y)) b < 0 at hneg
  rw [show k.radial h (h.radial k y) = y from h.radialMap_inverse k y] at hneg
  obtain ⟨ho,hf⟩ := hindex.2.2.1 h
  obtain ⟨j,t,hit⟩ := orbit_hits_open_of_cluster_support hcl ho
    ((hindex.1 h y).mpr ⟨b,hb,hc,hneg⟩) hy
  have hconj := (hf (γ j).point t).mp (hit.elim id (conjugate_reverse h _).mp)
  exact ⟨h,hhU,hj,ht,γ j,(hindex.1 h _).mp hconj⟩

end Grassmannian.Surfaces
