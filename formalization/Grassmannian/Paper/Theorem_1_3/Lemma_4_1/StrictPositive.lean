module

public import Grassmannian.Analysis.Microlocal.AnalyticWaveFront
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
public import Grassmannian.Geometry.Surface.AngularChart
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.Cone
import Grassmannian.Analysis.Microlocal.AnalyticMap
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.Characteristic
public import Grassmannian.Geometry.Jacobi.Index
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.ScalarConjugate
import Grassmannian.Geometry.Jacobi.CotangentTransport
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.Density
public import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.FlowInvariance
import Mathlib.Analysis.Calculus.LocalExtr.Basic

/-!
# A wavefront covector forces nonnegative normal index

Transport the covector along the orbit and test it against the vertical in one
frame at each time. The resulting Jacobi solution is nonnegative by the Fourier
cone bound and nontrivial by the characteristic equation. The same three-time
relation as in the smooth support argument excludes a negative test.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Distribution
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Distributions RealInnerProductSpace
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

open Bundle Real
open Grassmannian.Surface Grassmannian.Microlocal
open Grassmannian.Surfaces.StrictPositive

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "D" => (S → ℂ) → ℂ

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Relating the `e_id = refl (B × ℝ)` chart evaluation in `GE-L2.5` to the `L`-chart evaluation
at `a = AngularFrame.atPoint o (geodesicFlow g t z)`. -/
private theorem jacobi_vertical_eq_chart_eval :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ {c : AngularFrame o ω} {z : S} {ξ : E}, z ∈ c.source → ∀ (t : ℝ),
    let e_id := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let a := AngularFrame.atPoint o (geodesicFlow g t z)
    let ξ' : (B × ℝ) →L[ℝ] ℝ := (innerSL ℝ ξ).comp (L).toContinuousLinearMap
    ξ' (fderiv ℝ (fun y ↦ (toSmoothFrame c).chart e_id
        (geodesicFlow g (-t) (((toSmoothFrame a).chart e_id).symm y)))
      ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) (0, 1)) =
    ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((a.chart L).symm y)))
      (a.chart L (geodesicFlow g t z)) (L (0, 1))⟫ := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  dsimp only
  intro c z ξ hz t
  let e_id := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  let a := AngularFrame.atPoint o (geodesicFlow g t z)
  have hmem : geodesicFlow g t z ∈ a.source := AngularFrame.mem_atPoint o _
  have hchart_L (b : AngularFrame o ω) (q : S) : b.chart L q = L ((toSmoothFrame b).chart e_id q) :=
    rfl
  have hchart_symm_L {y : B × ℝ} (hy : y ∈ (toSmoothFrame a).target e_id) :
      ((toSmoothFrame a).chart e_id).symm y = (a.chart L).symm (L y) := by
    have hL_mem : L y ∈ a.target L := hy
    apply Subtype.ext
    rw [(toSmoothFrame a).chart_symm_val e_id hy, a.chart_symm_val L hL_mem]
    rfl
  let fL : E → E := fun y ↦ c.chart L (geodesicFlow g (-t) ((a.chart L).symm y))
  let f0 : B × ℝ → B × ℝ := fun y ↦ (toSmoothFrame c).chart e_id
    (geodesicFlow g (-t) (((toSmoothFrame a).chart e_id).symm y))
  have hfL_diff : DifferentiableAt ℝ fL (a.chart L (geodesicFlow g t z)) := by
    have htm : a.chart L (geodesicFlow g t z) ∈ (c.timeMap L a t).target := by
      rw [AngularFrame.timeMap_target, AngularFrame.timeMap_source, (a.chart L).left_inv hmem]
      exact ⟨a.read_mem L hmem, by
        change geodesicFlow g (-t) (geodesicFlow g t z) ∈ c.source
        rw [← (geodesicFlow g).map_add, neg_add_cancel, Flow.map_zero_apply]
        exact hz⟩
    exact ((c.smooth_inverse L a t _ htm).differentiableWithinAt (by simp)).differentiableAt
      ((c.timeMap L a t).open_target.mem_nhds htm)
  have hfL_at : HasFDerivAt fL (fderiv ℝ fL (a.chart L (geodesicFlow g t z)))
      (L ((toSmoothFrame a).chart e_id (geodesicFlow g t z))) := by
    rw [← hchart_L a]; exact hfL_diff.hasFDerivAt
  have hev_f0 : (L ∘ f0) =ᶠ[𝓝 ((toSmoothFrame a).chart e_id (geodesicFlow g t z))] (fL ∘ L) := by
    filter_upwards [((toSmoothFrame a).open_target e_id).mem_nhds
      ((toSmoothFrame a).read_mem e_id hmem)] with y hy
    change L ((toSmoothFrame c).chart e_id
        (geodesicFlow g (-t) (((toSmoothFrame a).chart e_id).symm y))) =
      c.chart L (geodesicFlow g (-t) ((a.chart L).symm (L y)))
    rw [hchart_L, hchart_symm_L hy]
  have hf0_diff : DifferentiableAt ℝ f0 ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) := by
    have hcomp :=
      (((L).symm.hasFDerivAt.comp _ (hfL_at.comp _ (L).hasFDerivAt))).differentiableAt
    refine hcomp.congr_of_eventuallyEq ?_
    filter_upwards [hev_f0] with y hy
    have h1 := congrArg (L).symm hy
    simpa using h1
  have h1 :=
    (L).hasFDerivAt.comp ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) hf0_diff.hasFDerivAt
  have h2 := hfL_at.comp ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) (L).hasFDerivAt
  have heq_fd := (h1.congr_of_eventuallyEq hev_f0.symm).unique h2
  have hvec := congrArg (fun T : (B × ℝ) →L[ℝ] E ↦ T (0, 1)) heq_fd
  change ⟪ξ, L (fderiv ℝ f0 ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) (0, 1))⟫ =
    ⟪ξ, fderiv ℝ fL (a.chart L (geodesicFlow g t z)) (L (0, 1))⟫
  exact congrArg (fun v : E ↦ ⟪ξ, v⟫) hvec

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- A single choice of frame at each time suffices for the Jacobi obstruction. -/
private theorem index_nonneg_of_transport :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ {c : AngularFrame o ω} {z : S} {ξ : E}, z ∈ c.source → ξ ≠ 0 →
      ⟪c.X L (c.chart L z), ξ⟫ = 0 →
      (∀ t : ℝ, let d := AngularFrame.atPoint o (geodesicFlow g t z)
        0 ≤ ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
          (d.chart L (geodesicFlow g t z)) (L (0, 1))⟫) →
    ∀ b : ℝ → ℝ, ContDiff ℝ ∞ b → HasCompactSupport b →
      0 ≤ Grassmannian.SmoothMetric.normalIndex g z b := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  intro c z ξ hz hξ_ne hchar_X hnonneg b hb hs
  let e_id := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  let d_fam : ℝ → AngularFrame o ∞ :=
    fun t ↦ toSmoothFrame (AngularFrame.atPoint o (geodesicFlow g t z))
  let ξ' : (B × ℝ) →L[ℝ] ℝ := (innerSL ℝ ξ).comp (L).toContinuousLinearMap
  have hξ'_ne : ξ' ≠ 0 := by
    intro h0
    have hval := congrArg (fun T : (B × ℝ) →L[ℝ] ℝ ↦ T ((L).symm ξ)) h0
    have hinner : ⟪ξ, ξ⟫ = 0 := by simpa [ξ'] using hval
    exact hξ_ne (inner_self_eq_zero.mp hinner)
  have hchar_ξ' : ξ' ((toSmoothFrame c).X e_id ((toSmoothFrame c).chart e_id z)) = 0 := by
    have hX_eq : L ((toSmoothFrame c).X e_id ((toSmoothFrame c).chart e_id z)) =
        c.X L (c.chart L z) := by
      change L (geodesicField e_id _ _ _ _ ((toSmoothFrame c).chart e_id z)) =
        geodesicField L _ _ _ _ (c.chart L z)
      simp only [geodesicField, rotateFrame, liftField, baseCoord, angleCoord, e_id,
        ContinuousLinearEquiv.refl_symm, ContinuousLinearEquiv.refl_apply, map_add, map_smul]
      rfl
    change ⟪ξ, L ((toSmoothFrame c).X e_id ((toSmoothFrame c).chart e_id z))⟫ = 0
    rw [hX_eq, real_inner_comm]
    exact hchar_X
  have hjac := (Grassmannian.Surfaces.jacobiCotangentTransport g z o (toSmoothFrame c) d_fam
    hz (fun t ↦ AngularFrame.mem_atPoint o (geodesicFlow g t z))).1 ξ'
  let j : ℝ → ℝ := fun t ↦
    ξ' (fderiv ℝ (fun y ↦ (toSmoothFrame c).chart e_id
        (geodesicFlow g (-t) (((d_fam t).chart e_id).symm y)))
      ((d_fam t).chart e_id (geodesicFlow g t z)) (0, 1))
  have hj_ge (t : ℝ) : 0 ≤ j t :=
    le_trans (hnonneg t) (jacobi_vertical_eq_chart_eval g o ha (ξ := ξ) hz t).symm.le
  let K := fun t ↦ g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2
  have hK : Continuous K := (g.continuous_scalarCurvature.div_const 2).comp
    ((baseProjection g).continuous.comp ((geodesicFlow g).continuous continuous_id continuous_const))
  have hj : Grassmannian.Jacobi K j := by
    intro t
    refine ⟨(hjac.1 t).differentiableAt, ?_⟩
    have he : deriv (deriv j) t = -K t * j t := by
      unfold K
      rw [ContMDiffRiemannianMetric.scalarCurvature_def]
      exact hjac.2.2.1 t
    rw [← he]
    exact (hjac.2.1.differentiable_deriv_two t).hasDerivAt
  have hn : ∃ t, j t ≠ 0 := by
    by_contra! he
    exact hjac.2.2.2 hξ'_ne hchar_ξ' 0 (he 0) (by change deriv j 0 = 0; rw [show j = fun _ ↦ 0 from funext he]; simp)
  by_contra! hneg
  obtain ⟨s, hc⟩ := scalar_of_negative hK hb hs hneg
  obtain ⟨l, r, -, -, -, -, -, H⟩ := (fundamental_of_continuous hK s).positive_dependence hc
  exact ((H j hj).2 hn).not_ge (le_min (hj_ge s) (le_min (hj_ge l) (hj_ge r)))

