module

public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericApproximation
import Grassmannian.Geometry.Liouville.RadialFlow
import Grassmannian.Geometry.Riemannian.Topology
import Grassmannian.MeasureTheory.Probability.Borel
import Grassmannian.Topology.ResidualHits
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.Maps.Proper.Basic

/-! # Approximating both the mark and the period

The phase and time coordinates vary together. Every positive marked
return is included, even a repetition. Perturbations of the metric are
used only to obtain the generic set. At a metric in this set both the
given trajectory and all its approximants belong to that same metric.
-/

@[expose] public noncomputable section

open Bundle Filter Set TauCeti TopologicalSpace Module
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty

namespace Grassmannian.Surfaces.Alternative

open ContMDiffRiemannianMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M

/-- The approximating period must itself be nondegenerate.
No condition is imposed on its other iterates. -/
def MarkedApproximation (g : G) : Prop :=
  ∀ (z : g.Sphere) (T : ℝ), 0 < T → g.flow T z = z →
    (z, T) ∈ closure {q : g.Sphere × ℝ |
      0 < q.2 ∧ g.flow q.2 q.1 = q.1 ∧ g.NondegenerateReturn q.1 q.2}

/-- Forgetting the period recovers approximation of periodic vectors. -/
theorem MarkedApproximation.approximation {g : G} (h : MarkedApproximation g) :
    PeriodicApproximation g := by
  rintro z ⟨T, hT, hf⟩
  have hcl := h z T hT hf
  exact closure_mono (show Prod.fst '' {q : g.Sphere × ℝ |
      0 < q.2 ∧ g.flow q.2 q.1 = q.1 ∧ g.NondegenerateReturn q.1 q.2} ⊆
      NondegenerateVectors g from by
    rintro _ ⟨q, hq, rfl⟩
    exact ⟨q.2, hq⟩) (image_closure_subset_closure_image continuous_fst ⟨_, hcl, rfl⟩)

variable [SecondCountableTopology M]

/-- Sequence version for any prescribed positive period. The trajectories
come with the actual approximating periods, without reduction to primes. -/
theorem MarkedApproximation.sequence {g : G} (h : MarkedApproximation g)
    (z : g.Sphere) {T : ℝ} (hT : 0 < T) (hf : g.flow T z = z) :
    ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      (∀ n, g.NondegenerateReturn (γ n).point (γ n).period) ∧
      Tendsto (fun n ↦ ((γ n).point, (γ n).period)) atTop (𝓝 (z, T)) := by
  let _ : SecondCountableTopology g.Sphere := g.sphereSecondCountable
  obtain ⟨q, hq, ht⟩ := mem_closure_iff_seq_limit.mp (h z T hT hf)
  exact ⟨fun n ↦ ⟨(q n).1, (q n).2, (hq n).1, (hq n).2.1, g.exists_flow_ne _⟩,
    fun n ↦ (hq n).2.2, ht⟩

variable [Fact (finrank ℝ B = 2)]

/-- An open condition may simultaneously restrict the metric, the
radially identified base vector and the marked return time. -/
theorem isOpen_nondegenerateMarked_total (r : G) {W : Set (G × r.Sphere × ℝ)}
    (hW : IsOpen W) :
    IsOpen {g : G | ∃ (z : g.Sphere) (T : ℝ), 0 < T ∧ g.flow T z = z ∧
      g.NondegenerateReturn z T ∧ (g, g.radial r z, T) ∈ W} := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro g ⟨z, T, ht, hf, hn, hz⟩
  obtain ⟨U, hU, V, hV, hsub⟩ := mem_nhds_prod_iff.mp (hW.mem_nhds hz)
  have htop : chartCInftyTopology (I := IB) (M := M) ≤ chartCkTopology 2 :=
    antitone_chartCkTopology (by simp)
  have hcont := nondegenerateReturn_persists g r ht hf hn hV
  filter_upwards [hU, hcont.filter_mono (nhds_mono htop)] with h hu hh
  obtain ⟨x, t, hpos, hret, hnd, hx⟩ := hh
  exact ⟨x, t, hpos, hret, hnd, hsub ⟨hu, hx⟩⟩

/-- Openness for a fixed phase and time window. -/
theorem isOpen_nondegenerateMarked (r : G) {W : Set (r.Sphere × ℝ)} (hW : IsOpen W) :
    IsOpen {g : G | ∃ (z : g.Sphere) (T : ℝ), 0 < T ∧ g.flow T z = z ∧
      g.NondegenerateReturn z T ∧ (g.radial r z, T) ∈ W} :=
  isOpen_nondegenerateMarked_total r (hW.preimage continuous_snd)

