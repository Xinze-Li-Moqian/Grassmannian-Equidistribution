module

public import Grassmannian.Analysis.Microlocal.SmoothChart
public import Grassmannian.Analysis.Microlocal.WeakField
public import Grassmannian.Analysis.Fourier.Differentiation
import Mathlib.Analysis.InnerProductSpace.ProdL2

/-! # Characteristic covectors of weak first integrals

In a smooth angular chart the weak first integral annihilates derivatives
of test functions in the geodesic direction. Thus the chart distribution
satisfies the weak transport equation for the actual geodesic field.
-/

@[expose] public noncomputable section

open Bundle Set Filter Distribution
open scoped ContDiff Manifold Topology Distributions RealInnerProductSpace

namespace Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [CompactSpace M] [T2Space M]

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

/-- Differentiate the joint time map in its time parameter at zero. -/
theorem AngularFrame.contDiffOn_X {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
    (c : AngularFrame o ∞) {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (e : (B × ℝ) ≃L[ℝ] V) : ContDiffOn ℝ ∞ (c.X e) (c.target e) := by
  intro x hx
  let p := c.chart e
  let F := fun y : V ↦ fun t : ℝ ↦ p (Φ t (p.symm y))
  have hzero (y) (hy : y ∈ c.target e) : Φ 0 (p.symm y) ∈ c.source := by
    rw [Flow.map_zero_apply]
    exact p.map_target hy
  have hF : ContDiffAt ℝ ∞ (Function.uncurry F) (x, 0) := by
    have hi := c.joint_flow e c le_rfl (p := (0, x)) hx (hzero x hx)
    have hswap : ContDiffAt ℝ ∞ (fun y : V × ℝ ↦ (y.2, y.1)) (x, 0) :=
      contDiffAt_snd.prodMk contDiffAt_fst
    have hj := hi.comp (x, (0 : ℝ)) hswap
    exact hj
  have hd := ContDiffAt.fderiv (f := F) (g := fun _ ↦ (0 : ℝ)) (x₀ := x)
    (m := ∞) hF contDiffAt_const (by simp)
  apply ContDiffAt.contDiffWithinAt
  apply (hd.clm_apply (contDiffAt_const (c := (1 : ℝ)))).congr_of_eventuallyEq
  filter_upwards [(c.open_target e).mem_nhds hx] with y hy
  change c.X e y = fderiv ℝ (F y) 0 1
  have h := (c.hasDerivAt_orbit_of_le e le_rfl (z := p.symm y) (t := 0) (hzero y hy)).deriv
  change deriv (F y) 0 = c.X e (p (Φ 0 (p.symm y))) at h
  rw [Flow.map_zero_apply, p.right_inv hy] at h
  rwa [fderiv_apply_one_eq_deriv, eq_comm]

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

/-- The equation is tested against the derivative of the chart test.
No coordinate volume density or implicit change of pairing is used. -/
theorem chartDist_weak_field (F : (SM → ℂ) → ℂ) (hd : IsDistribution o F)
    (hX : WeakFirstIntegral o F) (c : AngularFrame o ∞)
    (φ ψ : 𝓓(c.smoothDomain L, ℝ))
    (hψ : ∀ y ∈ c.smoothDomain L, ψ y = fderiv ℝ φ y (c.X L y)) :
    chartDist o F hd c ψ = 0 := by
  let φ' := TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ
  let f := c.source.indicator (φ' ∘ c.chart L)
  have hf : SmoothTest o f := smoothTest_indicator_chart o c φ'
  rw [chartDist_apply, ← hX f hf]
  apply congrArg F
  funext z
  by_cases hz : z ∈ c.source
  · have hev : f ∘ (c.chart L).symm =ᶠ[𝓝 (c.chart L z)] (Complex.ofRealCLM ∘ φ) := by
      filter_upwards [(c.open_target L).mem_nhds (c.read_mem L hz)] with y hy
      have hy' : (c.chart L).symm y ∈ c.source := (c.chart L).map_target hy
      simp only [f, φ', Function.comp_apply, indicator_of_mem hy', (c.chart L).right_inv hy,
        TestFunction.postcompCLM_apply]
    rw [indicator_of_mem hz, hψ (c.chart L z) ((c.chart L).map_source hz), (hf z).flowDerivative_in_chart hz,
      hev.fderiv_eq, (Complex.ofRealCLM.hasFDerivAt.comp _
        (φ.contDiff.differentiable (by simp) _).hasFDerivAt).fderiv]
    rfl
  · rw [indicator_of_notMem hz, eq_comm]
    apply image_eq_zero_of_notMem_tsupport
    have hK : IsCompact ((c.chart L).symm '' tsupport φ') :=
      φ'.hasCompactSupport.isCompact.image_of_continuousOn
        ((c.chart L).symm.continuousOn.mono φ'.tsupport_subset)
    have hsub : tsupport f ⊆ (c.chart L).symm '' tsupport φ' := by
      apply closure_minimal _ hK.isClosed
      intro y hy
      have hyc : y ∈ c.source := support_indicator_subset hy
      refine ⟨c.chart L y, subset_tsupport φ' ?_, (c.chart L).left_inv hyc⟩
      simpa only [f, Function.mem_support, indicator_of_mem hyc, Function.comp_apply] using hy
    intro ht
    obtain ⟨w, hw, rfl⟩ := hsub (flowDerivative_support f ht)
    exact hz ((c.chart L).map_target (φ'.tsupport_subset hw))

/-- The smooth wave front set of a weak first integral annihilates X. -/
theorem characteristic_of_weak (F : (SM → ℂ) → ℂ) (hd : IsDistribution o F)
    (hX : WeakFirstIntegral o F) (c : AngularFrame o ∞) {x ξ : E}
    (hw : (x, ξ) ∈ (chartDist o F hd c).waveFrontSet) : ⟪ξ, c.X L x⟫ = 0 :=
  Grassmannian.Microlocal.characteristic_of_weak_field
    (Ω := c.smoothDomain L) (c.contDiffOn_X L) _ (chartDist_weak_field o F hd hX c) hw

end Grassmannian.Surface
