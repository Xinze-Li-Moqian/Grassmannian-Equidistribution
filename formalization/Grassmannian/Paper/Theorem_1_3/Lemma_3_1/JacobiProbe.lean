module

public import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.WeakTransport
import Grassmannian.Geometry.Jacobi.CotangentTransport
import Grassmannian.Geometry.Surface.JointAction
import Grassmannian.Analysis.Fourier.AngularTests
import Grassmannian.Analysis.Fourier.Tests.Bump
import Grassmannian.Analysis.Fourier.Differentiation
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.FlowInvariance
public import Grassmannian.Geometry.Surface.ChartFields
import Grassmannian.Dynamics.Flow.TransverseFrame

/-!
# Smooth probes for the transported vertical field

For each initial point we prescribe two first jets of smooth global tests.
The determinants of their transported angular derivatives give smooth
coefficients for the three-time relation, without differentiating any
fundamental solution with respect to the initial point.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open Grassmannian Surface Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Transport

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

variable (g : Grassmannian.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "Θ" => AddCircle (2 * π)
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "ε" => ContinuousLinearEquiv.refl ℝ (B × ℝ)
local notation "φ" => geodesicFlow g

variable {f : UnitSphere g → ℝ}

def q (z : S) (t : ℝ) := g.scalarCurvature (baseProjection g (φ t z)) / 2

omit [Fact (finrank ℝ B = 2)] in
theorem continuous_q (z : S) : Continuous (q g z) :=
  (g.continuous_scalarCurvature.div_const 2).comp ((baseProjection g).continuous.comp
    ((φ).continuous continuous_id continuous_const))

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
theorem Test.read (hf : Test g o f) (z : S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞), z ∈ c.source →
    ContDiffAt ℝ ∞ (f ∘ (c.chart ε).symm) (c.chart ε z) := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro c hz
  let p := c.chart ε
  let d := c.chart ι
  have hcoord (w : S) : d w = ι (p w) := rfl
  have hs := Complex.reCLM.contDiff.contDiffAt.comp (d z) (hf z c hz)
  apply (hs.comp (p z) (by
    change ContDiffAt ℝ ∞ (ι : (B × ℝ) → ℰ) (p z)
    fun_prop)).congr_of_eventuallyEq
  filter_upwards [p.open_target.eventually_mem (p.map_source hz)] with y hy
  have hp : d (p.symm y) = ι y := by rw [hcoord, p.right_inv hy]
  change f (p.symm y) = f (d.symm (ι y))
  rw [← hp, d.left_inv (p.map_target hy)]

theorem Test.jet (hf : Test g o f) (z : S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞), z ∈ c.source →
    let ξ := fderiv ℝ (f ∘ (c.chart ε).symm) (c.chart ε z)
    let j := fun t ↦ Y g o t f z
    Grassmannian.Jacobi (q g z) j ∧ j 0 = ξ (0,1) ∧
      deriv j 0 = -ξ (c.H ε (c.chart ε z)) := by
  classical
  let : R := ⟨g.toRiemannianMetric⟩
  intro c hc ξ j
  let orbit := fun t ↦ φ t z
  choose d' hd' _ using fun t ↦ AngularFrame.exists_centered_of_order (n := ∞) o (orbit t)
  let d := fun t : ℝ ↦ if t = 0 then c else d' t
  have hd (t : ℝ) : orbit t ∈ (d t).source := by
    by_cases h : t = 0
    · subst t; simpa [d, orbit] using hc
    · simpa [d,h] using hd' t
  obtain ⟨hdiff, hreg, hode, -⟩ := (jacobiCotangentTransport g z o c d hc hd).1 ξ
  let G := fun t (y : B × ℝ) ↦ c.chart ε (φ (-t) (((d t).chart ε).symm y))
  let x := fun t ↦ (d t).chart ε (orbit t)
  let J := fun t ↦ ξ (fderiv ℝ (G t) (x t) (0,1))
  have he : j = J := by
    funext t
    let a := d t
    let w := orbit t
    have ha : w ∈ a.source := hd t
    have hy := (a.chart ε).map_source ha
    have hback : φ (-t) w = z := by
      change φ (-t) (φ t z) = z
      rw [← (φ).map_add, neg_add_cancel, Flow.map_zero_apply]
    have hread : (a.chart ε).symm (x t) = w := (a.chart ε).left_inv ha
    have hG : G t (x t) = c.chart ε z := by
      change c.chart ε (φ (-t) ((a.chart ε).symm (x t))) = _
      rw [hread, hback]
    have hjoint := a.joint_flow ε c le_rfl (p := (-t, x t)) hy
      (show φ (-t) ((a.chart ε).symm (x t)) ∈ c.source by rwa [hread, hback])
    have hGdiff : DifferentiableAt ℝ (G t) (x t) :=
      ((hjoint.comp (x t) (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt (by simp))
    have hchain : HasFDerivAt (f ∘ (c.chart ε).symm) ξ (G t (x t)) := by
      rw [hG]
      exact ((hf.read g o z c hc).differentiableAt (by simp)).hasFDerivAt
    have hrot := a.hasDerivAt_rotate ε ha
    have hf' := hchain.comp (x t) hGdiff.hasFDerivAt
    have hder : HasDerivAt (fun r ↦ f (φ (-t) (rotate o r w))) (J t) 0 := by
      change HasFDerivAt _ _ (a.chart ε w) at hf'
      conv at hf' => rhs; rw [← rotate_zero o w]
      refine (hf'.comp_hasDerivAt 0 hrot).congr_of_eventuallyEq ?_
      have hcont : Continuous (fun r ↦ φ (-t) (rotate o r w)) :=
        ((φ).continuous_toFun (-t)).comp
          ((continuous_rotate o).comp (continuous_id.prodMk continuous_const))
      have hmem : φ (-t) (rotate o 0 w) ∈ c.source := by rwa [rotate_zero, hback]
      filter_upwards [a.eventually_rotate ε ha, hcont.continuousAt.eventually
        (c.open_source.eventually_mem hmem)] with r hr hr'
      change f _ = f ((c.chart ε).symm (c.chart ε (φ (-t)
        ((a.chart ε).symm (a.chart ε (rotate o r w))))))
      rw [(a.chart ε).left_inv hr.1, (c.chart ε).left_inv hr']
    exact congrArg Complex.re (Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt 0 hder).deriv
  have hid : fderiv ℝ (G 0) (x 0) = ContinuousLinearMap.id ℝ _ := by
    apply HasFDerivAt.fderiv
    refine (hasFDerivAt_id _).congr_of_eventuallyEq ?_
    simp only [x, d, ite_true, orbit, Flow.map_zero_apply, G, neg_zero]
    filter_upwards [(c.open_target ε).eventually_mem (c.read_mem ε hc)] with y hy
    exact (c.chart ε).right_inv hy
  rw [he]
  refine ⟨fun t ↦ ⟨(hdiff t).differentiableAt, ?_⟩, ?_, ?_⟩
  · have h₂ : deriv (deriv J) t = -q g z t * J t := by
      unfold q
      rw [ContMDiffRiemannianMetric.scalarCurvature_def]
      exact hode t
    rw [← h₂]
    exact (hreg.differentiable_deriv_two t).hasDerivAt
  · unfold J
    rw [hid]; rfl
  · have hzero : deriv J 0 = -ξ (fderiv ℝ (G 0) (x 0) ((d 0).H ε (x 0))) := (hdiff 0).deriv
    rw [hzero, hid]
    simp [x, d, orbit]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
private theorem realize (z : S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞), z ∈ c.source → ∀ ξ : (B × ℝ) →L[ℝ] ℝ,
    ∃ f : S → ℝ, Test g o f ∧ fderiv ℝ (f ∘ (c.chart ε).symm) (c.chart ε z) = ξ := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro c hc ξ
  obtain ⟨ψ, hψ, ht, -, hz⟩ := exists_direction_bump o (c.open_source.mem_nhds hc)
  let p := c.chart ε
  let d := c.chart ι
  let F := fun w ↦ ξ (p w) - ξ (p z)
  have hF (w : S) (hw : w ∈ c.source) : SmoothAtDirection o (fun y ↦ (F y : ℂ)) w := by
    apply SmoothAtDirection.of_chart (c := c) hw
    have h : ContDiffAt ℝ ∞ (fun y : ℰ ↦ ((ξ ((ι).symm y) - ξ (p z) : ℝ) : ℂ)) (d w) := by
      exact Complex.ofRealCLM.contDiff.contDiffAt.comp _
        ((ξ.contDiff.contDiffAt.comp _ (ι).symm.contDiff.contDiffAt).sub contDiffAt_const)
    apply h.congr_of_eventuallyEq
    filter_upwards [d.open_target.eventually_mem (d.map_source hw)] with y hy
    have hcoord (u : S) : d u = ι (p u) := rfl
    have hi : (ι).symm y = p (d.symm y) := by
      rw [ContinuousLinearEquiv.symm_apply_eq, ← hcoord, d.right_inv hy]
    rw [hi]; rfl
  refine ⟨fun y ↦ F y * ψ y, ?_, ?_⟩
  · have hts : tsupport (fun y ↦ (ψ y : ℂ)) ⊆ c.source := by
      simpa only [tsupport, Function.support, ne_eq, Complex.ofReal_eq_zero] using ht
    unfold Test
    simp only [Complex.ofReal_mul]
    exact smoothTest_mul_of_support hF hψ hts
  · have hψ' := (Test.read g o hψ z c hc).differentiableAt (by simp)
    have hξ : HasFDerivAt (F ∘ p.symm) ξ (p z) := by
      apply (ξ.hasFDerivAt.sub_const (ξ (p z))).congr_of_eventuallyEq
      filter_upwards [p.open_target.eventually_mem (p.map_source hc)] with y hy
      simp only [Function.comp_apply, F, p.right_inv hy]
    change fderiv ℝ ((F ∘ p.symm) * (ψ ∘ p.symm)) (p z) = ξ
    rw [(hξ.mul hψ'.hasFDerivAt).fderiv]
    simp only [Function.comp_apply, p.left_inv hc, F, sub_self, zero_smul, zero_add]
    change ψ (p.symm (p z)) • ξ = ξ
    rw [p.left_inv hc, hz, one_smul]

theorem prescribe (z : S) (u v : ℝ) :
    ∃ f, Test g o f ∧ Y g o 0 f z = u ∧ deriv (fun t ↦ Y g o t f z) 0 = v := by
  let : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨c, hc, -⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  have hdim : finrank ℝ (B × ℝ) = 3 := by
    rw [finrank_prod, (Fact.out : finrank ℝ B = 2), finrank_self]
  have hspan : Submodule.span ℝ ({c.X ε (c.chart ε z), c.H ε (c.chart ε z),
      (0,1)} : Set (B × ℝ)) = ⊤ :=
    (c.frame_equations_of_le ε le_rfl (c.read_mem ε hc)).frame_span
  obtain ⟨L, -, hH, hV⟩ := frame_coordinates hdim hspan
  let U := ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ)
  let ξ := (u • ContinuousLinearMap.snd ℝ ℝ ℝ - v • ContinuousLinearMap.fst ℝ ℝ ℝ).comp
    (U.comp L.symm.toContinuousLinearMap)
  obtain ⟨f, hf, he⟩ := realize g o z c hc ξ
  obtain ⟨-, h₀, h₁⟩ := hf.jet g o z c hc
  refine ⟨f, hf, h₀.trans ?_, h₁.trans ?_⟩
  · rw [he, ← hV]
    simp [ξ, U]
  · rw [he, ← hH]
    simp [ξ, U]

theorem Test.jacobi (hf : Test g o f) (z : S) :
    Grassmannian.Jacobi (q g z) (fun t ↦ Y g o t f z) := by
  let : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨c, hc, -⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  exact (hf.jet g o z c hc).1
