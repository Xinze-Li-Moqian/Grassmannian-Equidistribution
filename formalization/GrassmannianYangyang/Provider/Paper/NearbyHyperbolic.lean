module

public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.GenericJets
import GrassmannianYangyang.Frozen.Paper.DiskCycle
import GrassmannianYangyang.Frozen.Paper.LocalHyperbolicCycle
import GrassmannianYangyang.Frozen.Paper.NormalIndexPersistence
import GrassmannianYangyang.Frozen.Paper.SimpleSpectrum
import GrassmannianEquidistribution.Dynamics.Iteration.AreaDerivative
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.LinearAlgebra.Charpoly.BaseChange
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology TensorProduct
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution

private theorem iteratedFDeriv_eq_zero_of_flatJetThree {f : ℂ → ℂ}
    (hf : FlatJetThree f) (hdiff : ∀ᶠ x in 𝓝 (0 : ℂ), ContDiffAt ℝ 3 f x)
    (j : ℕ) (hj : j ≤ 3) :
    iteratedFDeriv ℝ j f (0 : ℂ) = 0 := by
  let e1 : (ℂ →L[ℝ] ℂ) →L[ℝ] ContinuousMultilinearMap ℝ (fun _ : Fin 1 ↦ ℂ) ℂ :=
    (continuousMultilinearCurryFin1 ℝ ℂ ℂ).symm.toContinuousLinearMap
  have h1 : iteratedFDeriv ℝ 1 f = fun x ↦ e1 (fderiv ℝ f x) := by
    ext x m
    simp [e1, iteratedFDeriv_succ_eq_comp_right, iteratedFDeriv_zero_eq_comp]
  have hd1 : ∀ᶠ x in 𝓝 (0 : ℂ), DifferentiableAt ℝ (fderiv ℝ f) x :=
    hdiff.mono fun _ hx ↦
      (hx.fderiv_right (m := 2) (by norm_num)).differentiableAt (by norm_num)
  have hd2 : DifferentiableAt ℝ (fderiv ℝ (fderiv ℝ f)) (0 : ℂ) :=
    ((hdiff.self_of_nhds.fderiv_right (m := 2) (by norm_num)).fderiv_right
      (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have hfderiv1 : ∀ᶠ x in 𝓝 (0 : ℂ),
      fderiv ℝ (iteratedFDeriv ℝ 1 f) x = e1.comp (fderiv ℝ (fderiv ℝ f) x) := by
    filter_upwards [hd1] with x hx
    rw [h1]
    exact (e1.hasFDerivAt.comp x hx.hasFDerivAt).fderiv
  have h2_ev : iteratedFDeriv ℝ 2 f =ᶠ[𝓝 (0 : ℂ)]
      fun x ↦ (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin 2 ↦ ℂ) ℂ).symm
        (e1.comp (fderiv ℝ (fderiv ℝ f) x)) := by
    filter_upwards [hfderiv1] with x hx
    rw [iteratedFDeriv_succ_eq_comp_left]
    simp [hx]
  interval_cases j
  · ext m
    simp [iteratedFDeriv_zero_eq_comp, hf.1]
  · rw [h1]
    change e1 (fderiv ℝ f 0) = 0
    rw [hf.2.1, map_zero]
  · rw [h2_ev.self_of_nhds]
    dsimp only
    rw [hf.2.2.1, ContinuousLinearMap.comp_zero]
    exact (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin 2 ↦ ℂ) ℂ).symm.map_zero
  · let M1 := ContinuousMultilinearMap ℝ (fun _ : Fin 1 ↦ ℂ) ℂ
    have hcomp_deriv : HasFDerivAt
        (fun x ↦ e1.comp (fderiv ℝ (fderiv ℝ f) x))
        (0 : ℂ →L[ℝ] (ℂ →L[ℝ] M1)) (0 : ℂ) := by
      have hconst : HasFDerivAt
          (fun _ : ℂ ↦ e1)
          (0 : ℂ →L[ℝ] ((ℂ →L[ℝ] ℂ) →L[ℝ] M1))
          (0 : ℂ) := hasFDerivAt_const e1 (0 : ℂ)
      have hff : HasFDerivAt (fderiv ℝ (fderiv ℝ f))
          (0 : ℂ →L[ℝ] (ℂ →L[ℝ] (ℂ →L[ℝ] ℂ))) (0 : ℂ) := by
        simpa only [hf.2.2.2] using hd2.hasFDerivAt
      simpa using hconst.clm_comp hff
    have h2_fderiv : fderiv ℝ (iteratedFDeriv ℝ 2 f) (0 : ℂ) = 0 := by
      rw [h2_ev.fderiv_eq]
      let e2L := (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin 2 ↦ ℂ) ℂ).symm
      let e2 := e2L.toContinuousLinearEquiv.toContinuousLinearMap
      have hfd := (e2.hasFDerivAt.comp (0 : ℂ) hcomp_deriv).fderiv
      rw [ContinuousLinearMap.comp_zero] at hfd
      convert hfd using 2
      rfl
    rw [iteratedFDeriv_succ_eq_comp_left]
    simp only [Function.comp_apply, h2_fderiv]
    exact (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin 3 ↦ ℂ) ℂ).symm.map_zero

