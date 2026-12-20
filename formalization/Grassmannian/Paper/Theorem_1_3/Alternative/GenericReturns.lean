module

public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnGeometry
public import Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox
public import Mathlib.Topology.Baire.Lemmas
import Grassmannian.External.GenericJets

/-! # A first-order consequence of genericity of return jets

The purely geometric bridge only needs the exclusion of the eigenvalue
one in one section chart per marked period. The final theorem separately
specializes the project's registered external input to that hypothesis.
Neither invariant manifold theory nor elliptic normal forms enter the
argument. The old private chart topology comparison is replaced here
by a direct computation of the neighborhood filter.
-/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology ComplexConjugate

namespace Grassmannian.Surfaces.Alternative

open Grassmannian.Surfaces.Dynamics

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "G" => SmoothMetric B M

section MetricTopology

/-- A compact set in each of finitely many charts, with a common jet
order and a common tolerance, specifies a basic neighborhood. -/
private def chartFilter (g : G) : Filter G where
  sets := {U | ∃ (n k : ℕ) (p : Fin n → M) (K : Fin n → Set B) (ε : ℝ),
    (k : WithTop ℕ∞) ≤ ∞ ∧ 0 < ε ∧
    (∀ i, IsCompact (K i) ∧ K i ⊆ (chartAt B (p i)).target) ∧
    ∀ h : G, (∀ i, ∀ d : ℕ, d ≤ k → ∀ x ∈ K i,
      ‖iteratedFDeriv ℝ d (h.toNondegenerateMetric.chartMetric (p i)) x -
       iteratedFDeriv ℝ d (g.toNondegenerateMetric.chartMetric (p i)) x‖ < ε) → h ∈ U}
  univ_sets := ⟨0, 0, Fin.elim0, Fin.elim0, 1, by simp, zero_lt_one, fun i ↦ i.elim0,
    fun _ _ ↦ mem_univ _⟩
  sets_of_superset := by
    rintro U V ⟨n, k, p, K, ε, hk, hε, hK, hU⟩ hsub
    exact ⟨n, k, p, K, ε, hk, hε, hK, fun h hh ↦ hsub (hU h hh)⟩
  inter_sets := by
    rintro U V ⟨m, k, p, K, ε, _, hε, hK, hU⟩ ⟨n, l, r, C, δ, _, hδ, hC, hV⟩
    refine ⟨m + n, max k l, Fin.append p r, Fin.append K C, min ε δ, by simp, lt_min hε hδ,
      fun i ↦ ?_, fun h hh ↦ ⟨hU h ?_, hV h ?_⟩⟩
    · refine Fin.addCases (fun j ↦ ?_) (fun j ↦ ?_) i
      · simpa [Fin.append_left] using hK j
      · simpa [Fin.append_right] using hC j
    · intro i d hd x hx
      have h₁ := hh (Fin.castAdd n i) d (hd.trans (le_max_left k l)) x
        (by simpa [Fin.append_left] using hx)
      simp only [Fin.append_left] at h₁
      exact h₁.trans_le (min_le_left ε δ)
    · intro i d hd x hx
      have h₂ := hh (Fin.natAdd m i) d (hd.trans (le_max_right k l)) x
        (by simpa [Fin.append_right] using hx)
      simp only [Fin.append_right] at h₂
      exact h₂.trans_le (min_le_right ε δ)

