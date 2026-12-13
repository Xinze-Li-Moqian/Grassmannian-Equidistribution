module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.KupkaSmale
public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Iteration
public import GrassmannianEquidistribution.Paper.External.SymplecticReturn

/-! # Lemma 2.12 (`lem:kupka-smale`). All periods, including repetitions. -/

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

theorem multiplier_product (hs : External.SymplecticReturn B M)
    (γ : g.flow.PeriodicTrajectory) {z w : ℂ}
    (hz : g.HasMultiplier γ.point γ.period z)
    (hw : g.HasMultiplier γ.point γ.period w) (hne : z ≠ w) : z * w = 1 := by
  obtain ⟨e,he,hd⟩ := g.exists_area_return hs γ
  have h := g.hasMultiplier_iff (z := z) γ.apply_period he
  simpa only [hd,Complex.ofReal_one] using
    Multiplier.product (h.mp hz) ((g.hasMultiplier_iff γ.apply_period he).mp hw) hne

/-- Simplicity at the period under consideration rules out the eigenvalue 1. -/
theorem nondegenerate_of_simple (hs : External.SymplecticReturn B M)
    (hsim : g.SimpleReturns) (γ : g.flow.PeriodicTrajectory) :
    g.NondegenerateReturn γ.point γ.period := by
  obtain ⟨a,b,ha,hb,hab⟩ := hsim γ
  intro h
  have hu : ∀ z : ℂ, g.HasMultiplier γ.point γ.period z → z = 1 := by
    intro z hz
    by_contra hn
    exact hn (by simpa using g.multiplier_product hs γ hz h hn)
  exact hab ((hu a ha).trans (hu b hb).symm)

/-- A root of unity would produce the multiplier 1 at a positive multiple.
Simplicity restricted to prime trajectories would not suffice here. -/
theorem nonresonant_of_simple (hs : External.SymplecticReturn B M)
    (hsim : g.SimpleReturns) : g.Nonresonant := by
  intro γ z hz n hn h
  have hm := g.multiplier_power γ hz ⟨n,hn⟩
  change g.HasMultiplier _ _ (z ^ n) at hm
  rw [h] at hm
  exact g.nondegenerate_of_simple hs hsim _ hm

theorem return_dichotomy (hs : External.SymplecticReturn B M)
    (hn : g.Nonresonant) (γ : g.flow.PeriodicTrajectory) :
    g.HyperbolicReturn γ.point γ.period ∨ g.IrrationalElliptic γ.point γ.period := by
  by_cases h : g.HyperbolicReturn γ.point γ.period
  · exact .inl h
  unfold HyperbolicReturn at h
  push Not at h
  obtain ⟨z,hz,hunit⟩ := h
  right
  intro w hw
  have hwunit : ‖w‖ = 1 := by
    by_cases hzw : z = w
    · exact hzw ▸ hunit
    have ha := congrArg norm (g.multiplier_product hs γ hz hw hzw)
    simpa only [norm_mul,hunit,norm_one,one_mul] using ha
  refine ⟨?_,hwunit,hn γ w hw⟩
  intro him
  apply hn γ w hw 2 (by decide)
  have he : (w.re : ℂ) = w := Complex.ext rfl (by simp [him])
  have hre := Complex.sq_norm_sub_sq_im w
  rw [him,hwunit,zero_pow (by decide : 2 ≠ 0),sub_zero,one_pow] at hre
  rw [← he,← Complex.ofReal_pow,← hre,Complex.ofReal_one]

theorem lemma212 (hs : External.SymplecticReturn B M)
    (hsim : g.SimpleReturns) (ht : g.TransverseIntersections) :
    g.KupkaSmale ∧ ∀ γ : g.flow.PeriodicTrajectory,
      (g.HyperbolicReturn γ.point γ.period ∨ g.IrrationalElliptic γ.point γ.period) ∧
      g.NondegenerateReturn γ.point γ.period := by
  have hn := g.nonresonant_of_simple hs hsim
  exact ⟨⟨hn,ht⟩,fun γ ↦ ⟨g.return_dichotomy hs hn γ,g.nondegenerate_of_simple hs hsim γ⟩⟩

end GrassmannianEquidistribution.SmoothMetric