/-- Exclusion of analytic singularities by a negative index test. -/
theorem index_nonneg_of_wavefront (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let Expansion := fun (u : D) (bound : Option ℝ) ↦
      (verticalModes g o u).1 ∧ WeakFirstIntegral o u ∧
      ∀ c : AngularFrame o ω, ∃ a : ℕ → M → ℂ, (∀ n : ℕ, Measurable (a n)) ∧
        (∀ K : Set M, K ⊆ c.U → IsCompact K → ∃ C : ℝ, (∀ b : ℝ, bound = some b → C ≤ b) ∧
          ∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ n : ℕ, ‖a n x‖ ≤ C) ∧
        ∀ f : S → ℂ, SmoothTest o f → tsupport f ⊆ c.source →
          Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, ∫ z : S,
            a k (baseProjection g z) *
              Complex.exp (Complex.I * ((k+1:ℝ) * angleCoord L (c.chart L z))) *
              f z ∂(liouville g).toMeasure) atTop (𝓝 (u f))
    ∀ h : Expansion u none, ∀ (c : AngularFrame o ω) (z : S) (ξ : E), z ∈ c.source →
      (c.chart L z, ξ) ∈ analyticWaveFront (scalarDist o u h.1 c) →
      ∀ b : ℝ → ℝ, ContDiff ℝ ∞ b → HasCompactSupport b →
        0 ≤ Grassmannian.SmoothMetric.normalIndex g z b := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  borelize E
  dsimp only
  intro hexp c z ξ hz hwf
  have hdist : IsDistribution o u := hexp.1
  have hWFI : WeakFirstIntegral o u := hexp.2.1
  have hchar_X : ⟪c.X L (c.chart L z), ξ⟫ = 0 :=
    Grassmannian.Surfaces.characteristic (scalarDist o u hdist c) (c.X L) (c.chart L z) ξ
      (solvesAnalyticTransport_scalarDist o u hdist hWFI c) hwf
  refine index_nonneg_of_transport g o ha hz hwf.2.1 hchar_X ?_
  intro t
  let d := AngularFrame.atPoint o (geodesicFlow g t z)
  have ht : geodesicFlow g t z ∈ d.source := AngularFrame.mem_atPoint o _
  let e := c.timeMap L d t
  obtain ⟨han_fwd, _, U, hzU, hUΩ, hUs, hU_map, hpull⟩ :=
    analytic_and_pullback_timeMap o u hdist hWFI c d hz ht
  have he_z : e (c.chart L z) = d.chart L (geodesicFlow g t z) := by
    change d.chart L (geodesicFlow g t ((c.chart L).symm (c.chart L z))) = _
    rw [(c.chart L).left_inv hz]
  have hcov := mem_analyticWaveFront_of_pullback (e := e) hUΩ hzU han_fwd hpull hwf
  let η : E := ContinuousLinearMap.adjoint (fderiv ℝ e.symm (d.chart L (geodesicFlow g t z))) ξ
  have hwf_d_scalar : (d.chart L (geodesicFlow g t z), η) ∈
      analyticWaveFront (scalarDist o u hdist d) := by
    simpa only [he_z] using hcov
  have hcone := cone g o ha u hexp d (d.chart L (geodesicFlow g t z)) (d.read_mem L ht) η
  have hge : 0 ≤ ⟪η, L (0, 1)⟫ := le_of_not_gt fun hlt ↦ hcone hlt hwf_d_scalar
  rwa [ContinuousLinearMap.adjoint_inner_left] at hge

end Grassmannian.Surfaces
