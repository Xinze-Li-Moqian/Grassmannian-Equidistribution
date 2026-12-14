module

public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Geodesic
import Mathlib.Geometry.Manifold.LocalDiffeomorph

public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianEquidistribution.SmoothMetric

/-! # Finitely many transverse self-pairs of a prime orbit -/

namespace GrassmannianYangyang.Provider

private theorem finite_of_compact_local_singletons {X : Type*} [TopologicalSpace X]
    {K P : Set X} (hK : IsCompact K) (hP : P ⊆ K)
    (h : ∀ x ∈ K, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, y ∈ P → y = x) :
    P.Finite := by
  choose U hU hmem huniq using fun x : K => h x.val x.property
  obtain ⟨J, hJ⟩ := hK.elim_finite_subcover U hU
    (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hmem ⟨x, hx⟩⟩)
  refine ((J.finite_toSet).image (Subtype.val : K → X)).subset ?_
  intro y hy
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hJ (hP hy))
  exact ⟨j, hj, (huniq j y hyj hy).symm⟩

section Geodesic

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem reversal_ne_self (g : SmoothMetric B M) (z : UnitSphere g) : z ≠ g.reverse z := by
  let _ : RiemannianBundle (fun x : M => TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨⟨x, v⟩, hv⟩ := z
  change ‖v‖ = 1 at hv
  intro h
  have he : (TotalSpace.mk' B x v : TangentBundle IB M) = TotalSpace.mk' B x (-v) :=
    congrArg Subtype.val h
  have hv' : v = -v := TotalSpace.mk_inj.mp he
  have hz : (2 : ℝ) • v = 0 := by
    rw [two_smul, show v + v = v + (-v) from congrArg (v + ·) hv', add_neg_cancel]
  have hn : v = 0 := (smul_eq_zero.mp hz).resolve_left (by norm_num)
  simp [hn] at hv

private theorem orbit_ne_reverse (g : SmoothMetric B M) (z : UnitSphere g) (s t : ℝ) :
    geodesicFlow g t z ≠ g.reverse (geodesicFlow g s z) := by
  intro h
  let m := (t + s) / 2
  have he := congrArg (geodesicFlow g (m - t)) h
  change g.flow (m - t) (g.flow t z) = g.flow (m - t) (g.reverse (g.flow s z)) at he
  rw [← g.flow.map_add, sub_add_cancel, g.flow_reverse, ← g.flow.map_add,
    show -(m - t) + s = m by dsimp [m]; ring] at he
  exact reversal_ne_self g _ he

private theorem prime_flow_injective (g : SmoothMetric B M) (γ : MarkedOrbit g)
    (hp : γ.period = (geodesicFlow g).minimalPeriod γ.point) :
    InjOn (fun t => geodesicFlow g t γ.point) (Ico 0 γ.period) := by
  have hne (s t : ℝ) (hs : s ∈ Ico 0 γ.period) (ht : t ∈ Ico 0 γ.period) (hst : s < t) :
      geodesicFlow g s γ.point ≠ geodesicFlow g t γ.point := by
    intro he
    let φ := geodesicFlow g
    have h := congrArg (φ (-s)) he
    change φ (-s) (φ s γ.point) = φ (-s) (φ t γ.point) at h
    rw [← φ.map_add, ← φ.map_add, neg_add_cancel, φ.map_zero_apply,
      show -s + t = t - s by ring] at h
    have hle := φ.minimalPeriod_le h.symm (sub_pos.mpr hst)
    change (geodesicFlow g).minimalPeriod γ.point ≤ t - s at hle
    rw [← hp] at hle
    exact (not_le_of_gt (by linarith [hs.1, ht.2])) hle
  intro s hs t ht he
  rcases lt_trichotomy s t with hl | heq | hg
  · exact (hne s t hs ht hl he).elim
  · exact heq
  · exact (hne t s ht hs hg he.symm).elim

/-- A normal neighborhood identifies a meeting between two sufficiently short
geodesic arcs with an equality of scaled vectors in one tangent space. -/
private theorem local_meeting_alternatives (g : SmoothMetric B M) (u w : UnitSphere g)
    (hbase : baseProjection g u = baseProjection g w) :
    ∃ U V : Set ℝ, IsOpen U ∧ IsOpen V ∧ 0 ∈ U ∧ 0 ∈ V ∧
      ∀ a ∈ U, ∀ b ∈ V,
        baseProjection g (geodesicFlow g a u) = baseProjection g (geodesicFlow g b w) →
        (a = 0 ∧ b = 0) ∨ (u = w ∧ a = b) ∨ w = g.reverse u := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨⟨x, v⟩, hv⟩ := u
  obtain ⟨⟨y, z⟩, hz⟩ := w
  change x = y at hbase
  subst y
  change ‖v‖ = 1 at hv
  change ‖z‖ = 1 at hz
  have hd := isLocalDiffeomorphAt_riemannianExp_zero (I := IB) x
  let U : Set ℝ := (fun a : ℝ => a • v) ⁻¹' hd.localInverse.target
  let V : Set ℝ := (fun b : ℝ => b • z) ⁻¹' hd.localInverse.target
  refine ⟨U, V, hd.localInverse.open_target.preimage (continuous_id.smul continuous_const),
    hd.localInverse.open_target.preimage (continuous_id.smul continuous_const), ?_, ?_, ?_⟩
  · change (0 : ℝ) • v ∈ hd.localInverse.target
    simpa only [zero_smul] using hd.localInverse_mem_target
  · change (0 : ℝ) • z ∈ hd.localInverse.target
    simpa only [zero_smul] using hd.localInverse_mem_target
  intro a ha b hb hmeet
  have he : riemannianExp IB M x (a • v) = riemannianExp IB M x (b • z) := by
    rw [riemannianExp_smul, riemannianExp_smul]
    exact (g.geodesic_unit ⟨⟨x,v⟩,hv⟩ a).trans (hmeet.trans (g.geodesic_unit ⟨⟨x,z⟩,hz⟩ b).symm)
  change a • v ∈ hd.localInverse.target at ha
  change b • z ∈ hd.localInverse.target at hb
  have hs : a • v = b • z := by
    rw [← hd.localInverse_left_inv ha, ← hd.localInverse_left_inv hb, he]
  have hab := congrArg norm hs
  simp only [norm_smul, hv, hz, mul_one, Real.norm_eq_abs] at hab
  by_cases ha₀ : a = 0
  · have hb₀ : b = 0 := by simpa [ha₀] using hab.symm
    exact Or.inl ⟨ha₀, hb₀⟩
  rcases abs_eq_abs.mp hab with heq | hneg
  · rw [← heq] at hs
    have hvz : v = z := smul_right_injective _ ha₀ hs
    subst z
    exact Or.inr (Or.inl ⟨rfl, heq⟩)
  · have h : z = -v := smul_right_injective _ ha₀ (by
      change a • z = a • -v
      rw [smul_neg, hs, hneg, neg_smul])
    subst z
    exact Or.inr (Or.inr rfl)

private theorem geodesic_pair_isolated (g : SmoothMetric B M) (γ : MarkedOrbit g)
    (hp : γ.period = (geodesicFlow g).minimalPeriod γ.point)
    (p : ℝ × ℝ) (hbase :
      baseProjection g (geodesicFlow g p.1 γ.point) =
        baseProjection g (geodesicFlow g p.2 γ.point)) :
    ∃ U : Set (ℝ × ℝ), IsOpen U ∧ p ∈ U ∧ ∀ q ∈ U,
      q.1 ∈ Ico 0 γ.period → q.2 ∈ Ico 0 γ.period → q.1 ≠ q.2 →
      baseProjection g (geodesicFlow g q.1 γ.point) =
        baseProjection g (geodesicFlow g q.2 γ.point) → q = p := by
  let φ := geodesicFlow g
  let u := φ p.1 γ.point
  let w := φ p.2 γ.point
  obtain ⟨A, B, hA, hB, h₀A, h₀B, hAlt⟩ := local_meeting_alternatives g u w hbase
  let offsets (q : ℝ × ℝ) := (q.1 - p.1, q.2 - p.2)
  have hc : Continuous offsets :=
    (continuous_fst.sub continuous_const).prodMk (continuous_snd.sub continuous_const)
  refine ⟨offsets ⁻¹' (A ×ˢ B), (hA.prod hB).preimage hc, ?_, ?_⟩
  · change p.1 - p.1 ∈ A ∧ p.2 - p.2 ∈ B
    rw [sub_self, sub_self]
    exact ⟨h₀A, h₀B⟩
  intro q hq hq₁ hq₂ hn hmeet
  have hm₁ : φ (q.1 - p.1) u = φ q.1 γ.point := by
    rw [show u = φ p.1 γ.point from rfl, ← φ.map_add, sub_add_cancel]
  have hm₂ : φ (q.2 - p.2) w = φ q.2 γ.point := by
    rw [show w = φ p.2 γ.point from rfl, ← φ.map_add, sub_add_cancel]
  have heq : baseProjection g (φ (q.1 - p.1) u) =
      baseProjection g (φ (q.2 - p.2) w) := by
    rw [hm₁, hm₂]
    exact hmeet
  rcases hAlt _ hq.1 _ hq.2 heq with ⟨ha, hb⟩ | ⟨huw, hab⟩ | hr
  · exact Prod.ext (sub_eq_zero.mp ha) (sub_eq_zero.mp hb)
  · have hvel := hm₁.symm.trans ((congrArg₂ φ hab huw).trans hm₂)
    exact (hn (prime_flow_injective g γ hp hq₁ hq₂ hvel)).elim
  · exact (orbit_ne_reverse g γ.point p.1 p.2 hr).elim

end Geodesic

/-- Prime traversals have finitely many transverse ordered self-pairs
(paper/sections/05-selection.tex:50–56). -/
theorem selfPairs
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] (g : SmoothMetric B M)
    (γ : MarkedOrbit g) (hp : γ.period = (geodesicFlow g).minimalPeriod γ.point) :
    let v := fun t ↦ geodesicFlow g t γ.point
    let pairs := {p : ℝ × ℝ | p.1 ∈ Ico 0 γ.period ∧ p.2 ∈ Ico 0 γ.period ∧
      p.1 ≠ p.2 ∧ baseProjection g (v p.1) = baseProjection g (v p.2)}
    pairs.Finite ∧ ∀ p : ℝ × ℝ, p ∈ pairs →
      lineProjection g (v p.1) ≠ lineProjection g (v p.2) := by
  let v (t : ℝ) := geodesicFlow g t γ.point
  let c (t : ℝ) := baseProjection g (v t)
  let pairs : Set (ℝ × ℝ) := {p | p.1 ∈ Ico 0 γ.period ∧ p.2 ∈ Ico 0 γ.period ∧
    p.1 ≠ p.2 ∧ c p.1 = c p.2}
  change pairs.Finite ∧ ∀ p ∈ pairs, lineProjection g (v p.1) ≠ lineProjection g (v p.2)
  constructor
  · let coincidence : Set (ℝ × ℝ) := {p | c p.1 = c p.2}
    let K := (Icc 0 γ.period ×ˢ Icc 0 γ.period) ∩ coincidence
    have hc : Continuous c := (baseProjection g).continuous.comp
      ((geodesicFlow g).continuous continuous_id continuous_const)
    have hclosed : IsClosed coincidence := isClosed_eq (hc.comp continuous_fst)
      (hc.comp continuous_snd)
    have hK : IsCompact K := (isCompact_Icc.prod isCompact_Icc).inter_right hclosed
    have hsub : pairs ⊆ K := fun _ hx =>
      ⟨⟨Ico_subset_Icc_self hx.1, Ico_subset_Icc_self hx.2.1⟩, hx.2.2.2⟩
    refine finite_of_compact_local_singletons hK hsub ?_
    intro p hpK
    obtain ⟨U, hU, hmem, huniq⟩ := geodesic_pair_isolated g γ hp p hpK.2
    exact ⟨U, hU, hmem, fun q hq hqP => huniq q hq hqP.1 hqP.2.1 hqP.2.2.1 hqP.2.2.2⟩
  · intro p hP heq
    rcases (g.line_eq_iff (v p.1) (v p.2)).mp heq with h | h
    · exact hP.2.2.1 (prime_flow_injective g γ hp hP.1 hP.2.1 h.symm)
    · exact orbit_ne_reverse g γ.point p.1 p.2 h

end GrassmannianYangyang.Provider
