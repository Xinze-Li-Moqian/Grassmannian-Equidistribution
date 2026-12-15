module
public import Grassmannian.Analysis.Fourier.Expansion
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.MeasureTheory.Integral.DominatedConvergence

@[expose] public noncomputable section
open Bundle Filter MeasureTheory Set Real Module
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian
open Surface
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

namespace Surface
variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

theorem SmoothTest.turn_test {f : UnitTangent 𝓘(ℝ, B) M → ℂ}
    (hf : SmoothTest o f) (θ : Θ) : SmoothTest o (fun z ↦ f (turn o θ z)) := by
  obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective θ
  have he : (fun z ↦ f (turn o (t : Θ) z)) = (fun z ↦ f (Surface.rotate o t z)) :=
    funext fun y ↦ congrArg f (turn_coe o t y)
  exact he.symm ▸ hf.rotate t
end Surface

namespace Surfaces

private theorem series_on_arc {F : Θ → ℂ} {a : ℕ → ℂ} (ha : Summable a)
    (hs : ∀ θ, F θ = ∑' n : ℕ, AddCircle.fourier (-((n : ℤ) + 1)) θ * a n) (c : ℂ) :
    Continuous (fun θ ↦ F θ - c) ∧ ∀ k : ℕ,
    (∫ θ : Θ, (AddCircle.fourier (-1) θ) ^ (k+1) * (F θ - c) ∂𝕙) = 0 := by
  have hn (n : ℤ) (θ : Θ) : ‖AddCircle.fourier n θ‖ = 1 := Circle.norm_coe _
  have hF : Continuous F := by
    simp_rw [show F = _ from funext hs]
    exact continuous_tsum (fun n ↦ (AddCircle.fourier _).continuous.mul continuous_const)
      ha.norm (fun n θ ↦ by simp only [norm_mul, hn, one_mul, le_refl])
  refine ⟨hF.sub continuous_const, fun k ↦ ?_⟩
  have hp (θ : Θ) : (AddCircle.fourier (-1) θ) ^ (k+1) =
      AddCircle.fourier (-((k : ℤ)+1)) θ := by
    induction k with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, ih, ← AddCircle.fourier_add]
      congr 2
  let j : ℤ := -((k : ℤ)+1)
  have hz (m : ℤ) (hm : m < 0) : (∫ θ : Θ, AddCircle.fourier m θ ∂𝕙) = 0 := by
    simpa only [angularMoment, neg_neg] using angularMoment_haar (-m) (by omega)
  have hi (m : ℤ) (b : ℂ) : Integrable (fun θ : Θ ↦ AddCircle.fourier m θ * b) 𝕙 :=
    ((AddCircle.fourier m).continuous.mul continuous_const).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  simp_rw [hp, mul_sub]
  have hI : Integrable (fun θ ↦ AddCircle.fourier j θ * F θ) 𝕙 :=
    ((AddCircle.fourier j).continuous.mul hF).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  change (∫ θ : Θ, AddCircle.fourier j θ * F θ - AddCircle.fourier j θ * c ∂𝕙) = 0
  rw [integral_sub hI (hi j c), integral_mul_const, hz j (by unfold j; omega),
    zero_mul, sub_zero]
  simp_rw [hs, ← tsum_mul_left, ← mul_assoc, ← AddCircle.fourier_add]
  rw [← integral_tsum_of_summable_integral_norm (fun n : ℕ ↦ hi (j + -((n : ℤ) + 1)) (a n))]
  · refine (tsum_congr ?_).trans (tsum_zero)
    intro n
    rw [integral_mul_const, hz _ (by unfold j; omega), zero_mul]
  · simpa only [norm_mul, hn, one_mul, integral_const, probReal_univ, one_smul] using ha.norm

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- The rotation of a smooth test against the positive part has strictly negative
angular frequencies. Subtracting a constant leaves all negative moments zero. -/
theorem propagate_rotation_tests
    (unique : ∀ T : Θ → ℂ, Continuous T → (∀ᶠ θ in 𝓝 0, T θ = 0) →
      (∀ k : ℕ, (∫ θ : Θ, (AddCircle.fourier (-1) θ) ^ (k+1) * T θ ∂𝕙) = 0) →
      ∀ θ, T θ = 0)
    (μ : ProbabilityMeasure S) (u : (S → ℂ) → ℂ) (c : ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n,
        ∫ z, dualMode o ((k:ℤ)+1) f z ∂μ.toMeasure) atTop (𝓝 (u f))) →
    ∀ f : S → ℂ, SmoothTest o f →
      (∀ᶠ θ : Θ in 𝓝 0, u (fun z ↦ f (turn o θ z)) = c * pairing (liouville g).toMeasure f) →
      ∀ θ : Θ, u (fun z ↦ f (turn o θ z)) = c * pairing (liouville g).toMeasure f := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  let : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  intro hpart f hf h0
  let a := fun n : ℕ ↦ ∫ z, dualMode o ((n : ℤ)+1) f z ∂μ.toMeasure
  have hsum : Summable a := (hasSum_dualMode (pairing_distribution μ.toMeasure) hf).summable
    |>.comp_injective ((add_left_injective 1).comp Nat.cast_injective)
  let F := fun θ : Θ ↦ u (fun z ↦ f (turn o θ z))
  have hs (θ : Θ) : F θ = ∑' n : ℕ, AddCircle.fourier (-((n : ℤ) + 1)) θ * a n := by
    have he (j : ℤ) (z : S) : dualMode o j (fun y ↦ f (turn o θ y)) z =
        AddCircle.fourier (-j) θ * dualMode o j f z := by
      rw [← dualMode_turn]
      unfold dualMode
      refine integral_congr_ae (Eventually.of_forall fun t ↦ ?_)
      dsimp only
      rw [← turn_add, ← turn_add, add_comm]
    have h := hpart _ (hf.turn_test θ)
    simp_rw [he, integral_const_mul] at h
    exact (tendsto_nhds_unique h ((summable_norm_iff.mp (by
      simp only [norm_mul, show ∀ j : ℤ, ‖AddCircle.fourier j θ‖ = 1 from
        fun _ ↦ Circle.norm_coe _, one_mul]
      exact hsum.norm)).hasSum.tendsto_sum_nat))
  obtain ⟨hc,hm⟩ := series_on_arc hsum hs (c * pairing (liouville g).toMeasure f)
  exact fun θ ↦ sub_eq_zero.mp (unique _ hc (h0.mono fun _ h ↦ sub_eq_zero.mpr h) hm θ)

end Surfaces
end Grassmannian
