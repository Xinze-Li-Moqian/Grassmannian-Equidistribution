module

public import Grassmannian.Paper.Preliminaries.Persistence
public import Grassmannian.MeasureTheory.OrbitalMeasures.Orbital
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.ChartSectionTopology
import Grassmannian.Geometry.Liouville.RadialFlow
import Mathlib.Topology.Maps.Proper.Basic

/-! A prime return remains prime in a joint metric, phase and time window. -/

@[expose] public noncomputable section

open Filter Set Module TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.Surfaces.Alternative

open Bundle.ContMDiffRiemannianMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "G" => SmoothMetric B M

/-- A positive return is primitive when it has no shorter positive return. -/
theorem period_eq_primitive_iff (g : G) (γ : g.flow.PeriodicTrajectory) :
    γ.period = γ.primitive.period ↔
      ∀ t, 0 < t → t < γ.period → g.flow t γ.point ≠ γ.point := by
  constructor
  · intro h t ht hlt he
    have hb := g.flow.minimalPeriod_le he ht
    rw [← γ.period_primitive, ← h] at hb
    exact (not_le_of_gt hlt) hb
  · intro h
    have hb := g.flow.minimalPeriod_le γ.apply_period γ.period_pos
    rw [← γ.period_primitive] at hb
    refine le_antisymm (le_of_not_gt fun hlt ↦ ?_) hb
    have he := γ.primitive.apply_period
    rw [Flow.PeriodicTrajectory.point_primitive] at he
    exact h _ γ.primitive.period_pos hlt he

private theorem flow_nat_mul_fix (g : G) {z : g.Sphere} {p : ℝ}
    (hp : g.flow p z = z) (n : ℕ) : g.flow (n * p) z = z := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.cast_succ, add_mul, one_mul, g.flow.map_add, hp, ih]

