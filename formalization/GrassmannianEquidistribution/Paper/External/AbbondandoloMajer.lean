module

public import GrassmannianEquidistribution.Dynamics.Flow.Saddle

/-! # The planar case of Abbondandolo–Majer, Theorem 3.1

We use the supremum norm and the two coordinate axes. In the diagonal
coordinates the stable restriction and the inverse unstable restriction
have norms |a| and 1 / |b|, both less than one. Thus this is the adapted
norm in equation (2) of the paper.
-/

@[expose] public noncomputable section

open Set Filter Metric
open scoped Topology ContDiff

namespace GrassmannianEquidistribution

local notation "P" => ℝ × ℝ

/-- Equation (2) on the coordinate splitting. The inverse bound is
written on the image of each vector of the unstable axis. -/
def AdaptedAxes (F : P → P) : Prop :=
  (∀ v : P, ‖v‖ = max ‖(v.1,(0 : ℝ))‖ ‖((0 : ℝ),v.2)‖) ∧
    ∃ k : ℝ, 0 < k ∧ k < 1 ∧ ∀ x : ℝ,
      ‖fderiv ℝ F 0 (x,0)‖ ≤ k * |x| ∧ |x| ≤ k * ‖fderiv ℝ F 0 (0,x)‖

theorem DiagonalSaddle.adapted {F : P → P} (hs : DiagonalSaddle F) : AdaptedAxes F := by
  obtain ⟨a,b,ha,ha',hb,hd⟩ := hs
  have hp : 0 < |b| := zero_lt_one.trans hb
  refine ⟨fun v ↦ ?_, max |a| |b|⁻¹,lt_max_of_lt_left ha,
    max_lt ha' (inv_lt_one_of_one_lt₀ hb),fun x ↦ ?_⟩
  · simp [Prod.norm_def]
  · rw [hd,hd]
    simp only [mul_zero,Prod.norm_def,Real.norm_eq_abs,abs_mul,abs_zero,
      max_eq_left (mul_nonneg (abs_nonneg a) (abs_nonneg x)),
      max_eq_right (mul_nonneg (abs_nonneg b) (abs_nonneg x))]
    refine ⟨mul_le_mul_of_nonneg_right (le_max_left ..) (abs_nonneg _),?_⟩
    calc
      |x| = |b|⁻¹ * (|b| * |x|) := (inv_mul_cancel_left₀ hp.ne' _).symm
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_right ..)
        (mul_nonneg hp.le (abs_nonneg _))

/-- Only the germ of the graph needs to be analytic in the application.
The set equality records the full closed-ball trapping condition. -/
def StableGraph (F : P → P) (r : ℝ) (w : ℝ → ℝ) : Prop :=
  w 0 = 0 ∧ AnalyticAt ℝ w 0 ∧ deriv w 0 = 0 ∧
  ∀ y : P, y ∈ trappedStable F r ↔ |y.1| ≤ r ∧ y.2 = w y.1

/-- Theorem 3.1 for analytic local diffeomorphisms of the plane with
the eigenspaces as axes. The domain is specified independently of the
total Lean functions representing the partial homeomorphism. -/
def External.AbbondandoloMajer : Prop :=
  ∀ (f : OpenPartialHomeomorph P P) (U : Set P), IsOpen U → 0 ∈ U → U ⊆ f.source →
    AnalyticOnNhd ℝ f U → AnalyticOnNhd ℝ f.symm (f '' U) → f 0 = 0 →
    DiagonalSaddle f → AdaptedAxes f → ∀ᶠ r in 𝓝[>] (0 : ℝ), ∃ w, StableGraph f r w

/-- From the derivative and analyticity at the marked point to the actual
diffeomorphism hypothesis in the stable manifold theorem. -/
theorem stableGraph_of_saddle (ham : External.AbbondandoloMajer)
    {F : P → P} (h : AnalyticAt ℝ F 0) (h0 : F 0 = 0) (hs : DiagonalSaddle F) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∃ w, StableGraph F r w := by
  obtain ⟨L,hL⟩ := hs.derivEquiv h
  have hf : ContDiffAt ℝ ω F 0 := h.contDiffAt
  have hn : (ω : ℕ∞ω) ≠ 0 := by simp
  let f := hf.toOpenPartialHomeomorph F hL hn
  have hm : (0 : P) ∈ f.source := hf.mem_toOpenPartialHomeomorph_source hL hn
  have hi : AnalyticAt ℝ f.symm (F 0) := (hf.to_localInverse hL hn).analyticAt
  obtain ⟨U,hu,ho,hz⟩ := _root_.mem_nhds_iff.mp
    (inter_mem (f.open_source.mem_nhds hm) (inter_mem h.eventually_analyticAt
      (h.continuousAt.eventually hi.eventually_analyticAt)))
  refine ham f U ho hz (fun _ hy ↦ (hu hy).1) (fun _ hy ↦ (hu hy).2.1) ?_ h0 hs hs.adapted
  rintro _ ⟨y,hy,rfl⟩
  exact (hu hy).2.2

end GrassmannianEquidistribution
