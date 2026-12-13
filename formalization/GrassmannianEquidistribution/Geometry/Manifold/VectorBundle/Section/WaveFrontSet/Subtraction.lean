module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Subtraction
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.WaveFrontSet.Representative
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Regular

/-! # Analytic covectors after subtracting a constant -/

@[expose] public noncomputable section

open Bundle Set TauCeti Distribution MeasureTheory
open scoped Manifold ContDiff Distributions

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N]
  [MeasurableSpace E] [BorelSpace E] [SigmaCompactSpace N]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

namespace ScalarDistribution

open Microlocal

theorem analyticWaveFrontSet_sub_constant (u : ScalarDistribution E N) (c : ℂ) :
    (u - regular E (fun _ ↦ c)).analyticWaveFrontSet ⊆ u.analyticWaveFrontSet := by
  intro q hq
  let p := q.proj
  let y := chartAt E p p
  have hy : y ∈ chartRegion E p :=
    (chartAt E p).map_source (mem_chart_source E p)
  have hc : Microlocal.HasAnalyticRepresentative
      ((regular E (fun _ : N ↦ c)).read p) y := by
    refine ⟨_,(chartRegion E p).isOpen,hy,subset_rfl,fun _ ↦ c,analyticOnNhd_const,?_⟩
    intro φ _
    rw [read_apply,regular_apply]
    exact densityIntegral_coordinateDensity E continuous_const p φ
  refine ⟨hq.1,hq.2.1,fun hu ↦ hq.2.2 ?_⟩
  have he : (u - regular E (fun _ ↦ c)).read p =
      u.read p - (regular E (fun _ ↦ c)).read p := by
    ext φ
    simp only [read_apply]
    rfl
  rw [he]
  exact hu.sub (hc.isAnalyticDirection _) hy

end ScalarDistribution
end GrassmannianEquidistribution

