module

public import GrassmannianYangyang.Provider.Paper.LoweringInjective.ChartDistribution
public import TauCeti.Analysis.Distribution.WaveFrontSet.EllipticRegularity
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import TauCeti.Analysis.Distribution.LineDeriv
import TauCeti.Analysis.Distribution.SmulLeft
import TauCeti.Analysis.Distribution.TestFunction.Basic
import TauCeti.Analysis.Distribution.TestFunction.LineDeriv
import TauCeti.Analysis.Distribution.TestFunction.PartitionOfUnity
import TauCeti.Analysis.Distribution.TestFunction.SmulLeft

/-!
# Weak mode equation and microlocal elliptic regularity for `GE-S6-inject`

Derives the weak vertical mode equation `w (V f + i k f) = 0` from `HasMode o w k w`, writes both
weak equations as distributional PDEs on each angular chart, applies `TauCeti`'s microlocal
elliptic regularity to show empty wave front set, and extracts a local smooth coordinate density.
-/

@[expose] public noncomputable section

open Bundle Classical Filter LineDeriv MeasureTheory Module Real Set TauCeti TauCeti.Manifold
open TopologicalSpace
open scoped ContDiff Distributions Manifold RealInnerProductSpace Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.LoweringInjective

open GrassmannianEquidistribution GrassmannianEquidistribution.Surface
open GrassmannianEquidistribution.Microlocal

universe u v

