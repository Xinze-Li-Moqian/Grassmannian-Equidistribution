module

public import GrassmannianPorted.Geometry.Manifold.Riemannian.Surface.FlowEquation
public import GrassmannianPorted.Paper.Definitions.Fourier.Transport
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import TauCeti.Analysis.Distribution.ComplexPairing
import Mathlib.Analysis.InnerProductSpace.ProdL2
import TauCeti.Analysis.Calculus.ContDiff.Bounds
import TauCeti.Analysis.Calculus.ContDiff.FaaDiBruno
import TauCeti.Analysis.Distribution.TestFunction.Basic
import TauCeti.Analysis.Distribution.TestFunction.Frechet
import TauCeti.Analysis.Distribution.TestFunction.LineDeriv
import TauCeti.Analysis.Distribution.TestFunction.SmulLeft

/-!
# Chart distributions and differential operators in oriented angular charts

Pulls back a surface distribution `IsDistribution o w` on the unit tangent bundle to a
`TauCeti` distribution `𝓓'(Ω, ℂ)` on each oriented angular chart `c.target ι`, and expresses
`verticalDerivative`, `flowDerivative`, and `horizontalDerivative` in chart coordinates.
-/

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module Set TauCeti TauCeti.Manifold TopologicalSpace
open VectorField
open scoped ContDiff Distributions Manifold RealInnerProductSpace Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.LoweringInjective

open GrassmannianEquidistribution GrassmannianEquidistribution.Surface
open GrassmannianEquidistribution.Microlocal

universe u v

section ChartDist

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

/-- Open coordinate domain of an oriented angular chart in `WithLp 2 (B × ℝ)`. -/
def chartOpens {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞) :
    Opens ℰ :=
  ⟨c.target ι, c.open_target ι⟩

