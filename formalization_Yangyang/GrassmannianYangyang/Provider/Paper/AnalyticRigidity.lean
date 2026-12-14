module

public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Frozen.Paper.PositivePart
import GrassmannianYangyang.Frozen.Paper.Saturation
import GrassmannianYangyang.Frozen.Paper.StableChart
import GrassmannianYangyang.Frozen.Paper.Crossings
import GrassmannianYangyang.Frozen.Paper.ZeroGerm
import GrassmannianYangyang.Frozen.Paper.Continuation
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianYangyang.Provider.Paper.Saturation.FlowTest
import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.Representative
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.MeasureTheory.Group.Integral

/-! # Rigidity from a negative index test and a transverse homoclinic -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Distributions RealInnerProductSpace
open scoped GrassmannianEquidistribution.SmoothMetric
open GrassmannianEquidistribution GrassmannianEquidistribution.Surface
open GrassmannianEquidistribution.Microlocal

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "Plane" => ℝ × ℝ
local notation "Φ" => geodesicFlow g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "IB" => 𝓘(ℝ, B)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)
local notation "RA" => IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)
local notation "RS" => IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x)
local notation "D" => (S → ℂ) → ℂ

private def AnalyticRep (u : D) (V : Set S) (f : S → ℂ) : Prop :=
  letI : R := ⟨g.toRiemannianMetric⟩
  letI : RA := ha.bundle
  RepresentsOn o (liouville g) u f V ∧
    ∀ c : AngularFrame o ω, ∀ z : S, z ∈ V ∩ c.source →
      AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
