module

public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.OrbitalCurrent.TransverseMeasure

/-!
# Provider for `GE-S4-orbit`: Orbital current identification

Proves `GrassmannianYangyang.Provider.orbitalCurrent` by constructing the centered transverse
counting measure `τ` supported on the distinct deck translates of the forward and reversed lifted
closed geodesic, verifying its lifted local-sheet disintegration against the full-period
symmetrized orbital measure, and summing fiber multiplicities under the unordered endpoint map.
-/

public noncomputable section

open Bundle Filter Function MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

open GrassmannianYangyang.Provider.OrientationCoverAxisCounting
open GrassmannianYangyang.Provider.OrbitalCurrent

/-! ### Verification of lifted disintegration and endpoint pushforward -/

section Assembly

private lemma weighted_pair_volume_eq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (γ : MarkedOrbit g) (q : ℕ) (L : ℝ)
    (hL_pos : 0 < L) (hT_eq : γ.period = (q : ℝ) * L)
    (hflow_L : ∀ t : ℝ, geodesicFlow g (t + L) γ.point = geodesicFlow g t γ.point)
    (hrev_flow_L : ∀ t : ℝ, geodesicFlow g (t + L) (reversal g γ.point) =
      geodesicFlow g t (reversal g γ.point))
    {S : Set (UnitSphere g)} (hS : MeasurableSet S) :
    ((q : ℝ≥0∞) * (2 : ℝ≥0∞)⁻¹) *
      (volume ({r | geodesicFlow g r γ.point ∈ S} ∩ Ioc 0 L) +
       volume ({r | geodesicFlow g r (reversal g γ.point) ∈ S} ∩ Ioc 0 L)) =
    ((Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure :
      FiniteMeasure (UnitSphere g)) : Measure (UnitSphere g)) S := by
  have hmul_f := period_multiple_volume g γ.point hL_pos hflow_L q hS
  have hmul_r := period_multiple_volume g (reversal g γ.point) hL_pos hrev_flow_L q hS
  have hper := period_mul_symmetrizedOrbit_apply g γ hS
  rw [← hT_eq] at hmul_f hmul_r
  rw [mul_comm (q : ℝ≥0∞), mul_assoc, mul_add, hmul_f, hmul_r, ← hper,
    ENNReal.inv_mul_cancel_left (by norm_num) (by simp)]; rfl

private lemma prod_map_countable_fst
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (y₀ : UnitSphere g) (S : Set C(ℝ, Disk)) [DecidablePred (· ∈ S)]
    (hS : S.Countable) (w : ℝ≥0∞) (hw : w ≠ ⊤) (init : C(ℝ, Disk) → UnitSphere g) :
    letI : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
    let τ : Measure C(ℝ, Disk) := w • Measure.count.restrict S
    let Φ : C(ℝ, Disk) × ℝ → Disk × UnitSphere g := fun z ↦ (z.1 z.2, geodesicFlow g z.2 (init z.1))
    let Φ' : C(ℝ, Disk) × ℝ → Disk × UnitSphere g := fun z ↦
      if z.1 ∈ S then Φ z else (⟨0, by simp⟩, y₀)
    SigmaFinite τ ∧ Measurable Φ' ∧ (∀ᵐ z ∂(τ.prod (volume : Measure ℝ)), z.1 ∈ S) ∧
      (τ.prod (volume : Measure ℝ)).map Φ = (τ.prod (volume : Measure ℝ)).map Φ' := by
  let _ : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
  have _ : BorelSpace C(ℝ, Disk) := ⟨rfl⟩
  let τ : Measure C(ℝ, Disk) := w • Measure.count.restrict S
  have hsf : SigmaFinite τ := sigmaFinite_smul_count_restrict_countable hS hw
  have hae : ∀ᵐ z ∂(τ.prod (volume : Measure ℝ)), z.1 ∈ S :=
    Measure.quasiMeasurePreserving_fst.ae <| by
      rw [ae_iff]; change τ Sᶜ = 0; simp [τ, Measure.restrict_apply hS.measurableSet.compl]
  have hmeas : Measurable (fun z : C(ℝ, Disk) × ℝ ↦
      if z.1 ∈ S then (z.1 z.2, geodesicFlow g z.2 (init z.1)) else (⟨0, by simp⟩, y₀)) :=
    measurable_prod_of_countable_fst hS (y₀ := (⟨0, by simp⟩, y₀))
      (fun c hc ↦ by
        simp only [hc, ↓reduceIte]
        exact c.continuous.measurable.prodMk
          ((geodesicFlow g).continuous continuous_id continuous_const).measurable)
      (fun c hc _ ↦ by simp [hc])
  exact ⟨hsf, hmeas, hae, Measure.map_congr (by filter_upwards [hae] with z hz; simp [hz])⟩

