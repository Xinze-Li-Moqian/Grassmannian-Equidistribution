module
public import Grassmannian.Analysis.Fourier.Expansion
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Topology.Algebra.InfiniteSum.NatInt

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

private theorem series_on_arc {F : Θ → ℂ} {a : ℕ → ℂ}
    (hs : ∀ θ, HasSum (fun n : ℕ ↦ AddCircle.fourier (-((n : ℤ) + 1)) θ * a n) (F θ)) (c : ℂ) :
    Continuous (fun θ ↦ F θ - c) ∧ ∀ k : ℕ,
    (∫ θ : Θ, (AddCircle.fourier (-1) θ) ^ (k+1) * (F θ - c) ∂𝕙) = 0 := by
  have hn (n : ℤ) (θ : Θ) : ‖AddCircle.fourier n θ‖ = 1 := Circle.norm_coe _
  have ha : Summable a := by simpa using (hs 0).summable
  have hF : Continuous F := by
    rw [show F = _ from funext fun θ ↦ (hs θ).tsum_eq.symm]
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
  let b : ℤ → ℂ
    | .ofNat 0 => -c
    | .ofNat (_ + 1) => 0
    | .negSucc n => a n
  have hcoeff : AddCircle.fourierCoeff (fun θ ↦ F θ - c) = b := by
    apply AddCircle.fourierCoeff_eq_of_hasSum
    intro θ
    let v (j : ℤ) := AddCircle.fourier j θ • b j
    have hneg : HasSum (fun n : ℕ ↦ v (-(n + 1))) (F θ) := hs θ
    have hpos : HasSum (fun n : ℕ ↦ v (n + 1)) 0 := by
      change HasSum (fun n : ℕ ↦ AddCircle.fourier ((n : ℤ) + 1) θ • (0 : ℂ)) 0
      simpa only [smul_zero] using (hasSum_zero (α := ℂ) (β := ℕ))
    have hzero : v 0 = -c := by change _ • -c = -c; simp
    simpa only [hzero, zero_add, sub_eq_neg_add] using hpos.of_add_one_of_neg_add_one hneg
  simp_rw [hp]
  change AddCircle.fourierCoeff (fun θ ↦ F θ - c) ((k : ℤ) + 1) = 0
  rw [hcoeff]
  rfl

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
  have hs (θ : Θ) : HasSum (fun n : ℕ ↦ AddCircle.fourier (-((n : ℤ) + 1)) θ * a n) (F θ) := by
    have he (j : ℤ) (z : S) : dualMode o j (fun y ↦ f (turn o θ y)) z =
        AddCircle.fourier (-j) θ * dualMode o j f z := by
      rw [← dualMode_turn]
      unfold dualMode
      refine integral_congr_ae (Eventually.of_forall fun t ↦ ?_)
      dsimp only
      rw [← turn_add, ← turn_add, add_comm]
    have h := hpart _ (hf.turn_test θ)
    simp_rw [he, integral_const_mul] at h
    exact (Summable.hasSum_iff_tendsto_nat (Summable.of_norm (by simpa using hsum.norm))).mpr h
  obtain ⟨hc,hm⟩ := series_on_arc hs (c * pairing (liouville g).toMeasure f)
  exact fun θ ↦ sub_eq_zero.mp (unique _ hc (h0.mono fun _ h ↦ sub_eq_zero.mpr h) hm θ)

end Surfaces
end Grassmannian
