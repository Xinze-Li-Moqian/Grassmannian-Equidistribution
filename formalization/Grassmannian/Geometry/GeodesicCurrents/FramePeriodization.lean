module

public import Mathlib.MeasureTheory.Group.FundamentalDomain
public import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection
public import Grassmannian.Dynamics.Flow.DiscreteDrift
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

@[expose] public section

open Set MeasureTheory
open scoped Pointwise

namespace Grassmannian

/-- Integrating a periodized compactly supported test on a quotient recovers
its upstairs integral, given a fundamental domain with finitely many
contributing translates. -/
theorem integral_periodization_of_finite_support
    {G X Y : Type*} [Group G] [Countable G] [MeasurableSpace X] [MeasurableSpace Y]
    [MulAction G X] [MeasurableConstSMul G X] {μ : Measure X} [SMulInvariantMeasure G X μ]
    {D : Set X} (hD : IsFundamentalDomain G D μ) (hDm : MeasurableSet D)
    {p : X → Y} (hp : Measurable p) {f : X → ℝ} (hf : Integrable f μ)
    {F : Y → ℝ} (hF : Measurable F) (s : Finset G)
    (hper : ∀ x ∈ D, F (p x) = ∑ g ∈ s, f (g • x))
    (hzero : ∀ g ∉ s, ∀ x ∈ D, f (g • x) = 0) :
    ∫ y, F y ∂((μ.restrict D).map p) = ∫ x, f x ∂μ := by
  classical
  rw [integral_map hp.aemeasurable hF.aestronglyMeasurable]
  calc
    ∫ x in D, F (p x) ∂μ = ∫ x in D, ∑ g ∈ s, f (g • x) ∂μ := by
      apply integral_congr_ae
      filter_upwards [ae_restrict_mem hDm] with x hx using hper x hx
    _ = ∑ g ∈ s, ∫ x in D, f (g • x) ∂μ := by
      apply integral_finsetSum
      intro g _
      exact ((measurePreserving_smul g μ).integrable_comp_of_integrable hf).restrict
    _ = ∑' g : G, ∫ x in D, f (g • x) ∂μ := by
      symm
      apply tsum_eq_sum
      intro g hg
      rw [setIntegral_congr_fun hDm (show EqOn (fun x ↦ f (g • x)) (fun _ ↦ 0) D
        from fun x hx ↦ hzero g hg x hx), integral_zero]
    _ = ∫ x, f x ∂μ := (hD.integral_eq_tsum'' f hf).symm