private lemma verify_lifted_sheet
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (hp : IsCoveringMap p)
      (_ : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
      (act : FundamentalGroup M o →* Equiv.Perm Disk)
      (_ : ∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = e (δ • e.symm z))
      (_ : ∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = z → δ = 1)
      (_ : Countable (FundamentalGroup M o))
      (γ : MarkedOrbit g) (q : ℕ) (L : ℝ) (g_act : FundamentalGroup M o)
      (c₀ c₀_rev : C(ℝ, Disk)) (fwdLine revLine : FundamentalGroup M o → C(ℝ, Disk))
      (s_fwd s_rev : FundamentalGroup M o → ℝ) (init : C(ℝ, Disk) → UnitSphere g),
      Function.Injective c₀ → Function.Injective c₀_rev → 0 < L → γ.period = (q : ℝ) * L →
      (∀ t : ℝ, p (c₀ t) = baseProjection g (geodesicFlow g t γ.point)) →
      (∀ t : ℝ, p (c₀_rev t) = baseProjection g (geodesicFlow g t (reversal g γ.point))) →
      (∀ t : ℝ, act g_act (c₀ t) = c₀ (t + L)) →
      (∀ t : ℝ, act g_act⁻¹ (c₀_rev t) = c₀_rev (t + L)) →
      (∀ t : ℝ, geodesicFlow g (t + L) γ.point = geodesicFlow g t γ.point) →
      (∀ t : ℝ, geodesicFlow g (t + L) (reversal g γ.point) =
        geodesicFlow g t (reversal g γ.point)) →
      (∀ δ t, fwdLine δ t = act δ (c₀ (t + s_fwd δ))) →
      (∀ δ t, revLine δ t = act δ (c₀_rev (t + s_rev δ))) →
      (∀ δ₁ δ₂, fwdLine δ₁ = fwdLine δ₂ ↔ ∃ k : ℤ, g_act ^ k = δ₂⁻¹ * δ₁) →
      (∀ δ₁ δ₂, revLine δ₁ = revLine δ₂ ↔ ∃ k : ℤ, (g_act⁻¹) ^ k = δ₂⁻¹ * δ₁) →
      Disjoint (range fwdLine) (range revLine) →
      (∀ δ, init (fwdLine δ) = geodesicFlow g (s_fwd δ) γ.point) →
      (∀ δ, init (revLine δ) = geodesicFlow g (s_rev δ) (reversal g γ.point)) →
      let τ : Measure C(ℝ, Disk) :=
        ((q : ℝ≥0∞) * (2 : ℝ≥0∞)⁻¹) • Measure.count.restrict (range fwdLine ∪ range revLine)
      let ν := Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure
      (endpointCurrent g p hp).1 ν ((τ.prod (volume : Measure ℝ)).map
        (fun z ↦ (z.1 z.2, geodesicFlow g z.2 (init z.1)))) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk); have _ : BorelSpace C(ℝ, Disk) := ⟨rfl⟩
  intro e p hp hpe act hact hfree hcount γ q L g_act c₀ c₀_rev fwdLine revLine s_fwd s_rev init
    hc_inj hrev_inj hL_pos hT_eq hc_proj hrev_proj hg_sh hrev_sh hflow_L hrev_flow_L hfwd_eq
    hrev_eq hfwd_iff hrev_iff hdisj_fr hinit_fwd hinit_rev
  classical
  have _ : Countable (FundamentalGroup M o) := hcount
  let w : ℝ≥0∞ := (q : ℝ≥0∞) * 2⁻¹; let S_all : Set C(ℝ, Disk) := range fwdLine ∪ range revLine
  have hS_count := (Set.countable_range fwdLine).union (Set.countable_range revLine)
  obtain ⟨_, hΦ'_meas, hae_prod, hmap_eq⟩ :=
    prod_map_countable_fst g γ.point S_all hS_count w (ENNReal.mul_ne_top (by simp) (by simp)) init
  refine ⟨?_, ?_⟩
  · rw [hmap_eq]
    have hmeq : MeasurableSet {y : Disk × UnitSphere g | p y.1 = baseProjection g y.2} :=
      (isClosed_eq (p.continuous.comp continuous_fst)
        ((baseProjection g).continuous.comp continuous_snd)).measurableSet
    refine (ae_map_iff hΦ'_meas.aemeasurable hmeq).mpr ?_
    filter_upwards [hae_prod] with z hz
    simp only [hz, ↓reduceIte]
    rcases hz with ⟨δ, hδ⟩ | ⟨δ, hδ⟩
    · rw [← hδ, hfwd_eq, hact, hpe, UniversalCover.isQuotientCoveringMap.map_smul, ← hpe,
        Homeomorph.apply_symm_apply, hc_proj, hinit_fwd, ← (geodesicFlow g).map_add]
    · rw [← hδ, hrev_eq, hact, hpe, UniversalCover.isQuotientCoveringMap.map_smul, ← hpe,
        Homeomorph.apply_symm_apply, hrev_proj, hinit_rev, ← (geodesicFlow g).map_add]
  · intro W hW hW_inj; ext A hA; rw [hmap_eq]
    have hpW_open : IsOpen (baseProjection g ⁻¹' (p '' W)) :=
      (hp.isOpenMap W hW).preimage (baseProjection g).continuous
    rw [Measure.map_apply continuous_snd.measurable hA,
      Measure.restrict_apply (hA.preimage continuous_snd.measurable), Measure.restrict_apply hA,
      show Prod.snd ⁻¹' A ∩ (W ×ˢ univ) = W ×ˢ A by ext ⟨_, _⟩; simp [and_comm],
      Measure.map_apply hΦ'_meas (hW.measurableSet.prod hA),
      Measure.prod_apply (hΦ'_meas (hW.measurableSet.prod hA))]
    have hτ_split : w • Measure.count.restrict S_all = w • Measure.count.restrict (range fwdLine) +
        w • Measure.count.restrict (range revLine) := by
      ext B hB; simp only [S_all, smul_apply, add_apply, smul_eq_mul, Measure.restrict_apply hB,
        inter_union_distrib_left]
      rw [measure_union (Disjoint.mono inter_subset_right inter_subset_right hdisj_fr)
        (hB.inter (Set.countable_range revLine).measurableSet), mul_add]
    rw [hτ_split, lintegral_add_measure, lintegral_smul_measure, lintegral_smul_measure,
      lintegral_count_restrict_countable (Set.countable_range fwdLine),
      lintegral_count_restrict_countable (Set.countable_range revLine)]
    have hcongr (c : C(ℝ, Disk)) (hc : c ∈ S_all) : volume (Prod.mk c ⁻¹'
        (fun z : C(ℝ, Disk) × ℝ ↦ if z.1 ∈ S_all then (z.1 z.2, geodesicFlow g z.2 (init z.1))
          else (⟨0, by simp⟩, γ.point)) ⁻¹' (W ×ˢ A)) =
        volume {t : ℝ | c t ∈ W ∧ geodesicFlow g t (init c) ∈ A} := by
      congr 1; ext t; simp [hc]
    simp_rw [fun x : range fwdLine ↦ hcongr x.1 (Or.inl x.2),
      fun x : range revLine ↦ hcongr x.1 (Or.inr x.2)]
    change w * _ + w * _ = _
    rw [coset_time_sum_eq_period_volume g o e p hpe act hact hfree hcount γ.point c₀ hc_inj L g_act
        hL_pos hc_proj hg_sh hflow_L fwdLine s_fwd init hfwd_eq hfwd_iff hinit_fwd W hW hW_inj A hA,
      coset_time_sum_eq_period_volume g o e p hpe act hact hfree hcount (reversal g γ.point) c₀_rev
        hrev_inj L g_act⁻¹ hL_pos hrev_proj hrev_sh hrev_flow_L revLine s_rev init hrev_eq hrev_iff
        hinit_rev W hW hW_inj A hA, ← mul_add]
    exact weighted_pair_volume_eq g γ q L hL_pos hT_eq hflow_L hrev_flow_L
      (hA.inter hpW_open.measurableSet)

private lemma verify_map_ends {Γ : Type*} [Group Γ] [Countable Γ]
    (transE : Γ → EndpointPair) (fwdLine revLine : Γ → C(ℝ, Disk))
    (ends : C(ℝ, Disk) → EndpointPair) (b : Γ) {m n q : ℕ} (hn_pos : 0 < n) (hmq : m = n * q)
    (hdisj_fr : Disjoint (range fwdLine) (range revLine))
    (hends_fwd : ∀ δ, ends (fwdLine δ) = transE δ)
    (hends_rev : ∀ δ, ends (revLine δ) = transE δ)
    (htrans_iff : ∀ δ₁ δ₂ : Γ, transE δ₁ = transE δ₂ ↔ ∃ k : ℤ, b ^ k = δ₂⁻¹ * δ₁)
    (hfwd_bk : ∀ (δ₀ : Γ) (k₁ k₂ : ℤ),
      fwdLine (δ₀ * b ^ k₁) = fwdLine (δ₀ * b ^ k₂) ↔ (n : ℤ) ∣ (k₁ - k₂))
    (hrev_bk : ∀ (δ₀ : Γ) (k₁ k₂ : ℤ),
      revLine (δ₀ * b ^ k₁) = revLine (δ₀ * b ^ k₂) ↔ (n : ℤ) ∣ (k₁ - k₂)) :
    letI : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
    Measurable ends →
    (((q : ℝ≥0∞) * (2 : ℝ≥0∞)⁻¹) •
        Measure.count.restrict (range fwdLine ∪ range revLine)).map ends =
      (m : ℝ≥0∞) • Measure.count.restrict (range transE) := by
  let _ : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
  have _ : BorelSpace C(ℝ, Disk) := ⟨rfl⟩
  intro hends_meas
  ext U hU
  rw [Measure.map_apply hends_meas hU]
  simp only [smul_apply, smul_eq_mul, Measure.restrict_apply hU,
    Measure.restrict_apply (hU.preimage hends_meas)]
  rw [inter_union_distrib_left, measure_union
    (Disjoint.mono inter_subset_right inter_subset_right hdisj_fr)
    ((hU.preimage hends_meas).inter (Set.countable_range revLine).measurableSet),
    inter_comm (ends ⁻¹' U), inter_comm (ends ⁻¹' U),
    fiber_count_eq_mul transE fwdLine ends hends_fwd b hn_pos htrans_iff hfwd_bk,
    fiber_count_eq_mul transE revLine ends hends_rev b hn_pos htrans_iff hrev_bk,
    ← two_mul, inter_comm (range transE)]
  have h2 : (2 : ℝ≥0∞)⁻¹ * 2 = 1 := ENNReal.inv_mul_cancel (by norm_num) (by simp)
  calc (q : ℝ≥0∞) * 2⁻¹ * (2 * ((n : ℝ≥0∞) * Measure.count (U ∩ range transE)))
      = (q : ℝ≥0∞) * (2⁻¹ * 2) * (n : ℝ≥0∞) * Measure.count (U ∩ range transE) := by ring
    _ = (n : ℝ≥0∞) * (q : ℝ≥0∞) * Measure.count (U ∩ range transE) := by rw [h2]; ring
    _ = (m : ℝ≥0∞) * Measure.count (U ∩ range transE) := by rw [hmq, Nat.cast_mul]

/-! ### Centered forward and reversed line families -/

private lemma centered_lines_eq_iff {Γ : Type*} [Group Γ]
    (act : Γ →* Equiv.Perm Disk) (g_act : Γ) (c₀ : C(ℝ, Disk))
    (hAct_iff : ∀ δ : Γ, (∃ s : ℝ, ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)) ↔ ∃ k : ℤ, g_act ^ k = δ)
    (hno_rev : ∀ (δ : Γ) (s : ℝ), ¬ ∀ t : ℝ, act δ (c₀ t) = c₀ (-(t + s)))
    (fwdLine revLine : Γ → C(ℝ, Disk)) (s_fwd s_rev : Γ → ℝ)
    (hfwd_eq : ∀ δ t, fwdLine δ t = act δ (c₀ (t + s_fwd δ)))
    (hrev_eq : ∀ δ t, revLine δ t = act δ (c₀ (-(t + s_rev δ))))
    (hfwd_cent : ∀ δ t, ‖(fwdLine δ 0).val‖ ≤ ‖(fwdLine δ t).val‖ ∧
      (‖(fwdLine δ 0).val‖ = ‖(fwdLine δ t).val‖ → 0 ≤ t))
    (hrev_cent : ∀ δ t, ‖(revLine δ 0).val‖ ≤ ‖(revLine δ t).val‖ ∧
      (‖(revLine δ 0).val‖ = ‖(revLine δ t).val‖ → 0 ≤ t)) :
    (∀ δ₁ δ₂, fwdLine δ₁ = fwdLine δ₂ ↔ ∃ k : ℤ, g_act ^ k = δ₂⁻¹ * δ₁) ∧
    (∀ δ₁ δ₂, revLine δ₁ = revLine δ₂ ↔ ∃ k : ℤ, (g_act⁻¹) ^ k = δ₂⁻¹ * δ₁) ∧
    Disjoint (range fwdLine) (range revLine) := by
  refine ⟨?_, ?_, ?_⟩
  · intro δ₁ δ₂; rw [← hAct_iff]; constructor
    · intro heq; refine ⟨s_fwd δ₂ - s_fwd δ₁, fun t ↦ ?_⟩
      have h1 := congrFun (congrArg DFunLike.coe heq) (t - s_fwd δ₁)
      rw [hfwd_eq, hfwd_eq, sub_add_cancel] at h1
      have h2 := congrArg (act δ₂⁻¹) h1
      rw [← Equiv.Perm.mul_apply, ← map_mul, ← Equiv.Perm.mul_apply, ← map_mul,
        inv_mul_cancel, map_one, Equiv.Perm.one_apply] at h2
      rw [h2]; congr 1; ring
    · rintro ⟨s, hs⟩
      have hsh : ∀ t, fwdLine δ₁ t = fwdLine δ₂ (t + (s_fwd δ₁ + s - s_fwd δ₂)) := fun t ↦ by
        rw [hfwd_eq, hfwd_eq]
        have h1 := congrArg (act δ₂) (hs (t + s_fwd δ₁))
        rw [← Equiv.Perm.mul_apply, ← map_mul, mul_inv_cancel_left] at h1
        rw [h1]; congr 2; ring
      have h0 := eq_of_centered_shift (hfwd_cent δ₁) (hfwd_cent δ₂) hsh
      ext t; simpa [h0] using congrArg Subtype.val (hsh t)
  · intro δ₁ δ₂; constructor
    · intro heq
      have h1 : ∃ s : ℝ, ∀ t, act (δ₂⁻¹ * δ₁) (c₀ t) = c₀ (t + s) := by
        refine ⟨s_rev δ₁ - s_rev δ₂, fun t ↦ ?_⟩
        have h2 := congrFun (congrArg DFunLike.coe heq) (-t - s_rev δ₁)
        rw [hrev_eq, hrev_eq, sub_add_cancel, neg_neg] at h2
        have h3 := congrArg (act δ₂⁻¹) h2
        rw [← Equiv.Perm.mul_apply, ← map_mul, ← Equiv.Perm.mul_apply, ← map_mul,
          inv_mul_cancel, map_one, Equiv.Perm.one_apply] at h3
        rw [h3]; congr 1; ring
      obtain ⟨k, hk⟩ := (hAct_iff _).mp h1
      exact ⟨-k, by rw [inv_zpow, zpow_neg, inv_inv, hk]⟩
    · rintro ⟨k, hk⟩
      obtain ⟨s, hs⟩ := (hAct_iff (δ₂⁻¹ * δ₁)).mpr ⟨-k, by rw [zpow_neg, ← inv_zpow]; exact hk⟩
      have hsh : ∀ t, revLine δ₁ t = revLine δ₂ (t + (s_rev δ₁ - s - s_rev δ₂)) := fun t ↦ by
        rw [hrev_eq, hrev_eq]
        have h1 := congrArg (act δ₂) (hs (-(t + s_rev δ₁)))
        rw [← Equiv.Perm.mul_apply, ← map_mul, mul_inv_cancel_left] at h1
        rw [h1]; congr 2; ring
      have h0 := eq_of_centered_shift (hrev_cent δ₁) (hrev_cent δ₂) hsh
      ext t; simpa [h0] using congrArg Subtype.val (hsh t)
  · rw [Set.disjoint_left]; rintro _ ⟨δ₁, rfl⟩ ⟨δ₂, heq⟩
    apply hno_rev (δ₂⁻¹ * δ₁) (s_rev δ₂ - s_fwd δ₁); intro t
    have h1 := congrFun (congrArg DFunLike.coe heq) (t - s_fwd δ₁)
    rw [hrev_eq, hfwd_eq, sub_add_cancel] at h1
    have h2 := congrArg (act δ₂⁻¹) h1.symm
    rw [← Equiv.Perm.mul_apply, ← map_mul, ← Equiv.Perm.mul_apply, ← map_mul,
      inv_mul_cancel, map_one, Equiv.Perm.one_apply] at h2
    rw [h2]; congr 1; ring

private lemma centered_lines_setup
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ (e : UniversalCover o ≃ₜ Disk)
      (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
      (boundary : FundamentalGroup M o →* (UnitCircle ≃ₜ UnitCircle))
      (act : FundamentalGroup M o →* Equiv.Perm Disk),
      (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = e (δ • e.symm z)) →
      (∀ (δ : FundamentalGroup M o) (z : Disk),
        (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val) →
      (∀ (δ : FundamentalGroup M o) (z : UnitCircle),
        (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
      ∀ (g_act : FundamentalGroup M o) (a_c b_c : UnitCircle) (c₀ : C(ℝ, Disk)),
        Tendsto (fun t ↦ (c₀ t).val) atBot (𝓝 a_c.val) →
        Tendsto (fun t ↦ (c₀ t).val) atTop (𝓝 b_c.val) →
        (∀ δ : FundamentalGroup M o,
          (∃ s : ℝ, ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)) ↔ ∃ k : ℤ, g_act ^ k = δ) →
        (∀ (δ : FundamentalGroup M o) (s : ℝ), ¬ ∀ t : ℝ, act δ (c₀ t) = c₀ (-(t + s))) →
        let c₀_rev : C(ℝ, Disk) := ⟨fun t ↦ c₀ (-t), c₀.continuous.comp continuous_neg⟩
        ∃ (fwdLine revLine : FundamentalGroup M o → C(ℝ, Disk))
          (s_fwd s_rev : FundamentalGroup M o → ℝ),
          (∀ δ t, fwdLine δ t = act δ (c₀ (t + s_fwd δ))) ∧
          (∀ δ t, revLine δ t = act δ (c₀_rev (t + s_rev δ))) ∧
          (∀ δ t, ‖(fwdLine δ 0).val‖ ≤ ‖(fwdLine δ t).val‖ ∧
            (‖(fwdLine δ 0).val‖ = ‖(fwdLine δ t).val‖ → 0 ≤ t)) ∧
          (∀ δ t, ‖(revLine δ 0).val‖ ≤ ‖(revLine δ t).val‖ ∧
            (‖(revLine δ 0).val‖ = ‖(revLine δ t).val‖ → 0 ≤ t)) ∧
          (∀ δ₁ δ₂, fwdLine δ₁ = fwdLine δ₂ ↔ ∃ k : ℤ, g_act ^ k = δ₂⁻¹ * δ₁) ∧
          (∀ δ₁ δ₂, revLine δ₁ = revLine δ₂ ↔ ∃ k : ℤ, (g_act⁻¹) ^ k = δ₂⁻¹ * δ₁) ∧
          Disjoint (range fwdLine) (range revLine) ∧
          (∀ δ, Tendsto (fun t ↦ (fwdLine δ t).val) atBot (𝓝 (boundary δ a_c).val) ∧
            Tendsto (fun t ↦ (fwdLine δ t).val) atTop (𝓝 (boundary δ b_c).val)) ∧
          (∀ δ, Tendsto (fun t ↦ (revLine δ t).val) atBot (𝓝 (boundary δ b_c).val) ∧
            Tendsto (fun t ↦ (revLine δ t).val) atTop (𝓝 (boundary δ a_c).val)) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  intro e deck boundary act hact hact_deck hdeck_bdy g_act a_c b_c c₀ ha_c hb_c hAct_iff hno_rev
  have _ : ContinuousConstSMul (FundamentalGroup M o) (UniversalCover o) :=
    UniversalCover.isQuotientCoveringMap.toContinuousConstSMul
  let actC (δ : FundamentalGroup M o) (c : C(ℝ, Disk)) : C(ℝ, Disk) :=
    ⟨fun t ↦ act δ (c t),
      (e.continuous.comp ((e.symm.continuous.comp c.continuous).const_smul δ)).congr
        fun t ↦ (hact δ (c t)).symm⟩
  let c₀_rev : C(ℝ, Disk) := ⟨fun t ↦ c₀ (-t), c₀.continuous.comp continuous_neg⟩
  have hlim_act (δ : FundamentalGroup M o) (c : C(ℝ, Disk)) (w : UnitCircle)
      {l : Filter ℝ} (hc : Tendsto (fun t ↦ (c t).val) l (𝓝 w.val)) :
      Tendsto (fun t ↦ (actC δ c t).val) l (𝓝 (boundary δ w).val) := by
    have hcl : Tendsto (fun t ↦
        (⟨(c t).val, Metric.ball_subset_closedBall (c t).property⟩ : ClosedDisk))
        l (𝓝 ⟨w.val, Metric.sphere_subset_closedBall w.property⟩) := tendsto_subtype_rng.mpr hc
    simpa only [Function.comp_def, actC, ContinuousMap.coe_mk, hact_deck, hdeck_bdy] using
      continuous_subtypeVal.continuousAt.tendsto.comp (((deck δ).continuous.tendsto _).comp hcl)
  let s_fwd (δ : FundamentalGroup M o) : ℝ :=
    (exists_earliest_closest (actC δ c₀) (hlim_act δ c₀ a_c ha_c) (hlim_act δ c₀ b_c hb_c)).choose
  let s_rev (δ : FundamentalGroup M o) : ℝ :=
    (exists_earliest_closest (actC δ c₀_rev)
      (hlim_act δ c₀_rev b_c (hb_c.comp tendsto_neg_atBot_atTop))
      (hlim_act δ c₀_rev a_c (ha_c.comp tendsto_neg_atTop_atBot))).choose
  let fwdLine (δ : FundamentalGroup M o) : C(ℝ, Disk) :=
    ⟨fun t ↦ actC δ c₀ (t + s_fwd δ),
      (actC δ c₀).continuous.comp (continuous_id.add continuous_const)⟩
  let revLine (δ : FundamentalGroup M o) : C(ℝ, Disk) :=
    ⟨fun t ↦ actC δ c₀_rev (t + s_rev δ),
      (actC δ c₀_rev).continuous.comp (continuous_id.add continuous_const)⟩
  have hfwd_cent (δ : FundamentalGroup M o) (t : ℝ) :
      ‖(fwdLine δ 0).val‖ ≤ ‖(fwdLine δ t).val‖ ∧
        (‖(fwdLine δ 0).val‖ = ‖(fwdLine δ t).val‖ → 0 ≤ t) := by
    simpa [fwdLine] using (exists_earliest_closest (actC δ c₀) (hlim_act δ c₀ a_c ha_c)
      (hlim_act δ c₀ b_c hb_c)).choose_spec t
  have hrev_cent (δ : FundamentalGroup M o) (t : ℝ) :
      ‖(revLine δ 0).val‖ ≤ ‖(revLine δ t).val‖ ∧
        (‖(revLine δ 0).val‖ = ‖(revLine δ t).val‖ → 0 ≤ t) := by
    simpa [revLine] using (exists_earliest_closest (actC δ c₀_rev)
      (hlim_act δ c₀_rev b_c (hb_c.comp tendsto_neg_atBot_atTop))
      (hlim_act δ c₀_rev a_c (ha_c.comp tendsto_neg_atTop_atBot))).choose_spec t
  obtain ⟨hfwd_iff, hrev_iff, hdisj_fr⟩ := centered_lines_eq_iff act g_act c₀ hAct_iff hno_rev
    fwdLine revLine s_fwd s_rev (fun _ _ ↦ rfl) (fun _ _ ↦ rfl) hfwd_cent hrev_cent
  refine ⟨fwdLine, revLine, s_fwd, s_rev, fun _ _ ↦ rfl, fun _ _ ↦ rfl, hfwd_cent, hrev_cent,
    hfwd_iff, hrev_iff, hdisj_fr, fun δ ↦ ?_, fun δ ↦ ?_⟩
  · exact ⟨(hlim_act δ c₀ a_c ha_c).comp (tendsto_id.atBot_add tendsto_const_nhds),
      (hlim_act δ c₀ b_c hb_c).comp (tendsto_id.atTop_add tendsto_const_nhds)⟩
  · exact ⟨(hlim_act δ c₀_rev b_c (hb_c.comp tendsto_neg_atBot_atTop)).comp
        (tendsto_id.atBot_add tendsto_const_nhds),
      (hlim_act δ c₀_rev a_c (ha_c.comp tendsto_neg_atTop_atBot)).comp
        (tendsto_id.atTop_add tendsto_const_nhds)⟩

private lemma init_shift_eq {Γ : Type*} [Group Γ]
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (act : Γ →* Equiv.Perm Disk) (x : UnitSphere g) (c : C(ℝ, Disk))
    (hc_inj : Function.Injective c) (L : ℝ) (ga : Γ) (hsh : ∀ t, act ga (c t) = c (t + L))
    (hfl : ∀ t, geodesicFlow g (t + L) x = geodesicFlow g t x)
    (line : Γ → C(ℝ, Disk)) (s : Γ → ℝ) (heq : ∀ δ t, line δ t = act δ (c (t + s δ)))
    {δ₁ δ₂ : Γ} (hln : line δ₁ = line δ₂) (k : ℤ) (hk : ga ^ k = δ₂⁻¹ * δ₁) :
    geodesicFlow g (s δ₁) x = geodesicFlow g (s δ₂) x := by
  have h1 := congrFun (congrArg DFunLike.coe hln) 0
  rw [heq, heq] at h1
  have h2 := congrArg (act δ₂⁻¹) h1
  rw [← Equiv.Perm.mul_apply, ← map_mul, ← Equiv.Perm.mul_apply, ← map_mul,
    inv_mul_cancel, map_one, Equiv.Perm.one_apply, ← hk, zpow_translation act c hsh k] at h2
  rw [show s δ₂ = s δ₁ + (k : ℝ) * L by linarith [hc_inj h2], flow_zmul_L g x hfl k]

private lemma centered_init_and_ends
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
    ∀ (boundary : FundamentalGroup M o →* (UnitCircle ≃ₜ UnitCircle))
      (act : FundamentalGroup M o →* Equiv.Perm Disk) (_ : Countable (FundamentalGroup M o))
      (γ : MarkedOrbit g) (b : FundamentalGroup M o) (n : ℕ) (L : ℝ)
      (g_act : FundamentalGroup M o) (a₀ b₀ : UnitCircle) (hab₀ : a₀ ≠ b₀)
      (c₀ c₀_rev : C(ℝ, Disk)) (fwdLine revLine : FundamentalGroup M o → C(ℝ, Disk))
      (s_fwd s_rev : FundamentalGroup M o → ℝ),
      let transE : FundamentalGroup M o → EndpointPair := fun δ ↦
        mkE (boundary δ a₀) (boundary δ b₀) (fun heq ↦ hab₀ ((boundary δ).injective heq))
      Function.Injective c₀ → Function.Injective c₀_rev →
      (∀ δ : FundamentalGroup M o, transE δ = mkE a₀ b₀ hab₀ ↔ ∃ k : ℤ, b ^ k = δ) →
      (g_act = b ^ n ∨ g_act = (b ^ n)⁻¹) →
      (∀ t : ℝ, act g_act (c₀ t) = c₀ (t + L)) →
      (∀ t : ℝ, act g_act⁻¹ (c₀_rev t) = c₀_rev (t + L)) →
      (∀ t : ℝ, geodesicFlow g (t + L) γ.point = geodesicFlow g t γ.point) →
      (∀ t : ℝ, geodesicFlow g (t + L) (reversal g γ.point) =
        geodesicFlow g t (reversal g γ.point)) →
      (∀ δ t, fwdLine δ t = act δ (c₀ (t + s_fwd δ))) →
      (∀ δ t, revLine δ t = act δ (c₀_rev (t + s_rev δ))) →
      (∀ δ₁ δ₂, fwdLine δ₁ = fwdLine δ₂ ↔ ∃ k : ℤ, g_act ^ k = δ₂⁻¹ * δ₁) →
      (∀ δ₁ δ₂, revLine δ₁ = revLine δ₂ ↔ ∃ k : ℤ, (g_act⁻¹) ^ k = δ₂⁻¹ * δ₁) →
      Disjoint (range fwdLine) (range revLine) →
      ∃ (init : C(ℝ, Disk) → UnitSphere g) (ends : C(ℝ, Disk) → EndpointPair),
        Measurable init ∧ Measurable ends ∧
        (∀ δ, init (fwdLine δ) = geodesicFlow g (s_fwd δ) γ.point) ∧
        (∀ δ, init (revLine δ) = geodesicFlow g (s_rev δ) (reversal g γ.point)) ∧
        (∀ δ, ends (fwdLine δ) = transE δ) ∧ (∀ δ, ends (revLine δ) = transE δ) ∧
        (∀ δ₁ δ₂, transE δ₁ = transE δ₂ ↔ ∃ k : ℤ, b ^ k = δ₂⁻¹ * δ₁) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
  have _ : BorelSpace C(ℝ, Disk) := ⟨rfl⟩
  intro boundary act hcount γ b n L g_act a₀ b₀ hab₀ c₀ c₀_rev fwdLine revLine s_fwd s_rev transE
    hc_inj hrev_inj hideal hg_pow hg_sh hrev_sh hflow_L hrev_flow_L hfwd_eq hrev_eq hfwd_iff
    hrev_iff hdisj_fr
  classical
  have _ : Countable (FundamentalGroup M o) := hcount
  let S_all : Set C(ℝ, Disk) := range fwdLine ∪ range revLine
  have hS_count : S_all.Countable :=
    (Set.countable_range fwdLine).union (Set.countable_range revLine)
  let init (c : C(ℝ, Disk)) : UnitSphere g :=
    if h1 : c ∈ range fwdLine then geodesicFlow g (s_fwd h1.choose) γ.point
    else if h2 : c ∈ range revLine then geodesicFlow g (s_rev h2.choose) (reversal g γ.point)
    else γ.point
  let ends (c : C(ℝ, Disk)) : EndpointPair :=
    if h1 : c ∈ range fwdLine then transE h1.choose
    else if h2 : c ∈ range revLine then transE h2.choose
    else mkE a₀ b₀ hab₀
  have htrans_iff (δ₁ δ₂ : FundamentalGroup M o) :
      transE δ₁ = transE δ₂ ↔ ∃ k : ℤ, b ^ k = δ₂⁻¹ * δ₁ := by
    rw [← hideal (δ₂⁻¹ * δ₁), mkE_eq_iff, mkE_eq_iff]
    simp only [map_mul, map_inv, Homeomorph.mul_apply, Homeomorph.inv_apply,
      Homeomorph.symm_apply_eq]
  have hg_pow_b (k : ℤ) : ∃ j : ℤ, b ^ j = g_act ^ k := by
    rcases hg_pow with rfl | rfl
    · exact ⟨(n : ℤ) * k, by rw [zpow_mul, zpow_natCast]⟩
    · exact ⟨-((n : ℤ) * k), by rw [zpow_neg, zpow_mul, zpow_natCast, inv_zpow]⟩
  refine ⟨init, ends,
    measurable_of_eq_const_outside_countable hS_count (y₀ := γ.point) (fun c hc ↦ by
      simp only [init, S_all, mem_union, not_or] at hc ⊢; simp [hc.1, hc.2]),
    measurable_of_eq_const_outside_countable hS_count (y₀ := mkE a₀ b₀ hab₀) (fun c hc ↦ by
      simp only [ends, S_all, mem_union, not_or] at hc ⊢; simp [hc.1, hc.2]),
    ?_, ?_, ?_, ?_, htrans_iff⟩
  · intro δ; have hm : fwdLine δ ∈ range fwdLine := ⟨δ, rfl⟩
    simp only [init, hm, ↓reduceDIte]
    obtain ⟨k, hk⟩ := (hfwd_iff hm.choose δ).mp hm.choose_spec
    exact init_shift_eq g act γ.point c₀ hc_inj L g_act hg_sh hflow_L fwdLine s_fwd hfwd_eq
      hm.choose_spec k hk
  · intro δ
    have hnf : revLine δ ∉ range fwdLine := fun h1 ↦ Set.disjoint_left.mp hdisj_fr h1 ⟨δ, rfl⟩
    have hm : revLine δ ∈ range revLine := ⟨δ, rfl⟩
    simp only [init, hnf, hm, ↓reduceDIte]
    obtain ⟨k, hk⟩ := (hrev_iff hm.choose δ).mp hm.choose_spec
    exact init_shift_eq g act (reversal g γ.point) c₀_rev hrev_inj L g_act⁻¹ hrev_sh hrev_flow_L
      revLine s_rev hrev_eq hm.choose_spec k hk
  · intro δ; have hm : fwdLine δ ∈ range fwdLine := ⟨δ, rfl⟩
    simp only [ends, hm, ↓reduceDIte]
    obtain ⟨k, hk⟩ := (hfwd_iff hm.choose δ).mp hm.choose_spec
    obtain ⟨j, hj⟩ := hg_pow_b k
    exact (htrans_iff hm.choose δ).mpr ⟨j, hj.trans hk⟩
  · intro δ
    have hnf : revLine δ ∉ range fwdLine := fun h1 ↦ Set.disjoint_left.mp hdisj_fr h1 ⟨δ, rfl⟩
    have hm : revLine δ ∈ range revLine := ⟨δ, rfl⟩
    simp only [ends, hnf, hm, ↓reduceDIte]
    obtain ⟨k, hk⟩ := (hrev_iff hm.choose δ).mp hm.choose_spec
    obtain ⟨j, hj⟩ := hg_pow_b (-k)
    exact (htrans_iff hm.choose δ).mpr ⟨j, hj.trans (by rw [zpow_neg, ← inv_zpow]; exact hk)⟩

private lemma rev_curve_props {Γ : Type*} [Group Γ]
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (p : C(Disk, M)) (act : Γ →* Equiv.Perm Disk)
    (γ : MarkedOrbit g) (L : ℝ) (g_act : Γ) (c₀ : C(ℝ, Disk))
    (hc_inj : Function.Injective c₀)
    (hc_proj : ∀ t : ℝ, p (c₀ t) = baseProjection g (geodesicFlow g t γ.point))
    (hg_sh : ∀ t : ℝ, act g_act (c₀ t) = c₀ (t + L))
    (hflow_L : ∀ t : ℝ, geodesicFlow g (t + L) γ.point = geodesicFlow g t γ.point) :
    let c₀_rev : C(ℝ, Disk) := ⟨fun t ↦ c₀ (-t), c₀.continuous.comp continuous_neg⟩
    Function.Injective c₀_rev ∧
    (∀ t : ℝ, p (c₀_rev t) = baseProjection g (geodesicFlow g t (reversal g γ.point))) ∧
    (∀ t : ℝ, act g_act⁻¹ (c₀_rev t) = c₀_rev (t + L)) ∧
    (∀ t : ℝ, geodesicFlow g (t + L) (reversal g γ.point) =
      geodesicFlow g t (reversal g γ.point)) := by
  refine ⟨fun s t heq ↦ neg_inj.mp (hc_inj heq), fun t ↦ ?_, fun t ↦ ?_, fun t ↦ ?_⟩
  · change p (c₀ (-t)) = _; rw [hc_proj (-t), g.flow_reverse t γ.point]; rfl
  · change act g_act⁻¹ (c₀ (-t)) = c₀ (-(t + L))
    have h1 := hg_sh (-(t + L)); rw [show -(t + L) + L = -t by ring] at h1
    simpa [← Equiv.Perm.mul_apply, ← map_mul] using (congrArg (act g_act⁻¹) h1).symm
  · rw [g.flow_reverse, g.flow_reverse]; congr 1
    have h1 := hflow_L (-(t + L)); rw [show -(t + L) + L = -t by ring] at h1; exact h1.symm

private lemma verify_ae_ends {Γ : Type*} [Group Γ]
    (boundary : Γ →* (UnitCircle ≃ₜ UnitCircle)) (a₀ b₀ a_c b_c : UnitCircle)
    (hab₀ : a₀ ≠ b₀) (hab_c : a_c ≠ b_c) (hmk_eq : mkE a_c b_c hab_c = mkE a₀ b₀ hab₀)
    (fwdLine revLine : Γ → C(ℝ, Disk)) (ends : C(ℝ, Disk) → EndpointPair)
    (hends_fwd : ∀ δ, ends (fwdLine δ) =
      mkE (boundary δ a₀) (boundary δ b₀) (fun heq ↦ hab₀ ((boundary δ).injective heq)))
    (hends_rev : ∀ δ, ends (revLine δ) =
      mkE (boundary δ a₀) (boundary δ b₀) (fun heq ↦ hab₀ ((boundary δ).injective heq)))
    (hfwd_lim : ∀ δ, Tendsto (fun t ↦ (fwdLine δ t).val) atBot (𝓝 (boundary δ a_c).val) ∧
      Tendsto (fun t ↦ (fwdLine δ t).val) atTop (𝓝 (boundary δ b_c).val))
    (hrev_lim : ∀ δ, Tendsto (fun t ↦ (revLine δ t).val) atBot (𝓝 (boundary δ b_c).val) ∧
      Tendsto (fun t ↦ (revLine δ t).val) atTop (𝓝 (boundary δ a_c).val))
    {c : C(ℝ, Disk)} (hc : c ∈ range fwdLine ∪ range revLine) :
    ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val := by
  rcases hc with ⟨δ, rfl⟩ | ⟨δ, rfl⟩
  · refine ⟨(boundary δ a_c).val, (boundary δ b_c).val, (hfwd_lim δ).1, (hfwd_lim δ).2, ?_⟩
    rw [hends_fwd]
    rcases (mkE_eq_iff hab_c hab₀).mp hmk_eq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rfl
    · exact Prod.ext (add_comm _ _) (mul_comm _ _)
  · refine ⟨(boundary δ b_c).val, (boundary δ a_c).val, (hrev_lim δ).1, (hrev_lim δ).2, ?_⟩
    rw [hends_rev]
    rcases (mkE_eq_iff hab_c hab₀).mp hmk_eq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact Prod.ext (add_comm _ _) (mul_comm _ _)
    · rfl

private lemma bk_coset_iff {Γ : Type*} [Group Γ] (act : Γ →* Equiv.Perm Disk)
    (b g_act : Γ) (n : ℕ) (c₀ : C(ℝ, Disk)) (fwdLine revLine : Γ → C(ℝ, Disk))
    (hAct_iff : ∀ δ : Γ, (∃ s : ℝ, ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)) ↔ ∃ k : ℤ, g_act ^ k = δ)
    (hbk_iff : ∀ k : ℤ, (∃ s : ℝ, ∀ t : ℝ, act (b ^ k) (c₀ t) = c₀ (t + s)) ↔ (n : ℤ) ∣ k)
    (hfwd_iff : ∀ δ₁ δ₂, fwdLine δ₁ = fwdLine δ₂ ↔ ∃ k : ℤ, g_act ^ k = δ₂⁻¹ * δ₁)
    (hrev_iff : ∀ δ₁ δ₂, revLine δ₁ = revLine δ₂ ↔ ∃ k : ℤ, (g_act⁻¹) ^ k = δ₂⁻¹ * δ₁) :
    (∀ (δ₀ : Γ) (k₁ k₂ : ℤ),
      fwdLine (δ₀ * b ^ k₁) = fwdLine (δ₀ * b ^ k₂) ↔ (n : ℤ) ∣ (k₁ - k₂)) ∧
    (∀ (δ₀ : Γ) (k₁ k₂ : ℤ),
      revLine (δ₀ * b ^ k₁) = revLine (δ₀ * b ^ k₂) ↔ (n : ℤ) ∣ (k₁ - k₂)) := by
  have hconj (δ₀ : Γ) (k₁ k₂ : ℤ) : (δ₀ * b ^ k₂)⁻¹ * (δ₀ * b ^ k₁) = b ^ (k₁ - k₂) := by
    rw [mul_inv_rev, mul_assoc, ← mul_assoc δ₀⁻¹ δ₀, inv_mul_cancel, one_mul, ← zpow_neg,
      ← zpow_add, neg_add_eq_sub]
  refine ⟨fun δ₀ k₁ k₂ ↦ by rw [hfwd_iff, ← hAct_iff, hconj]; exact hbk_iff (k₁ - k₂),
    fun δ₀ k₁ k₂ ↦ ?_⟩
  rw [hrev_iff, show (∃ k : ℤ, (g_act⁻¹) ^ k = (δ₀ * b ^ k₂)⁻¹ * (δ₀ * b ^ k₁)) ↔
    ∃ k : ℤ, g_act ^ k = (δ₀ * b ^ k₂)⁻¹ * (δ₀ * b ^ k₁) from
    ⟨fun ⟨k, hk⟩ ↦ ⟨-k, by rw [zpow_neg, ← inv_zpow]; exact hk⟩,
     fun ⟨k, hk⟩ ↦ ⟨-k, by rw [inv_zpow, zpow_neg, inv_inv]; exact hk⟩⟩,
    ← hAct_iff, hconj]
  exact hbk_iff (k₁ - k₂)

private lemma orbitalCurrent_assemble
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (hp : IsCoveringMap p)
      (_ : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
      (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
      (boundary : FundamentalGroup M o →* (UnitCircle ≃ₜ UnitCircle))
      (act : FundamentalGroup M o →* Equiv.Perm Disk)
      (_ : ∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = e (δ • e.symm z))
      (_ : ∀ (δ : FundamentalGroup M o) (z : Disk),
        (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
      (_ : ∀ (δ : FundamentalGroup M o) (z : UnitCircle),
        (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
      (_ : ∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = z → δ = 1)
      (_ : Countable (FundamentalGroup M o))
      (γ : MarkedOrbit g) (b : FundamentalGroup M o) (m n q : ℕ) (L : ℝ)
      (g_act : FundamentalGroup M o) (a₀ b₀ a_c b_c : UnitCircle)
      (hab₀ : a₀ ≠ b₀) (hab_c : a_c ≠ b_c) (c₀ : C(ℝ, Disk)),
      (∀ t : ℝ, p (c₀ t) = baseProjection g (geodesicFlow g t γ.point)) →
      Tendsto (fun t ↦ (c₀ t).val) atBot (𝓝 a_c.val) →
      Tendsto (fun t ↦ (c₀ t).val) atTop (𝓝 b_c.val) →
      Function.Injective c₀ → mkE a_c b_c hab_c = mkE a₀ b₀ hab₀ →
      (∀ δ : FundamentalGroup M o,
        mkE (boundary δ a₀) (boundary δ b₀) (fun heq ↦ hab₀ ((boundary δ).injective heq)) =
          mkE a₀ b₀ hab₀ ↔ ∃ k : ℤ, b ^ k = δ) →
      0 < n → m = n * q → 0 < L → γ.period = (q : ℝ) * L →
      (g_act = b ^ n ∨ g_act = (b ^ n)⁻¹) →
      (∀ t : ℝ, act g_act (c₀ t) = c₀ (t + L)) →
      (∀ t : ℝ, geodesicFlow g (t + L) γ.point = geodesicFlow g t γ.point) →
      (∀ δ : FundamentalGroup M o,
        (∃ s : ℝ, ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)) ↔ ∃ k : ℤ, g_act ^ k = δ) →
      (∀ k : ℤ, (∃ s : ℝ, ∀ t : ℝ, act (b ^ k) (c₀ t) = c₀ (t + s)) ↔ (n : ℤ) ∣ k) →
      (∀ (δ : FundamentalGroup M o) (s : ℝ), ¬ ∀ t : ℝ, act δ (c₀ t) = c₀ (-(t + s))) →
      letI : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
      let ν := Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure
      let transE : FundamentalGroup M o → EndpointPair := fun δ ↦
        mkE (boundary δ a₀) (boundary δ b₀) (fun heq ↦ hab₀ ((boundary δ).injective heq))
      ∃ (τ : Measure C(ℝ, Disk)) (ends : C(ℝ, Disk) → EndpointPair),
        (endpointCurrent g p hp).2.1 ν τ ∧ Measurable ends ∧
        (∀ᵐ c ∂τ, ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val) ∧
        τ.map ends = (m : ℝ≥0∞) • Measure.count.restrict (range transE) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  intro e p hp hpe deck boundary act hact hact_deck hdeck_bdy hfree hcount γ b m n q L g_act
    a₀ b₀ a_c b_c hab₀ hab_c c₀ hc_proj ha_c hb_c hc_inj hmk_eq hideal hn_pos hmq hL_pos
    hT_eq hg_pow hg_sh hflow_L hAct_iff hbk_iff hno_rev
  have _ : Countable (FundamentalGroup M o) := hcount
  let _ : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
  have _ : BorelSpace C(ℝ, Disk) := ⟨rfl⟩
  let c₀_rev : C(ℝ, Disk) := ⟨fun t ↦ c₀ (-t), c₀.continuous.comp continuous_neg⟩
  obtain ⟨hrev_inj, hrev_proj, hrev_sh, hrev_flow_L⟩ :=
    rev_curve_props g p act γ L g_act c₀ hc_inj hc_proj hg_sh hflow_L
  obtain ⟨fwdLine, revLine, s_fwd, s_rev, hfwd_eq, hrev_eq, hfwd_cent, hrev_cent, hfwd_iff,
    hrev_iff, hdisj_fr, hfwd_lim, hrev_lim⟩ :=
    centered_lines_setup (B := B) o e deck boundary act hact hact_deck hdeck_bdy g_act a_c b_c c₀
      ha_c hb_c hAct_iff hno_rev
  obtain ⟨init, ends, hinit_meas, hends_meas, hinit_fwd, hinit_rev, hends_fwd, hends_rev,
    htrans_iff⟩ := centered_init_and_ends g o boundary act hcount γ b n L g_act a₀ b₀ hab₀ c₀
      c₀_rev fwdLine revLine s_fwd s_rev hc_inj hrev_inj hideal hg_pow hg_sh hrev_sh hflow_L
      hrev_flow_L hfwd_eq hrev_eq hfwd_iff hrev_iff hdisj_fr
  obtain ⟨hfwd_bk, hrev_bk⟩ :=
    bk_coset_iff act b g_act n c₀ fwdLine revLine hAct_iff hbk_iff hfwd_iff hrev_iff
  let S_all : Set C(ℝ, Disk) := range fwdLine ∪ range revLine
  have hS_count : S_all.Countable :=
    (Set.countable_range fwdLine).union (Set.countable_range revLine)
  let τ : Measure C(ℝ, Disk) := ((q : ℝ≥0∞) * (2 : ℝ≥0∞)⁻¹) • Measure.count.restrict S_all
  have hae_τ : ∀ᵐ c ∂τ, c ∈ S_all := by
    rw [ae_iff]; change τ S_allᶜ = 0
    simp [τ, Measure.restrict_apply hS_count.measurableSet.compl]
  refine ⟨τ, ends,
    ⟨sigmaFinite_smul_count_restrict_countable hS_count (ENNReal.mul_ne_top (by simp) (by simp)),
     init, hinit_meas, ?_,
     verify_lifted_sheet g o e p hp hpe act hact hfree hcount γ q L g_act c₀ c₀_rev fwdLine revLine
       s_fwd s_rev init hc_inj hrev_inj hL_pos hT_eq hc_proj hrev_proj hg_sh hrev_sh hflow_L
       hrev_flow_L hfwd_eq hrev_eq hfwd_iff hrev_iff hdisj_fr hinit_fwd hinit_rev⟩,
    hends_meas, hae_τ.mono fun _ hc ↦
      verify_ae_ends boundary a₀ b₀ a_c b_c hab₀ hab_c hmk_eq fwdLine revLine ends
        hends_fwd hends_rev hfwd_lim hrev_lim hc,
    verify_map_ends _ fwdLine revLine ends b hn_pos hmq hdisj_fr hends_fwd hends_rev htrans_iff
      hfwd_bk hrev_bk hends_meas⟩
  filter_upwards [hae_τ] with c hc t
  rcases hc with ⟨δ, rfl⟩ | ⟨δ, rfl⟩
  · refine ⟨?_, hfwd_cent δ t⟩
    rw [hfwd_eq, hact, hpe, UniversalCover.isQuotientCoveringMap.map_smul, ← hpe,
      Homeomorph.apply_symm_apply, hc_proj, hinit_fwd, ← (geodesicFlow g).map_add]
  · refine ⟨?_, hrev_cent δ t⟩
    rw [hrev_eq, hact, hpe, UniversalCover.isQuotientCoveringMap.map_smul, ← hpe,
      Homeomorph.apply_symm_apply, hrev_proj, hinit_rev, ← (geodesicFlow g).map_add]

end Assembly

/-! ### Main provider theorem -/

/-- Provider proof for `GE-S4-orbit` (`GrassmannianYangyang.orbitalCurrent`). -/
theorem orbitalCurrent
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
        ∀ (γ : MarkedOrbit g) (α : Measure E),
          (closedCurveCurrent g o boundary).2 γ α →
          (endpointCurrent g p hp).2.2
            (Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure) α := by
  dsimp only
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  intro e p hp hpe he deck boundary hdeck_int hdeck_bdy γ α hα
  let ν : FiniteMeasure (UnitSphere g) :=
    Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure
  have hν_inv (f : UnitSphere g → UnitSphere g) (hf : Continuous f)
      (hmap : (symmetrizedOrbit (reversal g) γ).map f = symmetrizedOrbit (reversal g) γ) :
      (ν : Measure (UnitSphere g)).map f = ν := by
    have h1 := congrArg ProbabilityMeasure.toMeasure hmap
    rw [ProbabilityMeasure.toMeasure_map] at h1
    change ((Real.toNNReal γ.period : ℝ≥0∞) •
      (symmetrizedOrbit (reversal g) γ : Measure (UnitSphere g))).map f = _
    rw [Measure.map_smul]
    · exact congrArg ((Real.toNNReal γ.period : ℝ≥0∞) • ·) h1
    · exact hf.measurable.aemeasurable
  refine ⟨hg, hν_inv (reversal g) (reversal g).continuous
      (GrassmannianEquidistribution.symmetrizedOrbit_reversal (reversal g) γ g.reverse_involutive),
    fun t ↦ hν_inv (geodesicFlow g t) ((geodesicFlow g).continuous_toFun t)
      (GrassmannianEquidistribution.symmetrizedOrbit_flow (reversal g) γ g.flow_reverse t), ?_⟩
  rcases hα with ⟨δ₀, hrep, b, m, a₀, b₀, hab₀, ⟨hb_ne, hb_prim⟩, hm_pos, hbm₀, hba, hbb, hα_eq⟩
  obtain ⟨δ₁, hrep₁, hbm⟩ : ∃ δ₁, g.represents δ₁ γ ∧ (b ^ m = δ₁ ∨ b ^ m = δ₁⁻¹) := by
    rcases hrep with h1 | h1
    · exact ⟨δ₀, h1, hbm₀⟩
    · exact ⟨δ₀⁻¹, h1, hbm₀.elim (fun h2 ↦ Or.inr (by simp [h2])) Or.inl⟩
  obtain ⟨act, hact, hact_deck, hact_dist, hfree, hproper, hcount⟩ :=
    deck_action_props h o e he deck hdeck_int
  obtain ⟨c₀, hc_proj, hc_eqv⟩ := exists_periodic_lift g o e p hpe act hact γ δ₁ hrep₁
  obtain ⟨a_c, b_c, hab_c, n, q, L, g_act, ha_c, hb_c, hc_inj, hmk_eq, hideal, hn_pos, _, hmq,
    hL_pos, hT_eq, hg_pow, hg_sh, hflow_L, hAct_iff, hbk_iff, hno_rev⟩ :=
    orbit_stabilizer_and_period g h hg o e p hpe he deck boundary act hact hact_deck hdeck_bdy
      hact_dist hfree hproper γ δ₁ b m a₀ b₀ hab₀ hb_ne hb_prim hm_pos hbm hba hbb c₀ hc_proj hc_eqv
  obtain ⟨τ, ends, htr, hme, hae, hmap⟩ :=
    orbitalCurrent_assemble g o e p hp hpe deck boundary act hact hact_deck hdeck_bdy hfree hcount
      γ b m n q L g_act a₀ b₀ a_c b_c hab₀ hab_c c₀ hc_proj ha_c hb_c hc_inj hmk_eq hideal hn_pos
      hmq hL_pos hT_eq hg_pow hg_sh hflow_L hAct_iff hbk_iff hno_rev
  exact ⟨τ, ends, htr, hme, hae, hmap.trans hα_eq.symm⟩

end GrassmannianYangyang.Provider
