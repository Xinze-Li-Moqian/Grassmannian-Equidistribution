module
import Grassmannian.Analysis.Fourier.ArcMoments
public import Grassmannian.Analysis.Fourier.Expansion
public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.UnitTangentBundle.Surface

@[expose] public noncomputable section
open Bundle Filter MeasureTheory Set Real Module
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian
open Surface
local notation "Θ" => AddCircle (2 * π)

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

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- The rotation of a smooth test against the positive part has strictly negative
angular frequencies. Constancy on an arc thus forces vanishing. -/
theorem propagate_rotation_tests
    (μ : ProbabilityMeasure S) (u : (S → ℂ) → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n,
        ∫ z, dualMode o ((k:ℤ)+1) f z ∂μ.toMeasure) atTop (𝓝 (u f))) →
    ∀ f : S → ℂ, SmoothTest o f → ∀ c : ℂ,
      (∀ᶠ θ : Θ in 𝓝 0, u (fun z ↦ f (turn o θ z)) = c) →
      ∀ θ : Θ, u (fun z ↦ f (turn o θ z)) = 0 := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  let : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  intro hpart f hf c h0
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
  exact arc_unique hsum hs h0

end Surfaces
end Grassmannian
