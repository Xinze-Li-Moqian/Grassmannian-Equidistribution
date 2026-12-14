-- Ported from formalization/GrassmannianEquidistribution/Analysis/Calculus/FlatJet.lean (last changed 7f9e95840c, sha256 ff75a6d5bb52e590df933eed73f9de3510b945b1d2b43aa888d5b9a6101e8f70).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic.NormNum

/-! # Value and derivative estimates for a vanishing third jet -/

@[expose] public section

open Asymptotics Filter Metric Set
open scoped Topology ContDiff

namespace GrassmannianEquidistribution

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- In the recursive Fréchet-derivative convention. -/
def FlatJetThree (f : E → F) : Prop :=
  f 0 = 0 ∧ fderiv ℝ f 0 = 0 ∧ fderiv ℝ (fderiv ℝ f) 0 = 0 ∧
  fderiv ℝ (fderiv ℝ (fderiv ℝ f)) 0 = 0

theorem littleO_of_littleO_deriv {f : E → F} {n : ℕ} (hf : f 0 = 0)
    (hd : ∀ᶠ x in 𝓝 0, DifferentiableAt ℝ f x)
    (h : fderiv ℝ f =o[𝓝 0] fun x ↦ ‖x‖^n) :
    f =o[𝓝 0] fun x ↦ ‖x‖^(n+1) := by
  obtain ⟨r,hr,hb⟩ := Metric.eventually_nhds_iff.mp hd
  have hs : 𝓝[ball (0 : E) r] 0 = 𝓝 0 := nhdsWithin_eq_nhds.mpr (ball_mem_nhds _ hr)
  have h' := (convex_ball (0 : E) r).isLittleO_pow_succ (n := n) (mem_ball_self hr)
    (f := f) (f' := fderiv ℝ f) (fun x hx ↦
      (hb (mem_ball.mp hx)).hasFDerivAt.hasFDerivWithinAt) (by simpa [hs] using h)
  simpa only [hf,sub_zero,hs] using h'

theorem FlatJetThree.estimates {f : E → F} (h : FlatJetThree f)
    (hd : ∀ᶠ x in 𝓝 0, ContDiffAt ℝ 3 f x) :
    (f =o[𝓝 0] fun x ↦ ‖x‖^3) ∧
    (fderiv ℝ f =o[𝓝 0] fun x ↦ ‖x‖^2) := by
  have h₂ : fderiv ℝ (fderiv ℝ f) =o[𝓝 0] fun x ↦ ‖x‖^1 := by
    have h₀ := ((hd.self_of_nhds.fderiv_right (m := 2) (by norm_num)).fderiv_right
      (m := 1) (by norm_num)).differentiableAt one_ne_zero
    have he := hasFDerivAt_iff_isLittleO_nhds_zero.mp h₀.hasFDerivAt
    simpa [h.2.2.2,h.2.2.1] using he.norm_right
  have h₁ := littleO_of_littleO_deriv h.2.1
    (hd.mono fun _ hx ↦ (hx.fderiv_right (m := 2) (by norm_num)).differentiableAt
      (by norm_num)) h₂
  exact ⟨littleO_of_littleO_deriv h.1
    (hd.mono fun _ hx ↦ hx.differentiableAt (by norm_num)) h₁,h₁⟩

end GrassmannianEquidistribution

