module

public import Grassmannian.Analysis.Fourier.Projection
public import Grassmannian.Analysis.Fourier.Tests.Functional

@[expose] public noncomputable section

open Set MeasureTheory Filter Real Bundle
open scoped ContDiff Manifold Topology Interval
open Grassmannian Surface

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

local notation "S" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Θ" => AddCircle (2 * π)

/-- Convergence of chart jets suffices for a distributional Fourier expansion.
The atTop filter on finite subsets of the integers has a countable basis. -/
theorem hasSum_dualMode_of_jets [CompactSpace M] {u : (S → ℂ) → ℂ}
    (hu : IsDistribution o u) {f : S → ℂ} (hf : SmoothTest o f)
    (hlim : ∀ (c : AngularFrame o ∞) (K : Set ℰ), IsCompact K → K ⊆ c.target ι →
      ∀ j : ℕ, TendstoUniformlyOn
        (fun s : Finset ℤ ↦ iteratedFDeriv ℝ j
          ((fun z ↦ ∑ k ∈ s, dualMode o k f z) ∘ (c.chart ι).symm))
        (iteratedFDeriv ℝ j (f ∘ (c.chart ι).symm)) atTop K) :
    HasSum (fun k : ℤ ↦ u (dualMode o k f)) (u f) := by
  classical
  let P (s : Finset ℤ) (z : S) := ∑ k ∈ s, dualMode o k f z
  have h0 : SmoothTest o (fun _ ↦ 0) := fun _ _ _ ↦ contDiffAt_const
  have hP (s : Finset ℤ) : SmoothTest o (P s) ∧
      u (P s) = ∑ k ∈ s, u (dualMode o k f) := by
    induction s using Finset.induction_on with
    | empty =>
      have hu0 := hu.2.1 0 _ hf
      simp only [zero_mul] at hu0
      simpa [P] using And.intro h0 hu0
    | @insert k s hk ih =>
      have he : P (insert k s) = fun z ↦ dualMode o k f z + P s z :=
        funext fun _ ↦ Finset.sum_insert hk
      rw [he, Finset.sum_insert hk, hu.1 _ _ (smooth_dualMode hf k) ih.1, ih.2]
      exact ⟨(smooth_dualMode hf k).add ih.1, rfl⟩
  apply tendsto_iff_seq_tendsto.mpr
  intro σ hσ
  let ψ := fun n z ↦ P (σ n) z - f z
  have hψ : ∀ n, SmoothTest o (ψ n) :=
    fun n z c hz ↦ ((hP (σ n)).1 z c hz).sub (hf z c hz)
  have hc : ∀ (c : AngularFrame o ∞) (K : Set ℰ), IsCompact K → K ⊆ c.target ι →
      ∀ j : ℕ, TendstoUniformlyOn
        (fun n ↦ iteratedFDeriv ℝ j (ψ n ∘ (c.chart ι).symm)) 0 atTop K := by
    intro c K hK hKt j
    apply Metric.tendstoUniformlyOn_iff.mpr
    intro ε hε
    filter_upwards [hσ.eventually (Metric.tendstoUniformlyOn_iff.mp (hlim c K hK hKt j)
      ε hε)] with n hn x hx
    have hd {g : S → ℂ} (hg : SmoothTest o g) :
        ContDiffAt ℝ j (g ∘ (c.chart ι).symm) x := by
      have h := hg _ c ((c.chart ι).map_target (hKt hx))
      rw [(c.chart ι).right_inv (hKt hx)] at h
      exact h.of_le (by simp)
    change dist 0 (iteratedFDeriv ℝ j
      (P (σ n) ∘ (c.chart ι).symm - f ∘ (c.chart ι).symm) x) < ε
    rw [iteratedFDeriv_sub_apply (hd (hP _).1) (hd hf), dist_zero_left, ← dist_eq_norm,
      dist_comm]
    exact hn x hx
  have ht : TestNull o ψ := by
    refine ⟨hψ, Metric.tendstoUniformly_iff.mpr (fun ε hε ↦ ?_), hc⟩
    have : CompactSpace S := UnitTangent.compactSpace 𝓘(ℝ, B) M
    suffices ∀ᶠ n in atTop, ∀ z ∈ (univ : Set S), dist (ψ n z) 0 < ε by
      simpa using this
    refine isCompact_univ.induction_on (p := fun U : Set S ↦
      ∀ᶠ n in atTop, ∀ z ∈ U, dist (ψ n z) 0 < ε)
      (by simp) ?_ ?_ ?_
    · intro U W hUW hW
      exact hW.mono fun n hn z hz ↦ hn z (hUW hz)
    · intro U W hU hW
      exact (hU.and hW).mono (fun n h z hz ↦ hz.elim (h.1 z) (h.2 z))
    · intro z _
      obtain ⟨c, hz, -⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
      let a := c.chart ι z
      obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp (c.open_target ι) a (c.read_mem ι hz)
      have hsub' := (Metric.closedBall_subset_ball (half_lt_self hr)).trans hsub
      refine ⟨c.source ∩ (c.chart ι) ⁻¹' Metric.ball a (r / 2), ?_, ?_⟩
      · rw [nhdsWithin_univ]
        exact Filter.inter_mem ((c.open_source).mem_nhds hz)
          (((c.chart ι).continuousAt hz).preimage_mem_nhds (Metric.ball_mem_nhds _ (half_pos hr)))
      · filter_upwards [Metric.tendstoUniformlyOn_iff.mp
          (hc c _ (isCompact_closedBall a (r / 2)) hsub' 0) ε hε] with n hn w hw
        have h := hn (c.chart ι w) (Metric.ball_subset_closedBall hw.2)
        simpa [dist_zero_right, (c.chart ι).left_inv hw.1, Function.comp_apply] using h

  have he (n : ℕ) : u (ψ n) + u f = ∑ k ∈ σ n, u (dualMode o k f) := by
    rw [← (hP (σ n)).2, ← hu.1 _ _ (hψ n) hf]
    simp [ψ]
  have hh := (hu.2.2 ψ ht).add_const (u f)
  rw [zero_add] at hh
  exact hh.congr he

end Grassmannian
