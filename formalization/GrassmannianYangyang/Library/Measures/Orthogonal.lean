module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Orthogonal.lean.

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial
import TauCeti.Topology.VectorBundle.Section

/-!
# Continuous orthogonalization for the angular measures in `lem:closed-graph`
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Measures

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

variable {P : Type*} [TopologicalSpace P]

theorem continuous_unit_field {x : P → M} {g : P → SmoothMetric B M}
    {v : ∀ p, TangentSpace IB (x p)} (hg : Continuous g)
    (hv : Continuous (fun p ↦ TotalSpace.mk' B (x p) (v p))) (hn : ∀ p, v p ≠ 0) :
    ∃ a : P → ℝ, Continuous (fun p ↦ TotalSpace.mk' B (x p) (a p • v p)) ∧
      ∀ p, (g p).inner (x p) (a p • v p) (a p • v p) = 1 := by
  have hc := continuous_metric_pairing ⊤ hv hv hg
  refine ⟨fun p ↦ (Real.sqrt ((g p).inner (x p) (v p) (v p)))⁻¹,
    (hc.sqrt.inv₀ (fun p ↦ (Real.sqrt_pos.mpr ((g p).pos _ _ (hn p))).ne')).smul_totalSpace hv,
    fun p ↦ ?_⟩
  exact (g p).normalizeVector_unit (TotalSpace.mk' B (x p) (v p)) (hn p)

theorem continuous_orthogonalization {x : P → M} {g : P → SmoothMetric B M}
    {v w : ∀ p, TangentSpace IB (x p)} (hg : Continuous g)
    (hv : Continuous (fun p ↦ TotalSpace.mk' B (x p) (v p)))
    (hw : Continuous (fun p ↦ TotalSpace.mk' B (x p) (w p)))
    (hn : ∀ p, v p ≠ 0) (hi : ∀ p (a : ℝ), w p ≠ a • v p) :
    ∃ u b : ∀ p, TangentSpace IB (x p),
      Continuous (fun p ↦ TotalSpace.mk' B (x p) (u p)) ∧
      Continuous (fun p ↦ TotalSpace.mk' B (x p) (b p)) ∧
      ∀ p, (g p).inner (x p) (u p) (u p) = 1 ∧ (g p).inner (x p) (b p) (b p) = 1 ∧
        (g p).inner (x p) (u p) (b p) = 0 := by
  obtain ⟨a, hu, hu1⟩ := continuous_unit_field hg hv hn
  let u := fun p ↦ a p • v p
  let c := fun p ↦ (g p).inner (x p) (u p) (w p)
  let s := fun p ↦ w p - c p • u p
  have hc : Continuous c := continuous_metric_pairing ⊤ hu hw hg
  have hs : Continuous (fun p ↦ TotalSpace.mk' B (x p) (s p)) :=
    hw.sub_totalSpace ℝ (hc.smul_totalSpace hu)
  have hns (p) : s p ≠ 0 := by
    intro h
    exact hi p (c p * a p) ((sub_eq_zero.mp h).trans (mul_smul (c p) (a p) (v p)).symm)
  obtain ⟨d, hb, hb1⟩ := continuous_unit_field hg hs hns
  refine ⟨u, fun p ↦ d p • s p, hu, hb, fun p ↦ ⟨hu1 p, hb1 p, ?_⟩⟩
  have h1 : (g p).inner (x p) (u p) (u p) = 1 := hu1 p
  simp only [s, map_smul, map_sub, h1, smul_eq_mul, mul_one, c, sub_self, mul_zero]

end GrassmannianYangyang.Library.Measures