private theorem twistModel_contDiff (a b : ℝ) :
    ContDiff ℝ ∞
      (fun z : ℂ ↦ Complex.exp (Complex.I * ((a + b * ‖z‖ ^ 2 / 2 : ℝ) : ℂ)) * z) := by
  have hnorm2 : ContDiff ℝ ∞ (fun z : ℂ ↦ ‖z‖ ^ 2) := contDiff_norm_sq ℝ
  have harg : ContDiff ℝ ∞ (fun z : ℂ ↦ a + b * ‖z‖ ^ 2 / 2) :=
    contDiff_const.add ((contDiff_const.mul hnorm2).div_const 2)
  have hargC : ContDiff ℝ ∞
      (fun z : ℂ ↦ Complex.I * ((a + b * ‖z‖ ^ 2 / 2 : ℝ) : ℂ)) :=
    contDiff_const.mul (Complex.ofRealCLM.contDiff.comp harg)
  exact (((Complex.contDiff_exp (𝕜 := ℂ) (n := ∞)).restrict_scalars ℝ).comp hargC).mul
    contDiff_id

private theorem hasFDerivAt_twistModel (a b : ℝ) :
    HasFDerivAt
      (fun z : ℂ ↦ Complex.exp (Complex.I * ((a + b * ‖z‖ ^ 2 / 2 : ℝ) : ℂ)) * z)
      (Complex.exp (Complex.I * (a : ℂ)) • ContinuousLinearMap.id ℝ ℂ) (0 : ℂ) := by
  have hnorm : HasFDerivAt (fun z : ℂ ↦ ‖z‖ ^ 2) (0 : ℂ →L[ℝ] ℝ) (0 : ℂ) := by
    rw [hasFDerivAt_iff_isLittleO_nhds_zero, Asymptotics.isLittleO_iff]
    intro c hc
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) hc] with h hh
    simp only [Metric.mem_ball, dist_zero_right] at hh
    change ‖‖0 + h‖ ^ 2 - ‖(0 : ℂ)‖ ^ 2 - 0‖ ≤ c * ‖h‖
    simp only [zero_add, norm_zero, zero_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      sub_zero]
    rw [Real.norm_of_nonneg (sq_nonneg _), pow_two]
    nlinarith [norm_nonneg h]
  have harg : HasFDerivAt
      (fun z : ℂ ↦ a + b * ‖z‖ ^ 2 / 2) (0 : ℂ →L[ℝ] ℝ) (0 : ℂ) := by
    have h1 : HasFDerivAt
        (fun z : ℂ ↦ a + (b / 2) * ‖z‖ ^ 2) (0 : ℂ →L[ℝ] ℝ) (0 : ℂ) := by
      simpa using (hnorm.const_mul (b / 2)).const_add a
    refine h1.congr_of_eventuallyEq (Eventually.of_forall fun z ↦ ?_)
    ring
  have hargC : HasFDerivAt
      (fun z : ℂ ↦ Complex.I * ((a + b * ‖z‖ ^ 2 / 2 : ℝ) : ℂ))
      (0 : ℂ →L[ℝ] ℂ) (0 : ℂ) := by
    have h1 := (Complex.ofRealCLM.hasFDerivAt.comp (0 : ℂ) harg).const_mul Complex.I
    simpa using h1
  have hexp : HasFDerivAt
      (fun z : ℂ ↦ Complex.exp (Complex.I * ((a + b * ‖z‖ ^ 2 / 2 : ℝ) : ℂ)))
      (0 : ℂ →L[ℝ] ℂ) (0 : ℂ) := by
    have h1 : HasFDerivAt
        (Complex.exp ∘ fun z : ℂ ↦ Complex.I * ((a + b * ‖z‖ ^ 2 / 2 : ℝ) : ℂ))
        (0 : ℂ →L[ℝ] ℂ) (0 : ℂ) := by
      have hc := ((Complex.hasDerivAt_exp _).hasFDerivAt.restrictScalars ℝ).comp (0 : ℂ) hargC
      simpa using hc
    exact h1
  have hmul := hexp.mul (hasFDerivAt_id (0 : ℂ))
  have hval : Complex.exp (Complex.I * ((a + b * ‖(0 : ℂ)‖ ^ 2 / 2 : ℝ) : ℂ)) =
      Complex.exp (Complex.I * (a : ℂ)) := by
    simp
  simpa only [Pi.mul_def, id_eq, hval, zero_smul, add_zero] using hmul