/-- A nonprime positive return admits a positive return between one third
and one half of the marked period. -/
private theorem shorter_return (g : G) (γ : g.flow.PeriodicTrajectory)
    (hp : γ.period ≠ γ.primitive.period) :
    ∃ t ∈ Icc (γ.period / 3) (γ.period / 2), g.flow t γ.point = γ.point := by
  let n : ℕ := (Flow.ClosedOrbit.mk γ).multiplicity
  have he : (n : ℝ) * γ.primitive.period = γ.period := by
    rw [γ.period_primitive]
    exact γ.multiplicity_mul_minimalPeriod
  have hn : 2 ≤ n := by
    by_contra! hl
    have hz : n ≠ 0 := by
      intro h
      simp [h] at he
      exact γ.period_pos.ne' he.symm
    have ho : n = 1 := by omega
    apply hp
    simpa [ho] using he.symm
  have h₁ : n ≤ 3 * (n / 2) := by omega
  have h₂ : 2 * (n / 2) ≤ n := by omega
  have h₁' : (n : ℝ) ≤ 3 * ((n / 2 : ℕ) : ℝ) := by exact_mod_cast h₁
  have h₂' : 2 * ((n / 2 : ℕ) : ℝ) ≤ (n : ℝ) := by exact_mod_cast h₂
  have hfix := γ.primitive.apply_period
  rw [Flow.PeriodicTrajectory.point_primitive] at hfix
  refine ⟨(n / 2 : ℕ) * γ.primitive.period, ⟨?_, ?_⟩, flow_nat_mul_fix g hfix _⟩
  · nlinarith [mul_le_mul_of_nonneg_right h₁' γ.primitive.period_pos.le]
  · nlinarith [mul_le_mul_of_nonneg_right h₂' γ.primitive.period_pos.le]

set_option maxHeartbeats 800000 in
/-- Stronger than primitivity of the central return, a neighborhood of
its mark contains no shorter-period representations of nearby returns. -/
theorem primitive_return_window (g r : G) (γ : g.flow.PeriodicTrajectory)
    (hp : γ.period = γ.primitive.period) :
    ∃ W : Set (G × r.Sphere × ℝ), IsOpen W ∧ (g, g.radial r γ.point, γ.period) ∈ W ∧
      ∀ (h : G) (δ : h.flow.PeriodicTrajectory), (h, h.radial r δ.point, δ.period) ∈ W →
        δ.period = δ.primitive.period := by
  let K := Icc (γ.period / 6) (3 * γ.period / 4)
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp isCompact_Icc
  let Z : Set ((G × r.Sphere) × K) :=
    {q | r.radialFlow q.1.1 q.2.val q.1.2 = q.1.2}
  have hc : Continuous (fun q : (G × r.Sphere) × K ↦ r.radialFlow q.1.1 q.2.val q.1.2) :=
    (r.continuous_radialFlow ⊤ le_top).comp
      ((continuous_fst.comp continuous_fst).prodMk
        ((continuous_subtypeVal.comp continuous_snd).prodMk (continuous_snd.comp continuous_fst)))
  have hZ : IsClosed Z := isClosed_eq hc (continuous_snd.comp continuous_fst)
  have hclosed : IsClosed (Prod.fst '' Z) := isClosedMap_fst_of_compactSpace Z hZ
  let W := {q : G × r.Sphere × ℝ | (q.1, q.2.1) ∈ (Prod.fst '' Z)ᶜ} ∩
    Prod.snd ⁻¹' (Prod.snd ⁻¹' Ioo (γ.period / 2) (3 * γ.period / 2))
  have hW : IsOpen W :=
    (hclosed.isOpen_compl.preimage
      (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).inter
      (isOpen_Ioo.preimage (continuous_snd.comp continuous_snd))
  have hrad (h : G) (z : h.Sphere) (t : ℝ) :
      r.radialFlow h t (h.radial r z) = h.radial r z ↔ h.flow t z = z := by
    have hi : r.radial h (h.radial r z) = z := (h.radial r).symm_apply_apply z
    rw [r.radialFlow_apply, hi]
    exact (h.radial r).injective.eq_iff
  refine ⟨W, hW, ⟨?_, ?_⟩, fun h δ hδ ↦ ?_⟩
  · change (g, g.radial r γ.point) ∉ Prod.fst '' Z
    rintro ⟨⟨⟨k, x⟩, t⟩, hc, he⟩
    have hk : k = g := congrArg Prod.fst he
    subst k
    have hx : x = g.radial r γ.point := congrArg Prod.snd he
    subst x
    exact (period_eq_primitive_iff g γ).mp hp t.val
      (by have := t.property.1; linarith [γ.period_pos])
      (by have := t.property.2; linarith [γ.period_pos])
      ((hrad g γ.point _).mp hc)
  · change γ.period / 2 < γ.period ∧ γ.period < 3 * γ.period / 2
    constructor <;> linarith [γ.period_pos]
  · by_contra hn
    obtain ⟨t, ht, hfix⟩ := shorter_return h δ hn
    have hT : δ.period ∈ Ioo (γ.period / 2) (3 * γ.period / 2) := hδ.2
    have htK : t ∈ K := ⟨by linarith [hT.1, ht.1], by linarith [hT.2, ht.2]⟩
    exact hδ.1 ⟨((h, h.radial r δ.point), ⟨t, htK⟩), (hrad h δ.point t).mpr hfix, rfl⟩

variable [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]

/-- Primitive nondegenerate marks persist in every joint open neighborhood
of the metric and the radially identified phase and period. -/
theorem primitive_nondegenerate_persists (g r : G) (γ : g.flow.PeriodicTrajectory)
    (hp : γ.period = γ.primitive.period) (hnd : g.NondegenerateReturn γ.point γ.period)
    {V : Set (G × r.Sphere × ℝ)} (hV : V ∈ 𝓝 (g, g.radial r γ.point, γ.period)) :
    ∀ᶠ h in 𝓝 g, ∃ δ : h.flow.PeriodicTrajectory, δ.period = δ.primitive.period ∧
      h.NondegenerateReturn δ.point δ.period ∧ (h, h.radial r δ.point, δ.period) ∈ V := by
  obtain ⟨W, hW, hm, hprim⟩ := primitive_return_window g r γ hp
  obtain ⟨U, hU, O, hO, hsub⟩ := mem_nhds_prod_iff.mp (inter_mem hV (hW.mem_nhds hm))
  have htop : chartCInftyTopology (I := 𝓘(ℝ, B)) (M := M) ≤ chartCkTopology 2 :=
    antitone_chartCkTopology (by simp)
  have hper := nondegenerateReturn_persists g r γ.period_pos γ.apply_period hnd hO
  filter_upwards [hU, hper.filter_mono (nhds_mono htop)] with h hu hh
  obtain ⟨z, T, ht, he, hd, hO'⟩ := hh
  let δ : h.flow.PeriodicTrajectory := ⟨z, T, ht, he, h.exists_flow_ne z⟩
  have hvw : (h, h.radial r δ.point, δ.period) ∈ V ∩ W := hsub ⟨hu, hO'⟩
  exact ⟨δ, hprim h δ hvw.2, hd, hvw.1⟩

end Grassmannian.Surfaces.Alternative