/-- Extension by zero of a real chart test function to a complex function on `SM`. -/
def extendChartTest {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    (φ : 𝓓(chartOpens c, ℝ)) (z : SM) : ℂ :=
  if z ∈ c.source then ((φ (c.chart ι z) : ℝ) : ℂ) else 0

/-- Extension by zero of chart test functions is additive. -/
lemma extendChartTest_add {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) (φ ψ : 𝓓(chartOpens c, ℝ)) (z : SM) :
    extendChartTest c (φ + ψ) z = extendChartTest c φ z + extendChartTest c ψ z := by
  unfold extendChartTest
  split_ifs <;> simp

/-- Extension by zero of chart test functions is real-homogeneous. -/
lemma extendChartTest_smul {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) (a : ℝ) (φ : 𝓓(chartOpens c, ℝ)) (z : SM) :
    extendChartTest c (a • φ) z = (a : ℂ) * extendChartTest c φ z := by
  unfold extendChartTest
  split_ifs <;> simp

/-- Evaluating `extendChartTest c φ` in the chart `c` recovers `φ`. -/
lemma extendChartTest_chart_symm {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) (φ : 𝓓(chartOpens c, ℝ)) {w : ℰ} (hw : w ∈ c.target ι) :
    extendChartTest c φ ((c.chart ι).symm w) = ((φ w : ℝ) : ℂ) := by
  have hmem : (c.chart ι).symm w ∈ c.source := (c.chart ι).map_target hw
  simp only [extendChartTest, hmem, ↓reduceIte, (c.chart ι).right_inv hw]

/-- The support of `extendChartTest c φ` lies in the chart image of `tsupport φ`. -/
lemma tsupport_extendChartTest_subset [T2Space M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) (φ : 𝓓(chartOpens c, ℝ)) :
    tsupport (extendChartTest c φ) ⊆ (c.chart ι).symm '' tsupport (φ : ℰ → ℝ) := by
  have hKc : IsCompact ((c.chart ι).symm '' tsupport (φ : ℰ → ℝ)) :=
    φ.hasCompactSupport.isCompact.image_of_continuousOn
      ((c.chart ι).symm.continuousOn.mono φ.tsupport_subset)
  refine closure_minimal ?_ hKc.isClosed
  intro z hz
  have hzs : z ∈ c.source := by
    by_contra h
    exact hz (by simp [extendChartTest, h])
  refine ⟨c.chart ι z, subset_tsupport _ ?_, (c.chart ι).left_inv hzs⟩
  change φ (c.chart ι z) ≠ 0
  simpa [Function.mem_support, extendChartTest, hzs] using hz

/-- Extending any chart test function by zero produces a `SmoothTest o`. -/
lemma smoothTest_extendChartTest [T2Space M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) (φ : 𝓓(chartOpens c, ℝ)) :
    SmoothTest o (extendChartTest c φ) := by
  intro z
  by_cases hz : z ∈ c.source
  · apply SmoothAtDirection.of_chart (c := c) hz
    have hcont : ContDiffAt ℝ ∞ (fun w : ℰ ↦ ((φ w : ℝ) : ℂ)) (c.chart ι z) :=
      Complex.ofRealCLM.contDiff.contDiffAt.comp _ φ.contDiff.contDiffAt
    refine hcont.congr_of_eventuallyEq ?_
    filter_upwards [(c.open_target ι).mem_nhds (c.read_mem ι hz)] with w hw
    exact extendChartTest_chart_symm c φ hw
  · have hnot : z ∉ tsupport (extendChartTest c φ) := by
      intro hmem
      obtain ⟨w, hw, rfl⟩ := tsupport_extendChartTest_subset c φ hmem
      exact hz ((c.chart ι).map_target (φ.tsupport_subset hw))
    exact (smoothTest_const (o := o) 0 z).congr (notMem_tsupport_iff_eventuallyEq.mp hnot)

private lemma isCompact_overlap_preimage [T2Space M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c d : AngularFrame o ∞) {K : Compacts ℰ} (hK : (K : Set ℰ) ⊆ chartOpens c)
    {Kd : Set ℰ} (hKd_comp : IsCompact Kd) (hKd_sub : Kd ⊆ d.target ι) :
    IsCompact (Kd ∩ (d.chart ι).symm ⁻¹' ((c.chart ι).symm '' (K : Set ℰ))) := by
  let S : Set SM := (c.chart ι).symm '' (K : Set ℰ)
  have hS_comp : IsCompact S :=
    K.isCompact.image_of_continuousOn ((c.chart ι).symm.continuousOn.mono hK)
  have hopen : IsOpen (d.target ι ∩ (d.chart ι).symm ⁻¹' Sᶜ) :=
    (d.chart ι).symm.continuousOn.isOpen_inter_preimage (d.open_target ι)
      hS_comp.isClosed.isOpen_compl
  have hsub : Kd ∩ (d.chart ι).symm ⁻¹' S = Kd \ (d.target ι ∩ (d.chart ι).symm ⁻¹' Sᶜ) := by
    ext w
    simp only [mem_inter_iff, Set.mem_sdiff, mem_preimage, mem_compl_iff, not_and, not_not]
    exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, fun _ ↦ h2⟩, fun ⟨h1, h2⟩ ↦ ⟨h1, h2 (hKd_sub h1)⟩⟩
  rw [hsub]
  exact hKd_comp.diff hopen

private lemma tendstoUniformlyOn_extendChartTest_in_chart [T2Space M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c d : AngularFrame o ∞) {K : Compacts ℰ} (hK : (K : Set ℰ) ⊆ chartOpens c)
    {φ : ℕ → 𝓓^{⊤}_{K}(ℰ, ℝ)} (hφ : Tendsto φ atTop (𝓝 0))
    {Kd : Set ℰ} (hKd_comp : IsCompact Kd) (hKd_sub : Kd ⊆ d.target ι) (m : ℕ) :
    TendstoUniformlyOn
      (fun n ↦ iteratedFDeriv ℝ m
        (extendChartTest c (TestFunction.ofSupportedIn hK (φ n)) ∘ (d.chart ι).symm))
      0 atTop Kd := by
  have hsem (r : ℕ) : Tendsto (fun n ↦ ContDiffMapSupportedIn.seminorm ℝ ℰ ℝ ⊤ K r (φ n))
      atTop (𝓝 0) := by
    have hcont := (ContDiffMapSupportedIn.withSeminorms ℝ ℰ ℝ ⊤ K).continuous_seminorm r
    simpa [Function.comp_def] using (hcont.tendsto 0).comp hφ
  let τ : OpenPartialHomeomorph ℰ ℰ := (d.chart ι).symm.trans (c.chart ι)
  let S : Set SM := (c.chart ι).symm '' (K : Set ℰ)
  have hS_comp : IsCompact S :=
    K.isCompact.image_of_continuousOn ((c.chart ι).symm.continuousOn.mono hK)
  have hS_src : S ⊆ c.source := by
    rintro _ ⟨w, hwK, rfl⟩; exact (c.chart ι).map_target (hK hwK)
  let L : Set ℰ := Kd ∩ (d.chart ι).symm ⁻¹' S
  have hL_comp : IsCompact L := isCompact_overlap_preimage c d hK hKd_comp hKd_sub
  have hL_τ : L ⊆ τ.source := fun w ⟨hwKd, hwS⟩ ↦ ⟨hKd_sub hwKd, hS_src hwS⟩
  have hτ_cd : ContDiffOn ℝ m τ τ.source :=
    fun w hw ↦ ((d.change_regular ι c hw).of_le (by simp)).contDiffWithinAt
  obtain ⟨Bτ, _, hBτ⟩ := hτ_cd.exists_nonneg_bound_iteratedFDeriv_of_isOpen
    τ.open_source hL_comp hL_τ
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  let M_const : ℝ := max 1 Bτ ^ m * (Fintype.card (OrderedFinpartition m) + 1)
  have hM_pos : 0 < M_const := by positivity
  have hev : ∀ᶠ n in atTop, ∀ r ≤ m,
      ContDiffMapSupportedIn.seminorm ℝ ℰ ℝ ⊤ K r (φ n) < ε / M_const := by
    have hfin : ∀ r ∈ Finset.range (m + 1),
        ∀ᶠ n in atTop, ContDiffMapSupportedIn.seminorm ℝ ℰ ℝ ⊤ K r (φ n) < ε / M_const :=
      fun r _ ↦ (hsem r).eventually (Iio_mem_nhds (div_pos hε hM_pos))
    filter_upwards [(Filter.eventually_all_finset (Finset.range (m + 1))).mpr hfin] with n hn r hr
    exact hn r (Finset.mem_range.mpr (Nat.lt_succ_of_le hr))
  filter_upwards [hev] with n hn w hwKd
  rw [Pi.zero_apply, dist_zero_left]
  by_cases hwL : w ∈ L
  · have hτw : w ∈ τ.source := hL_τ hwL
    have heq : (extendChartTest c (TestFunction.ofSupportedIn hK (φ n)) ∘ (d.chart ι).symm) =ᶠ[𝓝 w]
        ((fun u : ℰ ↦ ((φ n u : ℝ) : ℂ)) ∘ τ) := by
      filter_upwards [τ.open_source.mem_nhds hτw] with u hu
      have hu2 : (d.chart ι).symm u ∈ c.source := hu.2
      simp only [Function.comp_apply, extendChartTest, hu2, ↓reduceIte]
      rfl
    rw [(heq.iteratedFDeriv ℝ m).eq_of_nhds]
    have hg_cd : ContDiffAt ℝ m (fun u : ℰ ↦ ((φ n u : ℝ) : ℂ)) (τ w) :=
      ((Complex.ofRealCLM.contDiff.comp (φ n).contDiff).of_le (by simp)).contDiffAt
    have hf_cd : ContDiffAt ℝ m τ w := (d.change_regular ι c hτw).of_le (by simp)
    have hbound := hg_cd.norm_iteratedFDeriv_comp_le_sum hf_cd (B := Bτ)
      (fun r _ hrm ↦ hBτ r hrm w hwL)
    refine hbound.trans_lt ?_
    have hterm (p : OrderedFinpartition m) :
        ‖iteratedFDeriv ℝ p.length (fun u : ℰ ↦ ((φ n u : ℝ) : ℂ)) (τ w)‖ < ε / M_const := by
      have hof : ‖iteratedFDeriv ℝ p.length (fun u : ℰ ↦ ((φ n u : ℝ) : ℂ)) (τ w)‖ =
          ‖iteratedFDeriv ℝ p.length (φ n : ℰ → ℝ) (τ w)‖ := by
        rw [show (fun u : ℰ ↦ ((φ n u : ℝ) : ℂ)) = Complex.ofRealCLM ∘ (φ n : ℰ → ℝ) from rfl,
          Complex.ofRealCLM.iteratedFDeriv_comp_left ((φ n).contDiff.contDiffAt.of_le (by simp))
            le_rfl]
        exact LinearIsometry.norm_compContinuousMultilinearMap
          Complex.ofRealLI (iteratedFDeriv ℝ p.length (φ n : ℰ → ℝ) (τ w))
      rw [hof]
      exact (ContDiffMapSupportedIn.norm_iteratedFDeriv_apply_le_seminorm_top (𝕜 := ℝ)
        (f := φ n) (x := τ w)).trans_lt (hn p.length p.length_le)
    calc max 1 Bτ ^ m * ∑ p : OrderedFinpartition m,
          ‖iteratedFDeriv ℝ p.length (fun u : ℰ ↦ ((φ n u : ℝ) : ℂ)) (τ w)‖
        ≤ max 1 Bτ ^ m * ∑ _p : OrderedFinpartition m, (ε / M_const) :=
          mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun p _ ↦ (hterm p).le) (by positivity)
      _ = max 1 Bτ ^ m * (Fintype.card (OrderedFinpartition m) : ℝ) * (ε / M_const) := by
          simp [Finset.sum_const, nsmul_eq_mul, mul_assoc]
      _ < max 1 Bτ ^ m * ((Fintype.card (OrderedFinpartition m) : ℝ) + 1) * (ε / M_const) := by
          gcongr; linarith
      _ = ε := by dsimp only [M_const]; field_simp
  · have hzero : (extendChartTest c (TestFunction.ofSupportedIn hK (φ n)) ∘
        (d.chart ι).symm) =ᶠ[𝓝 w] 0 := by
      have hnotS : (d.chart ι).symm w ∉ S := fun h ↦ hwL ⟨hwKd, h⟩
      have hopen : IsOpen (d.target ι ∩ (d.chart ι).symm ⁻¹' Sᶜ) :=
        (d.chart ι).symm.continuousOn.isOpen_inter_preimage (d.open_target ι)
          hS_comp.isClosed.isOpen_compl
      filter_upwards [hopen.mem_nhds ⟨hKd_sub hwKd, hnotS⟩] with u ⟨_, huS⟩
      by_contra hne
      have hmem : (d.chart ι).symm u ∈ tsupport (extendChartTest c
          (TestFunction.ofSupportedIn hK (φ n))) := subset_tsupport _ hne
      obtain ⟨y, hy, hyu⟩ :=
        tsupport_extendChartTest_subset c (TestFunction.ofSupportedIn hK (φ n)) hmem
      have hyK : y ∈ (K : Set ℰ) := closure_minimal (φ n).support_subset K.isCompact.isClosed hy
      exact huS ⟨y, hyK, hyu⟩
    have h0 : iteratedFDeriv ℝ m (0 : ℰ → ℂ) w = 0 := by
      cases m with
      | zero => ext; simp
      | succ m => exact congrFun (iteratedFDeriv_const_of_ne (Nat.succ_ne_zero m) (0 : ℂ)) w
    rw [(hzero.iteratedFDeriv ℝ m).eq_of_nhds, h0, norm_zero]
    exact hε

/-- A null sequence in `𝓓^{⊤}_{K}(ℰ, ℝ)` extends to a `TestNull o` sequence on `SM`. -/
lemma testNull_extendChartTest [T2Space M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {K : Compacts ℰ} (hK : (K : Set ℰ) ⊆ chartOpens c)
    {φ : ℕ → 𝓓^{⊤}_{K}(ℰ, ℝ)} (hφ : Tendsto φ atTop (𝓝 0)) :
    TestNull o (fun n ↦ extendChartTest c (TestFunction.ofSupportedIn hK (φ n))) := by
  refine ⟨fun n ↦ smoothTest_extendChartTest c _, ?_, fun d Kd hKd_comp hKd_sub m ↦
    tendstoUniformlyOn_extendChartTest_in_chart c d hK hφ hKd_comp hKd_sub m⟩
  have hsem0 : Tendsto (fun n ↦ ContDiffMapSupportedIn.seminorm ℝ ℰ ℝ ⊤ K 0 (φ n))
      atTop (𝓝 0) := by
    have hcont := (ContDiffMapSupportedIn.withSeminorms ℝ ℰ ℝ ⊤ K).continuous_seminorm 0
    simpa [Function.comp_def] using (hcont.tendsto 0).comp hφ
  rw [Metric.tendstoUniformly_iff]
  intro ε hε
  filter_upwards [hsem0.eventually (Iio_mem_nhds hε)] with n hn z
  rw [Pi.zero_apply, dist_zero_left]
  unfold extendChartTest
  split_ifs with hz
  · change ‖((φ n (c.chart ι z) : ℝ) : ℂ)‖ < ε
    rw [Complex.norm_real]
    exact (ContDiffMapSupportedIn.norm_apply_le_seminorm (𝕜 := ℝ) (f := φ n)
      (x := c.chart ι z)).trans_lt hn
  · simpa using hε

/-- Pullback of a surface distribution `IsDistribution o w` to a `TauCeti` distribution on
`chartOpens c`. -/
def chartDistribution [T2Space M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) (w : (SM → ℂ) → ℂ) (hw : IsDistribution o w) :
    𝓓'(chartOpens c, ℂ) :=
  TestFunction.mkCLM ℝ
    (fun φ ↦ w (extendChartTest c φ))
    (fun φ ψ ↦ by
      have : extendChartTest c (φ + ψ) = fun z ↦ extendChartTest c φ z + extendChartTest c ψ z :=
        funext (extendChartTest_add c φ ψ)
      rw [this]
      exact hw.1 _ _ (smoothTest_extendChartTest c φ) (smoothTest_extendChartTest c ψ))
    (fun a φ ↦ by
      have : extendChartTest c (a • φ) = fun z ↦ (a : ℂ) * extendChartTest c φ z :=
        funext (extendChartTest_smul c a φ)
      rw [this]
      exact hw.2.1 (a : ℂ) _ (smoothTest_extendChartTest c φ))
    (fun K hK ↦ by
      let L : 𝓓^{⊤}_{K}(ℰ, ℝ) →ₗ[ℝ] ℂ :=
        { toFun := fun φ ↦ w (extendChartTest c (TestFunction.ofSupportedIn hK φ))
          map_add' := fun φ ψ ↦ by
            have : extendChartTest c (TestFunction.ofSupportedIn hK (φ + ψ)) =
                fun z ↦ extendChartTest c (TestFunction.ofSupportedIn hK φ) z +
                  extendChartTest c (TestFunction.ofSupportedIn hK ψ) z := by
              funext z; unfold extendChartTest; split_ifs <;> simp
            rw [this]
            exact hw.1 _ _ (smoothTest_extendChartTest c _) (smoothTest_extendChartTest c _)
          map_smul' := fun a φ ↦ by
            have : extendChartTest c (TestFunction.ofSupportedIn hK (a • φ)) =
                fun z ↦ (a : ℂ) * extendChartTest c (TestFunction.ofSupportedIn hK φ) z := by
              funext z; unfold extendChartTest; split_ifs <;> simp
            rw [this]
            exact hw.2.1 (a : ℂ) _ (smoothTest_extendChartTest c _) }
      change Continuous L
      refine continuous_of_continuousAt_zero L ?_
      rw [ContinuousAt, map_zero]
      have : FirstCountableTopology 𝓓^{⊤}_{K}(ℰ, ℝ) :=
        UniformSpace.firstCountableTopology _
      exact tendsto_of_seq_tendsto fun u hu ↦ by
        simpa [L, Function.comp_def] using hw.2.2 _ (testNull_extendChartTest c hK hu))

/-- Evaluation formula for `chartDistribution c w hw`. -/
@[simp]
lemma chartDistribution_apply [T2Space M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) (w : (SM → ℂ) → ℂ) (hw : IsDistribution o w)
    (φ : 𝓓(chartOpens c, ℝ)) :
    chartDistribution c w hw φ = w (extendChartTest c φ) := rfl

/-! ### Smoothness and chart formulas for `verticalDerivative`, `flowDerivative`,
and `horizontalDerivative` -/

/-- Smoothness of `c.X ι` and `c.H ι` on `c.target ι` (assuming only `C^∞` manifold/metric). -/
lemma contDiffOn_chart_XH {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) :
    ContDiffOn ℝ ∞ (c.X ι) (c.target ι) ∧ ContDiffOn ℝ ∞ (c.H ι) (c.target ι) := by
  let f := (chartAt B c.center).symm
  have hbase_mem : ∀ w ∈ c.target ι, baseCoord ι w ∈ (chartAt B c.center).target ∧
      f (baseCoord ι w) ∈ c.U := fun w hw ↦ ⟨hw.1, hw.2.1⟩
  have hf_at (w : ℰ) (hw : w ∈ c.target ι) : ContMDiffAt IB IB ∞ f (baseCoord ι w) :=
    c.regular_base ι hw
  have hs_pull (i : Fin 2) :
      ContDiffOn ℝ ∞ (mpullback IB IB f (c.s i) ∘ baseCoord ι) (c.target ι) := by
    intro w hw
    have hpull : ContDiffAt ℝ ∞ (mpullback IB IB f (c.s i)) (baseCoord ι w) :=
      contMDiffAt_vectorSpace_iff_contDiffAt.mp
        ((c.frame.contMDiffAt c.isOpen (hbase_mem w hw).2 i).mpullback_vectorField_preimage
          (hf_at w hw) (c.invertible_base ι hw) le_rfl)
    exact (hpull.comp w (baseCoord ι).contDiff.contDiffAt).contDiffWithinAt
  have hspin (i : Fin 2) :
      ContDiffOn ℝ ∞ ((spin c.s i ∘ f) ∘ baseCoord ι) (c.target ι) := by
    intro w hw
    have hsp := (contMDiffOn_spin (c.smooth_frame_of_le le_rfl) c.isOpen i).contMDiffAt
      (c.isOpen.mem_nhds (hbase_mem w hw).2)
    have hsp_cd : ContDiffAt ℝ ∞ (spin c.s i ∘ f) (baseCoord ι w) :=
      (hsp.comp _ (hf_at w hw)).contDiffAt
    exact (hsp_cd.comp w (baseCoord ι).contDiff.contDiffAt).contDiffWithinAt
  have hlift (i : Fin 2) :
      ContDiffOn ℝ ∞ (liftField ι (mpullback IB IB f (c.s i)) (spin c.s i ∘ f)) (c.target ι) :=
    ((WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm.contDiff).comp_contDiffOn
      ((hs_pull i).prodMk (hspin i).neg)
  have hcos : ContDiffOn ℝ ∞ (fun w : ℰ ↦ Real.cos (angleCoord ι w)) (c.target ι) :=
    (Real.contDiff_cos.comp (angleCoord ι).contDiff).contDiffOn
  have hsin : ContDiffOn ℝ ∞ (fun w : ℰ ↦ Real.sin (angleCoord ι w)) (c.target ι) :=
    (Real.contDiff_sin.comp (angleCoord ι).contDiff).contDiffOn
  refine ⟨?_, ?_⟩
  · exact (hcos.smul (hlift 0)).add (hsin.smul (hlift 1))
  · exact (hsin.neg.smul (hlift 0)).add (hcos.smul (hlift 1))

/-- Chart formula for `verticalDerivative` at a point in `c.source`. -/
lemma verticalDerivative_chart {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {f : SM → ℂ} (hf : SmoothTest o f) {z : SM} (hz : z ∈ c.source) :
    verticalDerivative o f z =
      fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z) (ι (0, 1)) := by
  unfold verticalDerivative
  have hdiff : HasFDerivAt (f ∘ (c.chart ι).symm)
      (fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z)) (c.chart ι (rotate o 0 z)) := by
    rw [rotate_zero]
    exact ((hf z c hz).differentiableAt (by simp)).hasFDerivAt
  have hcomp := hdiff.comp_hasDerivAt (0 : ℝ) (c.hasDerivAt_rotate ι hz)
  have heq : (fun t ↦ f (rotate o t z)) =ᶠ[𝓝 (0 : ℝ)]
      ((f ∘ (c.chart ι).symm) ∘ (fun t ↦ c.chart ι (rotate o t z))) := by
    filter_upwards [c.eventually_rotate ι hz] with t ht
    change f (rotate o t z) = f ((c.chart ι).symm (c.chart ι (rotate o t z)))
    rw [(c.chart ι).left_inv ht.1]
  exact (heq.deriv_eq).trans hcomp.deriv

/-- `verticalDerivative o f` is a `SmoothTest o` whenever `f` is. -/
lemma smoothTest_verticalDerivative {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {f : SM → ℂ} (hf : SmoothTest o f) : SmoothTest o (verticalDerivative o f) := by
  intro z c hz
  have hcd : ContDiffAt ℝ ∞ (fun w ↦ fderiv ℝ (f ∘ (c.chart ι).symm) w (ι (0, 1))) (c.chart ι z) :=
    ((hf z c hz).fderiv_right (by simp)).clm_apply contDiffAt_const
  refine hcd.congr_of_eventuallyEq ?_
  filter_upwards [(c.open_target ι).mem_nhds (c.read_mem ι hz)] with w hw
  change verticalDerivative o f ((c.chart ι).symm w) = _
  rw [verticalDerivative_chart c hf ((c.chart ι).map_target hw), (c.chart ι).right_inv hw]

/-- Chart formula for `flowDerivative` at a point in `c.source`. -/
lemma flowDerivative_chart [T2Space M] [CompactSpace M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {f : SM → ℂ} (hf : SmoothTest o f) {z : SM} (hz : z ∈ c.source) :
    flowDerivative f z =
      fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z) (c.X ι (c.chart ι z)) := by
  unfold flowDerivative
  have h0 : UnitTangent.flow IB M 0 z ∈ c.source := by simpa using hz
  have hdiff : HasFDerivAt (f ∘ (c.chart ι).symm)
      (fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z))
      (c.chart ι (UnitTangent.flow IB M 0 z)) := by
    rw [Flow.map_zero_apply]
    exact ((hf z c hz).differentiableAt (by simp)).hasFDerivAt
  have horb := c.hasDerivAt_orbit_of_le ι le_rfl (z := z) (t := 0) h0
  rw [Flow.map_zero_apply] at horb
  have hcomp := hdiff.comp_hasDerivAt (0 : ℝ) horb
  have hev : ∀ᶠ t : ℝ in 𝓝 0, UnitTangent.flow IB M t z ∈ c.source :=
    ((UnitTangent.flow IB M).continuous continuous_id
      continuous_const).continuousAt.preimage_mem_nhds (c.open_source.mem_nhds h0)
  have heq : (fun t ↦ f (UnitTangent.flow IB M t z)) =ᶠ[𝓝 (0 : ℝ)]
      ((f ∘ (c.chart ι).symm) ∘ (fun t ↦ c.chart ι (UnitTangent.flow IB M t z))) := by
    filter_upwards [hev] with t ht
    change f (UnitTangent.flow IB M t z) =
      f ((c.chart ι).symm (c.chart ι (UnitTangent.flow IB M t z)))
    rw [(c.chart ι).left_inv ht]
  exact (heq.deriv_eq).trans hcomp.deriv

/-- `flowDerivative f` is a `SmoothTest o` whenever `f` is. -/
lemma smoothTest_flowDerivative [T2Space M] [CompactSpace M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {f : SM → ℂ} (hf : SmoothTest o f) : SmoothTest o (flowDerivative f) := by
  intro z c hz
  have hcd : ContDiffAt ℝ ∞ (fun w ↦ fderiv ℝ (f ∘ (c.chart ι).symm) w (c.X ι w)) (c.chart ι z) :=
    ((hf z c hz).fderiv_right (by simp)).clm_apply
      ((contDiffOn_chart_XH c).1.contDiffAt ((c.open_target ι).mem_nhds (c.read_mem ι hz)))
  refine hcd.congr_of_eventuallyEq ?_
  filter_upwards [(c.open_target ι).mem_nhds (c.read_mem ι hz)] with w hw
  change flowDerivative f ((c.chart ι).symm w) = _
  rw [flowDerivative_chart c hf ((c.chart ι).map_target hw), (c.chart ι).right_inv hw]

/-- Commutator identity for two smooth vector fields acting on a `C^2` function. -/
lemma fderiv_commutator {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    {g : E → F} {V W : E → E} {x : E}
    (hg : ContDiffAt ℝ 2 g x) (hV : DifferentiableAt ℝ V x) (hW : DifferentiableAt ℝ W x) :
    fderiv ℝ (fun y ↦ fderiv ℝ g y (W y)) x (V x) -
      fderiv ℝ (fun y ↦ fderiv ℝ g y (V y)) x (W x) =
      fderiv ℝ g x (lieBracket ℝ V W x) := by
  have hg' : DifferentiableAt ℝ (fderiv ℝ g) x :=
    (hg.fderiv_right (m := (1 : ℕ∞ω)) (by norm_num)).differentiableAt one_ne_zero
  have h1 := hg'.hasFDerivAt.clm_apply hW.hasFDerivAt
  have h2 := hg'.hasFDerivAt.clm_apply hV.hasFDerivAt
  rw [h1.fderiv, h2.fderiv, lieBracket, map_sub]
  change (fderiv ℝ g x (fderiv ℝ W x (V x)) + fderiv ℝ (fderiv ℝ g) x (V x) (W x)) -
      (fderiv ℝ g x (fderiv ℝ V x (W x)) + fderiv ℝ (fderiv ℝ g) x (W x) (V x)) = _
  rw [hg.isSymmSndFDerivAt (by norm_num) (V x) (W x)]
  abel

/-- Chart formula for `horizontalDerivative` at a point in `c.source`. -/
lemma horizontalDerivative_chart [T2Space M] [CompactSpace M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {f : SM → ℂ} (hf : SmoothTest o f) {z : SM} (hz : z ∈ c.source) :
    horizontalDerivative o f z =
      fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z) (c.H ι (c.chart ι z)) := by
  unfold horizontalDerivative
  rw [verticalDerivative_chart c (smoothTest_flowDerivative hf) hz,
    flowDerivative_chart c (smoothTest_verticalDerivative hf) hz]
  have hw : c.chart ι z ∈ c.target ι := c.read_mem ι hz
  have heqX : (flowDerivative f ∘ (c.chart ι).symm) =ᶠ[𝓝 (c.chart ι z)]
      (fun w ↦ fderiv ℝ (f ∘ (c.chart ι).symm) w (c.X ι w)) := by
    filter_upwards [(c.open_target ι).mem_nhds hw] with w hw'
    change flowDerivative f ((c.chart ι).symm w) = _
    rw [flowDerivative_chart c hf ((c.chart ι).map_target hw'), (c.chart ι).right_inv hw']
  have heqV : (verticalDerivative o f ∘ (c.chart ι).symm) =ᶠ[𝓝 (c.chart ι z)]
      (fun w ↦ fderiv ℝ (f ∘ (c.chart ι).symm) w (ι (0, 1))) := by
    filter_upwards [(c.open_target ι).mem_nhds hw] with w hw'
    change verticalDerivative o f ((c.chart ι).symm w) = _
    rw [verticalDerivative_chart c hf ((c.chart ι).map_target hw'), (c.chart ι).right_inv hw']
  rw [heqX.fderiv_eq, heqV.fderiv_eq]
  have hXdiff : DifferentiableAt ℝ (c.X ι) (c.chart ι z) :=
    ((contDiffOn_chart_XH c).1.contDiffAt ((c.open_target ι).mem_nhds hw)).differentiableAt
      (by simp)
  rw [fderiv_commutator ((hf z c hz).of_le (by simp)) (differentiableAt_const (ι (0, 1))) hXdiff]
  exact congrArg (fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z))
    (c.frame_equations_of_le ι le_rfl hw).bracket_VX

/-- `horizontalDerivative o f` is a `SmoothTest o` whenever `f` is. -/
lemma smoothTest_horizontalDerivative [T2Space M] [CompactSpace M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {f : SM → ℂ} (hf : SmoothTest o f) : SmoothTest o (horizontalDerivative o f) := by
  intro z c hz
  have hcd : ContDiffAt ℝ ∞ (fun w ↦ fderiv ℝ (f ∘ (c.chart ι).symm) w (c.H ι w)) (c.chart ι z) :=
    ((hf z c hz).fderiv_right (by simp)).clm_apply
      ((contDiffOn_chart_XH c).2.contDiffAt ((c.open_target ι).mem_nhds (c.read_mem ι hz)))
  refine hcd.congr_of_eventuallyEq ?_
  filter_upwards [(c.open_target ι).mem_nhds (c.read_mem ι hz)] with w hw
  change horizontalDerivative o f ((c.chart ι).symm w) = _
  rw [horizontalDerivative_chart c hf ((c.chart ι).map_target hw), (c.chart ι).right_inv hw]

end ChartDist

end GrassmannianYangyang.Provider.LoweringInjective
