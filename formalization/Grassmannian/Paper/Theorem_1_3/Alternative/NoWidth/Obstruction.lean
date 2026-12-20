module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Action
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Meeting
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.NonAffine

/-! The simultaneous orbit relation forces affine means for every test.
A conjugate torus rules this out by the rank obstruction. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

open DiscreteDrift

namespace Band

variable {g : SmoothMetric B M} (b : Band g) [SecondCountableTopology M]

theorem affine (hs : PairStable g) (f : Tests) :
    ∃ a c : ℝ, ∀ i ∈ b.levels,
      (∫ x, f (g.base (b.F (x,i))) ∂phaseLaw) = a + i * c := by
  let h := fun s : ℝ ↦ g.conformal (s • f)
  have hh : Tendsto h (𝓝 0) (𝓝 g) := by
    simpa [h] using (g.continuous_conformal_ray f).tendsto 0
  have hp : b.RegularStep (timeStep g h) := b.regular_conformal f
  obtain ⟨hc,hu,_⟩ := b.uniform_step (timeStep g h) hp b.outer_compact b.outer_inside
  refine affine_on_torus («ω» := b.v) (β₀ := b.A) (β₁ := b.C)
    (f := fun i x ↦ f (g.base (b.F (x,i)))) b.interior_level hc hu ?_ ?_ ?_
  · intro i hi
    have hF : Continuous (fun x ↦ b.F (x,i)) := continuous_iff_continuousAt.mpr
      fun x ↦ (b.cont (b.level_lt hi) x).comp (f := fun x ↦ (x,i))
        (continuous_id.prodMk continuous_const).continuousAt
    exact f.property.continuous.comp (g.base.continuous.comp hF)
  · intro i hi j hj
    exact Eventually.of_forall (b.meet hs h hp hh hi hj)
  · intro i hi
    exact Eventually.of_forall (b.contact_step f (b.level_lt hi))

variable [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

include b in
theorem impossible (hs : PairStable g) : False := by
  obtain ⟨f,hf⟩ := b.exists_nonaffine (δ := b.r/4) (by linarith [b.pos]) (by linarith [b.pos])
  exact hf (b.affine hs f)

end Band
end Grassmannian.NoWidth
