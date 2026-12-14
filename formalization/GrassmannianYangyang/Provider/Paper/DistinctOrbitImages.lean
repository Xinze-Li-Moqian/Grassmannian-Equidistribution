module

public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import Mathlib.MeasureTheory.Measure.Portmanteau
import TauCeti.Geometry.Manifold.Sard.Basic

/-! # Provider for `GE-S5-distinct` (`distinctOrbitImages`)

Extracts a strictly increasing subsequence of marked orbits with pairwise distinct
base geodesic traces from any sequence whose symmetrized orbital measures converge
weakly to the Liouville probability. Self-contained in `GrassmannianYangyang`.
-/

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module Set TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

omit [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M] in
private theorem trace_ne_univ_aux (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    g.base '' g.flow.orbit γ.point ≠ univ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hgeo := (GrassmannianEquidistribution.UnitTangent.geodesic γ.point).isGeodesicCurveOn
  have h : MDifferentiable 𝓘(ℝ) 𝓘(ℝ, B) (fun t ↦ g.base (g.flow t γ.point)) :=
    mdifferentiableOn_univ.mp hgeo.mdifferentiableOn
  intro he
  have hs : Function.Surjective (fun t ↦ g.base (g.flow t γ.point)) := by
    intro x
    obtain ⟨_, ⟨t, rfl⟩, hx⟩ :=
      (he.symm ▸ mem_univ x : x ∈ g.base '' g.flow.orbit γ.point)
    exact ⟨t, hx⟩
  have hle := h.finrank_le_finrank_of_surjective hs
  rw [finrank_self, (Fact.out : finrank ℝ B = 2)] at hle
  omega

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [ConnectedSpace M] in
private theorem base_orbit_zero_aux (g : SmoothMetric B M) (γ : MarkedOrbit g)
    {U : Set M} (hU : MeasurableSet U) (hs : Disjoint U (g.base '' g.flow.orbit γ.point)) :
    (((symmetrizedOrbit g.reverse γ).map g.base : ProbabilityMeasure M) : Measure M) U = 0 := by
  rw [GrassmannianEquidistribution.symmetrizedOrbit_map g.reverse γ g.base g.base_reverse,
    ProbabilityMeasure.map_apply' _ g.base.continuous.measurable.aemeasurable hU,
    GrassmannianEquidistribution.orbitProbability,
    ProbabilityMeasure.map_apply' _ γ.continuous_circleMap.measurable.aemeasurable
      (g.base.continuous.measurable hU)]
  have he : γ.circleMap ⁻¹' (g.base ⁻¹' U) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro t ht
    exact Set.disjoint_left.mp hs ht
      ⟨γ.circleMap t, by rw [← γ.range_circleMap]; exact ⟨t, rfl⟩, rfl⟩
  rw [he, measure_empty]

private theorem injective_subsequence_of_escape_aux {A : Type*} (f : ℕ → A)
    (h : ∀ i, ∀ᶠ n in atTop, f n ≠ f i) :
    ∃ k : ℕ → ℕ, StrictMono k ∧ Function.Injective (f ∘ k) := by
  have he (i : ℕ) : ∃ n > i, ∀ j ≤ i, f n ≠ f j := by
    have hh : ∀ᶠ n in atTop, ∀ j ≤ i, f n ≠ f j :=
      (eventually_all_finite (finite_Iic i)).mpr fun j _ ↦ h j
    exact ((eventually_gt_atTop i).and hh).exists
  choose step hstep havoid using he
  let k : ℕ → ℕ := fun i ↦ step^[i] 0
  have hk (i : ℕ) : k (i + 1) = step (k i) := Function.iterate_succ_apply' ..
  have hm : StrictMono k := strictMono_nat_of_lt_succ fun i ↦ by rw [hk]; exact hstep _
  have hne (i j : ℕ) (hij : i < j) : f (k j) ≠ f (k i) := by
    cases j with
    | zero => omega
    | succ j => rw [hk]; exact havoid _ _ (hm.monotone (Nat.le_of_lt_succ hij))
  exact ⟨k, hm, fun {i j} eq ↦ le_antisymm (le_of_not_gt fun hij ↦ hne _ _ hij eq)
    (le_of_not_gt fun hij ↦ hne _ _ hij eq.symm)⟩

/-- Provider proof for `GrassmannianYangyang.distinctOrbitImages` (`GE-S5-distinct`).
Proves finite avoidance of each closed geodesic base trace via the Sard rank obstruction
and Portmanteau lower semicontinuity, then recursively extracts a strictly increasing
subsequence with pairwise distinct base images. -/
theorem distinctOrbitImages
    (g : SmoothMetric B M)
    (_χ : surfaceEuler B M < 0)
    (_hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (a : ℕ → MarkedOrbit g)
    (h : Tendsto (fun n ↦ symmetrizedOrbit (reversal g) (a n)) atTop (𝓝 (liouville g))) :
    ∃ k : ℕ → ℕ, StrictMono k ∧ Function.Injective
      (fun n ↦ baseProjection g '' (geodesicFlow g).orbit (a (k n)).point) := by
  let A : ℕ → Set M := fun n ↦ g.base '' g.flow.orbit (a n).point
  have ht : Tendsto (fun n ↦ (symmetrizedOrbit g.reverse (a n)).map g.base) atTop
      (𝓝 g.areaProbability) := by
    simpa only [g.liouville_base] using
      ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ h g.base.continuous
  have he (i : ℕ) : ∀ᶠ n in atTop, A n ≠ A i := by
    have hcl : IsClosed (A i) := by
      unfold A
      rw [← (a i).range_circleMap]
      exact ((isCompact_range (a i).continuous_circleMap).image g.base.continuous).isClosed
    have hne : (A i)ᶜ.Nonempty := Set.nonempty_compl.mpr (trace_ne_univ_aux g (a i))
    have := g.areaProbability_open_pos
    have hp : 0 < (g.areaProbability : Measure M) (A i)ᶜ :=
      hcl.isOpen_compl.measure_pos (g.areaProbability : Measure M) hne
    have hl := ProbabilityMeasure.le_liminf_measure_open_of_tendsto ht hcl.isOpen_compl
    filter_upwards [eventually_lt_of_lt_liminf (hp.trans_le hl)] with n hn hni
    have hdis : Disjoint (A i)ᶜ (A n) := by rw [hni]; exact disjoint_compl_left
    exact hn.ne' (base_orbit_zero_aux g (a n) hcl.isOpen_compl.measurableSet hdis)
  exact injective_subsequence_of_escape_aux A he

end GrassmannianYangyang.Provider
