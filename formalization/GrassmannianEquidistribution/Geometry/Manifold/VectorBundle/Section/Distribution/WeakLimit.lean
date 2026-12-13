module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Atlas
public import TauCeti.Analysis.Distribution.ComplexPairing
import TauCeti.Analysis.Distribution.TestFunction.Basic
import TauCeti.Analysis.Distribution.TestFunction.PartitionOfUnity
import TauCeti.Geometry.Manifold.VectorBundle.Section.Distribution.Limit

/-! # Weak limits of scalar distributions and their chart readings -/

@[expose] public noncomputable section

open MeasureTheory Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]
  [MeasurableSpace E] [BorelSpace E]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

namespace ScalarDistribution

variable (T : ℕ → ScalarDistribution E N)

omit [MeasurableSpace E] [BorelSpace E] in
/-- Banach–Steinhaus upgrades convergence on every density to a distribution. -/
theorem exists_weak_limit [LindelofSpace N]
    (h : ∀ s : Dens, ∃ a, Tendsto (fun n ↦ T n s) atTop (𝓝 a)) :
    ∃ u : ScalarDistribution E N, ∀ s : Dens, Tendsto (fun n ↦ T n s) atTop (𝓝 (u s)) := by
  choose v hv using h
  let L : Dens →ₗ[ℝ] ℂ :=
    { toFun := v
      map_add' := fun a b ↦ tendsto_nhds_unique (hv (a+b))
        (by simpa only [map_add] using (hv a).add (hv b))
      map_smul' := fun r a ↦ tendsto_nhds_unique (hv (r • a))
        (by simpa only [map_smul, RingHom.id_apply] using (hv a).const_smul r) }
  have hc : Continuous L :=
    BundleTest.continuous_of_tendsto
      (fun n ↦ (ContinuousLinearMap.toUniformConvergenceCLM _ ℂ _).symm (T n)) L hv
  exact ⟨ContinuousLinearMap.toUniformConvergenceCLM _ ℂ _ ⟨L,hc⟩, hv⟩

variable {u : ScalarDistribution E N} (h : ∀ s : DualDensityTest 𝓘(ℝ, E) N ℝ (Trivial N ℝ), Tendsto (fun n ↦ T n s) atTop (𝓝 (u s)))
  {c : OpenPartialHomeomorph N E} (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ N)

include h

theorem weak_limit_inChart (φ : 𝓓(⟨c.target,c.open_target⟩, ℝ)) :
    Tendsto (fun n ↦ (T n).inChart hc φ) atTop (𝓝 (u.inChart hc φ)) := by
  have hcover : tsupport φ ⊆ ⋃ a : N, (overlap c a : Set E) :=
    fun x hx ↦ mem_iUnion.mpr ⟨c.symm x, φ.tsupport_subset hx, mem_chart_source E _⟩
  obtain ⟨s,ψ,hψ,hsum,_⟩ := φ.exists_sum_subordinate (fun a ↦ (overlap c a : Set E))
    (fun a ↦ (overlap c a).isOpen) hcover
  simp_rw [← hsum, map_sum]
  apply tendsto_finsetSum
  intro i _
  have hl : overlap c i ≤ (⟨c.target,c.open_target⟩ : Opens E) := fun _ hx ↦ hx.1
  obtain ⟨η,he⟩ := TestFunction.exists_monoCLM_eq_of_tsupport_subset ℝ hl (hψ i)
  have hh (v : ScalarDistribution E N) : v.inChart hc (ψ i) = v.readIn hc i η := by
    rw [← he, ← restrictCLM_apply, restrict_inChart]
  simp_rw [hh]
  have hr : ∃ s : Dens, ∀ v : ScalarDistribution E N, v.readIn hc i η = v s := by
    unfold readIn
    apply Exists.intro
    intro v
    erw [compCLMOfOpenPartialHomeomorph_apply, read_apply]
  obtain ⟨s', hs'⟩ := hr
  simp_rw [hs']
  exact h s'

theorem weak_limit_complex (φ : 𝓓(⟨c.target,c.open_target⟩, ℂ)) :
    Tendsto (fun n ↦ ((T n).inChart hc).complexPairing φ) atTop
      (𝓝 ((u.inChart hc).complexPairing φ)) := by
  simp_rw [complexPairing_apply]
  exact (weak_limit_inChart T h hc _).add ((weak_limit_inChart T h hc _).const_mul _)

end ScalarDistribution
end GrassmannianEquidistribution
