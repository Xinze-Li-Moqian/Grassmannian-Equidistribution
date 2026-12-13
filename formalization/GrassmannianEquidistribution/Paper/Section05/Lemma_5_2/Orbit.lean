module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Trace
public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Existence
import Mathlib.Geometry.Manifold.LocalDiffeomorph

/-! # Uniqueness up to reparametrization in `lem:nondegenerate` -/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

namespace SmoothMetric

variable {g : SmoothMetric B M}

/-- If two unit geodesics through one point meet again at arbitrarily
small times, their initial velocities agree up to sign. -/
theorem line_eq_of_meet (p q : g.Sphere) (h : g.base p = g.base q)
    {a b : ℕ → ℝ} (ha : Tendsto a atTop (𝓝 0)) (hb : Tendsto b atTop (𝓝 0))
    (hn : ∀ n, a n ≠ 0)
    (he : ∀ n, g.base (g.flow (a n) p) = g.base (g.flow (b n) q)) :
    g.line p = g.line q := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨⟨x,v⟩,hv⟩ := p
  obtain ⟨⟨y,w⟩,hw⟩ := q
  change x = y at h
  subst y
  change ‖v‖ = 1 at hv
  change ‖w‖ = 1 at hw
  have he' (n : ℕ) : riemannianExp IB M x (a n • v) = riemannianExp IB M x (b n • w) := by
    rw [riemannianExp_smul,riemannianExp_smul]
    exact (g.geodesic_unit ⟨⟨x,v⟩,hv⟩ (a n)).trans
      ((he n).trans (g.geodesic_unit ⟨⟨x,w⟩,hw⟩ (b n)).symm)
  have hd := isLocalDiffeomorphAt_riemannianExp_zero (I := IB) x
  have h₀ := hd.localInverse.open_target.eventually_mem hd.localInverse_mem_target
  have hv' : Tendsto (fun n ↦ a n • v) atTop (𝓝 0) := by
    simpa using ha.smul (tendsto_const_nhds (x := v))
  have hw' : Tendsto (fun n ↦ b n • w) atTop (𝓝 0) := by
    simpa using hb.smul (tendsto_const_nhds (x := w))
  obtain ⟨n,hnv,hnw⟩ := ((hv'.eventually h₀).and
    (hw'.eventually h₀)).exists
  have hs : a n • v = b n • w := by
    rw [← hd.localInverse_left_inv hnv,← hd.localInverse_left_inv hnw,he']
  have hab := congrArg norm hs
  simp only [norm_smul,hv,hw,mul_one,Real.norm_eq_abs] at hab
  apply (g.line_eq_iff _ _).mpr
  rcases abs_eq_abs.mp hab with h₁ | h₁
  · rw [← h₁] at hs
    have : v = w := smul_right_injective _ (hn n) hs
    subst w
    exact Or.inl rfl
  · have : w = -v := smul_right_injective _ (hn n) (by
      change a n • w = a n • -v
      rw [smul_neg,hs,h₁,neg_smul])
    subst w
    exact Or.inr rfl

/-- A compact period of the second trajectory supplies a convergent
subsequence of matching times, even when the common trace crosses itself. -/
theorem orbit_of_trace_subset (p : g.Sphere) (β : g.flow.PeriodicTrajectory)
    (h : g.base '' g.flow.orbit p ⊆ g.base '' g.flow.orbit β.point) :
    ∃ s : ℝ, g.flow s β.point = p ∨ g.flow s β.point = g.reverse p := by
  let a := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  have ha : Tendsto a atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  choose t ht he using fun n ↦ (g.mem_traversal_iff β _).mp
    (h (show g.base (g.flow (a n) p) ∈ g.base '' g.flow.orbit p from ⟨_,⟨_,rfl⟩,rfl⟩))
  obtain ⟨s,_,φ,hφ,hs⟩ := isCompact_Icc.tendsto_subseq ht
  have hc : Continuous (fun t ↦ g.base (g.flow t p)) := by fun_prop
  have h₀ : g.base p = g.traversal β s := by
    have hlim := (hc.tendsto 0).comp (ha.comp hφ.tendsto_atTop)
    simp only [Flow.map_zero_apply] at hlim
    exact tendsto_nhds_unique hlim ((((g.traversal_smooth β).continuous.tendsto s).comp hs).congr'
      (Eventually.of_forall fun n ↦ he (φ n)))
  refine ⟨s * β.period,(g.line_eq_iff _ _).mp (line_eq_of_meet _ _ h₀
    (ha.comp hφ.tendsto_atTop) (b := fun n ↦ t (φ n) * β.period - s * β.period)
    ?_ (fun n ↦ by change a (φ n) ≠ 0; unfold a; positivity) ?_)⟩
  · simpa using (hs.mul_const β.period).sub_const (s * β.period)
  · intro n
    rw [← g.flow.map_add,sub_add_cancel]
    exact (he (φ n)).symm

/-- Reversing a marked traversal inverts its monodromy and preserves
both its period and its base trace. -/
theorem represents_reverse {o : M} {δ : FundamentalGroup M o}
    {β : g.flow.PeriodicTrajectory} (h : g.represents δ⁻¹ β) :
    ∃ α : g.flow.PeriodicTrajectory, g.represents δ α ∧ α.period = β.period ∧
      g.base '' g.flow.orbit α.point ⊆ g.base '' g.flow.orbit β.point := by
  have hr : g.flow β.period (g.reverse β.point) = g.reverse β.point := by
    rw [flow_reverse]
    congr 1
    exact (β.periodic (-β.period)).symm.trans (by simp)
  let α : g.flow.PeriodicTrajectory :=
    ⟨g.reverse β.point,β.period,β.period_pos,hr,g.exists_flow_ne _⟩
  refine ⟨α,?_,rfl,?_⟩
  · obtain ⟨l,hl,hl'⟩ := h
    refine ⟨⟨fun t ↦ l (unitInterval.symm t),l.continuous.comp unitInterval.continuous_symm⟩,?_,?_⟩
    · funext t
      change (UniversalCover.proj ∘ l) (unitInterval.symm t) =
        g.base (g.flow (t.val * β.period) (g.reverse β.point))
      rw [hl,flow_reverse,base_reverse]
      change g.base (g.flow ((1 - t.val) * β.period) β.point) = _
      rw [show (1 - t.val) * β.period = -(t.val * β.period) + β.period by ring,
        g.flow.map_add,β.apply_period]
    · change l (unitInterval.symm 1) = δ • l (unitInterval.symm 0)
      rw [unitInterval.symm_one,unitInterval.symm_zero,hl',smul_inv_smul]
  · rintro _ ⟨_,⟨t,rfl⟩,rfl⟩
    refine ⟨_,⟨-t,rfl⟩,?_⟩
    change _ = g.base (g.flow t (g.reverse β.point))
    rw [flow_reverse,base_reverse]
    rfl

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

/-- Existence and uniqueness in the unoriented free class. The marked
period fixes multiplicity and the initial unit vector matches after
a time shift and possibly velocity reversal. -/
theorem exists_unique_geodesic [ConnectedSpace M] (hg : g ∈ interior N)
    {o : M} {δ : FundamentalGroup M o} (hd : δ ≠ 1) :
    ∃ γ : g.flow.PeriodicTrajectory, g.represents δ γ ∧
      ∀ β : g.flow.PeriodicTrajectory, g.represents δ β ∨ g.represents δ⁻¹ β →
        γ.period = β.period ∧ ∃ s : ℝ,
          g.flow s β.point = γ.point ∨ g.flow s β.point = g.reverse γ.point := by
  obtain ⟨γ,hγ⟩ := g.exists_representative hd
  refine ⟨γ,hγ,?_⟩
  intro β hβ
  obtain ⟨α,hα,hT,hs⟩ : ∃ α : g.flow.PeriodicTrajectory, g.represents δ α ∧
      α.period = β.period ∧ g.base '' g.flow.orbit α.point ⊆ g.base '' g.flow.orbit β.point :=
    hβ.elim (fun h ↦ ⟨β,h,rfl,Subset.rfl⟩) represents_reverse
  exact ⟨(same_period (interior_subset hg) hγ hα).trans hT,
    orbit_of_trace_subset _ _ ((trace_subset hg hγ hα).trans hs)⟩

end SmoothMetric
end GrassmannianEquidistribution