private def referenceMarks (r g : G) : Set (r.Sphere × ℝ) :=
  ((g.radial r).prodCongr (Homeomorph.refl ℝ)) '' {q : g.Sphere × ℝ |
    0 < q.2 ∧ g.flow q.2 q.1 = q.1 ∧ g.NondegenerateReturn q.1 q.2}

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
private theorem reference_return_iff (r g : G) (z : g.Sphere) (T : ℝ) :
    r.radialFlow g T (g.radial r z) = g.radial r z ↔ g.flow T z = z := by
  rw [r.radialFlow_apply, show r.radial g (g.radial r z) = z from
    (g.radial r).symm_apply_apply z]
  exact (g.radial r).injective.eq_iff

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
private theorem marked_reference_iff (r g : G) :
    MarkedApproximation g ↔ {q : r.Sphere × ℝ | r.radialFlow g q.2 q.1 = q.1} ∩
      {q : r.Sphere × ℝ | 0 < q.2} ⊆ closure (referenceMarks r g) := by
  let e := (g.radial r).prodCongr (Homeomorph.refl ℝ)
  unfold referenceMarks
  rw [← Homeomorph.image_closure]
  constructor
  · rintro h ⟨x, T⟩ ⟨hf, hT⟩
    obtain ⟨z, rfl⟩ := (g.radial r).surjective x
    exact ⟨(z, T), h z T hT ((reference_return_iff r g z T).mp hf), rfl⟩
  · intro h z T hT hf
    exact e.injective.mem_set_image.mp
      (h (show (g.radial r z, T) ∈ _ from ⟨(reference_return_iff r g z T).mpr hf, hT⟩))

private theorem open_referenceMarks (r : G) (W : Set (r.Sphere × ℝ)) (hW : IsOpen W) :
    IsOpen {g : G | ∃ y ∈ referenceMarks r g, y ∈ W} := by
  convert isOpen_nondegenerateMarked r hW using 1
  ext g
  constructor
  · rintro ⟨_, ⟨⟨z, T⟩, ⟨ht, hf, hn⟩, rfl⟩, hw⟩
    exact ⟨z, T, ht, hf, hn, hw⟩
  · rintro ⟨z, T, ht, hf, hn, hw⟩
    exact ⟨_, ⟨(z, T), ⟨ht, hf, hn⟩, rfl⟩, hw⟩

/-- On a residual set of metrics, all marked returns can be approximated
in phase space and time at once. -/
theorem genericMarkedApproximation :
    ∀ᶠ g : G in residual G, MarkedApproximation g := by
  by_cases hG : Nonempty G
  case neg => exact Eventually.of_forall fun g ↦ (hG ⟨g⟩).elim
  obtain ⟨r⟩ := hG
  let _ : SecondCountableTopology r.Sphere := r.sphereSecondCountable
  let A := fun g : G ↦ {q : r.Sphere × ℝ | r.radialFlow g q.2 q.1 = q.1} ∩
    {q : r.Sphere × ℝ | 0 < q.2}
  have hpert : ∀ g, ∀ y ∈ A g, g ∈ closure {h | y ∈ referenceMarks r h} := by
    rintro g ⟨x, T⟩ ⟨hf, ht⟩
    obtain ⟨z, rfl⟩ := (g.radial r).surjective x
    have hfix := (reference_return_iff r g z T).mp hf
    rw [mem_closure_iff]
    intro U hU hg
    obtain ⟨h, hh, w, hw, hret, hn⟩ := perturb_period g z ht hfix (hU.mem_nhds hg)
    refine ⟨h, hh, (w, T), ⟨ht, hret, hn⟩, Prod.ext ?_ rfl⟩
    exact Subtype.ext (congrArg r.normalizeVector hw)
  filter_upwards [residual_of_open_hits A (referenceMarks r) (open_referenceMarks r) hpert]
    with g hg
  exact (marked_reference_iff r g).mpr hg

