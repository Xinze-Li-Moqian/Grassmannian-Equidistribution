module

public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
public import Grassmannian.Analysis.Microlocal.AnalyticWaveFront
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
public import Grassmannian.Geometry.Surface.AngularChart
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.FlowInvariance
import Grassmannian.Analysis.Distribution.Representative
import Grassmannian.Paper.Theorem_1_3.Representatives

/-!
# Analytic representatives on a flow saturation

Local representatives agree on overlaps by full support of Liouville measure.
One partition of unity argument handles both an open cover of the orbit and
the cover of its saturation by the time translates of a neighborhood.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Distributions RealInnerProductSpace
open scoped Grassmannian.SmoothMetric
open Grassmannian Grassmannian.Surface
open Grassmannian.Microlocal

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "IB" => 𝓘(ℝ, B)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)
local notation "RA" => IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)
local notation "RS" => IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x)
local notation "D" => (S → ℂ) → ℂ

/-- A representative analytic in every angular chart. -/
def AnalyticRep (u : D) (V : Set S) (f : S → ℂ) : Prop :=
  letI : R := ⟨g.toRiemannianMetric⟩
  letI : RA := ha.bundle
  RepresentsOn o (liouville g) u f V ∧
    ∀ c : AngularFrame o ω, ∀ z : S, z ∈ V ∩ c.source →
      AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z)

theorem analyticRep_iUnion {ι : Type*} {u : D}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    {V : ι → Set S} {f : ι → S → ℂ}
    (hV : ∀ i, IsOpen (V i)) (hrep : ∀ i, AnalyticRep g o ha u (V i) (f i)) :
    ∃ F : S → ℂ, AnalyticRep g o ha u (⋃ i, V i) F := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : RS := IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  let : Measure.IsOpenPosMeasure (liouville g : Measure S) := g.liouville_open_pos
  classical
  let F : S → ℂ := fun z ↦ if hz : z ∈ ⋃ i, V i then f (mem_iUnion.mp hz).choose z else 0
  have hF (i : ι) {z : S} (hz : z ∈ V i) : F z = f i z := by
    have hzU : z ∈ ⋃ i, V i := mem_iUnion.mpr ⟨i, hz⟩
    simp only [F, hzU, ↓reduceDIte]
    let j := (mem_iUnion.mp hzU).choose
    have hzj : z ∈ V j := (mem_iUnion.mp hzU).choose_spec
    exact (hrep j).1.eq_on (hrep i).1 (hV j) (hV i) hzj hz
  have hVan : ∀ c : AngularFrame o ω, ∀ z : S, z ∈ (⋃ i, V i) ∩ c.source →
      AnalyticAt ℝ (F ∘ (c.chart L).symm) (c.chart L z) := by
    rintro c z ⟨hz, hzc⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    refine ((hrep i).2 c z ⟨hi, hzc⟩).congr ?_
    have hmem : (c.chart L).symm (c.chart L z) ∈ V i := by rwa [(c.chart L).left_inv hzc]
    filter_upwards [((c.chart L).symm.continuousAt (c.read_mem L hzc)).preimage_mem_nhds
      ((hV i).mem_nhds hmem)] with w hw
    exact (hF i hw).symm
  refine ⟨F, regular_glue g o u F _ hdist ?_, hVan⟩
  intro w hw
  obtain ⟨i, hi⟩ := mem_iUnion.mp hw
  refine ⟨V i, hV i, hi, ?_, fun ψ hψ hsupp ↦ ?_⟩
  · intro z hz
    exact ((hrep i).1.1 z hz).congr (((hV i).eventually_mem hz).mono fun _ hm ↦ hF i hm)
  rw [(hrep i).1.2 ψ hψ hsupp]
  refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
  change f i z * ψ z = F z * ψ z
  by_cases hz : z ∈ V i
  · rw [hF i hz]
  · rw [image_eq_zero_of_notMem_tsupport (fun h ↦ hz (hsupp h)), mul_zero, mul_zero]

