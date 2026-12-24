module

public import Grassmannian.Paper.Preliminaries.GeodesicIntersections
import all Grassmannian.Geometry.Surface.ImmersedZero
import Grassmannian.Paper.Preliminaries.ClosedGeodesics
import Grassmannian.Geometry.GeodesicFlow.SquarePerturbation

/-! A common defining function for finitely many distinct prime geodesics. -/

@[expose] public noncomputable section

open Bundle Filter Set Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "G" => SmoothMetric B M
local notation "Tests" => C^∞⟮IB, M; IR, ℝ⟯

set_option maxHeartbeats 800000 in
private theorem defining_function_one {ι : Type*} [Fintype ι] (g : G)
    (γ : ι → g.flow.PeriodicTrajectory) (hp : ∀ i, (γ i).period = (γ i).primitive.period)
    (hdis : Function.Injective fun i ↦ baseOrbitTrace g (γ i).point) (i : ι) :
    ∃ (f : Tests) (t : ℝ), t ∈ Ioo 0 (γ i).period ∧
      (∀ j s, f (g.base (g.flow s (γ j).point)) = 0) ∧
      mfderiv IB IR f (g.base (g.flow t (γ i).point)) ≠ 0 ∧
      ∀ j ≠ i, ∀ s, f =ᶠ[𝓝 (g.base (g.flow s (γ j).point))] 0 := by
  classical
  let c (j : ι) := fun t : ℝ ↦ g.base (g.flow t (γ j).point)
  let T (j : ι) := (γ j).period
  let D (j : ι) : Set (ℝ × ℝ) :=
    {p | p.1 ∈ Ico 0 (T i) ∧ p.2 ∈ Ico 0 (T j) ∧
      (i ≠ j ∨ p.1 ≠ p.2) ∧ c i p.1 = c j p.2}
  let Bad := ⋃ j, Prod.fst '' D j
  have hBad : Bad.Finite := Set.finite_univ.iUnion
    (fun j _ ↦ (finite_intersection_pairs g γ hp hdis i j).image Prod.fst)
    (fun j hj ↦ (hj (mem_univ j)).elim)
  have hn : ¬ Ioo 0 (T i) ⊆ Bad := fun h ↦
    (Set.Ioo_infinite (γ i).period_pos) (hBad.subset h)
  obtain ⟨t, ht, hnot⟩ := not_subset.mp hn
  have huniq (j : ι) (s : ℝ) (hs : s ∈ Ico 0 (T j)) (he : c i t = c j s) :
      i = j ∧ t = s := by
    by_contra hh
    have ho : i ≠ j ∨ t ≠ s := by tauto
    exact hnot (mem_iUnion.mpr ⟨j, (t, s), ⟨⟨ht.1.le, ht.2⟩, hs, ho, he⟩, rfl⟩)
  have hperiodic (j : ι) : Function.Periodic (c j) (T j) :=
    fun s ↦ congrArg g.base ((γ j).periodic s)
  have huniq' (j : ι) (s : ℝ) (hs : s ∈ Icc 0 (T j)) (he : c i t = c j s) :
      i = j ∧ t = s := by
    by_cases h : s = T j
    · have he' : c i t = c j 0 := he.trans (by simpa [h] using hperiodic j 0)
      exact (ht.1.ne' (huniq j 0 ⟨le_rfl, (γ j).period_pos⟩ he').2).elim
    · exact huniq j s ⟨hs.1, lt_of_le_of_ne hs.2 h⟩ he
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hv : mfderiv IR IB (c i) t (1 : ℝ) ≠ 0 := by
    rw [← curveVelocity_apply]
    have h := g.unit_ne_zero (g.flow t (γ i).point)
    rw [g.flow_is_velocity] at h
    exact h
  obtain ⟨V, a, hV, ha, hnear⟩ := regular_arc (g.smooth_base_orbit (γ i).point) hv
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hnear
  let E := c i '' (Icc 0 (T i) \ Metric.ball t r)
  let L := ⋃ j : {j // j ≠ i}, baseOrbitTrace g (γ j.val).point
  have hE : IsClosed E :=
    ((isCompact_Icc.diff Metric.isOpen_ball).image (g.smooth_base_orbit (γ i).point).continuous).isClosed
  have hL : IsClosed L := isClosed_iUnion_of_finite fun j ↦ isClosed_baseOrbitTrace g (γ j.val)
  have he : c i t ∉ E := by
    rintro ⟨s, hs, he⟩
    have hts : t = s := (huniq' i s hs.1 he.symm).2
    exact hs.2 (hts ▸ Metric.mem_ball_self hr)
  have hl : c i t ∉ L := by
    intro hh
    obtain ⟨j, ⟨s, hs⟩⟩ := mem_iUnion.mp hh
    obtain ⟨u, hu, hrem⟩ := (hperiodic j.val).exists_mem_Ico₀ (γ j.val).period_pos s
    exact j.property ((huniq j.val u hu (hs.symm.trans hrem)).1.symm)
  let W := (V \ E) \ L
  have hW : IsOpen W := (hV.sdiff hE).sdiff hL
  have h₀ := hball (Metric.mem_ball_self hr)
  have hw : c i t ∈ W := ⟨⟨h₀.1, he⟩, hl⟩
  obtain ⟨b, -, hb⟩ := (SmoothBumpFunction.nhds_basis_tsupport (I := IB) (c i t)).mem_iff.mp
    (hW.mem_nhds hw)
  let F := fun x ↦ b x • a x
  have hF : ContMDiff IB IR ∞ F := by
    apply contMDiff_of_tsupport
    intro x hx
    have hx' : x ∈ W := hb (tsupport_smul_subset_left b a hx)
    exact b.contMDiffAt.smul (ha.contMDiffAt (hV.mem_nhds hx'.1.1))
  have hzero (j : ι) (s : ℝ) : F (c j s) = 0 := by
    by_cases hz : b (c j s) = 0
    · simp [F, hz]
    have hm : c j s ∈ W := hb (subset_tsupport _ hz)
    have hij : j = i := by
      by_contra hh
      exact hm.2 (mem_iUnion.mpr ⟨⟨j, hh⟩, ⟨s, rfl⟩⟩)
    subst j
    obtain ⟨u, hu, hre⟩ := (hperiodic i).exists_mem_Ico₀ (γ i).period_pos s
    have hr' : u ∈ Metric.ball t r := by
      by_contra hh
      exact hm.1.2 ⟨u, ⟨Ico_subset_Icc_self hu, hh⟩, hre.symm⟩
    have hza : a (c i s) = 0 := hre.symm ▸ (hball hr').2.1
    simp [F, hza]
  have hreg : mfderiv IB IR F (c i t) ≠ 0 := by
    have heq : a =ᶠ[𝓝 (c i t)] F := by
      filter_upwards [b.eventuallyEq_one] with x hx
      change b x = 1 at hx
      simp [F, hx]
    exact fun h ↦ h₀.2.2 (heq.mfderiv_eq.trans h)
  refine ⟨⟨F, hF⟩, t, ht, hzero, hreg, fun j hji s ↦ ?_⟩
  have hnot' : c j s ∉ tsupport (b : M → ℝ) := fun hm ↦
    (hb hm).2 (mem_iUnion.mpr ⟨⟨j, hji⟩, ⟨s, rfl⟩⟩)
  filter_upwards [(isClosed_tsupport (b : M → ℝ)).isOpen_compl.mem_nhds hnot'] with x hx
  have hz : b x = 0 := by
    by_contra hn
    exact hx (subset_tsupport _ hn)
  simp [F, hz]

/-- A smooth common defining function, regular on a subarc of every
geometrically distinct primitive trajectory. -/
theorem exists_common_defining_function {ι : Type*} [Fintype ι] (g : G)
    (γ : ι → g.flow.PeriodicTrajectory) (hp : ∀ i, (γ i).period = (γ i).primitive.period)
    (hdistinct : Function.Injective fun i ↦ baseOrbitTrace g (γ i).point) :
    ∃ ψ : Tests, (∀ i t, ψ (g.base (g.flow t (γ i).point)) = 0) ∧
      ∀ i, ∃ t ∈ Ioo 0 (γ i).period,
        mfderiv IB IR ψ (g.base (g.flow t (γ i).point)) ≠ 0 := by
  classical
  choose f t ht hvan hreg hof using fun i ↦ defining_function_one g γ hp hdistinct i
  let ψ : Tests := ∑ j, f j
  refine ⟨ψ, fun i s ↦ ?_, fun i ↦ ⟨t i, ht i, ?_⟩⟩
  · simp [ψ, hvan]
  · have hp (j : ι) : ∀ᶠ x in 𝓝 (g.base (g.flow (t i) (γ i).point)),
        j ≠ i → f j x = 0 := by
      by_cases hji : j = i
      · exact Eventually.of_forall fun _ h ↦ (h hji).elim
      · exact (hof j i (Ne.symm hji) (t i)).mono fun x hx _ ↦ hx
    have he : (ψ : M → ℝ) =ᶠ[𝓝 (g.base (g.flow (t i) (γ i).point))] f i := by
      filter_upwards [eventually_all.mpr hp] with x hx
      simp only [ψ, ContMDiffMap.coe_sum, Finset.sum_apply]
      exact Finset.sum_eq_single_of_mem i (Finset.mem_univ _) (fun j _ hj ↦ hx j hj)
    intro hz
    apply hreg i
    rw [he.symm.mfderiv_eq, hz, ContinuousLinearMap.comp_zero]

end Grassmannian.Surfaces.Alternative
