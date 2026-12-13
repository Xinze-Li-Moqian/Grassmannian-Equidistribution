module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Preserve
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-! # Coincidence of the traces in `lem:nondegenerate` -/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

namespace SmoothMetric

variable (g : SmoothMetric B M)

theorem mem_traversal_iff (γ : g.flow.PeriodicTrajectory) (x : M) :
    x ∈ g.base '' g.flow.orbit γ.point ↔ ∃ t ∈ Icc (0:ℝ) 1, g.traversal γ t = x := by
  constructor
  · rintro ⟨_,⟨s,rfl⟩,rfl⟩
    obtain ⟨t,ht,he⟩ := γ.periodic.exists_mem_Ico₀ γ.period_pos s
    exact ⟨t / γ.period,⟨div_nonneg ht.1 γ.period_pos.le,
      (div_le_one γ.period_pos).mpr ht.2.le⟩,by
        rw [traversal,div_mul_cancel₀ _ γ.period_pos.ne']
        exact congrArg g.base he.symm⟩
  · rintro ⟨t,_,rfl⟩
    exact ⟨_,⟨t*γ.period,rfl⟩,rfl⟩

theorem traversal_lt_of_shrink (γ : g.flow.PeriodicTrajectory) (u : Tests)
    (hn : ∀ x, u x ≤ 0) {x : M} (hx : x ∈ g.base '' g.flow.orbit γ.point)
    (hu : u x < 0) :
    (g.conformal u).loopLength (g.traversal γ) < ENNReal.ofReal γ.period := by
  obtain ⟨t,ht,rfl⟩ := (g.mem_traversal_iff γ x).mp hx
  have h := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    (f := fun s ↦ Real.exp (u (g.traversal γ s))) (g := fun _ ↦ (1:ℝ)) zero_lt_one
    ((u.contMDiff.continuous.comp (g.traversal_smooth γ).continuous).rexp.continuousOn)
    continuousOn_const (fun _ _ ↦ Real.exp_le_one_iff.mpr (hn _))
    ⟨t,ht,Real.exp_lt_one_iff.mpr hu⟩
  simp only [intervalIntegral.integral_const,sub_zero,one_smul] at h
  rw [conformal_traversal_length]
  exact (ENNReal.ofReal_lt_ofReal_iff γ.period_pos).mpr
    (mul_lt_of_lt_one_right γ.period_pos h)

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

variable [ConnectedSpace M] {o : M} {δ : FundamentalGroup M o} {g}

/-- A bump disjoint from the second trace cannot shorten the first. -/
theorem trace_subset (hg : g ∈ interior N)
    {γ β : g.flow.PeriodicTrajectory} (hγ : g.represents δ γ) (hβ : g.represents δ β) :
    g.base '' g.flow.orbit γ.point ⊆ g.base '' g.flow.orbit β.point := by
  intro x hx
  by_contra hn
  have hc : IsClosed (g.base '' g.flow.orbit β.point) := by
    rw [← β.range_circleMap]
    exact ((isCompact_range β.continuous_circleMap).image g.base.continuous).isClosed
  obtain ⟨f,hf,hx',hf'⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed (n := ⊤) IB
    hc (isClosed_singleton (x := x)) (disjoint_singleton_right.mpr hn)
  have hx1 : f x = 1 := (hx'.filter_mono (nhds_le_nhdsSet (mem_singleton x))).self_of_nhds
  have hO : ∀ᶠ s in 𝓝 (0:ℝ), (g.conformal (s • f)).noConjugatePoints := by
    apply (g.continuous_conformal_ray f).continuousAt.eventually
      (show ∀ᶠ h in 𝓝 (g.conformal ((0:ℝ) • f)), h.noConjugatePoints from ?_)
    rw [zero_smul,conformal_zero]
    exact mem_interior_iff_mem_nhds.mp hg
  obtain ⟨s,hs,hs'⟩ := (eventually_mem_nhdsWithin.and
    (hO.filter_mono (nhdsWithin_le_nhds (s := Iio 0)))).exists
  have hf0 (t : ℝ) : ∀ᶠ y in 𝓝 (g.base (g.flow t β.point)), (s • f : Tests) y = 0 := by
    filter_upwards [hf.filter_mono (nhds_le_nhdsSet
      (show g.base (g.flow t β.point) ∈ g.base '' g.flow.orbit β.point from
        ⟨_,⟨t,rfl⟩,rfl⟩))] with y hy
    change s * f y = 0
    rw [hy,mul_zero]
  obtain ⟨a,ha,_,he⟩ := g.conformal_same_orbit β (s • f)
    (fun t ↦ (hf0 t).self_of_nhds)
    (fun t ↦ (hasMFDerivAt_const (0:ℝ) _).congr_of_eventuallyEq (hf0 t))
  have hm : (g.conformal (s • f)).represents δ a := by
    have he' : (g.conformal (s • f)).traversal a = g.traversal β := by
      funext t
      rw [traversal,traversal,ha]
      exact congrArg Bundle.TotalSpace.proj (he _)
    rw [represents,he']
    exact hβ
  have hle := lemma51 hs' hm (g.traversal_competitor γ) hγ
  rw [ha,same_period (interior_subset hg) hβ hγ] at hle
  apply (g.traversal_lt_of_shrink γ (s • f)
    (fun y ↦ mul_nonpos_of_nonpos_of_nonneg (le_of_lt hs) (hf' y).1) hx ?_).not_ge hle
  change s * f x < 0
  rwa [hx1,mul_one]

end SmoothMetric
end GrassmannianEquidistribution
