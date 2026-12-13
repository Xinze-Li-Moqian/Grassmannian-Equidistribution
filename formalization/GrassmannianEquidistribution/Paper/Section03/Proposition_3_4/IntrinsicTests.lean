module

public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.Differentiation
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Canonical
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart

/-! # Proposition 3.4. Smooth tests and their intrinsic geodesic derivative -/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

open Microlocal AngularFrame

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "IE" => 𝓘(ℝ, ℰ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "CS" => AngularFrame.chartedSpace o ι
local notation "IM" => AngularFrame.isManifold o ι

variable {o} in
def AngularFrame.smoothVersion (c : AngularFrame o) : AngularFrame o ∞ :=
  ⟨c.center, c.U, c.isOpen, c.mem, c.sub, c.s, c.smooth_frame_of_le le_top, c.ortho, c.pos, c.δ⟩

theorem intrinsic_test {f : SM → ℂ} :
    letI := CS
    ContMDiff IE 𝓘(ℝ, ℂ) ∞ f ↔ SmoothTest o f := by
  let := CS
  have := IM
  constructor
  · intro h z
    let c := atPoint o z
    have hz := mem_chart_source ℰ z
    apply SmoothAtDirection.of_chart (c := c.smoothVersion) (mem_atPoint o z)
    exact ((h _).comp _ (contMDiffOn_chart_symm.contMDiffAt
      ((chartAt ℰ z).open_target.mem_nhds ((chartAt ℰ z).map_source hz)))).contDiffAt
  · intro h z
    have hz := mem_chart_source ℰ z
    have hd : ContDiffAt ℝ ∞ (f ∘ (chartAt ℰ z).symm) (chartAt ℰ z z) :=
      h z (atPoint o z).smoothVersion (mem_atPoint o z)
    refine (hd.contMDiffAt.comp z (contMDiffOn_chart.contMDiffAt
      ((chartAt ℰ z).open_source.mem_nhds hz))).congr_of_eventuallyEq ?_
    filter_upwards [(chartAt ℰ z).open_source.mem_nhds hz] with y hy
    exact congrArg f ((chartAt ℰ z).left_inv hy).symm

theorem smoothTest_of_real {f : SM → ℝ} :
    letI := CS
    ContMDiff IE 𝓘(ℝ) ∞ f → SmoothTest o (fun z ↦ (f z : ℂ)) := by
  let := CS
  intro h
  exact (intrinsic_test o).mp (Complex.ofRealCLM.contDiff.contMDiff.comp h)

variable [CompactSpace M] [T2Space M]

theorem flowDerivative_intrinsic {f : SM → ℝ} :
    letI := CS
    ContMDiff IE 𝓘(ℝ) ∞ f → ∀ z : SM, flowDerivative (fun y ↦ (f y : ℂ)) z =
      ↑(mvfderiv IE f z (geodesicVector o ι z)) := by
  let := CS
  have := IM
  intro hf z
  let c := atPoint o z
  let p := chartAt ℰ z
  have hz := mem_chart_source ℰ z
  have he : EqOn f ((f ∘ p.symm) ∘ p) p.source :=
    fun _ hx ↦ congrArg f (p.left_inv hx).symm
  have hh := mfderiv_eq_fderiv_comp_of_eqOn (𝕜 := ℝ)
    (IsManifold.subset_maximalAtlas (chart_mem_atlas ℰ z)) he hz
  have hd : ContDiffAt ℝ ∞ (f ∘ p.symm) (p z) :=
    ((hf _).comp _ (contMDiffOn_chart_symm.contMDiffAt
      (p.open_target.mem_nhds (p.map_source hz)))).contDiffAt
  have ht := (smoothTest_of_real o hf z).flowDerivative_in_chart
    (c := c.smoothVersion) (mem_atPoint o z)
  rw [ht]
  change fderiv ℝ (Complex.ofRealCLM ∘ (f ∘ p.symm)) (p z) (c.X ι (p z)) =
    Complex.ofReal (mfderiv IE 𝓘(ℝ) f z (geodesicVector o ι z))
  rw [hh, (Complex.ofRealCLM.hasFDerivAt.comp (p z)
    (hd.differentiableAt (by simp)).hasFDerivAt).fderiv]
  exact congrArg (fun v ↦ Complex.ofRealCLM (fderiv ℝ (f ∘ p.symm) (p z) v))
    (c.geodesicVector_chart ι (mem_atPoint o z)).symm

end GrassmannianEquidistribution.Surface

