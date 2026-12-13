module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_12.Proof

/-! # Hyperbolicity at a positive multiple (`lem:lifted-kupka-smale`) -/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M

variable (g : SmoothMetric B M)

local notation "P" => ℝ × ℝ
open Planar

theorem hyperbolic_iterate_iff (hs : External.SymplecticReturn B M)
    (γ : g.flow.PeriodicTrajectory) (k : ℕ+) :
    g.HyperbolicReturn (γ.iterate k).point (γ.iterate k).period ↔
    g.HyperbolicReturn γ.point γ.period := by
  constructor
  · intro h z hz hu
    apply h _ (g.multiplier_power γ hz k)
    rw [norm_pow,hu,one_pow]
  · intro h w hw hu
    obtain ⟨e,he,_⟩ := g.exists_area_return hs γ
    obtain ⟨z,hz⟩ := exists_multiplier (fderiv ℝ (e.poincare γ.period) 0).toLinearMap
    have hm : g.HasMultiplier γ.point γ.period z := ⟨e,he,hz⟩
    apply h z hm
    apply (pow_eq_one_iff_of_nonneg (norm_nonneg z) k.pos.ne').mp
    rw [← norm_pow]
    by_cases heq : z^k.val = w
    · rwa [heq]
    have hp := g.multiplier_product hs (γ.iterate k) (g.multiplier_power γ hm k) hw heq
    simpa only [norm_mul,hu,mul_one,norm_one] using congrArg norm hp

end GrassmannianEquidistribution.SmoothMetric