private theorem chartFilter_eq (g : G) : chartFilter g = 𝓝 g := by
  let _ : NormedAddCommGroup (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  have htest (l : Filter G) := ContMDiffRiemannianMetric.tendsto_chartCk_iff
    (I := 𝓘(ℝ, B)) (M := M) (k := ⊤) (l := l) (g := id) (g₀ := g)
  apply le_antisymm
  · apply tendsto_id'.mp
    apply (htest _).mpr
    intro p d _ K hsub hcompact
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    refine ⟨1, d, fun _ ↦ p, fun _ ↦ K, ε, by simp, hε,
      fun _ ↦ ⟨hcompact, by simpa using hsub⟩, ?_⟩
    intro h hh x hx
    rw [dist_comm, dist_eq_norm]
    exact hh 0 d le_rfl x hx
  · rintro U ⟨n, k, p, K, ε, _, hε, hK, hU⟩
    have hfinite : ∀ᶠ h : G in 𝓝 g, ∀ i : Fin n, ∀ d : Fin (k + 1), ∀ x ∈ K i,
        ‖iteratedFDeriv ℝ d.val (h.toNondegenerateMetric.chartMetric (p i)) x -
         iteratedFDeriv ℝ d.val (g.toNondegenerateMetric.chartMetric (p i)) x‖ < ε := by
      refine eventually_all.mpr fun i ↦ eventually_all.mpr fun d ↦ ?_
      have hu := (htest (𝓝 g)).mp tendsto_id (p i) d.val le_top (K i)
        (by simpa using (hK i).2) (hK i).1
      filter_upwards [Metric.tendstoUniformlyOn_iff.mp hu ε hε] with h hh x hx
      have hdist := hh x hx
      rwa [dist_comm, dist_eq_norm] at hdist
    filter_upwards [hfinite] with h hh
    exact hU h fun i d hd ↦ hh i ⟨d, Nat.lt_succ_of_le hd⟩

private def chartOpen (U : Set G) : Prop := ∀ g ∈ U, U ∈ chartFilter g

private theorem chartOpen_iff (U : Set G) : chartOpen U ↔ IsOpen U := by
  simp only [chartOpen, chartFilter_eq, isOpen_iff_mem_nhds]

private theorem residual_chart {U : ℕ → Set G}
    (h : ∀ i, chartOpen (U i) ∧
      ∀ V : Set G, chartOpen V → V.Nonempty → (U i ∩ V).Nonempty) :
    (⋂ i, U i) ∈ residual G := by
  refine countable_iInter_mem.mpr fun i ↦ residual_of_dense_open ((chartOpen_iff _).mp (h i).1) ?_
  rw [dense_iff_inter_open]
  intro V hV hne
  rw [inter_comm]
  exact (h i).2 V ((chartOpen_iff _).mpr hV) hne

end MetricTopology

variable [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]

/-- A first-order chart condition suffices for the return-map argument.
A chart may be chosen separately at each marked orbit and period. -/
theorem nondegeneratePeriods_of_charts (g : G)
    (h : ∀ c : ℝ → M, UnitLine g c → ∀ T : ℝ, 0 < T → Function.Periodic c T →
      ∃ (s : (Fin 2 → ℝ) → ℝ → M) (F : (Fin 2 → ℝ) → (Fin 2 → ℝ)),
        SectionReturn g c T s F ∧ ¬ EigenVec F 1) :
    NondegeneratePeriods g := by
  intro p T hT hfix hm
  let c := fun t ↦ g.base (g.flow t p)
  have hc : Function.Periodic c T := by
    intro t
    dsimp only [c]
    rw [g.flow.map_add, hfix]
  obtain ⟨s, F, hsr, hn⟩ := h c (unitLine_of_flow g p).1 T hT hc
  obtain ⟨e, _, _, hs, hF, he, hC, hc'⟩ := exists_smooth_surface_flowBox g p
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hspec⟩ :=
    sectionReturn_conjugacy g hfix hsr e hs hF he hC hc'
  exact hn ((hspec 1).mpr hm)

private theorem excludes_one {q : ℕ} (ρ : Fin q → ℂ)
    (h : ∀ ν : Fin q → ℤ, (∑ i, (ν i).natAbs) ∈ Icc 1 4 → ∏ i, ρ i ^ (ν i) ≠ 1)
    (i : Fin q) (hi : 1 = ρ i ∨ 1 = conj (ρ i)) : False := by
  have hρ : ρ i = 1 := by
    rcases hi with hi | hi
    · exact hi.symm
    · simpa using congrArg conj hi.symm
  let ν := fun k : Fin q ↦ if k = i then (1 : ℤ) else 0
  apply h ν
  · have ha (k) : (ν k).natAbs = if k = i then 1 else 0 := by
      by_cases hk : k = i <;> simp [ν, hk]
    simp [ha]
  · rw [Finset.prod_eq_single i]
    · simp [ν, hρ]
    · intro k _ hk
      simp [ν, hk]
    · simp

/-- Specialization of the existing external generic-jets theorem. Only
the order-one nonresonance relation is used at each positive period. -/
theorem genericNondegeneratePeriods [SecondCountableTopology M] :
    ∀ᶠ g : G in residual G, NondegeneratePeriods g := by
  have hd : finrank ℝ B = 1 + 1 := Fact.out
  obtain ⟨U, hU, hgen⟩ :=
    externalGenericJets (E := B) (M := M) (r := ∞) 1 one_pos hd (by norm_num) le_rfl
  have hres : ⋂ i, U i ∈ residual G := residual_chart hU
  filter_upwards [hres] with g hg
  apply nondegeneratePeriods_of_charts g
  intro c hc T hT hper
  obtain ⟨s, F, hsr, _, q, a, _, _, _, hcover, hnonres, _⟩ :=
    (hgen g hg).2 c hc T hT hper
  refine ⟨s, F, hsr, ?_⟩
  intro h₁
  obtain ⟨i, hi⟩ := hcover 1 h₁ norm_one
  exact excludes_one (fun i ↦ Complex.exp ((2 * Real.pi * a i : ℝ) * Complex.I)) hnonres i hi

end Grassmannian.Surfaces.Alternative
