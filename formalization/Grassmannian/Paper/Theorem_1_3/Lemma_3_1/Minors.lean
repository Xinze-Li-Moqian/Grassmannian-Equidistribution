module

public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.JacobiProbe
import Grassmannian.Geometry.IndexForm.Scalar
import Grassmannian.Analysis.Fourier.Tests.Bump

/-! Choose two probes only at the point of interest. Their three minors
satisfy the relation everywhere, even where the probes are dependent. -/

@[expose] public noncomputable section

open Grassmannian.Surface MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Transport

private theorem dependent {K f h w : ℝ → ℝ} (hk : Continuous K)
    (hf : Grassmannian.Jacobi K f) (hh : Grassmannian.Jacobi K h)
    (hw : Grassmannian.Jacobi K w) (s l r : ℝ) :
    (f l * h r - h l * f r) * w s +
    (f r * h s - h r * f s) * w l +
    (f s * h l - h s * f l) * w r = 0 := by
  have H := fundamental_of_continuous hk s
  rw [H.eval hf l, H.eval hf r, H.eval hh l, H.eval hh r, H.eval hw l, H.eval hw r]
  ring

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

variable (g : Grassmannian.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g

private theorem probe (z : S) {u : ℝ → ℝ} (hu : Grassmannian.Jacobi (q g z) u) :
    ∃ f, Test g o f ∧ ∀ t, Y g o t f z = u t := by
  obtain ⟨f, hf, hf₀, hf₁⟩ := prescribe g o z (u 0) (deriv u 0)
  have H := fundamental_of_continuous (continuous_q g z) 0
  refine ⟨f, hf, fun t ↦ ?_⟩
  exact (H.eval (hf.jacobi g o z) t).trans (by rw [hf₀, hf₁]; exact (H.eval hu t).symm)

/-- The coefficients are global smooth nonnegative tests supported in any
prescribed neighbourhood. No system of charts varying in time is needed. -/
theorem relation (z : S) {U : Set S} (hU : U ∈ 𝓝 z)
    {b : ℝ → ℝ} (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b)
    (hn : Grassmannian.SmoothMetric.normalIndex g z b < 0) :
    let Good := fun a : S → ℝ ↦ Test g o a ∧ (∀ x, 0 ≤ a x) ∧ 0 < a z ∧ tsupport a ⊆ U
    ∃ s l r : ℝ, ∃ a b c, Good a ∧ Good b ∧ Good c ∧
      ∀ F : S → ℝ, Test g o F → ∀ x,
        a x * Y g o s F x + b x * Y g o l F x + c x * Y g o r F x = 0 := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro Good
  obtain ⟨s, hc⟩ := Microlocal.scalarReturn (continuous_q g z) hb hs hn
  have H := fundamental_of_continuous (continuous_q g z) s
  obtain ⟨l, r, -, -, ha, hb₁, hd₁, he⟩ := H.three_times hc
  obtain ⟨f, hf, ef⟩ := probe g o z H.left
  obtain ⟨h, hh, eh⟩ := probe g o z H.right
  let D := fun i j x ↦ Y g o i f x * Y g o j h x - Y g o i h x * Y g o j f x
  have hd (i j) : Test g o (D i j) :=
    Test.minus g o ((hf.transported g o i).prod g o (hh.transported g o j))
      ((hh.transported g o i).prod g o (hf.transported g o j))
  have pos : 0 < D l r z ∧ 0 < D r s z ∧ 0 < D s l z := by
    simp only [D, ef, eh, H.A₀, H.B₀, mul_one, mul_zero, zero_mul, one_mul, sub_zero, zero_sub]
    exact ⟨jacobi_positive ha hb₁ hd₁ he, neg_pos.mpr he, hb₁⟩
  have near (i j) (hij : 0 < D i j z) := ((hd i j).cont g o).continuousAt.eventually
    (lt_mem_nhds hij)
  obtain ⟨ψ, hψ, hsub, hp, hz⟩ := exists_direction_bump o
    (inter_mem hU (inter_mem (near _ _ pos.1) (inter_mem (near _ _ pos.2.1) (near _ _ pos.2.2))))
  have good (i j) (p : 0 < D i j z) (q : ∀ x ∈ tsupport ψ, 0 < D i j x) :
      Good (fun x ↦ D i j x * ψ x) := by
    refine ⟨(hd i j).prod g o hψ, fun x ↦ ?_, by simpa [hz] using p,
      tsupport_mul_subset_right.trans (hsub.trans inter_subset_left)⟩
    by_cases hx : x ∈ tsupport ψ
    · exact mul_nonneg (q x hx).le (hp x)
    · simp [image_eq_zero_of_notMem_tsupport hx]
  refine ⟨s,l,r,_,_,_,good _ _ pos.1 (fun _ hx ↦ (hsub hx).2.1),
    good _ _ pos.2.1 (fun _ hx ↦ (hsub hx).2.2.1),
    good _ _ pos.2.2 (fun _ hx ↦ (hsub hx).2.2.2), fun F hF x ↦ ?_⟩
  have hd' : D l r x * Y g o s F x + D r s x * Y g o l F x + D s l x * Y g o r F x = 0 :=
    dependent (continuous_q g x) (hf.jacobi g o x) (hh.jacobi g o x) (hF.jacobi g o x) s l r
  linear_combination ψ x * hd'

end Grassmannian.Surfaces.Transport
