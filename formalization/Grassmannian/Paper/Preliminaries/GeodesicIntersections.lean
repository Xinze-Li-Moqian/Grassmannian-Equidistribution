module

public import Grassmannian.Paper.Preliminaries.PrimitivePersistence
import Grassmannian.Geometry.GeodesicFlow.Geodesic
import Grassmannian.Geometry.Minimizers.Existence
import Mathlib.Geometry.Manifold.LocalDiffeomorph

/-! Isolation of geodesic intersections in normal coordinates. -/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.Surfaces.Alternative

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

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem reversal_ne_self (g : SmoothMetric B M) (z : g.Sphere) : z ≠ g.reverse z := by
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

private theorem orbit_ne_reverse (g : SmoothMetric B M) (z : g.Sphere) (s t : ℝ) :
    g.flow t z ≠ g.reverse (g.flow s z) := by
  intro h
  let m := (t + s) / 2
  have he := congrArg (g.flow (m - t)) h
  change g.flow (m - t) (g.flow t z) = g.flow (m - t) (g.reverse (g.flow s z)) at he
  rw [← g.flow.map_add, sub_add_cancel, g.flow_reverse, ← g.flow.map_add,
    show -(m - t) + s = m by dsimp [m]; ring] at he
  exact reversal_ne_self g _ he

theorem prime_flow_injective (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory)
    (hp : γ.period = γ.primitive.period) :
    InjOn (fun t => g.flow t γ.point) (Ico 0 γ.period) := by
  have hne (s t : ℝ) (hs : s ∈ Ico 0 γ.period) (ht : t ∈ Ico 0 γ.period) (hst : s < t) :
      g.flow s γ.point ≠ g.flow t γ.point := by
    intro he
    let φ := g.flow
    have h := congrArg (φ (-s)) he
    change φ (-s) (φ s γ.point) = φ (-s) (φ t γ.point) at h
    rw [← φ.map_add, ← φ.map_add, neg_add_cancel, φ.map_zero_apply,
      show -s + t = t - s by ring] at h
    have hle := φ.minimalPeriod_le h.symm (sub_pos.mpr hst)
    change (g.flow).minimalPeriod γ.point ≤ t - s at hle
    rw [← γ.period_primitive, ← hp] at hle
    exact (not_le_of_gt (by linarith [hs.1, ht.2])) hle
  intro s hs t ht he
  rcases lt_trichotomy s t with hl | heq | hg
  · exact (hne s t hs ht hl he).elim
  · exact heq
  · exact (hne t s ht hs hg he.symm).elim

/-- A normal neighborhood identifies a meeting between two sufficiently short
geodesic arcs with an equality of scaled vectors in one tangent space. -/
private theorem local_meeting_alternatives (g : SmoothMetric B M) (u w : g.Sphere)
    (hbase : g.base u = g.base w) :
    ∃ U V : Set ℝ, IsOpen U ∧ IsOpen V ∧ 0 ∈ U ∧ 0 ∈ V ∧
      ∀ a ∈ U, ∀ b ∈ V,
        g.base (g.flow a u) = g.base (g.flow b w) →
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

/-- The unparametrized base trace of the geodesic through a unit vector. -/
def baseOrbitTrace (g : SmoothMetric B M) (z : g.Sphere) : Set M :=
  range fun t : ℝ ↦ g.base (g.flow t z)

theorem baseOrbitTrace_flow (g : SmoothMetric B M) (z : g.Sphere) (s : ℝ) :
    baseOrbitTrace g (g.flow s z) = baseOrbitTrace g z := by
  ext x
  constructor
  · rintro ⟨t, rfl⟩
    refine ⟨t + s, ?_⟩
    change g.base (g.flow (t + s) z) = g.base (g.flow t (g.flow s z))
    rw [g.flow.map_add]
  · rintro ⟨t, rfl⟩
    refine ⟨t - s, ?_⟩
    change g.base (g.flow (t - s) (g.flow s z)) = g.base (g.flow t z)
    rw [← g.flow.map_add, sub_add_cancel]

