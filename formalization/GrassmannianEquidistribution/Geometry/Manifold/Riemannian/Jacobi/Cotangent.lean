module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.IndexForm.Scalar

/-!
# Cotangent transport and the sign of the vertical component
-/

public section

open Filter Set MeasureTheory
open scoped Topology RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- A nonzero covector cannot annihilate an entire frame. -/
theorem transverse_ne_zero {X H V ξ : E}
    (hf : Submodule.span ℝ ({X, H, V} : Set E) = ⊤)
    (hξ : ξ ≠ 0) (hx : ⟪X, ξ⟫ = 0) (hv : ⟪V, ξ⟫ = 0) : ⟪H, ξ⟫ ≠ 0 := by
  intro hh
  have hle : Submodule.span ℝ ({X, H, V} : Set E) ≤ (innerSL ℝ ξ).ker := by
    apply Submodule.span_le.mpr
    intro y hy
    change ⟪ξ, y⟫ = 0
    rw [real_inner_comm]
    rcases hy with rfl | rfl | rfl
    · exact hx
    · exact hh
    · exact hv
  rw [hf] at hle
  have hxx : ⟪ξ, ξ⟫ = 0 := hle (Submodule.mem_top : ξ ∈ (⊤ : Submodule ℝ E))
  exact hξ (inner_self_eq_zero.mp hxx)

/-- Local form of the strict sign argument. Only a short, two-sided piece
of the transport is needed to rule out a zero at the initial point. -/
theorem strict_vertical_of_transport {X H V ξ : E} {j : ℝ → ℝ}
    (hf : Submodule.span ℝ ({X, H, V} : Set E) = ⊤)
    (hξ : ξ ≠ 0) (hx : ⟪X, ξ⟫ = 0)
    (hj : j 0 = ⟪V, ξ⟫) (hd : HasDerivAt j (-⟪H, ξ⟫) 0)
    (hn : ∀ᶠ t in 𝓝 0, 0 ≤ j t) :
    0 < ⟪V, ξ⟫ := by
  refine lt_of_le_of_ne (hj ▸ hn.self_of_nhds) fun he ↦ ?_
  have hmin : IsLocalMin j 0 := hn.mono fun _ h ↦ by simpa only [hj, ← he] using h
  exact (neg_ne_zero.mpr (transverse_ne_zero hf hξ hx he.symm))
    (hd.deriv.symm.trans hmin.deriv_eq_zero)

/-- The two bracket identities in scalar form along a transported covector.
The functions X, H, V and η may be represented in different charts at
different times. The pairings are functions on the parameter line. -/
structure JacobiTransport (K : ℝ → ℝ) (X H V η : ℝ → E) : Prop where
  frame : ∀ t, Submodule.span ℝ ({X t, H t, V t} : Set E) = ⊤
  vertical : ∀ t, HasDerivAt (fun s ↦ ⟪V s, η s⟫) (-⟪H t, η t⟫) t
  transverse : ∀ t, HasDerivAt (fun s ↦ ⟪H s, η s⟫) (K t * ⟪V t, η t⟫) t

namespace JacobiTransport

variable {K b : ℝ → ℝ} {X H V η : ℝ → E}

theorem positive (h : JacobiTransport K X H V η)
    (hne : ∀ t, η t ≠ 0) (hx : ∀ t, ⟪X t, η t⟫ = 0)
    (hn : ∀ t, 0 ≤ ⟪V t, η t⟫) (t : ℝ) :
    0 < ⟪V t, η t⟫ := by
  refine positive_of_nonnegative_cauchy (j := fun s ↦ ⟪V s, η s⟫) hn (fun s hs ↦ ?_) t
  rw [(h.vertical s).deriv]
  exact neg_ne_zero.mpr (transverse_ne_zero (h.frame s) (hne s) (hx s) hs)

/-- The frame equations yield the scalar Jacobi equation with curvature K. -/
theorem scalar (h : JacobiTransport K X H V η) (hK : Continuous K) :
    ContDiff ℝ 2 (fun t ↦ ⟪V t, η t⟫) ∧
    ∀ t, deriv (deriv (fun s ↦ ⟪V s, η s⟫)) t = -K t * ⟪V t, η t⟫ := by
  let j := fun t ↦ ⟪V t, η t⟫
  have hj : Differentiable ℝ j := fun t ↦ (h.vertical t).differentiableAt
  have hd : deriv j = fun t ↦ -⟪H t, η t⟫ := funext fun t ↦ (h.vertical t).deriv
  have hdd (t : ℝ) : HasDerivAt (deriv j) (-K t * j t) t := by
    rw [hd, neg_mul]
    exact (h.transverse t).neg
  have he : deriv (deriv j) = fun t ↦ -K t * j t := funext fun t ↦ (hdd t).deriv
  refine ⟨?_, fun t ↦ congrFun he t⟩
  refine (contDiff_succ_iff_deriv (n := 1)).mpr ⟨hj, by simp, contDiff_one_iff_deriv.mpr
    ⟨fun t ↦ (hdd t).differentiableAt, ?_⟩⟩
  rw [he]
  exact hK.neg.mul hj.continuous

/-- Negative index excludes any such orbit of nonzero characteristic
covectors with nonnegative vertical component. -/
theorem impossible (h : JacobiTransport K X H V η) (hK : Continuous K)
    (hne : ∀ t, η t ≠ 0) (hx : ∀ t, ⟪X t, η t⟫ = 0)
    (hn : ∀ t, 0 ≤ ⟪V t, η t⟫) (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b)
    (hneg : (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) < 0) : False := by
  obtain ⟨hj, heq⟩ := h.scalar hK
  rw [index_eq_of_positive_jacobi hj (h.positive hne hx hn) heq hb hs] at hneg
  exact hneg.not_ge (integral_nonneg fun _ ↦ mul_nonneg (sq_nonneg _) (sq_nonneg _))

end JacobiTransport

end GrassmannianEquidistribution.Microlocal