/-- A closed graph gives closed hitting conditions on compact windows.
Exhaust the positive part of each basic open window by compact sets. -/
private theorem isGδ_of_closed_graph_hits {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [LocallyCompactSpace Y] [SecondCountableTopology Y]
    (A D : X → Set Y) {V : Set Y} (hV : IsOpen V)
    (hA : IsClosed {q : X × Y | q.2 ∈ A q.1})
    (hD : ∀ W : Set Y, IsOpen W → IsOpen {x | ∃ y ∈ D x, y ∈ W}) :
    IsGδ {x | A x ∩ V ⊆ closure (D x)} := by
  have hcompact (K : Set Y) (hk : IsCompact K) :
      IsClosed {x | ∃ y ∈ A x, y ∈ K} := by
    let _ : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have hp : Continuous (fun q : X × K ↦ (q.1, q.2.val)) :=
      continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
    convert isClosedMap_fst_of_compactSpace _ (hA.preimage hp) using 1
    ext x
    constructor
    · rintro ⟨y, hy, hk'⟩
      exact ⟨(x, ⟨y, hk'⟩), hy, rfl⟩
    · rintro ⟨⟨x, y⟩, hy, rfl⟩
      exact ⟨y, hy, y.property⟩
  let H := fun W : Set Y ↦ {x | (∃ y ∈ A x, y ∈ W ∩ V) → ∃ y ∈ D x, y ∈ W}
  have hδ (W : Set Y) (hW : IsOpen W) : IsGδ (H W) := by
    have hσ : IsSigmaCompact (W ∩ V) := by
      let _ := (hW.inter hV).locallyCompactSpace
      exact isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
    obtain ⟨K, hk, he⟩ := hσ
    have hEq : H W = ⋂ n : ℕ, {x | ∃ y ∈ A x, y ∈ K n}ᶜ ∪
        {x | ∃ y ∈ D x, y ∈ W} := by
      ext x
      rw [mem_iInter]
      constructor
      · intro hx n
        by_cases h : ∃ y ∈ A x, y ∈ K n
        · obtain ⟨y, hy, hn⟩ := h
          exact Or.inr (hx ⟨y, hy, he ▸ mem_iUnion.mpr ⟨n, hn⟩⟩)
        · exact Or.inl h
      · rintro hx ⟨y, hy, hv⟩
        rw [← he] at hv
        obtain ⟨n, hn⟩ := mem_iUnion.mp hv
        exact (hx n).resolve_left fun h ↦ h ⟨y, hy, hn⟩
    rw [hEq]
    exact IsGδ.iInter_of_isOpen fun n ↦ (hcompact _ (hk n)).isOpen_compl.union (hD W hW)
  obtain ⟨b, hb, _, hbase⟩ := exists_countable_basis Y
  have heq : {x | A x ∩ V ⊆ closure (D x)} = ⋂ W ∈ b, H W := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter]
    constructor
    · rintro h W hw ⟨y, hy, hw', hv⟩
      obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (h ⟨hy, hv⟩) W (hbase.isOpen hw) hw'
      exact ⟨z, hz', hz⟩
    · rintro h y ⟨hy, hv⟩
      rw [mem_closure_iff]
      intro U hu hyu
      obtain ⟨W, hw, hyw, hsub⟩ := hbase.mem_nhds_iff.mp (hu.mem_nhds hyu)
      obtain ⟨z, hz, hz'⟩ := h W hw ⟨y, hy, hyw, hv⟩
      exact ⟨z, hsub hz', hz⟩
  rw [heq]
  exact IsGδ.biInter hb fun W hw ↦ hδ W (hbase.isOpen hw)

/-- The set defined by marked approximation is itself Gδ. Times tending
to zero cause no boundary issue since only positive windows are exhausted. -/
theorem isGδ_markedApproximation : IsGδ {g : G | MarkedApproximation g} := by
  by_cases hG : Nonempty G
  case neg =>
    have hu : {g : G | MarkedApproximation g} = univ :=
      eq_univ_of_forall fun g ↦ (hG ⟨g⟩).elim
    rw [hu]
    exact IsGδ.univ
  obtain ⟨r⟩ := hG
  let _ : SecondCountableTopology r.Sphere := r.sphereSecondCountable
  let _ : CompactSpace r.Sphere := r.sphere_compact
  let A := fun g : G ↦ {q : r.Sphere × ℝ | r.radialFlow g q.2 q.1 = q.1}
  have ht : IsOpen {q : r.Sphere × ℝ | 0 < q.2} := isOpen_lt continuous_const continuous_snd
  have hA : IsClosed {q : G × r.Sphere × ℝ | q.2 ∈ A q.1} := by
    have hcont : Continuous (fun q : G × r.Sphere × ℝ ↦ r.radialFlow q.1 q.2.2 q.2.1) :=
      (r.continuous_radialFlow ⊤ le_top).comp (continuous_fst.prodMk
        ((continuous_snd.comp continuous_snd).prodMk (continuous_fst.comp continuous_snd)))
    exact isClosed_eq hcont (continuous_fst.comp continuous_snd)
  convert isGδ_of_closed_graph_hits A (referenceMarks r) ht hA (open_referenceMarks r) using 1
  ext g
  exact marked_reference_iff r g

/-- Density in the full smooth topology on metrics. -/
theorem dense_markedApproximation : Dense {g : G | MarkedApproximation g} := by
  let _ := smoothMetric_baire B M
  exact dense_of_mem_residual genericMarkedApproximation

end Grassmannian.Surfaces.Alternative
