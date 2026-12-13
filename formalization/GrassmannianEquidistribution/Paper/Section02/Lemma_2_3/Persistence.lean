module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Index
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.RadialFlow
import TauCeti.Geometry.Manifold.Riemannian.PositiveScalarCurvature.Topology
import Mathlib.Analysis.Calculus.Deriv.Support

/-!
# Persistence with the same compact variation in `lem:index-criterion`

All estimates are in the chart C² topology on smooth metrics. The support
belongs to the fixed test, independently of the orbit and of any period.
-/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open MeasureTheory ContMDiffRiemannianMetric

variable [CompactSpace M] [T2Space M] (g : SmoothMetric B M)

variable {b : ℝ → ℝ}

theorem continuous_normalIndex_C2 (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b) :
    letI := chartC2Topology (I := IB) (M := M)
    Continuous (fun p : SmoothMetric B M × g.Sphere ↦ p.1.normalIndex (g.radial p.1 p.2) b) := by
  let _ := chartC2Topology (I := IB) (M := M)
  apply continuousOn_univ.mp
  apply continuousOn_integral_of_compact_support (k := tsupport b) hs
  · have hγ := (g.continuous_geodesic_from_reference 2 (by decide)).comp
      (f := fun p : (SmoothMetric B M × g.Sphere) × ℝ ↦ (p.1.1,p.2,p.1.2))
      (continuous_fst.fst.prodMk (continuous_snd.prodMk continuous_fst.snd))
    have hK := continuous_scalarCurvature_chartC2.comp
      (continuous_fst.fst.prodMk hγ)
    exact ((((hb.continuous_deriv le_rfl).comp continuous_snd).pow 2).sub
      ((hK.div_const 2).mul ((hb.continuous.comp continuous_snd).pow 2))).continuousOn
  · intro p t _ ht
    have hz : b t = 0 := (notMem_tsupport_iff_eventuallyEq.mp ht).eq_of_nhds
    simp [deriv_of_notMem_tsupport ht, hz]

theorem continuous_normalIndex (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b) :
    Continuous (fun p : SmoothMetric B M × g.Sphere ↦ p.1.normalIndex (g.radial p.1 p.2) b) :=
  @Continuous.comp _ _ _ (@instTopologicalSpaceProd _ _ chartCInftyTopology _)
    (@instTopologicalSpaceProd _ _ chartC2Topology _) _ _ _
    (g.continuous_normalIndex_C2 hb hs)
    (@Continuous.prodMap _ _ _ _ chartC2Topology _ chartCInftyTopology _ _ _
      (continuous_id_of_le chartCInftyTopology_le_chartC2Topology) continuous_id)

theorem normalIndex_persists (z : g.Sphere)
    (hb : ContDiff ℝ ∞ b) (hs : HasCompactSupport b) (hn : g.normalIndex z b < 0) :
    letI := chartC2Topology (I := IB) (M := M)
    ∀ᶠ p : SmoothMetric B M × g.Sphere in 𝓝 (g,z),
      p.1.normalIndex (g.radial p.1 p.2) b < 0 := by
  let _ := chartC2Topology (I := IB) (M := M)
  refine (g.continuous_normalIndex_C2 (hb.of_le (by simp)) hs).continuousAt.eventually
    (gt_mem_nhds ?_)
  change g.normalIndex (g.radial g z) b < 0
  rwa [g.radial_self]

theorem isOpen_negativeIndex_joint :
    IsOpen {p : SmoothMetric B M × g.Sphere | p.1.negativeIndex (g.radial p.1 p.2)} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro p ⟨b, hb, hs, hn⟩
  filter_upwards [(g.continuous_normalIndex (hb.of_le (by simp)) hs).continuousAt.eventually
    (gt_mem_nhds hn)] with q hq
  exact ⟨b, hb, hs, hq⟩

theorem isOpen_negativeIndex : IsOpen {z : g.Sphere | g.negativeIndex z} := by
  convert g.isOpen_negativeIndex_joint.preimage (continuous_const (y := g) |>.prodMk
    (continuous_id (X := g.Sphere))) using 1
  ext z
  change g.negativeIndex z ↔ g.negativeIndex (g.radial g z)
  rw [radial_self]

theorem isOpen_exists_negativeIndex :
    IsOpen {h : SmoothMetric B M | ∃ z : h.Sphere, h.negativeIndex z} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro h ⟨z,hz⟩
  have h0 : (h,z) ∈ {p : SmoothMetric B M × h.Sphere |
      p.1.negativeIndex (h.radial p.1 p.2)} := by
    change h.negativeIndex (h.radial h z)
    rwa [radial_self]
  filter_upwards [((continuous_id.prodMk (continuous_const (y := z))).tendsto h)
    (h.isOpen_negativeIndex_joint.mem_nhds h0)] with k hk
  exact ⟨h.radial k z, hk⟩

end GrassmannianEquidistribution.SmoothMetric
