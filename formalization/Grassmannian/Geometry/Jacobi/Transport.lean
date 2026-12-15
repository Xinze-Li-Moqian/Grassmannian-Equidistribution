module
public import Grassmannian.Geometry.Jacobi.ThreeTimes

/-!
# A field identity before any distribution is differentiated

Use the moving frame at the fixed time s. In its first two directions
the pulled-back vertical field has coefficients (A,B), with data (1,0)
and (0,1) for the two scalar solutions. A fixed bump and distribution
give an additive functional on pairs of coefficients, by applying the
corresponding vector field before pairing. The action is tested on just
three fields with smooth positive multipliers.
-/

@[expose] public noncomputable section
open Filter Set
open scoped Topology ContDiff
namespace Grassmannian

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {k a b : X → ℝ → ℝ} {s : ℝ} {z : X}

def verticalCoeffs (a b : X → ℝ → ℝ) (t : ℝ) (f : X → ℝ) : X → ℝ × ℝ :=
  fun x ↦ (f x * a x t, f x * b x t)

/-- Pairing the smooth field identity with any additive functional already
contradicts strict positivity at three times on one common open set. -/
theorem field_obstruction (h : ∀ x, Fundamental (k x) s (a x) (b x))
    (ha : ∀ t, ContDiff ℝ ∞ (fun x ↦ a x t)) (hb : ∀ t, ContDiff ℝ ∞ (fun x ↦ b x t))
    (hc : ScalarConjugate (k z) s) :
    ∃ l r, s < l ∧ l < r ∧ ∃ U ∈ 𝓝 z, ∀ L : (X → ℝ × ℝ) → ℝ,
      L 0 = 0 →
      (∀ F G, ContDiff ℝ ∞ F → ContDiff ℝ ∞ G → L (F + G) = L F + L G) →
      (∀ t ∈ ({s,l,r} : Set ℝ), ∀ f : X → ℝ, ContDiff ℝ ∞ f →
        (∀ x ∈ U, 0 < f x) → 0 < L (verticalCoeffs a b t f)) → False := by
  obtain ⟨l,r,hsl,hlr,h₁,h₂,h₃,h₄⟩ := (h z).three_times hc
  let p := fun x ↦ a x l * b x r - b x l * a x r
  let q := fun x ↦ -b x r
  let u := fun x ↦ b x l
  have hp : ContDiff ℝ ∞ p := ((ha l).mul (hb r)).sub ((hb l).mul (ha r))
  have hq : ContDiff ℝ ∞ q := (hb r).neg
  let U := {x | 0 < p x ∧ 0 < q x ∧ 0 < u x}
  have hU : U ∈ 𝓝 z :=
    (hp.continuous.continuousAt.eventually (lt_mem_nhds (jacobi_positive h₁ h₂ h₃ h₄))).and
    ((hq.continuous.continuousAt.eventually (lt_mem_nhds (neg_pos.mpr h₄))).and
      ((hb l).continuous.continuousAt.eventually (lt_mem_nhds h₂)))
  refine ⟨l,r,hsl,hlr,U,hU,?_⟩
  intro L hzero hadd hs
  have sm (t : ℝ) (f : X → ℝ) (hf : ContDiff ℝ ∞ f) :
      ContDiff ℝ ∞ (verticalCoeffs a b t f) :=
    (hf.mul (ha t)).prodMk (hf.mul (hb t))
  have hid : verticalCoeffs a b s p + verticalCoeffs a b l q + verticalCoeffs a b r u = 0 := by
    funext x
    apply Prod.ext <;> simp [verticalCoeffs, p, q, u, (h x).A₀, (h x).B₀] <;> ring
  have hpos := add_pos (add_pos (hs s (by simp) p hp (fun _ hx ↦ hx.1))
    (hs l (by simp) q hq (fun _ hx ↦ hx.2.1))) (hs r (by simp) u (hb l) (fun _ hx ↦ hx.2.2))
  have h₅ := sm s p hp
  have h₆ := sm l q hq
  rw [← hadd _ _ h₅ h₆, ← hadd (verticalCoeffs a b s p + verticalCoeffs a b l q) _ (h₅.add h₆) (sm r u (hb l)), hid, hzero] at hpos
  exact lt_irrefl _ hpos

end Grassmannian