/-- Finite sums of `SmoothTest o` functions are `SmoothTest o`. -/
private theorem smoothTest_finset_sum {ι : Type*} (s : Finset ι) (ψ : ι → S → ℂ)
    (hψ : letI : R := ⟨g.toRiemannianMetric⟩; ∀ i ∈ s, SmoothTest o (ψ i)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    SmoothTest o (fun z ↦ ∑ i ∈ s, ψ i z) := by
  let : R := ⟨g.toRiemannianMetric⟩
  classical
  induction s using Finset.induction_on with
  | empty => simpa only [Finset.sum_empty] using smoothTest_const 0
  | @insert a s ha_not ih =>
    have hstep : (fun z ↦ ∑ i ∈ insert a s, ψ i z) = fun z ↦ ψ a z + ∑ i ∈ s, ψ i z :=
      funext fun z ↦ Finset.sum_insert ha_not
    rw [hstep]
    exact (hψ a (Finset.mem_insert_self a s)).add
      (ih (fun i hi ↦ hψ i (Finset.mem_insert_of_mem hi)))

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
/-- Linearity of an `IsDistribution o` functional over finite sums of `SmoothTest o` functions. -/
private theorem isDistribution_sum {u : D}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    {ι : Type*} (s : Finset ι) (ψ : ι → S → ℂ)
    (hψ : letI : R := ⟨g.toRiemannianMetric⟩; ∀ i ∈ s, SmoothTest o (ψ i)) :
    u (fun z ↦ ∑ i ∈ s, ψ i z) = ∑ i ∈ s, u (ψ i) := by
  let : R := ⟨g.toRiemannianMetric⟩
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    have h0 := hdist.2.1 0 (fun _ ↦ 0) (smoothTest_const 0)
    simpa only [zero_mul] using h0
  | @insert a s ha_not ih =>
    have hsub : ∀ i ∈ s, SmoothTest o (ψ i) := fun i hi ↦ hψ i (Finset.mem_insert_of_mem hi)
    have hstep : (fun z ↦ ∑ i ∈ insert a s, ψ i z) = fun z ↦ ψ a z + ∑ i ∈ s, ψ i z :=
      funext fun z ↦ Finset.sum_insert ha_not
    rw [hstep, hdist.1 _ _ (hψ a (Finset.mem_insert_self a s))
      (smoothTest_finset_sum g o s ψ hsub), Finset.sum_insert ha_not, ih hsub]

include ha in
/-- A finite partition of unity splits a test on an open union into tests on its patches. -/
private theorem representsOn_iUnion {ι : Type*} {u : D} {V : ι → Set S} {F : S → ℂ}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u) (hV : ∀ i, IsOpen (V i))
    (hF_sm : letI : R := ⟨g.toRiemannianMetric⟩;
      ∀ z ∈ ⋃ i, V i, SmoothAtDirection o F z)
    (hF_rep : letI : R := ⟨g.toRiemannianMetric⟩;
      ∀ i, RepresentsOn o (liouville g) u F (V i)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    RepresentsOn o (liouville g) u F (⋃ i, V i) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : RS := IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  classical
  refine ⟨hF_sm, fun ψ hψ hsupp ↦ ?_⟩
  have : CompactSpace S := UnitTangent.compactSpace 𝓘(ℝ, B) M
  have hloc : ∀ z : tsupport ψ, ∃ (i : ι) (χ : S → ℝ),
      (∀ y, 0 ≤ χ y) ∧ χ z = 1 ∧ Continuous χ ∧ SmoothTest o (fun y ↦ (χ y : ℂ)) ∧
      tsupport χ ⊆ V i := by
    rintro ⟨z, hz⟩
    obtain ⟨i, hzi⟩ := mem_iUnion.mp (hsupp hz)
    obtain ⟨χ, hsm, hts, hnn, h1⟩ := exists_direction_bump o ((hV i).mem_nhds hzi)
    have hcont : Continuous χ := Complex.continuous_re.comp hsm.continuous
    exact ⟨i, χ, hnn, h1, hcont, hsm, hts⟩
  choose tf χf hχ_nn hχ_one hχ_cont hχ_sm hχ_supp using hloc
  obtain ⟨s, hs_cov⟩ := (isClosed_tsupport ψ).isCompact.elim_finite_subcover
    (fun z : tsupport ψ ↦ {y : S | 0 < χf z y})
    (fun z ↦ isOpen_lt continuous_const (hχ_cont z))
    (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩,
      by simp only [Set.mem_ofPred_eq, hχ_one ⟨z, hz⟩, zero_lt_one]⟩)
  let U_cov : Set S := ⋃ z ∈ s, {y : S | 0 < χf z y}
  have hU_open : IsOpen U_cov := isOpen_biUnion fun z _ ↦ isOpen_lt continuous_const (hχ_cont z)
  let G : S → ℝ := fun y ↦ ∑ z ∈ s, χf z y
  have hG_sm : SmoothTest o (fun y ↦ (G y : ℂ)) := by
    intro y c hy
    have heq : (fun w ↦ (G w : ℂ)) ∘ (c.chart L).symm =
        fun x ↦ ∑ z ∈ s, ((fun w ↦ (χf z w : ℂ)) ∘ (c.chart L).symm) x :=
      funext fun x ↦ by simp only [Function.comp_apply, G, Complex.ofReal_sum]
    rw [heq]; exact ContDiffAt.sum fun z _ ↦ hχ_sm z y c hy
  have hG_pos : ∀ y ∈ U_cov, 0 < G y := fun y hy ↦ by
    obtain ⟨z, hzs, hzy⟩ := mem_iUnion₂.mp hy
    exact lt_of_lt_of_le hzy (Finset.single_le_sum (fun w _ ↦ hχ_nn w y) hzs)
  let ψf : tsupport ψ → S → ℂ :=
    fun z y ↦ if y ∈ U_cov then ((χf z y / G y : ℝ) : ℂ) * ψ y else 0
  have hψf_sm : ∀ z ∈ s, SmoothTest o (ψf z) := by
    intro z _ y
    by_cases hy : y ∈ U_cov
    · intro c hyc
      have h1 : ContDiffAt ℝ ∞ (χf z ∘ (c.chart L).symm) (c.chart L y) :=
        Complex.reCLM.contDiff.contDiffAt.comp _ (hχ_sm z y c hyc)
      have h2 : ContDiffAt ℝ ∞ (G ∘ (c.chart L).symm) (c.chart L y) :=
        Complex.reCLM.contDiff.contDiffAt.comp _ (hG_sm y c hyc)
      have hG_ne : (G ∘ (c.chart L).symm) (c.chart L y) ≠ 0 := by
        simpa only [Function.comp_apply, (c.chart L).left_inv hyc] using (hG_pos y hy).ne'
      have hquot : ContDiffAt ℝ ∞
          ((fun w ↦ ((χf z w / G w : ℝ) : ℂ) * ψ w) ∘ (c.chart L).symm) (c.chart L y) :=
        (Complex.ofRealCLM.contDiff.contDiffAt.comp _ (h1.div h2 hG_ne)).mul (hψ y c hyc)
      refine hquot.congr_of_eventuallyEq ?_
      have hmem_y : (c.chart L).symm (c.chart L y) ∈ U_cov := by rwa [(c.chart L).left_inv hyc]
      filter_upwards [((c.chart L).symm.continuousAt (c.read_mem L hyc)).preimage_mem_nhds
        (hU_open.mem_nhds hmem_y)] with w hw
      have hw' : (c.chart L).symm w ∈ U_cov := hw
      simp only [Function.comp_apply, ψf, hw', ↓reduceIte]
    · have hy_not : y ∉ tsupport ψ := fun hmem ↦ hy (hs_cov hmem)
      refine (smoothTest_const 0 y).congr ?_
      filter_upwards [(isClosed_tsupport ψ).isOpen_compl.mem_nhds hy_not] with w hw
      have hψ0 : ψ w = 0 := image_eq_zero_of_notMem_tsupport hw
      simp only [ψf, hψ0, mul_zero, ite_self]
  have hψf_supp : ∀ z ∈ s, tsupport (ψf z) ⊆ V (tf z) := fun z _ ↦
    (closure_minimal (by
      intro y hy
      exact subset_tsupport (χf z) fun h0 ↦
        hy (by simp only [ψf, h0, zero_div, Complex.ofReal_zero, zero_mul, ite_self]))
      (isClosed_tsupport (χf z))).trans (hχ_supp z)
  have hψ_eq : ψ = fun y ↦ ∑ z ∈ s, ψf z y := by
    funext y
    by_cases hy : y ∈ U_cov
    · simp only [ψf, hy, ↓reduceIte, ← Finset.sum_mul, ← Complex.ofReal_sum, ← Finset.sum_div]
      change ψ y = ((G y / G y : ℝ) : ℂ) * ψ y
      rw [div_self (hG_pos y hy).ne', Complex.ofReal_one, one_mul]
    · have hψ0 : ψ y = 0 := image_eq_zero_of_notMem_tsupport fun hmem ↦ hy (hs_cov hmem)
      simp only [ψf, hy, ↓reduceIte, Finset.sum_const_zero, hψ0]
  have hint_z : ∀ z ∈ s, Integrable (fun y ↦ F y * ψf z y) (liouville g : Measure S) := fun z hzs ↦
    integrable_local_test (m := (liouville g : Measure S))
      (fun y hy ↦ (hF_sm y (mem_iUnion.mpr ⟨tf z, hy⟩)).continuousAt)
      (hψf_sm z hzs) (hψf_supp z hzs)
  rw [hψ_eq, isDistribution_sum g o hdist s ψf hψf_sm]
  calc
    ∑ z ∈ s, u (ψf z)
      = ∑ z ∈ s, ∫ y, F y * ψf z y ∂(liouville g : Measure S) :=
        Finset.sum_congr rfl fun z hzs ↦ (hF_rep (tf z)).2 (ψf z) (hψf_sm z hzs) (hψf_supp z hzs)
    _ = ∫ y, ∑ z ∈ s, F y * ψf z y ∂(liouville g : Measure S) :=
        (integral_finsetSum s hint_z).symm
    _ = ∫ y, F y * ∑ z ∈ s, ψf z y ∂(liouville g : Measure S) :=
        integral_congr_ae (Eventually.of_forall fun y ↦ (Finset.mul_sum s _ _).symm)

private theorem analyticRep_iUnion {ι : Type*} {u : D}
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
  have hsm (z : S) (hz : z ∈ ⋃ i, V i) : SmoothAtDirection o F z := by
    let c : AngularFrame o ω := AngularFrame.atPoint o z
    have hzc : z ∈ c.source := AngularFrame.mem_atPoint o z
    exact SmoothAtDirection.of_chart (c := Saturation.toSmoothFrame c) hzc
      ((hVan c z ⟨hz, hzc⟩).contDiffAt.of_le le_top)
  refine ⟨F, representsOn_iUnion g o ha hdist hV hsm ?_, hVan⟩
  intro i
  refine ⟨fun z hz ↦ hsm z (mem_iUnion.mpr ⟨i, hz⟩), fun ψ hψ hsupp ↦ ?_⟩
  rw [(hrep i).1.2 ψ hψ hsupp]
  refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
  change f i z * ψ z = F z * ψ z
  by_cases hz : z ∈ V i
  · rw [hF i hz]
  · rw [image_eq_zero_of_notMem_tsupport (fun h ↦ hz (hsupp h)), mul_zero, mul_zero]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
/-- Translating the test and the marked parameter together leaves the normal index unchanged. -/
private theorem negative_test_translate (z : S) (b : ℝ → ℝ) (t : ℝ)
    (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hn : normalIndex g z b < 0) :
    ContDiff ℝ ∞ (fun s ↦ b (s+t)) ∧ HasCompactSupport (fun s ↦ b (s+t)) ∧
      normalIndex g (Φ t z) (fun s ↦ b (s+t)) < 0 := by
  refine ⟨hs.comp (contDiff_id.add contDiff_const), hc.comp_homeomorph (Homeomorph.addRight t), ?_⟩
  have hindex : normalIndex g (Φ t z) (fun s ↦ b (s+t)) = normalIndex g z b := by
    simp only [normalIndex, deriv_comp_add_const, ← (Φ).map_add]
    exact integral_add_right_eq_self
      (fun s ↦ (deriv b s)^2 - g.scalarCurvature (baseProjection g (Φ s z)) / 2 * b s^2) t
  exact hindex.trans_lt hn

private theorem regular_near_orbit {u : D} (p : S) (b : ℝ → ℝ)
    (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hn : normalIndex g p b < 0)
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    (hloc : ∀ (z : S) (b : ℝ → ℝ), ContDiff ℝ ∞ b → HasCompactSupport b →
      normalIndex g z b < 0 → ∃ (V : Set S) (f : S → ℂ), IsOpen V ∧ z ∈ V ∧
        AnalyticRep g o ha u V f) :
    ∃ (V : Set S) (f : S → ℂ), IsOpen V ∧ (Φ).orbit p ⊆ V ∧
      AnalyticRep g o ha u V f := by
  have hpatch (t : ℝ) := negative_test_translate g p b t hs hc hn
  choose V f hV hp hf using fun t : ℝ ↦
    hloc (Φ t p) (fun s ↦ b (s+t)) (hpatch t).1 (hpatch t).2.1 (hpatch t).2.2
  obtain ⟨F, hF⟩ := analyticRep_iUnion g o ha hdist hV hf
  refine ⟨⋃ t, V t, F, isOpen_iUnion hV, ?_, hF⟩
  rintro z ⟨t, rfl⟩
  exact mem_iUnion.mpr ⟨t, hp t⟩

-- Transport by the invariant reference measure preserves the local representing function.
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
    have htm := Saturation.analytic_timeMap o c d hzc hneg_d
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
    exact SmoothAtDirection.of_chart (c := Saturation.toSmoothFrame c) hzc
      ((han c z ⟨hz, hzc⟩).contDiffAt.of_le le_top)
  · intro ψ hψ hsupp
    let ψt : S → ℂ := fun z ↦ ψ (Φ t z)
    have hψt_sm : SmoothTest o ψt := Saturation.smoothTest_comp_flow o hψ t
    have hψt_supp : tsupport ψt ⊆ V := by
      rw [show tsupport ψt = (Φ t) ⁻¹' tsupport ψ from
        tsupport_comp_eq_preimage ψ ((Φ).toHomeomorph t)]
      intro z hz
      obtain ⟨x, hxV, hxt⟩ := hsupp hz
      have hzx : z = x := ((Φ).toHomeomorph t).injective hxt.symm
      exact hzx ▸ hxV
    have hinv : u ψ = u ψt := (Saturation.global_flow_invariance o u hdist hweak hψ t).symm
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

private theorem saturation_flow_invariant {u : D} {V : Set S} {F : S → ℂ}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    (hweak : letI : R := ⟨g.toRiemannianMetric⟩; WeakFirstIntegral o u)
    (hV : IsOpen V) (hF : AnalyticRep g o ha u (⋃ t : ℝ, Φ t '' V) F) :
    ∀ z ∈ ⋃ t : ℝ, Φ t '' V, ∀ t, F (Φ t z) = F z := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : RS := IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  let : Measure.IsOpenPosMeasure (liouville g : Measure S) := g.liouville_open_pos
  let W := ⋃ t : ℝ, Φ t '' V
  have hW : IsOpen W := isOpen_iUnion fun t ↦ ((Φ).toHomeomorph t).isOpenMap V hV
  intro z hz t
  have htW : Φ t z ∈ W := by
    obtain ⟨s, x, hx, rfl⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨t+s, x, hx, (Φ).map_add t s x⟩
  have htr := analyticRep_translate g o ha hdist hweak hF t
  have he := hF.1.eq_on htr.1 hW (((Φ).toHomeomorph t).isOpenMap W hW) htW
    (mem_image_of_mem (Φ t) hz)
  simpa only [← (Φ).map_add, neg_add_cancel, Flow.map_zero_apply] using he

private theorem analytic_on_slice {u : D} {W : Set S} {F : S → ℂ} {p : S}
    (hF : AnalyticRep g o ha u W F) (hp : p ∈ W) (e : FlowCoordinates (Φ) p Plane)
    (he : ContMDiffAt 𝓘(ℝ,Plane) (IB).tangent ω (fun y ↦ (e.slice y).val) 0) :
    AnalyticAt ℝ (F ∘ e.slice) 0 := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let c : AngularFrame o ω := AngularFrame.atPoint o p
  have hpc : p ∈ c.source := AngularFrame.mem_atPoint o p
  have hread := c.analytic_read L hpc
  have hcoord : AnalyticAt ℝ (c.chart L ∘ e.slice) 0 := by
    have hcomp := (show ContMDiffAt (IB).tangent 𝓘(ℝ,E) ω (c.read L) (e.slice 0).val
      from by simpa only [e.slice_zero] using hread).comp 0 he
    exact (contMDiffAt_iff_contDiffAt.mp hcomp).analyticAt
  have hcomp := (hF.2 c p ⟨hp, hpc⟩).comp_of_eq hcoord
    (by simp only [Function.comp_apply, e.slice_zero])
  refine hcomp.congr ?_
  have hsource : ∀ᶠ y in 𝓝 (0 : Plane), e.slice y ∈ c.source :=
    e.continuousAt_slice.preimage_mem_nhds (c.open_source.mem_nhds (by simpa only [e.slice_zero]))
  filter_upwards [hsource] with y hy
  simp only [Function.comp_apply, (c.chart L).left_inv hy]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
private theorem slice_zero_from_crossings {p : S} {F : S → ℂ} {c : ℂ}
    (e : FlowCoordinates (Φ) p Plane) (hF : AnalyticAt ℝ (F ∘ e.slice) 0)
    (hc : ∀ z, Approaches (Φ) p z atBot → F z = c)
    {x : ℕ → ℝ} (hx : Tendsto x atTop (𝓝 0))
    (hcross : ∀ n, x n ≠ 0 ∧ ∃ d : ℝ → Plane, ContDiffAt ℝ 1 d 0 ∧
      d 0 = (x n, 0) ∧ (deriv d 0).2 ≠ 0 ∧
      ∀ᶠ t in 𝓝 (0 : ℝ), Approaches (Φ) p (e.slice (d t)) atBot) :
    ∀ᶠ y in 𝓝 (0 : Plane), F (e.slice y) = c := by
  let H : Plane → ℂ := fun y ↦ F (e.slice y) - c
  have hHan : AnalyticAt ℝ H 0 := hF.sub analyticAt_const
  have hx' : Tendsto x atTop (𝓝[≠] (0 : ℝ)) :=
    tendsto_nhdsWithin_iff.mpr ⟨hx, Eventually.of_forall (fun n ↦ (hcross n).1)⟩
  have harc (n : ℕ) : H (x n, 0) = 0 ∧
      (x n, 0) ∈ closure {w : Plane | w.2 ≠ 0 ∧ H w = 0} := by
    obtain ⟨_, d, hd, hd0, hdne, hdapp⟩ := hcross n
    have hdval : ∀ᶠ t in 𝓝 (0 : ℝ), H (d t) = 0 :=
      hdapp.mono fun t ht ↦ sub_eq_zero.mpr (hc _ ht)
    have hval0 := hdval.self_of_nhds
    rw [hd0] at hval0
    refine ⟨hval0, ?_⟩
    have hd' := hd.differentiableAt (by simp)
    have hd₂ : HasDerivAt (fun t ↦ (d t).2) (deriv d 0).2 0 :=
      (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt 0 hd'.hasDerivAt
    have hne : ∀ᶠ t in 𝓝[≠] (0 : ℝ), (d t).2 ≠ 0 := hd₂.eventually_ne hdne
    have ht : Tendsto d (𝓝[≠] (0 : ℝ)) (𝓝 (d 0)) :=
      hd.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    have hmem : ∀ᶠ t in 𝓝[≠] (0 : ℝ), d t ∈ {w : Plane | w.2 ≠ 0 ∧ H w = 0} :=
      hne.and (hdval.filter_mono nhdsWithin_le_nhds)
    have hp := mem_closure_of_tendsto ht hmem
    simpa only [hd0] using hp
  have hax : AnalyticAt ℝ (fun s : ℝ ↦ H (s,0)) 0 := by
    exact hHan.comp_of_eq (analyticAt_id.prod analyticAt_const) rfl
  have haxis : ∀ᶠ s in 𝓝 (0 : ℝ), H (s,0) = 0 :=
    hax.frequently_zero_iff_eventually_zero.mp
      (hx'.frequently ((Eventually.of_forall fun n ↦ (harc n).1).frequently))
  have hcl : ∃ᶠ s in 𝓝[≠] (0 : ℝ), (s,0) ∈ closure {w : Plane | w.2 ≠ 0 ∧ H w = 0} :=
    hx'.frequently ((Eventually.of_forall fun n ↦ (harc n).2).frequently)
  exact (zeroGerm H hHan haxis hcl).mono fun _ hy ↦ sub_eq_zero.mp hy

private theorem constant_rep_near_center {u : D} {W : Set S} {F : S → ℂ} {p : S} {c : ℂ}
    (hW : IsOpen W) (hp : p ∈ W) (hF : AnalyticRep g o ha u W F)
    (hinv : ∀ z ∈ W, ∀ t : ℝ, F (Φ t z) = F z) (e : FlowCoordinates (Φ) p Plane)
    (hslice : ∀ᶠ y in 𝓝 (0 : Plane), F (e.slice y) = c) :
    ∃ V : Set S, IsOpen V ∧ p ∈ V ∧ AnalyticRep g o ha u V (fun _ ↦ c) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  have heW : ∀ᶠ y in 𝓝 (0 : Plane), e.slice y ∈ W :=
    e.continuousAt_slice.preimage_mem_nhds (hW.mem_nhds (by simpa only [e.slice_zero]))
  have hpr : Tendsto e.project (𝓝 p) (𝓝 0) := by
    simpa only [e.project_center] using e.continuousAt_project.tendsto
  have hconst : ∀ᶠ z in 𝓝 p, z ∈ W ∧ F z = c := by
    filter_upwards [hW.mem_nhds hp, e.flow_slice, hpr.eventually heW,
      hpr.eventually hslice] with z hz hflow hzW hzC
    exact ⟨hz, hflow ▸ (hinv _ hzW (e.clock z)).trans hzC⟩
  obtain ⟨V, hV, hVo, hpV⟩ := _root_.mem_nhds_iff.mp hconst
  refine ⟨V, hVo, hpV, ⟨fun z _ ↦ smoothTest_const c z, ?_⟩,
    fun _ _ _ ↦ analyticAt_const⟩
  intro ψ hψ hsupp
  rw [hF.1.2 ψ hψ (hsupp.trans fun _ h ↦ (hV h).1)]
  refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
  change F z * ψ z = c * ψ z
  by_cases hz : z ∈ V
  · rw [(hV hz).2]
  · rw [image_eq_zero_of_notMem_tsupport (fun h ↦ hz (hsupp h)), mul_zero, mul_zero]

/-- Analytic rigidity from a marked saddle, a negative compact test, and a transverse homoclinic. -/
theorem analyticRigidity
    (ha : g.IsAnalytic) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
    (a : MarkedOrbit g) (b : ℝ → ℝ) (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (hm : g.HyperbolicReturn a.point a.period ∧
        normalIndex g a.point b < 0 ∧
        g.HasTransverseHomoclinic a.point) :
    admissible g = {liouville g} := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  refine subset_antisymm ?_ (singleton_subset_iff.mpr (liouvilleMemAdmissible g))
  intro μ hμ
  obtain ⟨u, hpart, hexp, hpos, hnear⟩ := positivePart g o ha μ hμ
  obtain ⟨V, f, hVo, horb, hf⟩ :=
    regular_near_orbit g o ha a.point b hs hc hm.2.1 hexp.1 hnear
  let W := ⋃ t : ℝ, Φ t '' V
  obtain ⟨F, hF, happroach⟩ := GrassmannianYangyang.saturation g o ha u a V f
    hexp.1 hexp.2.1 hVo horb hf
  let c := f a.point
  have hW : IsOpen W := isOpen_iUnion fun t ↦ ((Φ).toHomeomorph t).isOpenMap V hVo
  have hpV := horb (Flow.mem_orbit_self (Φ) a.point)
  have hp : a.point ∈ W := mem_iUnion.mpr ⟨0, a.point, hpV, Flow.map_zero_apply _ _⟩
  obtain ⟨e, he⟩ := stableChart g ha a hm.1
  obtain ⟨x, _, hx, hcross⟩ := crossings g ha a hm.1 hm.2.2 e he
  have han := analytic_on_slice g o ha hF hp e he.2.2.1
  have hzero := slice_zero_from_crossings g e han (fun z hz ↦ (happroach z (Or.inr hz)).2)
    hx hcross
  have hinv := saturation_flow_invariant g o ha hexp.1 hexp.2.1 hVo hF
  obtain ⟨U, hU, hpU, hUrep⟩ := constant_rep_near_center g o ha hW hp hF hinv e hzero
  exact mem_singleton_iff.mpr ((GrassmannianYangyang.continuation g o ha μ hμ u c U hpart
    (fun d v hl z ξ hz hw ↦ (hpos d v hl z ξ hz hw).2.1) hU ⟨a.point, hpU⟩ hUrep).2.1)

end GrassmannianYangyang.Provider