private theorem analyticRep_translate {u : D} {V : Set S} {f : S → ℂ}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    (hweak : letI : R := ⟨g.toRiemannianMetric⟩; WeakFirstIntegral o u)
    (hrep : AnalyticRep g o ha u V f) (t : ℝ) :
    AnalyticRep g o ha u (Φ t '' V) (fun z ↦ f (Φ (-t) z)) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : RS := IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  have hΦ_eq : Φ = UnitTangent.flow IB M := rfl
  have han (c : AngularFrame o ω) (z : S) (hz : z ∈ (Φ t '' V) ∩ c.source) :
      AnalyticAt ℝ ((fun y ↦ f (Φ (-t) y)) ∘ (c.chart L).symm) (c.chart L z) := by
    rcases hz with ⟨⟨x, hxV, rfl⟩, hzc⟩
    have hneg : UnitTangent.flow IB M (-t) (Φ t x) = x := by
      rw [← hΦ_eq, ← (Φ).map_add, neg_add_cancel, Flow.map_zero_apply]
    let d : AngularFrame o ω := AngularFrame.atPoint o x
    have hxd : x ∈ d.source := AngularFrame.mem_atPoint o x
    have hneg_d : UnitTangent.flow IB M (-t) (Φ t x) ∈ d.source := by
      rw [hneg]
      exact hxd
    have htm := (StrictPositive.analytic_and_jacobian_timeMap o c d hzc hneg_d).1
    have htm_val : c.timeMap L d (-t) (c.chart L (Φ t x)) = d.chart L x := by
      rw [AngularFrame.timeMap_apply, (c.chart L).left_inv hzc, hneg]
    refine ((hrep.2 d x ⟨hxV, hxd⟩).comp_of_eq htm htm_val).congr ?_
    have hcont : ContinuousAt (fun w : E ↦ Φ (-t) ((c.chart L).symm w)) (c.chart L (Φ t x)) :=
      ((Φ).continuous_toFun (-t)).continuousAt.comp
        ((c.chart L).symm.continuousAt (c.read_mem L hzc))
    have hmem : Φ (-t) ((c.chart L).symm (c.chart L (Φ t x))) ∈ d.source := by
      rw [(c.chart L).left_inv hzc, hΦ_eq]
      exact hneg_d
    filter_upwards [hcont.preimage_mem_nhds (d.open_source.mem_nhds hmem)] with w hw
    have hw' : UnitTangent.flow IB M (-t) ((c.chart L).symm w) ∈ d.source := hw
    simp only [Function.comp_apply, AngularFrame.timeMap_apply, (d.chart L).left_inv hw']
    rfl
  refine ⟨⟨?_, ?_⟩, han⟩
  · intro z hz
    let c : AngularFrame o ω := AngularFrame.atPoint o z
    have hzc : z ∈ c.source := AngularFrame.mem_atPoint o z
    exact SmoothAtDirection.of_chart (c := StrictPositive.toSmoothFrame c) hzc
      ((han c z ⟨hz, hzc⟩).contDiffAt.of_le le_top)
  · intro ψ hψ hsupp
    let ψt : S → ℂ := fun z ↦ ψ (Φ t z)
    have hψt_sm : SmoothTest o ψt := StrictPositive.smoothTest_comp_flow o hψ t
    have hψt_supp : tsupport ψt ⊆ V := by
      rw [show tsupport ψt = (Φ t) ⁻¹' tsupport ψ from
        tsupport_comp_eq_preimage ψ ((Φ).toHomeomorph t)]
      intro z hz
      obtain ⟨x, hxV, hxt⟩ := hsupp hz
      have hzx : z = x := ((Φ).toHomeomorph t).injective hxt.symm
      exact hzx ▸ hxV
    have hinv : u ψ = u ψt := (StrictPositive.global_flow_invariance o u hdist hweak hψ t).symm
    rw [hinv, hrep.1.2 ψt hψt_sm hψt_supp]
    unfold functionPairing
    have hinv_m : Measure.map (Φ (-t)) (liouville g : Measure S) = (liouville g : Measure S) := by
      have h := congrArg ProbabilityMeasure.toMeasure
        ((liouvilleMemAdmissible g).flowInvariant (-t))
      rwa [ProbabilityMeasure.toMeasure_map] at h
    have hint := integrable_local_test (m := (liouville g : Measure S))
      (fun z hz ↦ (hrep.1.1 z hz).continuousAt) hψt_sm hψt_supp
    have hm : AEStronglyMeasurable (fun z ↦ f z * ψt z)
        (Measure.map (Φ (-t)) (liouville g : Measure S)) := by
      rw [hinv_m]
      exact hint.aestronglyMeasurable
    conv_lhs => rw [← hinv_m]
    rw [integral_map ((Φ).continuous_toFun (-t)).measurable.aemeasurable hm]
    refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
    simp only [ψt, ← (Φ).map_add, add_neg_cancel, Flow.map_zero_apply]

/-- Endpoints in the patch suffice, even for returns which leave it in between. -/
theorem analyticRep_return {u : D} {V : Set S} {F : S → ℂ}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    (hweak : letI : R := ⟨g.toRiemannianMetric⟩; WeakFirstIntegral o u)
    (hV : IsOpen V) (hF : AnalyticRep g o ha u V F) :
    ∀ z ∈ V, ∀ t, Φ t z ∈ V → F (Φ t z) = F z := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : RS := IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  let : Measure.IsOpenPosMeasure (liouville g : Measure S) := g.liouville_open_pos
  intro z hz t htW
  have htr := analyticRep_translate g o ha hdist hweak hF t
  have he := hF.1.eq_on htr.1 hV (((Φ).toHomeomorph t).isOpenMap V hV) htW
    (mem_image_of_mem (Φ t) hz)
  simpa only [← (Φ).map_add, neg_add_cancel, Flow.map_zero_apply] using he

theorem saturation_flow_invariant {u : D} {V : Set S} {F : S → ℂ}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    (hweak : letI : R := ⟨g.toRiemannianMetric⟩; WeakFirstIntegral o u)
    (hV : IsOpen V) (hF : AnalyticRep g o ha u (⋃ t : ℝ, Φ t '' V) F) :
    ∀ z ∈ ⋃ t : ℝ, Φ t '' V, ∀ t, F (Φ t z) = F z := by
  let W := ⋃ t : ℝ, Φ t '' V
  have hW : IsOpen W := isOpen_iUnion fun t ↦ ((Φ).toHomeomorph t).isOpenMap V hV
  intro z hz t
  have htW : Φ t z ∈ W := by
    obtain ⟨s, x, hx, rfl⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨t+s, x, hx, (Φ).map_add t s x⟩
  exact analyticRep_return g o ha hdist hweak hW hF z hz t htW

/-- Extend the representative along the flow. Its value on a periodic orbit
determines its values on the stable and unstable manifolds of that orbit. -/
theorem saturation (u : D) (a : MarkedOrbit g) (V : Set S) (f : S → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let RegularOn := fun (u : D) (V : Set S) (f : S → ℂ) ↦
      RepresentsOn o (liouville g) u f V ∧ ∀ c : AngularFrame o ω, ∀ z : S, z ∈ V ∩ c.source →
        AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z)
    (verticalModes g o u).1 → WeakFirstIntegral o u → IsOpen V →
    (geodesicFlow g).orbit a.point ⊆ V → RegularOn u V f →
    let W := ⋃ t : ℝ, geodesicFlow g t '' V
    ∃ F : S → ℂ, RegularOn u W F ∧ ∀ z : S,
      Grassmannian.Approaches (geodesicFlow g) a.point z atTop ∨
      Grassmannian.Approaches (geodesicFlow g) a.point z atBot →
      z ∈ W ∧ F z = f a.point := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : RS := IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  let : Measure.IsOpenPosMeasure (liouville g : Measure S) := g.liouville_open_pos
  intro RegularOn hdist hWFI hV horb hreg W
  obtain ⟨F,hF⟩ := analyticRep_iUnion g o ha hdist
    (V := fun t : ℝ ↦ Φ t '' V) (f := fun t z ↦ f (Φ (-t) z))
    (fun t ↦ ((Φ).toHomeomorph t).isOpenMap V hV)
    (analyticRep_translate g o ha hdist hWFI hreg)
  have hF_inv := saturation_flow_invariant g o ha hdist hWFI hV hF
  have hW_open : IsOpen W := isOpen_iUnion fun t ↦ ((Φ).toHomeomorph t).isOpenMap V hV
  have hW_inv : ∀ z t, Φ t z ∈ W ↔ z ∈ W := by
    intro z t
    constructor
    · intro h
      obtain ⟨s, x, hxV, hxs⟩ := mem_iUnion.mp h
      refine mem_iUnion.mpr ⟨s - t, x, hxV, ?_⟩
      have : Φ (-t) (Φ s x) = Φ (-t) (Φ t z) := congrArg (Φ (-t)) hxs
      simpa only [← (Φ).map_add, neg_add_cancel, Flow.map_zero_apply, neg_add_eq_sub] using this
    · intro h
      obtain ⟨s, x, hxV, hxs⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨t + s, x, hxV, by rw [(Φ).map_add, hxs]⟩
  have ha_V := horb (Flow.mem_orbit_self (Φ) a.point)
  have ha_W : a.point ∈ W := mem_iUnion.mpr ⟨0, a.point, ha_V, Flow.map_zero_apply _ _⟩
  have hFa := hF.1.eq_on hreg.1 hW_open hV ha_W ha_V
  refine ⟨F, hF, fun z hz ↦ ?_⟩
  rcases hz with htop | hbot
  · simpa only [hFa] using
      htop.value ha_W hW_inv hW_open (fun y hy ↦ (hF.1.1 y hy).continuousAt) hF_inv
  · simpa only [hFa] using
      hbot.value ha_W hW_inv hW_open (fun y hy ↦ (hF.1.1 y hy).continuousAt) hF_inv

end Grassmannian.Surfaces