private theorem hasEigenvalue_baseChange_mul (ζ : ℂ) (A : Module.End ℝ ℂ)
    (hA : ∀ v : ℂ, A v = ζ * v) :
    Module.End.HasEigenvalue (A.baseChange ℂ) ζ := by
  let v : ℂ ⊗[ℝ] ℂ := (1 : ℂ) ⊗ₜ[ℝ] (1 : ℂ) - Complex.I ⊗ₜ[ℝ] Complex.I
  have hv_ne : v ≠ 0 := by
    intro hv
    let m : ℂ ⊗[ℝ] ℂ →ₗ[ℝ] ℂ := TensorProduct.lift (LinearMap.mul ℝ ℂ)
    have hm : m v = 0 := by rw [hv, map_zero]
    have hval : m v = 2 := by
      simp only [v, m, map_sub, TensorProduct.lift.tmul, LinearMap.mul_apply',
        mul_one, Complex.I_mul_I]
      norm_num
    rw [hval] at hm
    norm_num at hm
  let x : ℝ := ζ.re
  let y : ℝ := ζ.im
  have hζ : ζ = x • (1 : ℂ) + y • Complex.I := by
    apply Complex.ext <;> simp [x, y]
  have hζI : ζ * Complex.I = (-y) • (1 : ℂ) + x • Complex.I := by
    apply Complex.ext <;> simp [x, y]
  have hv_eig : (A.baseChange ℂ) v = ζ • v := by
    have h1 : A 1 = ζ := by rw [hA 1, mul_one]
    have hI : A Complex.I = ζ * Complex.I := hA Complex.I
    have hlhs : (A.baseChange ℂ) v =
        x • ((1 : ℂ) ⊗ₜ[ℝ] (1 : ℂ)) + y • ((1 : ℂ) ⊗ₜ[ℝ] Complex.I) +
        y • (Complex.I ⊗ₜ[ℝ] (1 : ℂ)) - x • (Complex.I ⊗ₜ[ℝ] Complex.I) := by
      simp only [v, map_sub, LinearMap.baseChange_tmul, h1, hI]
      rw [hζI, hζ, TensorProduct.tmul_add, TensorProduct.tmul_add,
        TensorProduct.tmul_smul, TensorProduct.tmul_smul,
        TensorProduct.tmul_smul, TensorProduct.tmul_smul, neg_smul]
      abel
    have hrhs : ζ • v =
        x • ((1 : ℂ) ⊗ₜ[ℝ] (1 : ℂ)) + y • ((1 : ℂ) ⊗ₜ[ℝ] Complex.I) +
        y • (Complex.I ⊗ₜ[ℝ] (1 : ℂ)) - x • (Complex.I ⊗ₜ[ℝ] Complex.I) := by
      simp only [v, smul_sub, TensorProduct.smul_tmul', smul_eq_mul, mul_one]
      rw [hζI, hζ, TensorProduct.add_tmul, TensorProduct.add_tmul,
        neg_smul, TensorProduct.neg_tmul]
      simp only [← TensorProduct.smul_tmul']
      abel
    rw [hlhs, hrhs]
  exact Module.End.hasEigenvalue_of_hasEigenvector
    ⟨Module.End.mem_eigenspace_iff.mpr hv_eig, hv_ne⟩

private theorem det_sub_one_ne_zero_of_not_hasEigenvalue_one
    (A : ℂ →L[ℝ] ℂ) (h1 : ¬ Module.End.HasEigenvalue (A.toLinearMap.baseChange ℂ) 1) :
    (A - 1).det ≠ 0 := by
  intro hdet
  let B : Module.End ℝ ℂ := A.toLinearMap - LinearMap.id
  have hdet' : LinearMap.det B = 0 := hdet
  have hker : LinearMap.ker B ≠ ⊥ := by
    intro hbot
    have hinj : Function.Injective B := LinearMap.ker_eq_bot.mp hbot
    have hsurj : Function.Surjective B := LinearMap.injective_iff_surjective.mp hinj
    let e : ℂ ≃ₗ[ℝ] ℂ := LinearEquiv.ofBijective B ⟨hinj, hsurj⟩
    have hone : (1 : ℝ) = 0 := by
      calc (1 : ℝ) = LinearMap.det (LinearMap.id : Module.End ℝ ℂ) := LinearMap.det_id.symm
        _ = LinearMap.det (B.comp e.symm.toLinearMap) := by
          congr 1
          ext x
          exact (e.apply_symm_apply x).symm
        _ = LinearMap.det B * LinearMap.det e.symm.toLinearMap := LinearMap.det_comp _ _
        _ = 0 := by rw [hdet', zero_mul]
    norm_num at hone
  obtain ⟨v, hv_ker, hv_ne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hker
  have hAv : A.toLinearMap v = v := sub_eq_zero.mp (LinearMap.mem_ker.mp hv_ker)
  have heigR : Module.End.HasEigenvalue A.toLinearMap (1 : ℝ) :=
    Module.End.hasEigenvalue_of_hasEigenvector
      ⟨Module.End.mem_eigenspace_iff.mpr (by simpa using hAv), hv_ne⟩
  have hrootR : A.toLinearMap.charpoly.IsRoot (1 : ℝ) :=
    (Module.End.hasEigenvalue_iff_isRoot_charpoly A.toLinearMap 1).mp heigR
  have hrootC : (A.toLinearMap.baseChange ℂ).charpoly.IsRoot (1 : ℂ) := by
    rw [LinearMap.charpoly_baseChange]
    simpa only [map_one] using hrootR.map (algebraMap ℝ ℂ)
  exact h1 ((Module.End.hasEigenvalue_iff_isRoot_charpoly _ 1).mpr hrootC)

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M

private theorem elliptic_hyperbolic_near
    (hj : GenericJets g) (a0 : MarkedOrbit g)
    (hp : a0.period = (geodesicFlow g).minimalPeriod a0.point)
    (hroot : ∀ (z : ℂ), HasMultiplier g a0.point a0.period z →
      ∀ (n : ℕ), 0 < n → z ^ n ≠ 1)
    (e : FlowCoordinates (geodesicFlow g) a0.point (ℝ × ℝ))
    (F : ℂ → ℂ) (δ : ℂ → ℝ) (α : ℝ) (β : Matrix (Fin 1) (Fin 1) ℝ)
    (hsymp : g.SymplecticDiskReturn a0 e F δ) (hβ : β.det ≠ 0)
    (hflat : FlatJetThree (F - fun z : ℂ ↦
      Complex.exp ((2 * Real.pi * (α + β 0 0 * ‖z‖ ^ 2) : ℝ) * Complex.I) * z))
    {V : Set (UnitSphere g)} (hV : V ∈ 𝓝 a0.point) :
    ∃ c : MarkedOrbit g, c.point ∈ V ∧ g.HyperbolicReturn c.point c.period := by
  rw [Matrix.det_fin_one] at hβ
  let a_loc : ℝ := 2 * Real.pi * α
  let b_loc : ℝ := 4 * Real.pi * β 0 0
  let model : ℂ → ℂ := fun z ↦
    Complex.exp (Complex.I * ((a_loc + b_loc * ‖z‖ ^ 2 / 2 : ℝ) : ℂ)) * z
  have hb_ne : b_loc ≠ 0 := mul_ne_zero (by positivity) hβ
  have hmodel_eq : model = fun z : ℂ ↦
      Complex.exp ((2 * Real.pi * (α + β 0 0 * ‖z‖ ^ 2) : ℝ) * Complex.I) * z := by
    funext z
    dsimp only [model, a_loc, b_loc]
    congr 2
    push_cast
    ring
  rw [← hmodel_eq] at hflat
  obtain ⟨D0, hD0, hcyc⟩ :=
    _root_.GrassmannianYangyang.diskCycle g hj a0 hp e F δ hsymp
  have harea_det : ∀ᶠ x in 𝓝 (0 : ℂ),
      ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1 := by
    filter_upwards [hsymp.2.2.2] with x hx
    refine ⟨hx.1, ?_⟩
    have hpres : Elliptic.PreservesAreaAt F x := by
      intro u v
      rw [Elliptic.area_apply, Elliptic.area_apply]
      simp only [Complex.mul_im, Complex.conj_re, Complex.conj_im]
      linarith [hx.2.2.2 u v]
    exact hpres.det
  obtain ⟨D, hD_sub, hD_open, hD_zero⟩ := mem_nhds_iff.mp (Filter.inter_mem hD0 harea_det)
  have hdiff_sub : ∀ᶠ x in 𝓝 (0 : ℂ), ContDiffAt ℝ 3 (F - model) x := by
    filter_upwards [hsymp.2.2.2] with x hx
    exact (hx.1.sub (twistModel_contDiff a_loc b_loc).contDiffAt).of_le (by simp)
  have hjet : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j (F - model) (0 : ℂ) = 0 :=
    fun j hj_le ↦ iteratedFDeriv_eq_zero_of_flatJetThree hflat hdiff_sub j hj_le
  have hF_deriv0 : fderiv ℝ F 0 =
      Complex.exp (Complex.I * (a_loc : ℂ)) • ContinuousLinearMap.id ℝ ℂ := by
    have hF_diff : DifferentiableAt ℝ F 0 :=
      (hD_sub hD_zero).2.1.differentiableAt (by simp)
    have hM_fderiv := hasFDerivAt_twistModel a_loc b_loc
    have hsub : fderiv ℝ (F - model) 0 =
        fderiv ℝ F 0 -
          Complex.exp (Complex.I * (a_loc : ℂ)) • ContinuousLinearMap.id ℝ ℂ := by
      rw [fderiv_sub hF_diff hM_fderiv.differentiableAt, hM_fderiv.fderiv]
    exact sub_eq_zero.mp (hsub.symm.trans hflat.2.1)
  have ha_irrat : ∀ n : ℕ, 0 < n →
      Complex.exp (Complex.I * ((n * a_loc : ℝ) : ℂ)) ≠ 1 := by
    intro n hn_pos
    have h1 := hcyc 1 0 zero_lt_one (by simp [hsymp.2.1])
      (fun j hj_lt ↦ by interval_cases j; exact (hD_sub hD_zero).1)
    have hmult : HasMultiplier g a0.point a0.period
        (Complex.exp (Complex.I * (a_loc : ℂ))) := by
      have hpoint : e.slice (Complex.equivRealProdCLM (0 : ℂ)) = a0.point := by
        rw [map_zero]
        exact e.slice_zero
      have hper : ∑ j ∈ Finset.range 1, δ (F^[j] 0) = a0.period := by
        simp [hsymp.2.2.1]
      rw [← hpoint, ← hper]
      refine (h1.2.2.2.1 _).mpr ?_
      have hiter : F^[1] = F := rfl
      rw [hiter]
      exact hasEigenvalue_baseChange_mul (Complex.exp (Complex.I * (a_loc : ℂ)))
        (fderiv ℝ F 0).toLinearMap (fun v ↦ by rw [hF_deriv0]; rfl)
    have hpow := hroot (Complex.exp (Complex.I * (a_loc : ℂ))) hmult n hn_pos
    have hexp_eq : (Complex.exp (Complex.I * (a_loc : ℂ))) ^ n =
        Complex.exp (Complex.I * ((n * a_loc : ℝ) : ℂ)) := by
      rw [← Complex.exp_natCast_mul]
      congr 1
      push_cast
      ring
    rwa [← hexp_eq]
  have hnondeg : ∀ (n : ℕ) (x : ℂ),
      (0 < n ∧ F^[n] x = x ∧ ∀ j : ℕ, j < n → F^[j] x ∈ D) →
      ((fderiv ℝ (F^[n]) x) - 1).det ≠ 0 := by
    intro n x ⟨hn_pos, hfix, hmem⟩
    have hcx := hcyc n x hn_pos hfix (fun j hj_lt ↦ (hD_sub (hmem j hj_lt)).1)
    exact det_sub_one_ne_zero_of_not_hasEigenvalue_one (fderiv ℝ (F^[n]) x)
      (fun heig ↦ hcx.2.2.1 ((hcx.2.2.2.1 1).mpr heig))
  have htend : Tendsto Complex.equivRealProdCLM (𝓝 (0 : ℂ)) (𝓝 (0 : ℝ × ℝ)) := by
    simpa only [map_zero] using Complex.equivRealProdCLM.continuous.tendsto 0
  have hW : (e.slice ∘ Complex.equivRealProdCLM) ⁻¹' V ∈ 𝓝 (0 : ℂ) :=
    (e.slice_tendsto.comp htend) hV
  obtain ⟨q, x, _hx0, ⟨hq_pos, hq_fix, hq_mem⟩, hq_W, htrace⟩ :=
    _root_.GrassmannianYangyang.localHyperbolicCycle F a_loc b_loc D hD_open hD_zero hb_ne
      ha_irrat hjet (fun x hx ↦ (hD_sub hx).2) hnondeg _ hW
  have hcq := hcyc q x hq_pos hq_fix (fun j hj_lt ↦ (hD_sub (hq_mem j hj_lt)).1)
  let z : UnitSphere g := e.slice (Complex.equivRealProdCLM x)
  let T : ℝ := ∑ j ∈ Finset.range q, δ (F^[j] x)
  refine ⟨⟨z, T, hcq.1, hcq.2.1, g.exists_flow_ne z⟩, ?_, hcq.2.2.2.2 htrace⟩
  simpa [z] using hq_W 0 hq_pos

/-- GE-S3-hyper. Hyperbolic approximation preserving the negative test. -/
theorem nearbyHyperbolic
    (hj : GenericJets g) (a : MarkedOrbit g) (b : ℝ → ℝ)
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hn : normalIndex g a.point b < 0)
    (U : Set (UnitSphere g)) (hu : U ∈ 𝓝 a.point) :
    ∃ c : MarkedOrbit g, c.point ∈ U ∧ g.HyperbolicReturn c.point c.period ∧
      normalIndex g c.point b < 0 := by
  have hpers : ∀ᶠ z : UnitSphere g in 𝓝 a.point, normalIndex g z b < 0 := by
    let _ := Bundle.ContMDiffRiemannianMetric.chartC2Topology (I := 𝓘(ℝ, B)) (M := M)
    have hp := (_root_.GrassmannianYangyang.normalIndexPersistence g).1 a.point b hb hc hn
    have hmap : Tendsto (fun z : UnitSphere g ↦ (g, z)) (𝓝 a.point) (𝓝 (g, a.point)) :=
      ((continuous_const (y := g)).prodMk continuous_id).continuousAt
    filter_upwards [hmap.eventually hp] with z hz
    change normalIndex g (SmoothMetric.radial g g z) b < 0 at hz
    simpa only [SmoothMetric.radial_self, Homeomorph.refl_apply] using hz
  let V : Set (UnitSphere g) := U ∩ {z : UnitSphere g | normalIndex g z b < 0}
  have hV : V ∈ 𝓝 a.point := Filter.inter_mem hu hpers
  have hmin_pos : 0 < (geodesicFlow g).minimalPeriod a.point :=
    (geodesicFlow g).minimalPeriod_pos_iff.mpr
      ⟨g.exists_flow_ne a.point, ⟨a.period, a.period_pos.ne', a.apply_period⟩⟩
  let a0 : MarkedOrbit g :=
    ⟨a.point, (geodesicFlow g).minimalPeriod a.point, hmin_pos,
      (geodesicFlow g).apply_minimalPeriod a.point, g.exists_flow_ne a.point⟩
  obtain ⟨hroot, hdich⟩ := _root_.GrassmannianYangyang.simpleReturns_spectrum g hj.1
  rcases (hdich a0).1 with hhyper | hellip
  · exact ⟨a0, mem_of_mem_nhds hu, hhyper, hn⟩
  obtain ⟨e, F, δ, α, β, hsymp, _hslice, _harea, hβ, hflat⟩ :=
    (hj.2 a0 (fun z hz ↦ ⟨(hellip z hz).1, (hellip z hz).2.1⟩)).2
  obtain ⟨c, hcV, hch⟩ :=
    elliptic_hyperbolic_near g hj a0 rfl (hroot a0) e F δ α β hsymp hβ hflat hV
  exact ⟨c, hcV.1, hch, hcV.2⟩

end GrassmannianYangyang.Provider
