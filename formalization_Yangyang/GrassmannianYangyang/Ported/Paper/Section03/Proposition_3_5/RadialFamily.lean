-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialFamily.lean (last changed 7f9e95840, sha256 0834d7d0848d2ef571b2f75a783cde24ad2f13fd7e633c655c2483fd69e56e84).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Geodesic.FamilyFlow
public import GrassmannianYangyang.Ported.Paper.Section02.Lemma_2_1.RadialFlow
import TauCeti.Geometry.Manifold.ContMDiff.Sqrt
import TauCeti.Geometry.Manifold.VectorBundle.Scalar

/-! # A common phase space for the perturbation in `prop:density` -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ∞ M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
variable {g : ℝ → SmoothMetric B M}

omit [FiniteDimensional ℝ B] in
theorem normalizeVector_smooth {E H Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace H] {J : ModelWithCorners ℝ E H} [TopologicalSpace Y] [ChartedSpace H Y]
    {s : Y → ℝ} {f : Y → TM} {y : Y} (hg : IsSmoothMetricFamilyOn g univ)
    (hs : ContMDiffAt J 𝓘(ℝ) ∞ s y) (hf : ContMDiffAt J (IB).tangent ∞ f y)
    (hn : (f y).snd ≠ 0) :
    ContMDiffAt J (IB).tangent ∞ (fun q ↦ (g (s q)).normalizeVector (f q)) y := by
  have hc := hg.contMDiffAt_inner_comp (b := fun q ↦ (f q).proj)
    (v := fun q ↦ (f q).snd) (w := fun q ↦ (f q).snd) le_rfl hs
    (Eventually.of_forall fun _ ↦ mem_univ _) hf hf
  have hp := (g (s y)).pos _ _ hn
  exact ((hc.sqrt hp.ne').inv₀ (Real.sqrt_pos.mpr hp).ne').smul_totalSpace hf

variable [CompactSpace M] [T2Space M] (r : SmoothMetric B M)

/-- The ambient extension is used only near unit vectors. -/
def ambientMotion (g : ℝ → SmoothMetric B M) (s t : ℝ) (z : TM) : TM :=
  r.normalizeVector (metricSprayFlow (g s) t ((g s).normalizeVector z))

theorem ambientMotion_apply (s t : ℝ) (z : r.Sphere) :
    r.ambientMotion g s t z.val = (r.radialFlow (g s) t z).val := by
  rw [radialFlow_apply]
  rfl

theorem smooth_ambientMotion (hg : IsSmoothMetricFamilyOn g univ) (s t : ℝ) (z : r.Sphere) :
    ContMDiffAt (𝓘(ℝ).prod (𝓘(ℝ).prod (IB).tangent)) (IB).tangent ∞
      (fun p : ℝ × ℝ × TM ↦ r.ambientMotion g p.1 p.2.1 p.2.2) (s,t,z.val) := by
  let F := fun p : ℝ × ℝ × TM ↦ metricSprayFlow (g p.1) p.2.1 ((g p.1).normalizeVector p.2.2)
  have h : ContMDiffAt (𝓘(ℝ).prod (𝓘(ℝ).prod (IB).tangent)) (IB).tangent ∞ F (s,t,z.val) :=
    (smooth_metricSprayFlow hg).contMDiffAt.comp (s,t,z.val)
      (contMDiffAt_fst.prodMk (contMDiffAt_snd.fst.prodMk
        (normalizeVector_smooth hg contMDiffAt_fst contMDiffAt_snd.snd (r.unit_ne_zero z))))
  have hn : (F (s,t,z.val)).snd ≠ 0 :=
    (g s).unit_ne_zero ((g s).flow t (r.radial (g s) z))
  exact normalizeVector_smooth (isSmoothMetricFamilyOn_const r univ) (contMDiffAt_const
    (c := (0 : ℝ))) h hn

end GrassmannianEquidistribution.SmoothMetric
