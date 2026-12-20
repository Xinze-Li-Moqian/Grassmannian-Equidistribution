module

public import Grassmannian.Analysis.Fourier.StrongTransport
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-! # Weak and pointwise transport on the smooth unit tangent bundle

For a smooth test, integrate its translates from zero to a fixed time.
Its derivative along the flow is the difference of the endpoint tests.
Thus the weak transport equation suffices even where no representative exists.
-/

@[expose] public noncomputable section

open Bundle Filter Set MeasureTheory
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surface

private theorem flow_orbit_zero {Y : Type*} [TopologicalSpace Y] (φ : Flow ℝ Y) (a : Y → ℂ)
    (y : Y) (h : ∀ s, HasDerivAt (fun t ↦ a (φ t (φ s y))) 0 0) (T : ℝ) :
    a (φ T y) = a y := by
  have hd (s : ℝ) : HasDerivAt (fun t ↦ a (φ t y)) 0 s := by
    simpa only [← φ.map_add, sub_add_cancel] using
      (show HasDerivAt (fun t ↦ a (φ (t - s) (φ s y))) 0 s from by
        simpa [Function.comp_def] using
          (h s).scomp_of_eq s ((hasDerivAt_id' s).sub_const s) (sub_self s).symm)
  simpa only [Flow.map_zero_apply] using
    is_const_of_deriv_eq_zero (fun s ↦ (hd s).differentiableAt) (fun s ↦ (hd s).deriv) T 0


variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent IB M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow IB M

/-- Restrict a smooth angular function to a parametrized disk. Only the
ambient tangent-bundle map has to be differentiable to the indicated order. -/
theorem SmoothAtDirection.comp_param {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : SM → ℂ} {σ : E → SM} {x : E} {n : ℕ∞ω} (hn : n ≤ ∞)
    (hf : SmoothAtDirection o f (σ x))
    (hσ : ContMDiffAt 𝓘(ℝ, E) (IB).tangent n (fun y ↦ (σ y).val) x) :
    ContDiffAt ℝ n (f ∘ σ) x := by
  obtain ⟨c,hc,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o (σ x)
  have hread := ((c.analytic_read ι hc).of_le hn).comp x hσ
  have hmap : ContDiffAt ℝ n (fun y ↦ c.chart ι (σ y)) x := hread.contDiffAt
  have hs : ContinuousAt σ x :=
    ((Topology.IsInducing.induced (Subtype.val : SM → TangentBundle IB M)).continuousAt_iff
      (f := σ)).mpr hσ.continuousAt
  apply (((hf c hc).of_le hn).comp x hmap).congr_of_eventuallyEq
  filter_upwards [hs.eventually (c.open_source.eventually_mem hc)] with y hy
  exact congrArg f ((c.chart ι).left_inv hy).symm

variable [CompactSpace M] [T2Space M] {f : UnitTangent 𝓘(ℝ, B) M → ℂ}
  {u : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

theorem SmoothTest.joint_translate (hf : SmoothTest o f) (c : AngularFrame o ∞)
    (p : ℰ × ℝ) (hp : p.1 ∈ c.target ι) :
    ContDiffAt ℝ ∞ (fun q : ℰ × ℝ ↦ f (Φ q.2 ((c.chart ι).symm q.1))) p := by
  obtain ⟨d,hd,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o
    (Φ p.2 ((c.chart ι).symm p.1))
  have h := c.joint_flow ι d (p := (p.2,p.1)) le_rfl hp hd
  have hswap : ContDiffAt ℝ ∞ (fun q : ℰ × ℝ ↦ (q.2,q.1)) p :=
    contDiffAt_snd.prodMk contDiffAt_fst
  apply ((hf _ d hd).comp p (h.comp p hswap)).congr_of_eventuallyEq
  have hc : ContinuousAt (fun q : ℰ × ℝ ↦ Φ q.2 ((c.chart ι).symm q.1)) p :=
    (Φ).cont'.continuousAt.comp (continuousAt_snd.prodMk_nhds
      (((c.chart ι).symm.continuousAt hp).comp continuousAt_fst))
  filter_upwards [hc.eventually (d.open_source.eventually_mem hd)] with q hq
  exact congrArg f ((d.chart ι).left_inv hq).symm

theorem SmoothTest.translate (hf : SmoothTest o f) (t : ℝ) :
    SmoothTest o (fun z ↦ f (Φ t z)) := by
  intro z c hz
  have h : ContDiffAt ℝ ∞ (fun x : ℰ ↦ (x,t)) (c.chart ι z) :=
    contDiffAt_id.prodMk contDiffAt_const
  have ht := (hf.joint_translate c (c.chart ι z, t) (c.read_mem ι hz)).comp (c.chart ι z) h
  exact ht

theorem SmoothTest.integral_translate (hf : SmoothTest o f) (T : ℝ) :
    SmoothTest o (fun z ↦ ∫ t in (0 : ℝ)..T, f (Φ t z)) := by
  intro z c hz
  apply ContDiffOn.contDiffAt _ ((c.open_target ι).mem_nhds (c.read_mem ι hz))
  exact ContDiffOn.parametric_intervalIntegral (n := ⊤)
    (f := fun x t ↦ f (Φ t ((c.chart ι).symm x))) (c.open_target ι)
    (fun p hp ↦ (hf.joint_translate c p hp.1).contDiffWithinAt)

/-- The primitive of a translate gives the coboundary with its natural sign. -/
theorem flowDerivative_integral_translate (hf : SmoothTest o f) (T : ℝ) :
    flowDerivative (fun z ↦ ∫ t in (0 : ℝ)..T, f (Φ t z)) =
      fun z ↦ f (Φ T z) - f z := by
  funext z
  let a := fun t ↦ f (Φ t z)
  have hc : Continuous a := hf.continuous.comp ((Φ).continuous continuous_id continuous_const)
  let H := fun s ↦ ∫ t in (0 : ℝ)..s, a t
  have hd (s : ℝ) : HasDerivAt H (a s) s :=
    intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable _ _)
      hc.aestronglyMeasurable.stronglyMeasurableAtFilter hc.continuousAt
  have heq : (fun s ↦ ∫ t in (0 : ℝ)..T, f (Φ t (Φ s z))) = fun s ↦ H (T+s) - H s := by
    funext s
    simp_rw [← (Φ).map_add]
    change (∫ t in (0 : ℝ)..T, a (t+s)) = _
    rw [intervalIntegral.integral_comp_add_right, zero_add]
    exact (intervalIntegral.integral_interval_sub_left (hc.intervalIntegrable _ _)
      (hc.intervalIntegrable _ _)).symm
  have hT : HasDerivAt (fun s ↦ H (T+s)) (a T) 0 := by
    simpa [Function.comp_def] using
      (hd T).scomp_of_eq (0 : ℝ) ((hasDerivAt_id' (0 : ℝ)).const_add T) (add_zero T).symm
  unfold flowDerivative
  rw [heq]
  exact (hT.sub (hd 0)).deriv.trans (by simp [a])

/-- No differentiability assumption on the distribution itself is needed. -/
theorem WeakFirstIntegral.invariant (hu : WeakFirstIntegral o u)
    (hd : IsDistribution o u) (hf : SmoothTest o f) (T : ℝ) :
    u (fun z ↦ f (Φ T z)) = u f := by
  have h := hu _ (hf.integral_translate T)
  rw [flowDerivative_integral_translate hf] at h
  have heq : (fun z ↦ f (Φ T z) - f z) =
      fun z ↦ f (Φ T z) + (-1 : ℂ) * f z := by funext z; ring
  rw [heq, hd.1 _ _ (hf.translate T) ((smoothTest_const (-1)).mul hf),
    hd.2.1 _ _ hf, neg_one_mul, ← sub_eq_add_neg] at h
  exact sub_eq_zero.mp h

variable [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
    {m : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure m] {U : Set (UnitTangent 𝓘(ℝ, B) M)}

omit [IsFiniteMeasure m] in
/-- A constant distributional patch can be translated outside the original
regular set. Its value is relative to the same invariant density. -/
theorem RepresentsOn.flow_constant {c : ℂ}
    (h : RepresentsOn o m u (fun _ ↦ c) U) (hu : WeakFirstIntegral o u)
    (hd : IsDistribution o u) (hi : ∀ t, m.map (Φ t) = m) (t : ℝ) :
    RepresentsOn o m u (fun _ ↦ c) (Φ t '' U) := by
  refine ⟨fun z _ ↦ smoothTest_const c z, fun ψ hψ hs ↦ ?_⟩
  have ht : tsupport (fun z ↦ ψ (Φ t z)) ⊆ U := by
    rw [show tsupport (fun z ↦ ψ (Φ t z)) = (Φ t) ⁻¹' tsupport ψ from
      tsupport_comp_eq_preimage ψ ((Φ).toHomeomorph t)]
    intro z hz
    obtain ⟨w, hw, he⟩ := hs hz
    exact ((Φ).toHomeomorph t).injective he ▸ hw
  rw [← hu.invariant hd hψ t, h.2 _ (hψ.translate t) ht]
  unfold functionPairing
  rw [integral_const_mul, integral_const_mul,
    ← integral_map ((Φ).continuous_toFun t).measurable.aemeasurable
      hψ.continuous.aestronglyMeasurable, hi]

/-- Along an entire orbit in a regular patch the representative is invariant
pointwise. Equality at just the endpoints would not suffice for this step. -/
theorem RepresentsOn.orbit_constant [Measure.IsOpenPosMeasure m]
    (h : RepresentsOn o m u f U) (hU : IsOpen U) (hX : WeakFirstIntegral o u)
    (hi : ∀ t, m.map (Φ t) = m) {z : SM} (hz : ∀ s, Φ s z ∈ U) (T : ℝ) :
    f (Φ T z) = f z := by
  have hd (s : ℝ) : HasDerivAt (fun t ↦ f (Φ t (Φ s z))) 0 0 := by
    have d := (h.1 _ (hz s)).hasDerivAt
    have he : flowDerivative f (Φ s z) = 0 :=
      h.flowDerivative_zero hU hX hi (hz s)
    rw [he] at d
    exact d
  exact flow_orbit_zero (Φ) f z hd T

end Grassmannian.Surface