section Regularity

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [T2Space M] [CompactSpace M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

/-! ### Step 1A: Weak vertical mode equation -/

omit [T2Space M] [CompactSpace M] in
private lemma hasDerivAt_rotate_comp {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {f : SM → ℂ} (hf : SmoothTest o f) (z : SM) (t : ℝ) :
    HasDerivAt (fun s : ℝ ↦ f (rotate o s z)) (verticalDerivative o f (rotate o t z)) t := by
  have hrot : ∀ r : ℝ, rotate o (t + r) z = rotate o r (rotate o t z) := fun r ↦ by
    rw [← turn_coe, ← turn_coe, ← turn_coe, QuotientAddGroup.mk_add, add_comm, turn_add]
  have hz' : rotate o t z ∈ (AngularFrame.exists_centered_of_order (n := ∞) o
      (rotate o t z)).choose.source :=
    (AngularFrame.exists_centered_of_order (n := ∞) o (rotate o t z)).choose_spec.1
  let c := (AngularFrame.exists_centered_of_order (n := ∞) o (rotate o t z)).choose
  have h0 : HasDerivAt (fun r : ℝ ↦ f (rotate o r (rotate o t z)))
      (verticalDerivative o f (rotate o t z)) 0 := by
    have hdiff : HasFDerivAt (f ∘ (c.chart ι).symm)
        (fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι (rotate o t z)))
        (c.chart ι (rotate o 0 (rotate o t z))) := by
      rw [rotate_zero]
      exact ((hf _ c hz').differentiableAt (by simp)).hasFDerivAt
    have hcomp := hdiff.comp_hasDerivAt (0 : ℝ) (c.hasDerivAt_rotate ι hz')
    rw [← verticalDerivative_chart c hf hz'] at hcomp
    refine hcomp.congr_of_eventuallyEq ?_
    filter_upwards [c.eventually_rotate ι hz'] with r hr
    change f (rotate o r (rotate o t z)) =
      f ((c.chart ι).symm (c.chart ι (rotate o r (rotate o t z))))
    rw [(c.chart ι).left_inv hr.1]
  have h0' : HasDerivAt (fun r : ℝ ↦ f (rotate o r (rotate o t z)))
      (verticalDerivative o f (rotate o t z)) (t - t) := by simpa using h0
  have hshift := HasDerivAt.scomp (h := fun x : ℝ ↦ x - t) t h0' ((hasDerivAt_id' t).sub_const t)
  simp only [one_smul] at hshift
  refine hshift.congr_of_eventuallyEq (Eventually.of_forall fun s ↦ ?_)
  change f (rotate o s z) = f (rotate o (s - t) (rotate o t z))
  rw [← hrot (s - t), add_sub_cancel]

private lemma integral_haarAddCircle_eq_intervalIntegral {F : Θ → ℂ} (hF : Continuous F) :
    (∫ θ : Θ, F θ ∂𝕙) = (2 * π)⁻¹ • ∫ t in (0 : ℝ)..2 * π, F (t : Θ) := by
  let _ : Fact (0 < 2 * π) := ⟨by positivity⟩
  have hvol : (∫ θ : Θ, F θ ∂(volume : Measure Θ)) = (2 * π) • ∫ θ : Θ, F θ ∂𝕙 := by
    rw [AddCircle.volume_eq_smul_haarAddCircle, integral_smul_measure,
      ENNReal.toReal_ofReal (by positivity : (0 : ℝ) ≤ 2 * π)]
  have hmk : Measurable (QuotientAddGroup.mk : ℝ → Θ) :=
    (AddCircle.continuous_mk' (2 * π)).measurable
  have hmap : (∫ θ : Θ, F θ ∂(volume : Measure Θ)) =
      ∫ t in Ioc (0 : ℝ) (0 + 2 * π), F (t : Θ) := by
    rw [← (AddCircle.measurePreserving_mk (2 * π) 0).map_eq]
    exact integral_map hmk.aemeasurable hF.aestronglyMeasurable
  rw [zero_add, ← intervalIntegral.integral_of_le (by positivity : (0 : ℝ) ≤ 2 * π)] at hmap
  rw [← hmap, hvol, smul_smul, inv_mul_cancel₀ (by positivity : (2 * π : ℝ) ≠ 0), one_smul]

omit [T2Space M] [CompactSpace M] in
/-- Integration by parts on the angle circle gives `P_k (V f) = -i k P_k f`. -/
lemma dualMode_verticalDerivative {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (k : ℤ) {f : SM → ℂ} (hf : SmoothTest o f) (z : SM) :
    dualMode o k (verticalDerivative o f) z = -(Complex.I * (k : ℂ)) * dualMode o k f z := by
  have hcont1 : Continuous (fun θ : Θ ↦
      AddCircle.fourier k θ * verticalDerivative o f (turn o θ z)) :=
    (AddCircle.fourier k).continuous.mul
      ((smoothTest_verticalDerivative hf).continuous.comp
        (UnitTangent.continuous_framedDirection_at ⟨z.val.proj, basedFrame o z⟩))
  have hcont2 : Continuous (fun θ : Θ ↦ AddCircle.fourier k θ * f (turn o θ z)) :=
    (AddCircle.fourier k).continuous.mul
      (hf.continuous.comp
        (UnitTangent.continuous_framedDirection_at ⟨z.val.proj, basedFrame o z⟩))
  unfold dualMode
  rw [integral_haarAddCircle_eq_intervalIntegral hcont1,
    integral_haarAddCircle_eq_intervalIntegral hcont2, mul_smul_comm]
  congr 1
  have hfour (t : ℝ) : (AddCircle.fourier k (t : Θ) : ℂ) = Complex.exp (Complex.I * k * t) := by
    rw [fourier_radians, angularVector_coe, ← Complex.exp_intCast_mul]
    congr 1
    ring
  have hturn (t : ℝ) : turn o (t : Θ) z = rotate o t z := turn_coe o t z
  simp_rw [hfour, hturn]
  let u : ℝ → ℂ := fun t ↦ Complex.exp (Complex.I * k * t)
  let u' : ℝ → ℂ := fun t ↦ (Complex.I * k) * Complex.exp (Complex.I * k * t)
  let v : ℝ → ℂ := fun t ↦ f (rotate o t z)
  let v' : ℝ → ℂ := fun t ↦ verticalDerivative o f (rotate o t z)
  have hu : ∀ t ∈ uIcc (0 : ℝ) (2 * π), HasDerivAt u (u' t) t := fun t _ ↦ by
    have h1 : HasDerivAt (fun s : ℝ ↦ (Complex.I * (k : ℂ)) * (s : ℂ))
        ((Complex.I * (k : ℂ)) * 1) t :=
      (Complex.ofRealCLM.hasDerivAt (x := t)).const_mul (Complex.I * (k : ℂ))
    simpa [u, u', mul_comm] using h1.cexp
  have hv : ∀ t ∈ uIcc (0 : ℝ) (2 * π), HasDerivAt v (v' t) t :=
    fun t _ ↦ hasDerivAt_rotate_comp hf z t
  have hu'_cont : Continuous u' := by fun_prop
  have hv'_cont : Continuous v' :=
    (smoothTest_verticalDerivative hf).continuous.comp
      ((UnitTangent.continuous_framedDirection_at ⟨z.val.proj, basedFrame o z⟩).comp
        (AddCircle.continuous_mk' (2 * π)) |>.congr fun t ↦ turn_coe o t z)
  have hibp := intervalIntegral.integral_mul_deriv_eq_deriv_mul hu hv
    (hu'_cont.intervalIntegrable 0 (2 * π)) (hv'_cont.intervalIntegrable 0 (2 * π))
  have hend : u (2 * π) * v (2 * π) - u 0 * v 0 = 0 := by
    have h1 : u (2 * π) = u 0 := by
      change Complex.exp (Complex.I * ↑k * ↑(2 * π)) = Complex.exp (Complex.I * ↑k * ↑(0 : ℝ))
      rw [← hfour, ← hfour]
      simp [AddCircle.coe_period]
    have h2 : v (2 * π) = v 0 := by
      change f (rotate o (2 * π) z) = f (rotate o 0 z)
      rw [← turn_coe, ← turn_coe]
      simp [AddCircle.coe_period]
    rw [h1, h2, sub_self]
  rw [hend, zero_sub] at hibp
  calc ∫ t in (0 : ℝ)..2 * π, u t * v' t
      = -∫ t in (0 : ℝ)..2 * π, u' t * v t := hibp
    _ = -∫ t in (0 : ℝ)..2 * π, (Complex.I * (k : ℂ)) * (u t * v t) := by
        congr 1; exact intervalIntegral.integral_congr fun t _ ↦ by dsimp [u, u']; ring
    _ = -(Complex.I * (k : ℂ)) * ∫ t in (0 : ℝ)..2 * π, u t * v t := by
        rw [intervalIntegral.integral_const_mul, neg_mul]

omit [T2Space M] [CompactSpace M] in
/-- From `IsDistribution o w` and `HasMode o w k w`, deduce the weak vertical mode equation
`w (V f + i k f) = 0`. -/
lemma weak_vertical_mode_eq {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {k : ℤ} {w : (SM → ℂ) → ℂ} (hw : IsDistribution o w) (hmode : HasMode o w k w)
    {f : SM → ℂ} (hf : SmoothTest o f) :
    w (fun z ↦ verticalDerivative o f z + Complex.I * (k : ℂ) * f z) = 0 := by
  let g : SM → ℂ := fun z ↦ verticalDerivative o f z + Complex.I * (k : ℂ) * f z
  have hg : SmoothTest o g :=
    (smoothTest_verticalDerivative hf).add ((smoothTest_const _).mul hf)
  have hdual_zero : dualMode o k g = fun _ ↦ 0 := by
    funext z
    unfold dualMode g
    have hint1 : Integrable (fun θ : Θ ↦
        AddCircle.fourier k θ * verticalDerivative o f (turn o θ z)) 𝕙 := by
      have hcont : Continuous (fun θ : Θ ↦
          AddCircle.fourier k θ * verticalDerivative o f (turn o θ z)) :=
        (AddCircle.fourier k).continuous.mul
          ((smoothTest_verticalDerivative hf).continuous.comp
            (UnitTangent.continuous_framedDirection_at ⟨z.val.proj, basedFrame o z⟩))
      exact hcont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have hint2 : Integrable (fun θ : Θ ↦
        AddCircle.fourier k θ * (Complex.I * (k : ℂ) * f (turn o θ z))) 𝕙 := by
      have hcont : Continuous (fun θ : Θ ↦
          AddCircle.fourier k θ * (Complex.I * (k : ℂ) * f (turn o θ z))) :=
        (AddCircle.fourier k).continuous.mul
          (continuous_const.mul (hf.continuous.comp
            (UnitTangent.continuous_framedDirection_at ⟨z.val.proj, basedFrame o z⟩)))
      exact hcont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    simp_rw [mul_add]
    rw [integral_add hint1 hint2]
    have h2 : ∫ θ : Θ, AddCircle.fourier k θ * (Complex.I * (k : ℂ) * f (turn o θ z)) ∂𝕙 =
        (Complex.I * (k : ℂ)) * dualMode o k f z := by
      unfold dualMode
      rw [← integral_const_mul]
      exact integral_congr_ae (Eventually.of_forall fun θ ↦ by ring)
    have h1 : ∫ θ : Θ, AddCircle.fourier k θ * verticalDerivative o f (turn o θ z) ∂𝕙 =
        -(Complex.I * (k : ℂ)) * dualMode o k f z :=
      dualMode_verticalDerivative k hf z
    rw [h1, h2]
    ring
  have hw0 : w (fun _ ↦ 0) = 0 := by
    have h := hw.2.1 0 (fun _ ↦ 0) (smoothTest_const 0)
    simpa using h
  rw [← hmode g hg, hdual_zero, hw0]

/-! ### Step 2 & Step 3A: Distributional PDEs and microlocal elliptic regularity on a chart -/

omit [FiniteDimensional ℝ B] in
private lemma contDiff_cutoff_smul {U : Set ℰ} (hU : IsOpen U) {χ : ℰ → ℝ}
    (hχ : ContDiff ℝ ∞ χ) (hsupp : tsupport χ ⊆ U) {Y : ℰ → ℰ} (hY : ContDiffOn ℝ ∞ Y U) :
    ContDiff ℝ ∞ (fun y : ℰ ↦ if y ∈ U then χ y • Y y else 0) := by
  rw [contDiff_iff_contDiffAt]
  intro y
  by_cases hy : y ∈ U
  · have h1 : ContDiffAt ℝ ∞ (fun u ↦ χ u • Y u) y :=
      hχ.contDiffAt.smul (hY.contDiffAt (hU.mem_nhds hy))
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [hU.mem_nhds hy] with u hu
    simp [hu]
  · have hnot : y ∉ tsupport χ := fun h ↦ hy (hsupp h)
    refine (contDiffAt_const (c := (0 : ℰ))).congr_of_eventuallyEq ?_
    filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hnot] with u hu
    split_ifs <;> simp [hu]

omit [T2Space M] [CompactSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
private lemma verticalDerivative_zero_of_eventuallyEq_zero
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} {f : SM → ℂ} {z : SM}
    (hev : f =ᶠ[𝓝 z] 0) : verticalDerivative o f z = 0 := by
  unfold verticalDerivative
  have hc : Continuous (fun t : ℝ ↦ rotate o t z) :=
    (UnitTangent.continuous_framedDirection_at ⟨z.val.proj, basedFrame o z⟩).comp
      (AddCircle.continuous_mk' (2 * π)) |>.congr fun t ↦ turn_coe o t z
  have ht : Tendsto (fun t : ℝ ↦ rotate o t z) (𝓝 0) (𝓝 z) := by
    simpa [rotate_zero] using (hc.continuousAt (x := 0)).tendsto
  have h0 : (fun t : ℝ ↦ f (rotate o t z)) =ᶠ[𝓝 0] 0 := ht.eventually hev
  exact h0.deriv_eq.trans (by simp)

private lemma flowDerivative_zero_of_eventuallyEq_zero {f : SM → ℂ} {z : SM}
    (hev : f =ᶠ[𝓝 z] 0) : flowDerivative f z = 0 := by
  unfold flowDerivative
  have ht : Tendsto (fun t : ℝ ↦ UnitTangent.flow IB M t z) (𝓝 0) (𝓝 z) := by
    simpa [Flow.map_zero_apply] using
      (((UnitTangent.flow IB M).continuous continuous_id continuous_const).continuousAt
        (x := 0)).tendsto
  have h0 : (fun t : ℝ ↦ f (UnitTangent.flow IB M t z)) =ᶠ[𝓝 0] 0 := ht.eventually hev
  exact h0.deriv_eq.trans (by simp)

/-- Outside the chart domain `c.source`, `V`, `X`, and `H` vanish on `extendChartTest c φ`. -/
lemma derivs_extendChartTest_zero_outside {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) (φ : 𝓓(chartOpens c, ℝ)) {z : SM} (hz : z ∉ c.source) :
    verticalDerivative o (extendChartTest c φ) z = 0 ∧
      flowDerivative (extendChartTest c φ) z = 0 ∧
      horizontalDerivative o (extendChartTest c φ) z = 0 := by
  have hnot : z ∉ tsupport (extendChartTest c φ) := fun h ↦ by
    obtain ⟨y, hy, rfl⟩ := tsupport_extendChartTest_subset c φ h
    exact hz ((c.chart ι).map_target (φ.tsupport_subset hy))
  have hev := notMem_tsupport_iff_eventuallyEq.mp hnot
  have hV0 := verticalDerivative_zero_of_eventuallyEq_zero (o := o) hev
  have hX0 := flowDerivative_zero_of_eventuallyEq_zero hev
  have hevV : verticalDerivative o (extendChartTest c φ) =ᶠ[𝓝 z] 0 := by
    filter_upwards [(isClosed_tsupport _).isOpen_compl.mem_nhds hnot] with u hu
    exact verticalDerivative_zero_of_eventuallyEq_zero (notMem_tsupport_iff_eventuallyEq.mp hu)
  have hevX : flowDerivative (extendChartTest c φ) =ᶠ[𝓝 z] 0 := by
    filter_upwards [(isClosed_tsupport _).isOpen_compl.mem_nhds hnot] with u hu
    exact flowDerivative_zero_of_eventuallyEq_zero (notMem_tsupport_iff_eventuallyEq.mp hu)
  refine ⟨hV0, hX0, ?_⟩
  unfold horizontalDerivative
  rw [verticalDerivative_zero_of_eventuallyEq_zero hevX,
    flowDerivative_zero_of_eventuallyEq_zero hevV, sub_zero]

private lemma pde_vertical_on_subopen {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {k : ℤ} {w : (SM → ℂ) → ℂ} (hw : IsDistribution o w) (hmode : HasMode o w k w)
    (c : AngularFrame o ∞) {Ω₀ : Opens ℰ} (hle : Ω₀ ≤ chartOpens c) :
    let T₀ : 𝓓'(Ω₀, ℂ) :=
      (TestFunction.monoCLM ℝ : 𝓓(Ω₀, ℝ) →L[ℝ] 𝓓(chartOpens c, ℝ)).precompCompactConvergenceCLM ℂ
        (chartDistribution c w hw)
    let k1 : Bool → ℕ := fun b ↦ if b then 1 else 0
    let m1 : ∀ b : Bool, Fin (k1 b) → ℰ := fun b ↦
      match b with
      | true => ![ι (0, 1)]
      | false => Fin.elim0
    ∑ b : Bool, (if b then (-1 : ℂ) else Complex.I * (k : ℂ)) • ∂^{m1 b} T₀ = 0 := by
  intro T₀ k1 m1
  let v₀ : ℰ := ι (0, 1)
  let ext₀ : 𝓓(Ω₀, ℝ) → SM → ℂ := fun φ ↦ extendChartTest c (TestFunction.monoCLM ℝ φ)
  ext φ
  have h1 : ∂^{m1 true ∘ Fin.rev} φ = ∂_{v₀} φ := by
    ext y; simp [m1, v₀]
  have h0 : ∂^{m1 false ∘ Fin.rev} φ = φ := by
    ext y; simp [m1]
  rw [_root_.sum_apply, Fintype.sum_bool]
  change (-1 : ℂ) • (∂^{m1 true} T₀) φ + (Complex.I * (k : ℂ)) • (∂^{m1 false} T₀) φ = 0
  rw [Distribution.iteratedLineDerivOp_apply_apply, Distribution.iteratedLineDerivOp_apply_apply,
    h1, h0]
  simp only [k1, ↓reduceIte, Bool.false_eq_true, pow_one, pow_zero, neg_smul, one_smul, neg_neg,
    smul_eq_mul, mul_neg, neg_mul, one_mul]
  have heqV : verticalDerivative o (ext₀ φ) = ext₀ (∂_{v₀} φ) := by
    funext z
    by_cases hz : z ∈ c.source
    · rw [verticalDerivative_chart c (smoothTest_extendChartTest c _) hz]
      have hchart : (ext₀ φ ∘ (c.chart ι).symm) =ᶠ[𝓝 (c.chart ι z)]
          (fun y : ℰ ↦ ((φ y : ℝ) : ℂ)) := by
        filter_upwards [(c.open_target ι).mem_nhds (c.read_mem ι hz)] with y hy
        simpa [ext₀, TestFunction.coe_monoCLM_of_le le_rfl hle] using
          extendChartTest_chart_symm c (TestFunction.monoCLM ℝ φ) hy
      rw [hchart.fderiv_eq]
      have hof : fderiv ℝ (fun y : ℰ ↦ ((φ y : ℝ) : ℂ)) (c.chart ι z) v₀ =
          ((fderiv ℝ (φ : ℰ → ℝ) (c.chart ι z) v₀ : ℝ) : ℂ) := by
        have hcomp := (Complex.ofRealCLM.hasFDerivAt (x := φ (c.chart ι z))).comp (c.chart ι z)
          (φ.contDiff.differentiable (by simp) _).hasFDerivAt
        change fderiv ℝ (Complex.ofRealCLM ∘ (φ : ℰ → ℝ)) (c.chart ι z) v₀ = _
        rw [hcomp.fderiv]
        rfl
      rw [hof, ← TestFunction.lineDerivOp_apply_eq_fderiv]
      simp [ext₀, extendChartTest, hz, TestFunction.coe_monoCLM_of_le le_rfl hle]
    · rw [(derivs_extendChartTest_zero_outside c _ hz).1]
      simp [ext₀, extendChartTest, hz]
  have hsum := weak_vertical_mode_eq hw hmode
    (smoothTest_extendChartTest c (TestFunction.monoCLM ℝ φ))
  change w (fun z ↦ verticalDerivative o (ext₀ φ) z + Complex.I * (k : ℂ) * ext₀ φ z) = 0 at hsum
  rw [heqV, hw.1 _ _ (smoothTest_extendChartTest c _)
      ((smoothTest_const _).mul (smoothTest_extendChartTest c _)),
    hw.2.1 (Complex.I * (k : ℂ)) _ (smoothTest_extendChartTest c _)] at hsum
  exact hsum

omit [T2Space M] [CompactSpace M] in
private lemma ext_deriv_field_eq {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {Ω₀ : Opens ℰ} (hle : Ω₀ ≤ chartOpens c)
    (Y : ℰ → ℰ) (Yj : Fin (finrank ℝ ℰ) → ℰ → ℝ) (hYj : ∀ j, ContDiff ℝ ∞ (Yj j))
    (hY_eq : ∀ y ∈ (Ω₀ : Set ℰ), Y y = ∑ j, Yj j y • stdOrthonormalBasis ℝ ℰ j)
    (φ : 𝓓(Ω₀, ℝ)) (D : (SM → ℂ) → SM → ℂ)
    (hD_in : ∀ z ∈ c.source,
      D (extendChartTest c (TestFunction.monoCLM ℝ φ)) z =
        fderiv ℝ (extendChartTest c (TestFunction.monoCLM ℝ φ) ∘ (c.chart ι).symm)
          (c.chart ι z) (Y (c.chart ι z)))
    (hD_out : ∀ z ∉ c.source, D (extendChartTest c (TestFunction.monoCLM ℝ φ)) z = 0) :
    D (extendChartTest c (TestFunction.monoCLM ℝ φ)) =
      extendChartTest c (TestFunction.monoCLM ℝ
        (∑ j, TestFunction.smulLeftCLM' (hYj j) (∂_{stdOrthonormalBasis ℝ ℰ j} φ))) := by
  let b := stdOrthonormalBasis ℝ ℰ
  let φY : 𝓓(Ω₀, ℝ) := ∑ j, TestFunction.smulLeftCLM' (hYj j) (∂_{b j} φ)
  funext z
  by_cases hz : z ∈ c.source
  · rw [hD_in z hz]
    have hchart : (extendChartTest c (TestFunction.monoCLM ℝ φ) ∘ (c.chart ι).symm) =ᶠ[
        𝓝 (c.chart ι z)] (fun y : ℰ ↦ ((φ y : ℝ) : ℂ)) := by
      filter_upwards [(c.open_target ι).mem_nhds (c.read_mem ι hz)] with y hy
      simpa [TestFunction.coe_monoCLM_of_le le_rfl hle] using
        extendChartTest_chart_symm c (TestFunction.monoCLM ℝ φ) hy
    rw [hchart.fderiv_eq]
    have hof : fderiv ℝ (fun y : ℰ ↦ ((φ y : ℝ) : ℂ)) (c.chart ι z) (Y (c.chart ι z)) =
        ((fderiv ℝ (φ : ℰ → ℝ) (c.chart ι z) (Y (c.chart ι z)) : ℝ) : ℂ) := by
      have hcomp := (Complex.ofRealCLM.hasFDerivAt (x := φ (c.chart ι z))).comp (c.chart ι z)
        (φ.contDiff.differentiable (by simp) _).hasFDerivAt
      change fderiv ℝ (Complex.ofRealCLM ∘ (φ : ℰ → ℝ)) (c.chart ι z) _ = _
      rw [hcomp.fderiv]
      rfl
    have hsum_apply (g : Fin (finrank ℝ ℰ) → 𝓓(Ω₀, ℝ)) (y : ℰ) :
        (∑ j, g j) y = ∑ j, g j y := by
      suffices ∀ s : Finset (Fin (finrank ℝ ℰ)), (∑ j ∈ s, g j) y = ∑ j ∈ s, g j y from this _
      intro s
      induction s using Finset.induction_on with
      | empty => rfl
      | insert a s ha ih => simp [Finset.sum_insert ha, ih]
    rw [hof]
    by_cases hyU : c.chart ι z ∈ (Ω₀ : Set ℰ)
    · rw [hY_eq _ hyU, map_sum]
      simp only [map_smul, smul_eq_mul, extendChartTest, hz, ↓reduceIte,
        TestFunction.coe_monoCLM_of_le le_rfl hle, hsum_apply,
        TestFunction.smulLeftCLM'_apply, TestFunction.lineDerivOp_apply_eq_fderiv,
        Complex.ofReal_sum, Complex.ofReal_mul]
    · have hnot : c.chart ι z ∉ tsupport (φ : ℰ → ℝ) := fun h ↦ hyU (φ.tsupport_subset h)
      have h0_l : fderiv ℝ (φ : ℰ → ℝ) (c.chart ι z) = 0 := by
        rw [(notMem_tsupport_iff_eventuallyEq.mp hnot).fderiv_eq]; simp
      have h0_r : φY (c.chart ι z) = 0 := by
        simp only [φY, hsum_apply, TestFunction.smulLeftCLM'_apply,
          TestFunction.lineDerivOp_apply_eq_fderiv, h0_l]
        simp
      simp only [extendChartTest, hz, ↓reduceIte, TestFunction.coe_monoCLM_of_le le_rfl hle, h0_l]
      change ((0 : ℝ) : ℂ) = ((φY (c.chart ι z) : ℝ) : ℂ)
      rw [h0_r]
  · rw [hD_out z hz]
    simp [extendChartTest, hz]

omit [FiniteDimensional ℝ B] in
private lemma distrib_prod_rule {Ω₀ : Opens ℰ} (T₀ : 𝓓'(Ω₀, ℂ))
    {a : ℰ → ℝ} (ha : ContDiff ℝ ∞ a) (v : ℰ) (φ : 𝓓(Ω₀, ℝ)) :
    -(T₀ (∂_{v} (TestFunction.smulLeftCLM' ha φ))) +
      T₀ (TestFunction.smulLeftCLM'
        ((ha.fderiv_right (by simp)).clm_apply (contDiff_const (c := v))) φ) =
      -(T₀ (TestFunction.smulLeftCLM' ha (∂_{v} φ))) := by
  have htf : ∂_{v} (TestFunction.smulLeftCLM' ha φ) =
      TestFunction.smulLeftCLM'
        ((ha.fderiv_right (by simp)).clm_apply (contDiff_const (c := v))) φ +
        TestFunction.smulLeftCLM' ha (∂_{v} φ) := by
    ext y
    simp only [TestFunction.lineDerivOp_apply_eq_fderiv, FunLike.coe_add, Pi.add_apply,
      TestFunction.smulLeftCLM'_apply, smul_eq_mul]
    have h1 := (ha.differentiable (by simp) y).hasFDerivAt.mul
      (φ.contDiff.differentiable (by simp) y).hasFDerivAt
    have h2 : (TestFunction.smulLeftCLM' ha φ : ℰ → ℝ) = a * (φ : ℰ → ℝ) := by
      ext u; simp [TestFunction.smulLeftCLM'_apply]
    rw [h2, h1.fderiv]
    change a y * (fderiv ℝ (⇑φ) y v) + φ y * (fderiv ℝ a y v) = _
    ring
  rw [htf, map_add]
  ring

private lemma pde_lowering_eval_sum {Ω₀ : Opens ℰ} (T₀ : 𝓓'(Ω₀, ℂ))
    (Xj Hj : Fin (finrank ℝ ℰ) → ℰ → ℝ)
    (hXj : ∀ j, ContDiff ℝ ∞ (Xj j)) (hHj : ∀ j, ContDiff ℝ ∞ (Hj j))
    (φ : 𝓓(Ω₀, ℝ)) :
    let b := stdOrthonormalBasis ℝ ℰ
    let d := finrank ℝ ℰ
    let coeff2 : Fin 4 × Fin d → ℂ := fun p ↦
      match p.1 with | ⟨0, _⟩ => 1 | ⟨1, _⟩ => Complex.I | ⟨2, _⟩ => 1 | ⟨3, _⟩ => Complex.I
    let fun2 : Fin 4 × Fin d → ℰ → ℝ := fun p ↦
      match p.1 with
      | ⟨0, _⟩ => Xj p.2
      | ⟨1, _⟩ => Hj p.2
      | ⟨2, _⟩ => fun y ↦ fderiv ℝ (Xj p.2) y (b p.2)
      | ⟨3, _⟩ => fun y ↦ fderiv ℝ (Hj p.2) y (b p.2)
    let hfun2 : ∀ p, ContDiff ℝ ∞ (fun2 p) := fun p ↦ by
      rcases p with ⟨⟨i, hi⟩, j⟩
      interval_cases i
      · exact hXj j
      · exact hHj j
      · exact ((hXj j).fderiv_right (by simp)).clm_apply contDiff_const
      · exact ((hHj j).fderiv_right (by simp)).clm_apply contDiff_const
    let ord2 : Fin 4 × Fin d → ℕ := fun p ↦ if p.1.val < 2 then 1 else 0
    let dir2 : ∀ p : Fin 4 × Fin d, Fin (ord2 p) → ℰ := fun p ↦
      match p with
      | ⟨⟨0, _⟩, j⟩ => ![b j]
      | ⟨⟨1, _⟩, j⟩ => ![b j]
      | ⟨⟨2, _⟩, _⟩ => Fin.elim0
      | ⟨⟨3, _⟩, _⟩ => Fin.elim0
    (∑ p : Fin 4 × Fin d, coeff2 p • Distribution.smulLeftCLM (hfun2 p) (∂^{dir2 p} T₀)) φ =
      -(T₀ (∑ j : Fin d, TestFunction.smulLeftCLM' (hXj j) (∂_{b j} φ)) +
        Complex.I * T₀ (∑ j : Fin d, TestFunction.smulLeftCLM' (hHj j) (∂_{b j} φ))) := by
  intro b d coeff2 fun2 hfun2 ord2 dir2
  rw [_root_.sum_apply]
  change (∑ p : Fin 4 × Fin d,
    coeff2 p * (Distribution.smulLeftCLM (hfun2 p) (∂^{dir2 p} T₀) φ)) = _
  simp only [Distribution.smulLeftCLM_apply, Distribution.iteratedLineDerivOp_apply_apply]
  rw [Fintype.sum_prod_type, Fin.sum_univ_four]
  have hs0 (j : Fin d) :
      coeff2 (0, j) * ((-1 : ℝ) ^ ord2 (0, j) •
        T₀ (∂^{dir2 (0, j) ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (0, j)) φ))) =
      -(T₀ (∂_{b j} (TestFunction.smulLeftCLM' (hXj j) φ))) := by
    have hrev : ∂^{dir2 (0, j) ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (0, j)) φ) =
        ∂_{b j} (TestFunction.smulLeftCLM' (hXj j) φ) := by
      ext y; change ∂^{![b j] ∘ Fin.rev} (TestFunction.smulLeftCLM' (hXj j) φ) y = _; simp
    rw [hrev]; simp [coeff2, ord2]
  have hs1 (j : Fin d) :
      coeff2 (1, j) * ((-1 : ℝ) ^ ord2 (1, j) •
        T₀ (∂^{dir2 (1, j) ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (1, j)) φ))) =
      -(Complex.I * T₀ (∂_{b j} (TestFunction.smulLeftCLM' (hHj j) φ))) := by
    have hrev : ∂^{dir2 (1, j) ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (1, j)) φ) =
        ∂_{b j} (TestFunction.smulLeftCLM' (hHj j) φ) := by
      ext y; change ∂^{![b j] ∘ Fin.rev} (TestFunction.smulLeftCLM' (hHj j) φ) y = _; simp
    rw [hrev]; simp [coeff2, ord2]
  have hs2 (j : Fin d) :
      coeff2 (2, j) * ((-1 : ℝ) ^ ord2 (2, j) •
        T₀ (∂^{dir2 (2, j) ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (2, j)) φ))) =
      T₀ (TestFunction.smulLeftCLM'
        (((hXj j).fderiv_right (by simp)).clm_apply (contDiff_const (c := b j))) φ) := by
    have hrev : ∂^{dir2 (2, j) ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (2, j)) φ) =
        TestFunction.smulLeftCLM'
          (((hXj j).fderiv_right (by simp)).clm_apply (contDiff_const (c := b j))) φ := by
      ext y; change (∂^{Fin.elim0 ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (2, j)) φ)) y = _
      simp [fun2]
    rw [hrev]; simp [coeff2, ord2]
  have hs3 (j : Fin d) :
      coeff2 (3, j) * ((-1 : ℝ) ^ ord2 (3, j) •
        T₀ (∂^{dir2 (3, j) ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (3, j)) φ))) =
      Complex.I * T₀ (TestFunction.smulLeftCLM'
        (((hHj j).fderiv_right (by simp)).clm_apply (contDiff_const (c := b j))) φ) := by
    have hrev : ∂^{dir2 (3, j) ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (3, j)) φ) =
        TestFunction.smulLeftCLM'
          (((hHj j).fderiv_right (by simp)).clm_apply (contDiff_const (c := b j))) φ := by
      ext y; change (∂^{Fin.elim0 ∘ Fin.rev} (TestFunction.smulLeftCLM' (hfun2 (3, j)) φ)) y = _
      simp [fun2]
    rw [hrev]; simp [coeff2, ord2]
  simp_rw [hs0, hs1, hs2, hs3]
  rw [map_sum, map_sum, Finset.mul_sum, neg_add, ← Finset.sum_neg_distrib,
    ← Finset.sum_neg_distrib]
  have hXp : (∑ j : Fin d, -T₀ (∂_{b j} (TestFunction.smulLeftCLM' (hXj j) φ))) +
      (∑ j : Fin d, T₀ (TestFunction.smulLeftCLM'
        (((hXj j).fderiv_right (by simp)).clm_apply (contDiff_const (c := b j))) φ)) =
      ∑ j : Fin d, -T₀ (TestFunction.smulLeftCLM' (hXj j) (∂_{b j} φ)) := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j _ ↦ distrib_prod_rule T₀ (hXj j) (b j) φ
  have hHp : (∑ j : Fin d, -(Complex.I * T₀ (∂_{b j} (TestFunction.smulLeftCLM' (hHj j) φ)))) +
      (∑ j : Fin d, Complex.I * T₀ (TestFunction.smulLeftCLM'
        (((hHj j).fderiv_right (by simp)).clm_apply (contDiff_const (c := b j))) φ)) =
      ∑ j : Fin d, -(Complex.I * T₀ (TestFunction.smulLeftCLM' (hHj j) (∂_{b j} φ))) := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j _ ↦ by
      have hp := distrib_prod_rule T₀ (hHj j) (b j) φ
      linear_combination Complex.I * hp
  linear_combination hXp + hHp

private lemma pde_lowering_on_subopen {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {w : (SM → ℂ) → ℂ} (hw : IsDistribution o w)
    (hlow : ∀ f : SM → ℂ, SmoothTest o f →
      w (fun z ↦ (flowDerivative f z + Complex.I * horizontalDerivative o f z) / 2) = 0)
    (c : AngularFrame o ∞) {Ω₀ : Opens ℰ} (hle : Ω₀ ≤ chartOpens c)
    (Xj Hj : Fin (finrank ℝ ℰ) → ℰ → ℝ)
    (hXj : ∀ j, ContDiff ℝ ∞ (Xj j)) (hHj : ∀ j, ContDiff ℝ ∞ (Hj j))
    (hX_eq : ∀ y ∈ (Ω₀ : Set ℰ), c.X ι y = ∑ j, Xj j y • stdOrthonormalBasis ℝ ℰ j)
    (hH_eq : ∀ y ∈ (Ω₀ : Set ℰ), c.H ι y = ∑ j, Hj j y • stdOrthonormalBasis ℝ ℰ j) :
    let T₀ : 𝓓'(Ω₀, ℂ) :=
      (TestFunction.monoCLM ℝ : 𝓓(Ω₀, ℝ) →L[ℝ] 𝓓(chartOpens c, ℝ)).precompCompactConvergenceCLM ℂ
        (chartDistribution c w hw)
    let b := stdOrthonormalBasis ℝ ℰ
    let d := finrank ℝ ℰ
    let coeff2 : Fin 4 × Fin d → ℂ := fun p ↦
      match p.1 with | ⟨0, _⟩ => 1 | ⟨1, _⟩ => Complex.I | ⟨2, _⟩ => 1 | ⟨3, _⟩ => Complex.I
    let fun2 : Fin 4 × Fin d → ℰ → ℝ := fun p ↦
      match p.1 with
      | ⟨0, _⟩ => Xj p.2
      | ⟨1, _⟩ => Hj p.2
      | ⟨2, _⟩ => fun y ↦ fderiv ℝ (Xj p.2) y (b p.2)
      | ⟨3, _⟩ => fun y ↦ fderiv ℝ (Hj p.2) y (b p.2)
    let hfun2 : ∀ p, ContDiff ℝ ∞ (fun2 p) := fun p ↦ by
      rcases p with ⟨⟨i, hi⟩, j⟩
      interval_cases i
      · exact hXj j
      · exact hHj j
      · exact ((hXj j).fderiv_right (by simp)).clm_apply contDiff_const
      · exact ((hHj j).fderiv_right (by simp)).clm_apply contDiff_const
    let ord2 : Fin 4 × Fin d → ℕ := fun p ↦ if p.1.val < 2 then 1 else 0
    let dir2 : ∀ p : Fin 4 × Fin d, Fin (ord2 p) → ℰ := fun p ↦
      match p with
      | ⟨⟨0, _⟩, j⟩ => ![b j]
      | ⟨⟨1, _⟩, j⟩ => ![b j]
      | ⟨⟨2, _⟩, _⟩ => Fin.elim0
      | ⟨⟨3, _⟩, _⟩ => Fin.elim0
    ∑ p : Fin 4 × Fin d, coeff2 p • Distribution.smulLeftCLM (hfun2 p) (∂^{dir2 p} T₀) = 0 := by
  intro T₀ b d coeff2 fun2 hfun2 ord2 dir2
  ext φ
  change (∑ p : Fin 4 × Fin d, coeff2 p • Distribution.smulLeftCLM (hfun2 p) (∂^{dir2 p} T₀)) φ = 0
  rw [pde_lowering_eval_sum T₀ Xj Hj hXj hHj φ]
  let φX : 𝓓(Ω₀, ℝ) := ∑ j : Fin d, TestFunction.smulLeftCLM' (hXj j) (∂_{b j} φ)
  let φH : 𝓓(Ω₀, ℝ) := ∑ j : Fin d, TestFunction.smulLeftCLM' (hHj j) (∂_{b j} φ)
  have hX_ext := ext_deriv_field_eq c hle (c.X ι) Xj hXj hX_eq φ flowDerivative
    (fun z hz ↦ flowDerivative_chart c (smoothTest_extendChartTest c _) hz)
    (fun z hz ↦ (derivs_extendChartTest_zero_outside c _ hz).2.1)
  have hH_ext := ext_deriv_field_eq c hle (c.H ι) Hj hHj hH_eq φ (horizontalDerivative o)
    (fun z hz ↦ horizontalDerivative_chart c (smoothTest_extendChartTest c _) hz)
    (fun z hz ↦ (derivs_extendChartTest_zero_outside c _ hz).2.2)
  have hlow0 := hlow _ (smoothTest_extendChartTest c (TestFunction.monoCLM ℝ φ))
  have hdiv : (fun z ↦ (flowDerivative (extendChartTest c (TestFunction.monoCLM ℝ φ)) z +
      Complex.I * horizontalDerivative o (extendChartTest c (TestFunction.monoCLM ℝ φ)) z) / 2) =
      fun z ↦ (2 : ℂ)⁻¹ * (extendChartTest c (TestFunction.monoCLM ℝ φX) z +
        Complex.I * extendChartTest c (TestFunction.monoCLM ℝ φH) z) := by
    funext z; rw [hX_ext, hH_ext, div_eq_inv_mul]
  rw [hdiv, hw.2.1 _ _ ((smoothTest_extendChartTest c _).add
      ((smoothTest_const _).mul (smoothTest_extendChartTest c _))),
    hw.1 _ _ (smoothTest_extendChartTest c _)
      ((smoothTest_const _).mul (smoothTest_extendChartTest c _)),
    hw.2.1 Complex.I _ (smoothTest_extendChartTest c _)] at hlow0
  have hzero : T₀ φX + Complex.I * T₀ φH = 0 :=
    (mul_eq_zero.mp hlow0).resolve_left (by norm_num)
  change -(T₀ φX + Complex.I * T₀ φH) = 0
  rw [hzero, neg_zero]

omit [CompactSpace M] in
private lemma lowering_principalSymbol_ne_zero {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {w₀ : ℰ} (hw₀ : w₀ ∈ c.target ι)
    (Xj Hj : Fin (finrank ℝ ℰ) → ℰ → ℝ)
    (hX_val : ∀ j, Xj j w₀ = ⟪stdOrthonormalBasis ℝ ℰ j, c.X ι w₀⟫)
    (hH_val : ∀ j, Hj j w₀ = ⟪stdOrthonormalBasis ℝ ℰ j, c.H ι w₀⟫)
    {ξ : ℰ} (hξ : ξ ≠ 0) (hV : ⟪ι (0, 1), ξ⟫ = 0) :
    let b := stdOrthonormalBasis ℝ ℰ
    let d := finrank ℝ ℰ
    let coeff2 : Fin 4 × Fin d → ℂ := fun p ↦
      match p.1 with | ⟨0, _⟩ => 1 | ⟨1, _⟩ => Complex.I | ⟨2, _⟩ => 1 | ⟨3, _⟩ => Complex.I
    let fun2 : Fin 4 × Fin d → ℰ → ℝ := fun p ↦
      match p.1 with
      | ⟨0, _⟩ => Xj p.2
      | ⟨1, _⟩ => Hj p.2
      | ⟨2, _⟩ => fun y ↦ fderiv ℝ (Xj p.2) y (b p.2)
      | ⟨3, _⟩ => fun y ↦ fderiv ℝ (Hj p.2) y (b p.2)
    let ord2 : Fin 4 × Fin d → ℕ := fun p ↦ if p.1.val < 2 then 1 else 0
    let dir2 : ∀ p : Fin 4 × Fin d, Fin (ord2 p) → ℰ := fun p ↦
      match p with
      | ⟨⟨0, _⟩, j⟩ => ![b j]
      | ⟨⟨1, _⟩, j⟩ => ![b j]
      | ⟨⟨2, _⟩, _⟩ => Fin.elim0
      | ⟨⟨3, _⟩, _⟩ => Fin.elim0
    TauCeti.principalSymbol (Finset.univ : Finset (Fin 4 × Fin d))
      (fun p y ↦ coeff2 p * (fun2 p y : ℂ)) dir2 1 w₀ ξ ≠ 0 := by
  intro b d coeff2 fun2 ord2 dir2
  have hXH : (⟪c.X ι w₀, ξ⟫ : ℂ) + Complex.I * (⟪c.H ι w₀, ξ⟫ : ℂ) ≠ 0 := by
    intro h0
    have hre : ⟪c.X ι w₀, ξ⟫ = 0 := by simpa using congrArg Complex.re h0
    have him : ⟪c.H ι w₀, ξ⟫ = 0 := by simpa using congrArg Complex.im h0
    have horth : ∀ u ∈ Submodule.span ℝ ({c.X ι w₀, c.H ι w₀, ι (0, 1)} : Set ℰ),
        ⟪u, ξ⟫ = 0 := fun u hu ↦
      Submodule.span_induction (fun v hv ↦ by
        rcases hv with rfl | rfl | rfl <;> assumption) (by simp)
        (fun x y _ _ hx hy ↦ by rw [inner_add_left, hx, hy, add_zero])
        (fun r x _ hx ↦ by rw [real_inner_smul_left, hx, mul_zero]) hu
    have hspan : Submodule.span ℝ ({c.X ι w₀, c.H ι w₀, ι (0, 1)} : Set ℰ) = ⊤ :=
      (c.frame_equations_of_le ι le_rfl hw₀).frame_span
    exact hξ (inner_self_eq_zero.mp (horth ξ (by rw [hspan]; trivial)))
  have hsym : TauCeti.principalSymbol (Finset.univ : Finset (Fin 4 × Fin d))
      (fun p y ↦ coeff2 p * (fun2 p y : ℂ)) dir2 1 w₀ ξ =
      (⟪c.X ι w₀, ξ⟫ : ℂ) + Complex.I * (⟪c.H ι w₀, ξ⟫ : ℂ) := by
    rw [TauCeti.principalSymbol_def, TauCeti.constCoeffPrincipalSymbol_def,
      Finset.sum_filter, Fintype.sum_prod_type, Fin.sum_univ_four]
    have h0 (j : Fin d) : (if ord2 (0, j) = 1 then
        coeff2 (0, j) * (fun2 (0, j) w₀ : ℂ) * ∏ l, (⟪dir2 (0, j) l, ξ⟫ : ℂ) else 0) =
        (Xj j w₀ : ℂ) * (⟪b j, ξ⟫ : ℂ) := by
      have hp : (∏ l : Fin (ord2 (0, j)), (⟪dir2 (0, j) l, ξ⟫ : ℂ)) = (⟪b j, ξ⟫ : ℂ) :=
        Fin.prod_univ_one _
      have hord : ord2 (0, j) = 1 := rfl
      rw [hp]; simp only [hord, ↓reduceIte, coeff2, fun2, one_mul]
    have h1 (j : Fin d) : (if ord2 (1, j) = 1 then
        coeff2 (1, j) * (fun2 (1, j) w₀ : ℂ) * ∏ l, (⟪dir2 (1, j) l, ξ⟫ : ℂ) else 0) =
        Complex.I * ((Hj j w₀ : ℂ) * (⟪b j, ξ⟫ : ℂ)) := by
      have hp : (∏ l : Fin (ord2 (1, j)), (⟪dir2 (1, j) l, ξ⟫ : ℂ)) = (⟪b j, ξ⟫ : ℂ) :=
        Fin.prod_univ_one _
      have hord : ord2 (1, j) = 1 := rfl
      rw [hp]; simp only [hord, ↓reduceIte, coeff2, fun2, mul_assoc]
    have h2 (j : Fin d) : (if ord2 (2, j) = 1 then
        coeff2 (2, j) * (fun2 (2, j) w₀ : ℂ) * ∏ l, (⟪dir2 (2, j) l, ξ⟫ : ℂ) else 0) = 0 := by
      simp [ord2]
    have h3 (j : Fin d) : (if ord2 (3, j) = 1 then
        coeff2 (3, j) * (fun2 (3, j) w₀ : ℂ) * ∏ l, (⟪dir2 (3, j) l, ξ⟫ : ℂ) else 0) = 0 := by
      simp [ord2]
    simp_rw [h0, h1, h2, h3]
    simp only [Finset.sum_const_zero, add_zero, ← Finset.mul_sum]
    have hXsum : (∑ j : Fin d, (Xj j w₀ : ℂ) * (⟪b j, ξ⟫ : ℂ)) = (⟪c.X ι w₀, ξ⟫ : ℂ) := by
      norm_cast
      refine (Finset.sum_congr rfl fun j _ ↦ ?_).trans (b.sum_inner_mul_inner (c.X ι w₀) ξ)
      rw [hX_val j, real_inner_comm (b j)]
    have hHsum : (∑ j : Fin d, (Hj j w₀ : ℂ) * (⟪b j, ξ⟫ : ℂ)) = (⟪c.H ι w₀, ξ⟫ : ℂ) := by
      norm_cast
      refine (Finset.sum_congr rfl fun j _ ↦ ?_).trans (b.sum_inner_mul_inner (c.H ι w₀) ξ)
      rw [hH_val j, real_inner_comm (b j)]
    rw [hXsum, hHsum]
  rw [hsym]
  exact hXH

/-- On a small open neighborhood `V` of any `w₀ ∈ c.target ι`, the chart distribution is
represented by a smooth coordinate density `f_loc`. -/
theorem exists_local_smooth_density_in_chart
    [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {k : ℤ} {w : (SM → ℂ) → ℂ} (hw : IsDistribution o w) (hmode : HasMode o w k w)
    (hlow : ∀ f : SM → ℂ, SmoothTest o f →
      w (fun z ↦ (flowDerivative f z + Complex.I * horizontalDerivative o f z) / 2) = 0)
    (c : AngularFrame o ∞) {w₀ : ℰ} (hw₀ : w₀ ∈ c.target ι) :
    ∃ (V : Set ℰ), IsOpen V ∧ w₀ ∈ V ∧ V ⊆ c.target ι ∧
      ∃ f_loc : ℰ → ℂ, ContDiffOn ℝ ∞ f_loc V ∧
        ∀ φ : 𝓓(chartOpens c, ℝ), tsupport (φ : ℰ → ℝ) ⊆ V →
          w (extendChartTest c φ) = ∫ y, φ y • f_loc y := by
  obtain ⟨χ, U₀, hU₀, hw₀U₀, hχ1, hχsupp⟩ :=
    TestFunction.exists_eqOn_one_tsupport_subset (Ω := chartOpens c) (n := ⊤) (𝕜 := ℝ)
      ((c.open_target ι).mem_nhds hw₀) hw₀
  have hU₀_sub : U₀ ⊆ c.target ι := fun y hy ↦
    hχsupp (subset_tsupport _ (Function.mem_support.mpr (by rw [hχ1 hy]; exact one_ne_zero)))
  let Ω₀ : Opens ℰ := ⟨U₀, hU₀⟩
  have hle : Ω₀ ≤ chartOpens c := hU₀_sub
  let T₀ : 𝓓'(Ω₀, ℂ) :=
    (TestFunction.monoCLM ℝ : 𝓓(Ω₀, ℝ) →L[ℝ] 𝓓(chartOpens c, ℝ)).precompCompactConvergenceCLM ℂ
      (chartDistribution c w hw)
  let Xcut : ℰ → ℰ := fun y ↦ if y ∈ c.target ι then χ y • c.X ι y else 0
  let Hcut : ℰ → ℰ := fun y ↦ if y ∈ c.target ι then χ y • c.H ι y else 0
  have hXcut_cd : ContDiff ℝ ∞ Xcut :=
    contDiff_cutoff_smul (c.open_target ι) χ.contDiff hχsupp (contDiffOn_chart_XH c).1
  have hHcut_cd : ContDiff ℝ ∞ Hcut :=
    contDiff_cutoff_smul (c.open_target ι) χ.contDiff hχsupp (contDiffOn_chart_XH c).2
  let b := stdOrthonormalBasis ℝ ℰ
  let d := finrank ℝ ℰ
  let Xj (j : Fin d) (y : ℰ) : ℝ := ⟪b j, Xcut y⟫
  let Hj (j : Fin d) (y : ℰ) : ℝ := ⟪b j, Hcut y⟫
  have hXj_cd (j : Fin d) : ContDiff ℝ ∞ (Xj j) := (innerSL ℝ (b j)).contDiff.comp hXcut_cd
  have hHj_cd (j : Fin d) : ContDiff ℝ ∞ (Hj j) := (innerSL ℝ (b j)).contDiff.comp hHcut_cd
  have hX_eq : ∀ y ∈ (Ω₀ : Set ℰ), c.X ι y = ∑ j, Xj j y • b j := fun y hy ↦
    (by simp [Xcut, hU₀_sub hy, hχ1 hy] : Xcut y = c.X ι y) ▸ (b.sum_repr' (Xcut y)).symm
  have hH_eq : ∀ y ∈ (Ω₀ : Set ℰ), c.H ι y = ∑ j, Hj j y • b j := fun y hy ↦
    (by simp [Hcut, hU₀_sub hy, hχ1 hy] : Hcut y = c.H ι y) ▸ (b.sum_repr' (Hcut y)).symm
  have hPDE1 := pde_vertical_on_subopen hw hmode c hle
  have hPDE2 := pde_lowering_on_subopen hw hlow c hle Xj Hj hXj_cd hHj_cd hX_eq hH_eq
  let k1 : Bool → ℕ := fun b ↦ if b then 1 else 0
  let m1 : ∀ b : Bool, Fin (k1 b) → ℰ := fun b ↦
    match b with | true => ![ι (0, 1)] | false => Fin.elim0
  let coeff2 : Fin 4 × Fin d → ℂ := fun p ↦
    match p.1 with | ⟨0, _⟩ => 1 | ⟨1, _⟩ => Complex.I | ⟨2, _⟩ => 1 | ⟨3, _⟩ => Complex.I
  let fun2 : Fin 4 × Fin d → ℰ → ℝ := fun p ↦
    match p.1 with
    | ⟨0, _⟩ => Xj p.2 | ⟨1, _⟩ => Hj p.2
    | ⟨2, _⟩ => fun y ↦ fderiv ℝ (Xj p.2) y (b p.2)
    | ⟨3, _⟩ => fun y ↦ fderiv ℝ (Hj p.2) y (b p.2)
  have hfun2 : ∀ p, ContDiff ℝ ∞ (fun2 p) := fun p ↦ by
    rcases p with ⟨⟨i, hi⟩, j⟩
    interval_cases i
    · exact hXj_cd j
    · exact hHj_cd j
    · exact ((hXj_cd j).fderiv_right (by simp)).clm_apply contDiff_const
    · exact ((hHj_cd j).fderiv_right (by simp)).clm_apply contDiff_const
  let ord2 : Fin 4 × Fin d → ℕ := fun p ↦ if p.1.val < 2 then 1 else 0
  let dir2 : ∀ p : Fin 4 × Fin d, Fin (ord2 p) → ℰ := fun p ↦
    match p with
    | ⟨⟨0, _⟩, j⟩ | ⟨⟨1, _⟩, j⟩ => ![b j]
    | ⟨⟨2, _⟩, _⟩ | ⟨⟨3, _⟩, _⟩ => Fin.elim0
  have hsmooth_all : ∀ ξ : ℰ, ξ ≠ 0 → T₀.IsMicrolocallySmoothAt w₀ ξ := by
    intro ξ hξ
    by_cases hV : ⟪ι (0, 1), ξ⟫ ≠ 0
    · refine Distribution.IsMicrolocallySmoothAt.of_sum_smul_iteratedLineDerivOp
        (s := Finset.univ) (c := fun b : Bool ↦ if b then (-1 : ℂ) else Complex.I * (k : ℂ))
        (k := k1) (m := m1) (M := 1) (fun b _ ↦ by cases b <;> decide)
        (by rw [hPDE1]; exact Distribution.isMicrolocallySmoothAt_zero hw₀U₀ ξ) ?_
      rw [TauCeti.constCoeffPrincipalSymbol_def]
      have hfilt : (Finset.univ.filter fun b : Bool ↦ k1 b = 1) = {true} := by decide
      rw [hfilt, Finset.sum_singleton]
      simpa [m1, k1] using hV
    · push Not at hV
      refine Distribution.IsMicrolocallySmoothAt.of_sum_smul_smulLeftCLM_iteratedLineDerivOp
        (s := Finset.univ) (c := coeff2) (a := fun2) hfun2 (k := ord2) (m := dir2)
        (M := 1) (fun p _ ↦ by dsimp only [ord2]; split_ifs <;> omega)
        (by rw [hPDE2]; exact Distribution.isMicrolocallySmoothAt_zero hw₀U₀ ξ) ?_
      exact lowering_principalSymbol_ne_zero c hw₀ Xj Hj
        (fun j ↦ by simp [Xj, Xcut, hU₀_sub hw₀U₀, hχ1 hw₀U₀, b])
        (fun j ↦ by simp [Hj, Hcut, hU₀_sub hw₀U₀, hχ1 hw₀U₀, b]) hξ hV
  have hnot_ss : w₀ ∉ T₀.singularSupport :=
    (Distribution.notMem_singularSupport_iff_forall_isMicrolocallySmoothAt hw₀U₀).mpr hsmooth_all
  obtain ⟨V₀, hV₀, hw₀V₀, f_loc, hf_loc, hrep⟩ :=
    (Distribution.notMem_singularSupport_iff hw₀U₀).mp hnot_ss
  refine ⟨V₀ ∩ U₀, hV₀.inter hU₀, ⟨hw₀V₀, hw₀U₀⟩, inter_subset_right.trans hU₀_sub,
    f_loc, hf_loc.mono inter_subset_left, fun φ hφ ↦ ?_⟩
  obtain ⟨φ₀, hφ₀⟩ := TestFunction.exists_monoCLM_eq_of_tsupport_subset ℝ hle
    (hφ.trans inter_subset_right)
  have hφ₀_coe : (φ₀ : ℰ → ℝ) = (φ : ℰ → ℝ) := by
    ext y; rw [← hφ₀, TestFunction.coe_monoCLM_of_le le_rfl hle]
  have hsupp₀ : tsupport (φ₀ : ℰ → ℝ) ⊆ V₀ := by
    rw [hφ₀_coe]; exact hφ.trans inter_subset_left
  calc w (extendChartTest c φ)
      = T₀ φ₀ := by rw [← hφ₀]; rfl
    _ = ∫ y, φ₀ y • f_loc y := hrep φ₀ hsupp₀
    _ = ∫ y, φ y • f_loc y := by simp only [hφ₀_coe]

end Regularity

end GrassmannianYangyang.Provider.LoweringInjective
