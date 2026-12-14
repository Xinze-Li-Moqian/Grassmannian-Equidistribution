-- Ported from formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Hyperbolicity.lean (last changed 7f9e95840, sha256 4e6a2fb8e152945fb28b1d908603a20bc46ba8aef836ebf307212eae593973a7).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.LinearAlgebra.Planar.Multipliers
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! # Exclusion of unit-modulus multipliers is open -/

@[expose] public section

open Filter Metric
open scoped Topology

namespace GrassmannianEquidistribution.Planar

local notation "P" => ℝ × ℝ
local notation "L" => P →L[ℝ] P

theorem hyperbolic_near {A : L} (h : ∀ z, Multiplier A.toLinearMap z → ‖z‖ ≠ 1) :
    ∀ᶠ B : L in 𝓝 A, ∀ z, Multiplier B.toLinearMap z → ‖z‖ ≠ 1 := by
  let tr : L →ₗ[ℝ] ℝ := {
    toFun B := LinearMap.trace ℝ P B.toLinearMap
    map_add' a b := (LinearMap.trace ℝ P).map_add a.toLinearMap b.toLinearMap
    map_smul' a b := (LinearMap.trace ℝ P).map_smul a b.toLinearMap }
  let f := fun x : L × ℂ ↦ x.2 ^ 2 - (tr x.1 : ℂ) * x.2 + (x.1.det : ℂ)
  have hc : Continuous f := ((continuous_snd.pow 2).sub
    ((tr.continuous_of_finiteDimensional.comp continuous_fst).ofReal.mul
      continuous_snd)).add (ContinuousLinearMap.continuous_det.comp continuous_fst).ofReal
  have hh : ∀ᶠ B in 𝓝 A, ∀ z ∈ sphere (0 : ℂ) 1, f (B,z) ≠ 0 := by
    apply (isCompact_sphere (0 : ℂ) 1).eventually_forall_of_forall_eventually
    intro z hz
    have he : f (A,z) ≠ 0 := fun he' ↦
      h z (multiplier_iff.mpr he') (mem_sphere_zero_iff_norm.mp hz)
    exact hc.continuousAt.eventually (eventually_ne_nhds he)
  filter_upwards [hh] with B hB z hz h1
  exact hB z (mem_sphere_zero_iff_norm.mpr h1) (multiplier_iff.mp hz)

end GrassmannianEquidistribution.Planar
