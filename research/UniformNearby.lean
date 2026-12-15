import Grassmannian

open Bundle.ContMDiffRiemannianMetric Filter MeasureTheory Module Set TauCeti TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M


/-- Strict positivity on one fiber of a closed correspondence into a compact
space gives a common lower bound on all nearby fibers. -/
theorem uniform_near_graph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace Y] {C : X → Set Y} (hc : IsClosed {p : X × Y | p.2 ∈ C p.1})
    {J : Y → ℝ} (hj : Continuous J) (x : X) (hp : ∀ y ∈ C x, 0 < J y) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ᶠ t in 𝓝 x, ∀ y ∈ C t, ε ≤ J y := by
  let bad := {p : (X × ℝ) × Y | p.2 ∈ C p.1.1} ∩ {p | J p.2 ≤ p.1.2}
  have hclosed : IsClosed (Prod.fst '' bad) := isClosedMap_fst_of_compactSpace _
    ((hc.preimage ((continuous_fst.comp continuous_fst).prodMk continuous_snd)).inter
      (isClosed_le (hj.comp continuous_snd) (continuous_snd.comp continuous_fst)))
  have hx : (x, (0 : ℝ)) ∉ Prod.fst '' bad := by
    rintro ⟨⟨⟨x',r⟩,y⟩,⟨hy,h⟩,he⟩
    change (x', r) = (x, (0 : ℝ)) at he
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj he
    exact (hp y hy).not_ge h
  have h := hclosed.isOpen_compl.mem_nhds hx
  rw [nhds_prod_eq] at h
  obtain ⟨U,hU,V,hV,hsub⟩ := mem_prod_iff.mp h
  obtain ⟨ε,hε,hball⟩ := Metric.mem_nhds_iff.mp hV
  have hε' : ε/2 ∈ V := hball (by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
    linarith)
  refine ⟨ε/2, by positivity, ?_⟩
  filter_upwards [hU] with t ht
  intro y hy
  exact le_of_not_gt fun hlt ↦ hsub (show (t, ε/2) ∈ U ×ˢ V from ⟨ht,hε'⟩)
    ⟨((t,ε/2),y),⟨hy,hlt.le⟩,rfl⟩

theorem nearby_uniform_mass (k : G) (z : k.Sphere)
    (hs : ∀ μ ∈ admissible k, z ∈ (μ : Measure k.Sphere).support)
    {V : Set k.Sphere} (ho : IsOpen V) (hz : z ∈ V) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ᶠ h : G in 𝓝 k, ∀ μ ∈ admissible h,
      ε ≤ ((μ.map (h.radial k)) : Measure k.Sphere).real V := by
  obtain ⟨F,h₀,h₁,hI⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl
    (isClosed_singleton (x := z)) (by simpa using hz)
  let J := fun μ : ProbabilityMeasure k.Sphere ↦ ∫ y, F y ∂(μ : Measure k.Sphere)
  have hJ : Continuous J := ProbabilityMeasure.continuous_integral_continuousMap F
  have hp : ∀ μ ∈ k.referenceAdmissible k, 0 < J μ := by
    intro μ hm
    have hm' := k.reference_to_admissible k hm
    have he : μ.map (k.radial k) = μ := by
      apply ProbabilityMeasure.toMeasure_injective
      rw [ProbabilityMeasure.toMeasure_map, show ⇑(k.radial k) = id from funext k.radial_self,
        Measure.map_id]
    rw [he] at hm'
    apply (integral_pos_iff_support_of_nonneg (fun y ↦ (hI y).1)
      (F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).mpr
    apply (Measure.mem_support_iff_forall _).mp (hs μ hm')
    exact F.continuous.continuousAt.eventually_ne
      ((show F z = 1 from h₁ (mem_singleton z)).trans_ne one_ne_zero)
  obtain ⟨ε,hε,hn⟩ := uniform_near_graph k.reference_closed_graph hJ k hp
  refine ⟨ε,hε,hn.mono ?_⟩
  intro h hh μ hm
  let ν := μ.map (h.radial k)
  refine (hh ν (k.admissible_to_reference h hm)).trans ?_
  have hi := F.continuous.integrable_of_hasCompactSupport (μ := (ν : Measure k.Sphere))
    (HasCompactSupport.of_compactSpace _)
  have he : V.indicator F = F := by
    ext y
    by_cases hy : y ∈ V
    · simp [hy]
    · exact (indicator_of_notMem hy F).trans (h₀ hy).symm
  calc
    J ν = ∫ y in V, F y ∂(ν : Measure k.Sphere) := by
      rw [← integral_indicator ho.measurableSet, he]
    _ ≤ ∫ _ in V, (1:ℝ) ∂(ν : Measure k.Sphere) :=
      integral_mono hi.integrableOn (integrable_const _) (fun y ↦ (hI y).2)
    _ = _ := by simp [ν]

#print axioms nearby_uniform_mass
end Grassmannian.Surfaces