/-- A measure preserving transformation commuting with a free deck action
preserves the measure induced by any Borel transversal on the quotient. -/
theorem map_transversal_measure_eq_of_commute
    {G X Y : Type*} [Group G] [Countable G] [MeasurableSpace X] [MeasurableSpace Y]
    [MulAction G X] [MeasurableConstSMul G X] {μ : Measure X} [SMulInvariantMeasure G X μ]
    {D : Set X} (hD : MeasurableSet D) {p : X → Y} (hp : Measurable p)
    (hp_inv : ∀ g : G, ∀ x, p (g • x) = p x)
    (hfree : ∀ (x : X) (g h : G), g • x = h • x → g = h)
    (htrans : ∀ x : X, ∃! y : X, y ∈ D ∧ ∃ g : G, y = g • x)
    (e : X ≃ᵐ X) (he : MeasurePreserving e μ μ)
    (hcomm : ∀ g : G, ∀ x, e (g • x) = g • e x)
    {R : Y → Y} (hR : Measurable R) (hproj : ∀ x, p (e x) = R (p x)) :
    ((μ.restrict D).map p).map R = (μ.restrict D).map p := by
  let E := e '' D
  have hE : MeasurableSet E := e.measurableEmbedding.measurableSet_image.mpr hD
  have hEtrans (x : X) : ∃! y : X, y ∈ E ∧ ∃ g : G, y = g • x := by
    obtain ⟨y, ⟨hy, g, hg⟩, hy_unique⟩ := htrans (e.symm x)
    refine ⟨e y, ⟨⟨y, hy, rfl⟩, g, ?_⟩, ?_⟩
    · rw [hg, hcomm, e.apply_symm_apply]
    · rintro _ ⟨⟨z, hz, rfl⟩, g', hg'⟩
      apply congrArg e
      refine hy_unique z ⟨hz, g', e.injective ?_⟩
      rw [hg', hcomm, e.apply_symm_apply]
  have hmap : (μ.restrict D).map e = μ.restrict E := by
    ext S hS
    rw [Measure.map_apply e.measurable hS, Measure.restrict_apply (e.measurable hS),
      Measure.restrict_apply hS]
    have hs : e ⁻¹' (S ∩ E) = e ⁻¹' S ∩ D := by
      ext x
      simp [E]
    rw [← hs, he.measure_preimage (hS.inter hE).nullMeasurableSet]
  rw [Measure.map_map hR hp, show R ∘ p = p ∘ e from (funext hproj).symm,
    ← Measure.map_map hp e.measurable, hmap]
  ext U hU
  rw [Measure.map_apply hp hU, Measure.map_apply hp hU,
    Measure.restrict_apply (hp hU), Measure.restrict_apply (hp hU)]
  let L := p ⁻¹' U
  have hL : MeasurableSet L := hp hU
  have hInv (g : G) (x : X) : g • x ∈ L ↔ x ∈ L := by simp [L, hp_inv g x]
  have hsub (V : Set X) (hV : ∀ x : X, ∃! y : X, y ∈ V ∧ ∃ g : G, y = g • x)
      (x : X) (hx : x ∈ L) : ∃! y : X, y ∈ L ∩ V ∧ ∃ g : G, y = g • x := by
    obtain ⟨y, ⟨hy, g, rfl⟩, hu⟩ := hV x
    exact ⟨g • x, ⟨⟨(hInv _ _).mpr hx, hy⟩, g, rfl⟩,
      fun z hz ↦ hu z ⟨hz.1.2, hz.2⟩⟩
  exact Surfaces.KleinCover.transversal_measure_eq hL hInv
    (fun x _ g h ↦ hfree x g h) (hL.inter hE) (hL.inter hD)
    Set.inter_subset_left Set.inter_subset_left (hsub E hEtrans) (hsub D htrans)

section TopologicalPeriodization

open Filter Function
open scoped Topology

variable {G X : Type*} [Group G] [MulAction G X]

/-- The deck sum of a test on the orbit quotient. -/
noncomputable def orbitTest (f : X → ℝ) : Quotient (MulAction.orbitRel G X) → ℝ :=
  Quotient.lift (fun x ↦ ∑' g : G, f (g • x)) (by
    intro x y h
    obtain ⟨g, rfl⟩ := h
    simp_rw [← mul_smul]
    exact (Equiv.mulRight g).tsum_eq (fun b : G ↦ f (b • y)))

theorem orbitTest_apply (f : X → ℝ) (x : X) :
    orbitTest (G := G) f (Quotient.mk _ x) = ∑' g : G, f (g • x) := rfl

variable [TopologicalSpace X] [ProperlyDiscontinuousSMul G X]

/-- Over a compact set, only finitely many deck translates can contribute. -/
theorem orbitTest_finite_support (f : X → ℝ) (hf : HasCompactSupport f)
    {K : Set X} (hK : IsCompact K) :
    ∃ s : Finset G, (∀ x ∈ K, orbitTest (G := G) f (Quotient.mk _ x) =
      ∑ g ∈ s, f (g • x)) ∧ (∀ g ∉ s, ∀ x ∈ K, f (g • x) = 0) := by
  classical
  let B := {g : G | (((g • ·) '' K) ∩ tsupport f).Nonempty}
  have hB : B.Finite := finite_disjoint_inter_image hK hf
  let s := hB.toFinset
  have hz (g) (hg : g ∉ s) (x) (hx : x ∈ K) : f (g • x) = 0 := by
    by_contra hh
    apply hg
    exact hB.mem_toFinset.mpr ⟨g • x, mem_image_of_mem _ hx, subset_closure hh⟩
  exact ⟨s, fun x hx ↦ tsum_eq_sum (fun g hg ↦ hz g hg x hx), hz⟩

variable [LocallyCompactSpace X] [ContinuousConstSMul G X]

theorem continuous_orbitTest {f : X → ℝ} (hf : Continuous f) (hfc : HasCompactSupport f) :
    Continuous (orbitTest (G := G) f) := by
  apply (MulAction.isOpenQuotientMap_quotientMk (Γ := G) (T := X)).isQuotientMap.continuous_iff.mpr
  rw [continuous_iff_continuousAt]
  intro x
  obtain ⟨K, hK, hxK⟩ := exists_compact_mem_nhds x
  obtain ⟨s, hs, _⟩ := orbitTest_finite_support (G := G) f hfc hK
  have hcont : Continuous (fun y : X ↦ ∑ g ∈ s, f (g • y)) :=
    continuous_finsetSum _ (fun g _ ↦ hf.comp (continuous_const_smul g))
  exact hcont.continuousAt.congr (Filter.eventuallyEq_iff_exists_mem.mpr
    ⟨K, hxK, fun y hy ↦ (hs y hy).symm⟩)

end TopologicalPeriodization

section PeriodicAverage

open scoped Topology

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [SecondCountableTopology X] [MeasurableSpace X] [BorelSpace X]
    {φ : ℝ → X → X} (hφ : Continuous (Function.uncurry φ))
    (hadd : ∀ t s x, φ (t + s) x = φ t (φ s x))

include hφ hadd in
/-- An invariant law on a periodic orbit and its reversal gives the
periodic orbit average for any reversal-invariant test. -/
theorem integral_of_periodic_and_reverse {μ : Measure X} [IsFiniteMeasure μ]
    (hμ : ∀ t, MeasurePreserving (φ t) μ μ)
    (R : X → X) (hR : ∀ t x, φ t (R x) = R (φ (-t) x))
    (F : X → ℝ) (hF : Continuous F) (hFR : ∀ x, F (R x) = F x)
    (x : X) {P : ℝ} (hP : 0 < P) (hfix : φ P x = x)
    (hsupp : ∀ᵐ y ∂μ, ∃ s : ℝ, y = φ s x ∨ y = R (φ s x)) :
    ∫ y, F y ∂μ = μ.real univ * ((∫ t in (0 : ℝ)..P, F (φ t x)) / P) := by
  let f (t : ℝ) := F (φ t x)
  have hf : Continuous f := hF.comp (hφ.comp (continuous_id.prodMk continuous_const))
  have hper : Function.Periodic f P := fun t ↦ by simp only [f, hadd, hfix]
  let av (y : X) := ∫ t in (0 : ℝ)..1, F (φ (t * P) y)
  have hav (y : X) : av y = (∫ t in (0 : ℝ)..P, F (φ t y)) / P := by
    unfold av
    rw [intervalIntegral.integral_comp_mul_right (f := fun t ↦ F (φ t y)) hP.ne', zero_mul, one_mul, smul_eq_mul,
      div_eq_inv_mul]
  have hmean := DiscreteDrift.integral_time_one
    (φ := fun t y ↦ φ (t * P) y)
    (hφ.comp ((continuous_fst.mul_const P).prodMk continuous_snd)) (fun t ↦ hμ (t * P)) hF
  change (∫ y, av y ∂μ) = ∫ y, F y ∂μ at hmean
  rw [← hmean]
  calc
    _ = ∫ _ : X, (∫ t in (0 : ℝ)..P, f t) / P ∂μ := by
      apply integral_congr_ae
      filter_upwards [hsupp] with y hy
      rcases hy with ⟨s, rfl | rfl⟩
      · rw [hav]
        congr 1
        simp only [← hadd]
        rw [intervalIntegral.integral_comp_add_right (f := f), zero_add]
        simpa [add_comm P s] using hper.intervalIntegral_add_eq s 0
      · rw [hav]
        congr 1
        simp only [hR, hFR, ← hadd]
        change (∫ t in (0 : ℝ)..P, f (-t + s)) = _
        rw [intervalIntegral.integral_comp_neg (fun t ↦ f (t + s)), neg_zero,
          intervalIntegral.integral_comp_add_right, zero_add]
        simpa [sub_eq_add_neg, add_comm, add_left_comm] using hper.intervalIntegral_add_eq (s - P) 0
    _ = _ := by rw [integral_const, smul_eq_mul]

end PeriodicAverage

end Grassmannian
