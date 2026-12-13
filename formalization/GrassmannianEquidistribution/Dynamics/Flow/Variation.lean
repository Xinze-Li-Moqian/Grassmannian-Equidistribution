module

public import GrassmannianEquidistribution.Dynamics.Flow.SmoothMotion
import TauCeti.Analysis.Calculus.FDeriv.Equiv
import TauCeti.Analysis.Calculus.SecondDerivative

/-!
# The two variational equations

We work in one fixed chart on the target for a neighborhood of a time t.
The time slice at t need not be the identity, and there is no common
chart assumption for the entire orbit.
-/

public section

open Filter Set TopologicalSpace
open scoped ContDiff Topology

namespace GrassmannianEquidistribution.Microlocal.SmoothMotion

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {I : Opens ℝ} {U Ω : Opens E} {X : E → E}
  (m : SmoothMotion I U Ω X) {t : ℝ} {x : E}

set_option maxHeartbeats 540000 in
/-- Differentiate ∂ₜ F = X ∘ F in space and commute the two derivatives. -/
theorem forward_variation (ht : t ∈ I) (hx : x ∈ U)
    (hX : DifferentiableAt ℝ X (m.e t x)) :
    HasDerivAt (fun s ↦ fderiv ℝ (m.e s) x)
      ((fderiv ℝ X (m.e t x)).comp (fderiv ℝ (m.e t) x)) t := by
  let F := fun p : ℝ × E ↦ m.e p.1 p.2
  let L := ContinuousLinearMap.inr ℝ ℝ E
  let v : ℝ × E := (1, 0)
  have hF {s : ℝ} {z : E} (hs : s ∈ I) (hz : z ∈ U) :
      ContDiffAt ℝ ∞ F (s, z) :=
    m.joint.contDiffAt ((I.isOpen.prod U.isOpen).mem_nhds ⟨hs, hz⟩)
  have htime (s : ℝ) (z : E) : HasDerivAt (fun r ↦ (r, z)) v s :=
    ((hasFDerivAt_id (𝕜 := ℝ) s).prodMk (hasFDerivAt_const z s)).hasDerivAt
  have hspace : HasFDerivAt (fun z ↦ (t, z)) L x :=
    (hasFDerivAt_const t x).prodMk (hasFDerivAt_id x)
  have he : (fun z ↦ fderiv ℝ F (t, z) v) =ᶠ[𝓝 x] X ∘ (m.e t) := by
    filter_upwards [U.isOpen.mem_nhds hx] with z hz
    have h := ((hF ht hz).differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt t
      (htime t z)
    exact h.unique (m.ode t ht z hz)
  have hS : ((fderiv ℝ (fderiv ℝ F) (t, x)).flip v).comp L =
      (fderiv ℝ X (m.e t x)).comp (fderiv ℝ (m.e t) x) := by
    have h₁ := ((hF ht hx).hasFDerivAt_fderiv_apply (by simp) v).comp x hspace
    have h₂ := hX.hasFDerivAt.comp x
      (((m.smooth t).contDiffAt ((m.e t).open_source.mem_nhds (m.source t hx))).differentiableAt
        (by simp)).hasFDerivAt
    exact h₁.unique (he.hasFDerivAt_iff.mpr h₂)
  have hsymm : (fderiv ℝ (fderiv ℝ F) (t, x)) v =
      (fderiv ℝ (fderiv ℝ F) (t, x)).flip v := by
    apply ContinuousLinearMap.ext
    intro w
    exact ((hF ht hx).isSymmSndFDerivAt (by simp)).eq v w
  have h := (((hF ht hx).hasFDerivAt_fderiv (by simp)).comp_hasDerivAt t (htime t x)).clm_comp
    (hasDerivAt_const t L)
  rw [ContinuousLinearMap.comp_zero, add_zero, hsymm, hS] at h
  refine h.congr_of_eventuallyEq ?_
  filter_upwards [I.isOpen.mem_nhds ht] with s hs
  have hsx : HasFDerivAt (m.e s) ((fderiv ℝ F (s, x)).comp L) x :=
    ((hF hs hx).differentiableAt (by simp)).hasFDerivAt.comp x
      ((hasFDerivAt_const s x).prodMk (hasFDerivAt_id x))
  exact hsx.fderiv

/-- The inverse linearization has the negative sign and the opposite
order of composition from the forward variational equation. -/
theorem inverse_variation (ht : t ∈ I) (hx : x ∈ U)
    (hX : DifferentiableAt ℝ X (m.e t x)) :
    HasDerivAt (fun s ↦ fderiv ℝ (m.e s).symm (m.e s x))
      (-(fderiv ℝ (m.e t).symm (m.e t x)).comp (fderiv ℝ X (m.e t x))) t := by
  let A := fun s ↦ fderiv ℝ (m.e s).symm (m.e s x)
  let B := fun s ↦ fderiv ℝ (m.e s) x
  have hd (s : ℝ) : DifferentiableAt ℝ (m.e s) x :=
    ((m.smooth s).contDiffAt ((m.e s).open_source.mem_nhds
      (m.source s hx))).differentiableAt (by simp)
  have hi (s : ℝ) : DifferentiableAt ℝ (m.e s).symm (m.e s x) :=
    ((m.inverse s).contDiffAt ((m.e s).open_target.mem_nhds
      ((m.e s).map_source (m.source s hx)))).differentiableAt (by simp)
  have hA : DifferentiableAt ℝ A t := by
    have h := (m.smooth_inverse_derivative (m.image t ht x hx)).differentiableAt (by simp)
    have hc := h.comp t (differentiableAt_id.prodMk (m.ode t ht x hx).differentiableAt)
    exact hc
  have hab : (fun s ↦ (A s).comp (B s)) = fun _ ↦ ContinuousLinearMap.id ℝ E :=
    funext fun s ↦ (m.e s).fderiv_symm_comp_fderiv_of_mem_source (m.source s hx) (hd s) (hi s)
  have hba (w : E) : B t (A t w) = w :=
    (m.e t).fderiv_apply_fderiv_symm_apply_of_mem_source (m.source t hx) (hd t) (hi t) w
  have h := hA.hasDerivAt.clm_comp (m.forward_variation ht hx hX)
  change HasDerivAt (fun s ↦ (A s).comp (B s))
    ((deriv A t).comp (B t) + (A t).comp ((fderiv ℝ X (m.e t x)).comp (B t))) t at h
  rw [hab] at h
  have he := h.unique (hasDerivAt_const t _)
  have hder : deriv A t = -(A t).comp (fderiv ℝ X (m.e t x)) := by
    apply ContinuousLinearMap.ext
    intro w
    have he' := DFunLike.congr_fun he (A t w)
    change deriv A t (B t (A t w)) + A t (fderiv ℝ X (m.e t x) (B t (A t w))) = 0 at he'
    rw [hba] at he'
    exact eq_neg_of_add_eq_zero_left he'
  exact hder ▸ hA.hasDerivAt

end GrassmannianEquidistribution.Microlocal.SmoothMotion
