-- Ported from formalization/GrassmannianEquidistribution/Analysis/ODE/PicardInverse.lean (last changed d40ad8a47, sha256 cd9fb8dd2197f6706902d717ef84afbbd09944d36e0255d59f6c3de1a31a21f6).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.ODE.PathSeries
import TauCeti.Analysis.Analytic.Inverse

/-!
# Analytic inversion of the Picard equation

The path variable w satisfies w = a + t • P(w). Subtract P(w₀) in
the residual and restore it on the right. The full derivative of this
centered change of variables is the identity at (0,w₀).
-/

@[expose] public section

noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

theorem analytic_inverse_scaled {P : E → E} {x : E} (hp : AnalyticAt ℝ P x) :
    ∃ G : ℝ × E → E, AnalyticAt ℝ G (0, x) ∧
      ∀ᶠ q : ℝ × E in 𝓝 (0, x), G (q.1, q.2 - q.1 • P q.2) = q.2 := by
  let H := fun q : ℝ × E ↦ P q.2 - P x
  let J := fun q : ℝ × E ↦ (q.1, q.2 - q.1 • H q)
  let R := fun q : ℝ × E ↦ (q.1, q.2 + q.1 • P x)
  have ha : AnalyticAt ℝ H (0, x) :=
    (hp.comp (f := fun p : ℝ × E ↦ p.2) analyticAt_snd).sub analyticAt_const
  have hj : AnalyticAt ℝ J (0, x) := analyticAt_fst.prod
    (analyticAt_snd.sub (analyticAt_fst.smul ha))
  have hr : AnalyticAt ℝ R (0, x) := analyticAt_fst.prod
    (analyticAt_snd.add (analyticAt_fst.smul analyticAt_const))
  have hd : fderiv ℝ J (0, x) = ContinuousLinearEquiv.refl ℝ (ℝ × E) := by
    let a := ContinuousLinearMap.fst ℝ ℝ E
    let b := ContinuousLinearMap.snd ℝ ℝ E
    have h := a.hasFDerivAt.prodMk (b.hasFDerivAt.sub
      (a.hasFDerivAt.smul ha.differentiableAt.hasFDerivAt))
    change fderiv ℝ (fun p ↦ (a p, b p - a p • H p)) (0, x) = _
    refine h.fderiv.trans ?_
    apply ContinuousLinearMap.ext
    intro y
    simp [H, a, b]
  obtain ⟨e, he, hz, _, _, hi⟩ := hj.exists_openPartialHomeomorph
    (L := ContinuousLinearEquiv.refl ℝ (ℝ × E)) hd univ_mem
  have h₀ : R (0, x) = e (0, x) := by simp [R, he, J]
  refine ⟨fun q ↦ (e.symm (R q)).2, ?_, ?_⟩
  · exact analyticAt_snd.comp ((hi _ (e.map_source hz)).comp_of_eq hr h₀)
  · filter_upwards [e.open_source.mem_nhds hz] with q hq
    have hrq : R (q.1, q.2 - q.1 • P q.2) = e q := by
      simp only [he, R, J, H, Prod.mk.injEq, true_and]
      module
    rw [hrq, e.left_inv hq]

/-- Integrate the vector field along a continuous path, totalizing the
composition outside the open set where it is continuous. -/
def picardIntegral (X : E → E) (w : C(Icc (0 : ℝ) 1, E)) : C(Icc (0 : ℝ) 1, E) :=
  ContinuousMap.unitIntervalIntegral (ContinuousMap.mkD (fun u ↦ X (w u)) 0)

/-- Recover the endpoint of any small Picard solution by an analytic
function of the signed time step and the initial value. -/
theorem analytic_picard_endpoint {X : E → E} {x : E} (hX : AnalyticAt ℝ X x) :
    ∃ F : ℝ × E → E, AnalyticAt ℝ F (0, x) ∧
      ∀ᶠ q : ℝ × C(Icc (0 : ℝ) 1, E) in 𝓝 (0, ContinuousMap.const _ x),
        ∀ y, q.2 - q.1 • picardIntegral X q.2 = ContinuousMap.const _ y →
          F (q.1, y) = q.2 ⟨1, zero_le_one, le_rfl⟩ := by
  let I := Icc (0 : ℝ) 1
  have hP : AnalyticAt ℝ (picardIntegral X) (ContinuousMap.const I x) := by
    let J : C(Icc (0 : ℝ) 1, E) →L[ℝ] C(Icc (0 : ℝ) 1, E) := ContinuousMap.unitIntervalIntegral
    have h := (J.analyticAt _).comp (analyticAt_path_comp hX I)
    exact h
  obtain ⟨G, ha, he⟩ := analytic_inverse_scaled hP
  let P : E →L[ℝ] C(Icc (0 : ℝ) 1, E) := ContinuousLinearMap.const ℝ _
  let L : C(Icc (0 : ℝ) 1, E) →L[ℝ] E := ContinuousMap.evalCLM ℝ ⟨1, zero_le_one, le_rfl⟩
  refine ⟨fun q ↦ L (G (q.1, P q.2)), ?_, ?_⟩
  · have h : AnalyticAt ℝ (fun q : ℝ × E ↦ (q.1, P q.2)) (0, x) :=
      analyticAt_fst.prod ((P.analyticAt _).comp analyticAt_snd)
    exact (L.analyticAt _).comp (ha.comp_of_eq h rfl)
  · filter_upwards [he] with q hq
    intro y hy
    rw [hy] at hq
    change L (G (q.1, ContinuousMap.const _ y)) = _
    rw [hq]
    rfl

end GrassmannianEquidistribution.Microlocal