theorem baseOrbitTrace_reverse (g : SmoothMetric B M) (z : g.Sphere) :
    baseOrbitTrace g (g.reverse z) = baseOrbitTrace g z := by
  ext x
  constructor
  · rintro ⟨t, rfl⟩
    refine ⟨-t, ?_⟩
    change g.base (g.flow (-t) z) = g.base (g.flow t (g.reverse z))
    rw [g.flow_reverse, g.base_reverse]
  · rintro ⟨t, rfl⟩
    refine ⟨-t, ?_⟩
    change g.base (g.flow (-t) (g.reverse z)) = g.base (g.flow t z)
    rw [g.flow_reverse, g.base_reverse, neg_neg]

theorem isClosed_baseOrbitTrace (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) :
    IsClosed (baseOrbitTrace g γ.point) := by
  change IsClosed (range (g.base ∘ fun t ↦ g.flow t γ.point))
  rw [range_comp]
  change IsClosed (g.base '' g.flow.orbit γ.point)
  rw [← γ.range_circleMap]
  exact ((isCompact_range γ.continuous_circleMap).image g.base.continuous).isClosed

/-- A trace containment determines the oriented geodesic up to reversing
the velocity. Compactness of a marked period handles self-crossings. -/
theorem mark_eq_or_reverse_of_trace_subset (g : SmoothMetric B M) (p : g.Sphere)
    (γ : g.flow.PeriodicTrajectory)
    (hsub : baseOrbitTrace g p ⊆ baseOrbitTrace g γ.point) :
    ∃ s : ℝ, g.flow s γ.point = p ∨ g.flow s γ.point = g.reverse p := by
  let a := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  have ha : Tendsto a atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hmeet (n : ℕ) : ∃ t ∈ Icc 0 γ.period,
      g.base (g.flow (a n) p) = g.base (g.flow t γ.point) := by
    obtain ⟨s, hs⟩ := hsub ⟨a n, rfl⟩
    obtain ⟨t, ht, he⟩ := γ.periodic.exists_mem_Ico₀ γ.period_pos s
    exact ⟨t, Ico_subset_Icc_self ht, hs.symm.trans (congrArg g.base he)⟩
  choose t ht he using hmeet
  obtain ⟨s, -, φ, hφ, hs⟩ := isCompact_Icc.tendsto_subseq ht
  let q := g.flow s γ.point
  have hc : Continuous (fun x ↦ g.base (g.flow x p)) :=
    g.base.continuous.comp (g.flow.continuous continuous_id continuous_const)
  have hd : Continuous (fun x ↦ g.base (g.flow x γ.point)) :=
    g.base.continuous.comp (g.flow.continuous continuous_id continuous_const)
  have hlim := (hc.tendsto 0).comp (ha.comp hφ.tendsto_atTop)
  simp only [Flow.map_zero_apply] at hlim
  have hbase : g.base p = g.base q := tendsto_nhds_unique hlim
    (((hd.tendsto s).comp hs).congr' (Eventually.of_forall fun n ↦ (he (φ n)).symm))
  obtain ⟨U, V, hU, hV, h₀U, h₀V, halt⟩ := local_meeting_alternatives g p q hbase
  have hs' : Tendsto (fun n ↦ t (φ n) - s) atTop (𝓝 0) := by
    simpa using hs.sub_const s
  obtain ⟨n, hnU, hnV⟩ := (((ha.comp hφ.tendsto_atTop).eventually (hU.mem_nhds h₀U)).and
    (hs'.eventually (hV.mem_nhds h₀V))).exists
  have hq : g.flow (t (φ n) - s) q = g.flow (t (φ n)) γ.point := by
    rw [show q = g.flow s γ.point from rfl, ← g.flow.map_add, sub_add_cancel]
  rcases halt _ hnU _ hnV (by rw [hq]; exact he (φ n)) with ⟨hz, -⟩ | ⟨hp, -⟩ | hneg
  · exfalso
    have hpos : 0 < a (φ n) := by dsimp [a]; positivity
    exact hpos.ne' hz
  · exact ⟨s, Or.inl hp.symm⟩
  · exact ⟨s, Or.inr hneg⟩

private abbrev orbitBase (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) (t : ℝ) :=
  g.base (g.flow t γ.point)

/-- Except for the diagonal of one marked primitive orbit, intersection
pairs of two primitive traversals are finite. Distinct traces also exclude
opposite velocities at a crossing. -/
theorem finite_intersection_pairs {ι : Type*} (g : SmoothMetric B M) (γ : ι → g.flow.PeriodicTrajectory)
    (hprim : ∀ i, (γ i).period = (γ i).primitive.period)
    (hdistinct : Function.Injective fun i ↦ baseOrbitTrace g (γ i).point) (i j : ι) :
    {p : ℝ × ℝ | p.1 ∈ Ico 0 (γ i).period ∧ p.2 ∈ Ico 0 (γ j).period ∧
      (i ≠ j ∨ p.1 ≠ p.2) ∧
        g.base (g.flow p.1 (γ i).point) = g.base (g.flow p.2 (γ j).point)}.Finite := by
  let ci := orbitBase g (γ i)
  let cj := orbitBase g (γ j)
  let K := (Icc 0 (γ i).period ×ˢ Icc 0 (γ j).period) ∩ {p : ℝ × ℝ | ci p.1 = cj p.2}
  have hci : Continuous ci := g.base.continuous.comp
    (g.flow.continuous continuous_id continuous_const)
  have hcj : Continuous cj := g.base.continuous.comp
    (g.flow.continuous continuous_id continuous_const)
  have hK : IsCompact K := (isCompact_Icc.prod isCompact_Icc).inter_right
    (isClosed_eq (hci.comp continuous_fst) (hcj.comp continuous_snd))
  refine finite_of_compact_local_singletons hK
    (fun p hp ↦ ⟨⟨Ico_subset_Icc_self hp.1, Ico_subset_Icc_self hp.2.1⟩, hp.2.2.2⟩) ?_
  intro p hp
  let u := g.flow p.1 (γ i).point
  let v := g.flow p.2 (γ j).point
  obtain ⟨A, D, hA, hD, h₀A, h₀D, halt⟩ := local_meeting_alternatives g u v hp.2
  let offsets := fun q : ℝ × ℝ ↦ (q.1 - p.1, q.2 - p.2)
  have hc : Continuous offsets :=
    (continuous_fst.sub continuous_const).prodMk (continuous_snd.sub continuous_const)
  refine ⟨offsets ⁻¹' (A ×ˢ D), (hA.prod hD).preimage hc, ?_, ?_⟩
  · change p.1 - p.1 ∈ A ∧ p.2 - p.2 ∈ D
    rw [sub_self, sub_self]
    exact ⟨h₀A, h₀D⟩
  intro q hq hqP
  have hm₁ : g.flow (q.1 - p.1) u = g.flow q.1 (γ i).point := by
    rw [show u = g.flow p.1 (γ i).point from rfl, ← g.flow.map_add, sub_add_cancel]
  have hm₂ : g.flow (q.2 - p.2) v = g.flow q.2 (γ j).point := by
    rw [show v = g.flow p.2 (γ j).point from rfl, ← g.flow.map_add, sub_add_cancel]
  have hmeet : g.base (g.flow (q.1 - p.1) u) = g.base (g.flow (q.2 - p.2) v) := by
    rw [hm₁, hm₂]
    exact hqP.2.2.2
  have htraceu : baseOrbitTrace g u = baseOrbitTrace g (γ i).point := baseOrbitTrace_flow g _ _
  have htracev : baseOrbitTrace g v = baseOrbitTrace g (γ j).point := baseOrbitTrace_flow g _ _
  rcases halt _ hq.1 _ hq.2 hmeet with ⟨ha, hb⟩ | ⟨he, hab⟩ | hr
  · exact Prod.ext (sub_eq_zero.mp ha) (sub_eq_zero.mp hb)
  · have hij : i = j :=
      hdistinct (htraceu.symm.trans ((congrArg (baseOrbitTrace g) he).trans htracev))
    have heq := hm₁.symm.trans ((congrArg₂ g.flow hab he).trans hm₂)
    subst j
    exact (hqP.2.2.1.resolve_left (not_not_intro rfl)
      (prime_flow_injective g (γ i) (hprim i) hqP.1 hqP.2.1 heq)).elim
  · have hr' : baseOrbitTrace g v = baseOrbitTrace g u :=
      (congrArg (baseOrbitTrace g) hr).trans (baseOrbitTrace_reverse g u)
    have hij : i = j := hdistinct (htraceu.symm.trans (hr'.symm.trans htracev))
    subst j
    exact (orbit_ne_reverse g (γ i).point p.1 p.2 hr).elim

end Grassmannian.Surfaces.Alternative
