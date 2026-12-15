module
public import Grassmannian.Geometry.Jacobi.ThreeTimes
public import TauCeti.Analysis.ODE.Propagator

/-! The propagator for the two scalar initial data. Continuity of the coefficient
on the product suffices for openness. No uniform assumption on the time line. -/
@[expose] public noncomputable section
open Filter Set TauCeti MeasureTheory
open scoped Topology
namespace Grassmannian

def jacobiMatrix (r : ℝ) : ℝ × ℝ →L[ℝ] ℝ × ℝ :=
  (ContinuousLinearMap.snd ℝ ℝ ℝ).prod ((-r) • ContinuousLinearMap.fst ℝ ℝ ℝ)

theorem continuous_jacobiMatrix : Continuous jacobiMatrix := by
  have he : jacobiMatrix = fun r ↦
      (ContinuousLinearMap.snd ℝ ℝ ℝ).prod (0 : ℝ × ℝ →L[ℝ] ℝ) +
      (-r) • (0 : ℝ × ℝ →L[ℝ] ℝ).prod (ContinuousLinearMap.fst ℝ ℝ ℝ) := by
    ext r <;> simp [jacobiMatrix]
  rw [he]
  exact continuous_const.add (continuous_id.neg.smul continuous_const)

def scalarSolution (q : ℝ → ℝ) (s : ℝ) (v : ℝ × ℝ) (t : ℝ) : ℝ :=
  (propagator (jacobiMatrix ∘ q) t s v).1

theorem scalarSolution_data {q : ℝ → ℝ} (hq : Continuous q) (s : ℝ) (v : ℝ × ℝ) :
    Jacobi q (scalarSolution q s v) ∧ scalarSolution q s v s = v.1 ∧
    deriv (scalarSolution q s v) s = v.2 := by
  let U := fun t ↦ propagator (jacobiMatrix ∘ q) t s v
  have hU (t : ℝ) : HasDerivAt U (jacobiMatrix (q t) (U t)) t := by
    simpa only [map_zero, add_zero] using!
      (hasDerivAt_propagator_left (continuous_jacobiMatrix.comp hq) s t).clm_apply
        (hasDerivAt_const t v)
  have hd (t : ℝ) : HasDerivAt (scalarSolution q s v) (U t).2 t :=
    (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt t (hU t)
  have he : deriv (scalarSolution q s v) = fun t ↦ (U t).2 := funext fun t ↦ (hd t).deriv
  refine ⟨fun t ↦ ⟨(hd t).differentiableAt, ?_⟩, ?_, ?_⟩
  · rw [he]
    exact (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt t (hU t)
  · simp [scalarSolution]
  · simp [he,U]

theorem fundamental_of_continuous {q : ℝ → ℝ} (hq : Continuous q) (s : ℝ) :
    Fundamental q s (scalarSolution q s (1,0)) (scalarSolution q s (0,1)) := by
  obtain ⟨ha,ha₀,ha₁⟩ := scalarSolution_data hq s (1,0)
  obtain ⟨hb,hb₀,hb₁⟩ := scalarSolution_data hq s (0,1)
  exact ⟨ha,hb,ha₀,ha₁,hb₀,hb₁⟩

theorem scalar_sign {q : ℝ → ℝ} (hq : Continuous q) (s : ℝ) :
    ScalarConjugate q s ↔ ∃ t > s, scalarSolution q s (0,1) t < 0 :=
  (fundamental_of_continuous hq s).sign_criterion

variable {X : Type*} [TopologicalSpace X] {q : X → ℝ → ℝ}

theorem continuous_scalarSolution (hq : Continuous (Function.uncurry q))
    (s : ℝ) (v : ℝ × ℝ) (t : ℝ) :
    Continuous fun x ↦ scalarSolution (q x) s v t := by
  let P := fun x ↦ jacobiMatrix ∘ q x
  have hP : Continuous (Function.uncurry P) := continuous_jacobiMatrix.comp hq
  have hPx (x : X) : Continuous (P x) := hP.comp (continuous_const.prodMk continuous_id)
  let a := min s t
  let b := max s t
  have hs : s ∈ Icc a b := ⟨min_le_left _ _, le_max_left _ _⟩
  have ht : t ∈ Icc a b := ⟨min_le_right _ _, le_max_right _ _⟩
  apply continuous_iff_continuousAt.mpr
  intro x
  have hc : Continuous (fun y ↦ ∫ u in a..b, ‖P y u - P x u‖) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous
      (f := fun y u ↦ ‖P y u - P x u‖)
      (hP.sub ((hPx x).comp continuous_snd)).norm continuous_const
  have hl : Tendsto (fun y ↦ ∫ u in a..b, ‖P y u - P x u‖) (𝓝 x) (𝓝 0) := by
    simpa using hc.tendsto x
  have h := (tendstoUniformlyOn_propagator (hPx x).integrableOn_Icc
    (Q := P) (Eventually.of_forall fun y ↦ (hPx y).integrableOn_Icc) hl).tendsto_at
      (show (t,s) ∈ Icc a b ×ˢ Icc a b from ⟨ht,hs⟩)
  have hev : Continuous (fun T : ℝ × ℝ →L[ℝ] ℝ × ℝ ↦ (T v).1) := by fun_prop
  exact (hev.tendsto _).comp h

theorem isOpen_scalarConjugate (hq : Continuous (Function.uncurry q)) :
    IsOpen {x | ∃ s, ScalarConjugate (q x) s} :=
  scalar_conjugate_open
    (fun x s ↦ fundamental_of_continuous
      (q := q x) (hq.comp (continuous_const.prodMk continuous_id)) s)
    (fun s t ↦ continuous_scalarSolution hq s (0,1) t)

end Grassmannian
