module

public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Paper.ExternalGRModel
public import GrassmannianYangyang.Frozen.Paper.ExternalGRStrip
public import GrassmannianYangyang.Library.Dynamics.StableLeafRelation
public import GrassmannianYangyang.Provider.Paper.StripQuotient.CoverMetric
public import GrassmannianYangyang.Provider.Paper.StripQuotient.LocalProduct
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth

/-!
# Provider for `GE-S6-quotient` (`GrassmannianYangyang.stripQuotient`)

Assembles Steps 1–5 of `GE-S6-quotient`:

* Steps 1–3 (`CoverMetric.lean`, `Busemann.lean`, `HyperbolicDeck.lean`, and
  `Library/Dynamics/StableLeafRelation.lean`): identifies the disk covering with
  `UniversalCover (p 0)`, excludes a second stable lift, and identifies the Gelfert–Ruggiero
  stable-leaf relation with the project relation via `Library.Dynamics.grRelated_iff_related`
  and `Library.Dynamics.unique_stable_lift`.
* Step 4 (`LocalProduct.lean` + below): applies `externalGRModel` and removes the shift from
  the local product conclusion via `StripQuotient.unshifted_local_product`.
* Step 5 (below): parametrizes every non-singleton fibre by an isometric flat-strip section
  interval via `externalGRStrip` and proves it is homeomorphic to `[0, 1]`.
-/

public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open StripQuotient Library.Dynamics

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ, B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
local notation "𝔻" => (Metric.ball (0 : ℂ) 1)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Two unit tangent vectors whose projected geodesics agree for all time are equal. -/
private theorem eq_of_baseProjection_geodesicFlow_eq {v w : S}
    (h : ∀ t : ℝ, baseProjection g (Φ t v) = baseProjection g (Φ t w)) : v = w := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hgeod : maximalGeodesic IB M v.val.proj v.val.snd =
      maximalGeodesic IB M w.val.proj w.val.snd := funext fun t ↦ by
    have hv := congrArg TotalSpace.proj (GrassmannianEquidistribution.UnitTangent.velocity_lift v t)
    have hw := congrArg TotalSpace.proj (GrassmannianEquidistribution.UnitTangent.velocity_lift w t)
    exact hv.symm.trans ((h t).trans hw)
  have hv := GrassmannianEquidistribution.UnitTangent.velocity_lift v 0
  have hw := GrassmannianEquidistribution.UnitTangent.velocity_lift w 0
  rw [Flow.map_zero] at hv hw
  exact Subtype.ext (hv.trans (by rw [hgeod]; exact hw.symm))

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] in
private theorem exists_deck_action_and_lift (p : ℂ → M)
    (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) (hs : SurjOn p 𝔻 univ) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
    (∀ v : S, ∃ c : ℝ → ℂ, lifts v c) ∧
    ∃ deckℂ : FundamentalGroup M (p 0) → ℂ → ℂ,
      (∀ (a : FundamentalGroup M (p 0)) {z w : ℂ}, z ∈ 𝔻 → w ∈ 𝔻 →
        d (deckℂ a z) (deckℂ a w) = d z w) ∧
      (∀ (a : FundamentalGroup M (p 0)) {v : S} {c : ℝ → ℂ},
        lifts v c → lifts v (fun t ↦ deckℂ a (c t))) ∧
      (∀ {v : S} {c₁ c₂ : ℝ → ℂ}, lifts v c₁ → lifts v c₂ →
        ∃ a : FundamentalGroup M (p 0), ∀ t : ℝ, deckℂ a (c₁ t) = c₂ t) := by
  intro d lifts
  classical
  let : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover (p 0)) IB
  let : MetricSpace (UniversalCover (p 0)) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover (p 0))
  let U := UniversalCover (p 0)
  let Φ_cov : 𝔻 ≃ₜ U := diskHomeomorphUniversalCover p hp
  have hproj_iso := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) (p 0)
  have : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr ‹ConnectedSpace M›
  have hquot := UniversalCover.isQuotientCoveringMap (x₀ := p 0)
  have hdeck_dist : ∀ (a : FundamentalGroup M (p 0)) (x y : U),
      dist (a • x) (a • y) = dist x y := fun a x y ↦ by
    have hiso := (hquot.deckIsometry hproj_iso a).riemannianEDist_eq x y
    rw [IsQuotientCoveringMap.coe_deckIsometry] at hiso
    rw [dist_edist, dist_edist, _root_.IsRiemannianManifold.out (I := IB),
      _root_.IsRiemannianManifold.out (I := IB), hiso]
  let deckℂ : FundamentalGroup M (p 0) → (ℂ → ℂ) := fun a z ↦
    if hz : z ∈ 𝔻 then (Φ_cov.symm (a • Φ_cov ⟨z, hz⟩)).val else z
  have hdeckℂ_mem : ∀ (a : FundamentalGroup M (p 0)) {z : ℂ}, z ∈ 𝔻 → deckℂ a z ∈ 𝔻 := by
    intro a z hz; simp only [deckℂ, hz, ↓reduceDIte]; exact (Φ_cov.symm _).property
  have hdeckℂ_Φ : ∀ (a : FundamentalGroup M (p 0)) (z : 𝔻),
      Φ_cov ⟨deckℂ a z.val, hdeckℂ_mem a z.property⟩ = a • Φ_cov z := fun a z ↦ by
    simp only [deckℂ, z.property, ↓reduceDIte, Subtype.coe_eta, Homeomorph.apply_symm_apply]
  have hdeckℂ_p : ∀ (a : FundamentalGroup M (p 0)) {z : ℂ}, z ∈ 𝔻 → p (deckℂ a z) = p z := by
    intro a z hz
    rw [← proj_diskHomeomorphUniversalCover p hp ⟨deckℂ a z, hdeckℂ_mem a hz⟩,
      hdeckℂ_Φ a ⟨z, hz⟩, hquot.map_smul a, proj_diskHomeomorphUniversalCover p hp ⟨z, hz⟩]
  refine ⟨?_, deckℂ, ?_, ?_, ?_⟩
  · rintro ⟨⟨y, w₀⟩, hw₀⟩
    obtain ⟨z₀, hz₀, hpz₀⟩ := hs (mem_univ y)
    set x : U := Φ_cov ⟨z₀, hz₀⟩
    have hpx : UniversalCover.proj x = y :=
      (proj_diskHomeomorphUniversalCover p hp ⟨z₀, hz₀⟩).trans hpz₀
    subst hpx
    obtain ⟨e, he_eq⟩ := hproj_iso.isInvertible_mfderiv x
    let w : TangentSpace IB x := e.symm w₀
    have hmw : mfderiv IB IB (UniversalCover.proj : U → M) x w = w₀ := by
      rw [← he_eq]; exact e.apply_symm_apply w₀
    have hw_norm : ‖w‖ = 1 := by rw [← hproj_iso.norm_mfderiv x w, hmw]; exact hw₀
    refine ⟨fun t ↦ (Φ_cov.symm (riemannianExp IB U x (t • w))).val, ?_⟩
    dsimp only [lifts]; rw [lifts_iff_universalCover_geodesic g p hp]
    exact ⟨x, w, rfl, hmw, hw_norm, fun _ ↦ rfl⟩
  · intro a z w hz hw
    have h1 := diskDist_eq_dist g p hp ⟨deckℂ a z, hdeckℂ_mem a hz⟩ ⟨deckℂ a w, hdeckℂ_mem a hw⟩
    have h2 := diskDist_eq_dist g p hp ⟨z, hz⟩ ⟨w, hw⟩
    change d (deckℂ a z) (deckℂ a w) = _ at h1; change d z w = _ at h2
    rw [h1, h2, hdeckℂ_Φ a ⟨z, hz⟩, hdeckℂ_Φ a ⟨w, hw⟩, hdeck_dist]
  · intro a v c ⟨hccont, hcrange, hpc⟩
    have hfun : (fun t ↦ deckℂ a (c t)) =
        fun t ↦ (Φ_cov.symm (a • Φ_cov ⟨c t, hcrange ⟨t, rfl⟩⟩)).val := funext fun t ↦ by
      simp only [deckℂ, hcrange ⟨t, rfl⟩, ↓reduceDIte]
    refine ⟨(by rw [hfun]; exact continuous_subtypeVal.comp (Φ_cov.symm.continuous.comp
        ((Isometry.of_dist_eq (hdeck_dist a)).continuous.comp
          (Φ_cov.continuous.comp (hccont.subtype_mk _))))),
      (by rintro _ ⟨t, rfl⟩; exact hdeckℂ_mem a (hcrange ⟨t, rfl⟩)),
      fun t ↦ (hdeckℂ_p a (hcrange ⟨t, rfl⟩)).trans (hpc t)⟩
  · intro v c₁ c₂ h₁ h₂
    obtain ⟨a, ha⟩ := UniversalCover.proj_eq_iff_mem_orbit.mp (show UniversalCover.proj
        (Φ_cov ⟨c₂ 0, h₂.2.1 ⟨0, rfl⟩⟩) = UniversalCover.proj (Φ_cov ⟨c₁ 0, h₁.2.1 ⟨0, rfl⟩⟩) by
      rw [proj_diskHomeomorphUniversalCover p hp, proj_diskHomeomorphUniversalCover p hp,
        h₁.2.2 0, h₂.2.2 0])
    refine ⟨a, fun t ↦ ?_⟩
    have heq := (UniversalCover.isCoveringMap (p 0)).eq_of_comp_eq
      ((Isometry.of_dist_eq (hdeck_dist a)).continuous.comp
        (Φ_cov.continuous.comp (h₁.1.subtype_mk fun s ↦ h₁.2.1 ⟨s, rfl⟩)))
      (Φ_cov.continuous.comp (h₂.1.subtype_mk fun s ↦ h₂.2.1 ⟨s, rfl⟩))
      (funext fun s ↦ by
        simp only [Function.comp_apply, Φ_cov, hquot.map_smul a,
          proj_diskHomeomorphUniversalCover p hp, h₁.2.2 s, h₂.2.2 s]) 0 ha
    have := congrArg (fun z : U ↦ (Φ_cov.symm z).val) (congrFun heq t)
    simpa only [deckℂ, h₁.2.1 ⟨t, rfl⟩, ↓reduceDIte, Function.comp_apply,
      Homeomorph.symm_apply_apply] using this

private theorem strip_section_inj_and_cont (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val))
    (hχ : surfaceEuler B M < 0)
    (hf : (∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (Φ t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t))
    {L : ℝ} {v₀ : S} {c₀ : ℝ → ℂ} {s₀ : ℝ} {a : ℝ → ℝ → ℂ} {v : ℝ → S}
    (hc₀ : Continuous c₀ ∧ range c₀ ⊆ 𝔻 ∧ ∀ t : ℝ, p (c₀ t) = baseProjection g (Φ t v₀))
    (hs₀ : s₀ ∈ Icc 0 L) (ha_s₀ : a s₀ = c₀)
    (hv_lifts : ∀ s ∈ Icc 0 L,
      Continuous (a s) ∧ range (a s) ⊆ 𝔻 ∧ ∀ t : ℝ, p (a s t) = baseProjection g (Φ t (v s)))
    (ha_dist : ∀ s ∈ Icc 0 L, ∀ r ∈ Icc 0 L, ∀ t u : ℝ,
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = a s t ∧ c 1 = a r u ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal =
      Real.sqrt ((s - r) ^ 2 + (t - u) ^ 2)) :
    InjOn v (Icc 0 L) ∧ ContinuousOn v (Icc 0 L) := by
  let : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover (p 0)) IB
  let : MetricSpace (UniversalCover (p 0)) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover (p 0))
  let Φ_cov : 𝔻 ≃ₜ UniversalCover (p 0) := diskHomeomorphUniversalCover p hp
  set d := fun x y : ℂ ↦
    (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
      IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
  constructor
  · intro s₁ hs₁ s₂ hs₂ hveq
    have hl₁ := hv_lifts s₁ hs₁
    have hl₂ := hveq ▸ hv_lifts s₂ hs₂
    have hstab : ∀ s ∈ Icc 0 L, ∀ u : ℝ,
        Tendsto (fun t ↦ d (a s u) (c₀ t) - t) atTop (𝓝 (-u)) := fun s hs u ↦
      (tendsto_sqrt_sq_add_sub_sq_sub (s - s₀) u).congr fun t ↦ by
        have hdist := ha_dist s hs s₀ hs₀ u t; dsimp only [d]; rw [← ha_s₀, hdist]
    have ha_eq0 : a s₁ 0 = a s₂ 0 :=
      unique_stable_lift g p hp hχ hf hc₀ hl₁ hl₂ (hstab s₁ hs₁) (hstab s₂ hs₂) 0
    have hd0 : d (a s₁ 0) (a s₂ 0) = 0 := by
      have hd := diskDist_eq_dist g p hp ⟨a s₁ 0, hl₁.2.1 ⟨0, rfl⟩⟩ ⟨a s₂ 0, hl₂.2.1 ⟨0, rfl⟩⟩
      change d (a s₁ 0) (a s₂ 0) = _ at hd
      rw [hd, show (⟨a s₁ 0, hl₁.2.1 ⟨0, rfl⟩⟩ : 𝔻) = ⟨a s₂ 0, hl₂.2.1 ⟨0, rfl⟩⟩ from
        Subtype.ext ha_eq0, dist_self]
    have hdist0 := ha_dist s₁ hs₁ s₂ hs₂ 0 0; dsimp only [d] at hd0; rw [hdist0] at hd0
    have hsq : Real.sqrt ((s₁ - s₂) ^ 2) = 0 := by
      simpa only [sub_self, zero_pow two_ne_zero, add_zero] using hd0
    rwa [Real.sqrt_sq_eq_abs, abs_eq_zero, sub_eq_zero] at hsq
  · rw [continuousOn_iff_continuous_domRestrict, continuous_iff_seqContinuous]
    intro sn s_lim hsn
    have : CompactSpace S := g.sphere_compact
    refine tendsto_nhds_of_unique_mapClusterPt fun w hcl ↦ ?_
    have hmap_cl : ∀ t : ℝ, MapClusterPt (baseProjection g (Φ t w)) atTop
        (fun n ↦ baseProjection g (Φ t (v (sn n)))) := fun t ↦
      hcl.map ((baseProjection g).continuous.comp
        ((geodesicFlow g).continuous continuous_const continuous_id)).continuousAt tendsto_map
    have hmap_lim : ∀ t : ℝ, Tendsto (fun n ↦ baseProjection g (Φ t (v (sn n)))) atTop
        (𝓝 (baseProjection g (Φ t (v s_lim)))) := fun t ↦ by
      have heq_n : ∀ n, baseProjection g (Φ t (v (sn n))) =
          UniversalCover.proj (Φ_cov ⟨a (sn n) t, (hv_lifts (sn n) (sn n).2).2.1 ⟨t, rfl⟩⟩) :=
        fun n ↦ ((hv_lifts (sn n) (sn n).2).2.2 t).symm.trans
          (proj_diskHomeomorphUniversalCover p hp
            ⟨a (sn n) t, (hv_lifts (sn n) (sn n).2).2.1 ⟨t, rfl⟩⟩).symm
      have heq_lim : baseProjection g (Φ t (v s_lim)) =
          UniversalCover.proj (Φ_cov ⟨a s_lim t, (hv_lifts s_lim s_lim.2).2.1 ⟨t, rfl⟩⟩) :=
        ((hv_lifts s_lim s_lim.2).2.2 t).symm.trans
          (proj_diskHomeomorphUniversalCover p hp
            ⟨a s_lim t, (hv_lifts s_lim s_lim.2).2.1 ⟨t, rfl⟩⟩).symm
      simp_rw [heq_n, heq_lim]
      have hdist_tendsto : Tendsto
          (fun n ↦ dist (Φ_cov ⟨a (sn n) t, (hv_lifts (sn n) (sn n).2).2.1 ⟨t, rfl⟩⟩)
            (Φ_cov ⟨a s_lim t, (hv_lifts s_lim s_lim.2).2.1 ⟨t, rfl⟩⟩)) atTop (𝓝 0) := by
        have hval : Tendsto (fun n ↦ |(sn n : ℝ) - (s_lim : ℝ)|) atTop (𝓝 0) := by
          have hsub : Tendsto (fun n ↦ (sn n : ℝ) - (s_lim : ℝ)) atTop
              (𝓝 ((s_lim : ℝ) - (s_lim : ℝ))) :=
            ((continuous_subtypeVal.tendsto s_lim).comp hsn).sub tendsto_const_nhds
          simpa only [sub_self, abs_zero] using hsub.abs
        refine hval.congr fun n ↦ ?_
        have hd := diskDist_eq_dist g p hp
          ⟨a (sn n) t, (hv_lifts (sn n) (sn n).2).2.1 ⟨t, rfl⟩⟩
          ⟨a s_lim t, (hv_lifts s_lim s_lim.2).2.1 ⟨t, rfl⟩⟩
        change d (a (sn n) t) (a s_lim t) = _ at hd
        have hdistn := ha_dist (sn n) (sn n).2 s_lim s_lim.2 t t
        dsimp only [d] at hd
        rw [← hd, hdistn, sub_self, zero_pow two_ne_zero, add_zero, Real.sqrt_sq_eq_abs]
      exact ((UniversalCover.isCoveringMap (p 0)).continuous.continuousAt.tendsto).comp
        (tendsto_iff_dist_tendsto_zero.mpr hdist_tendsto)
    exact eq_of_baseProjection_geodesicFlow_eq g fun t ↦
      eq_of_nhds_neBot (Filter.NeBot.mono (hmap_cl t) (inf_le_inf_left _ (hmap_lim t)))

private def homeoUnitIntervalOfImage {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {L : ℝ} (hL : 0 < L) {v : ℝ → Y} {F : Set Y}
    (himg : v '' Icc 0 L = F) (hinj : InjOn v (Icc 0 L)) (hcont : ContinuousOn v (Icc 0 L)) :
    (↥F) ≃ₜ (↥(Icc (0 : ℝ) 1)) := by
  let f : ↥(Icc (0 : ℝ) L) → ↥F := fun s ↦
    ⟨v s.val, by rw [← himg]; exact ⟨s.val, s.property, rfl⟩⟩
  have hf_bij : Function.Bijective f :=
    ⟨fun s₁ s₂ h ↦ Subtype.ext (hinj s₁.2 s₂.2 (congrArg Subtype.val h)), fun ⟨w, hw⟩ ↦ by
      rw [← himg] at hw; obtain ⟨s, hs_mem, rfl⟩ := hw; exact ⟨⟨s, hs_mem⟩, rfl⟩⟩
  let e₁ : ↥(Icc (0 : ℝ) L) ≃ₜ ↥F := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective f hf_bij)
    ((continuousOn_iff_continuous_domRestrict.mp hcont).subtype_mk _)
  let e₂ : ↥(Icc (0 : ℝ) L) ≃ₜ ↥(Icc (0 : ℝ) 1) :=
    { toFun := fun s ↦ ⟨s.val / L, div_nonneg s.2.1 hL.le, (div_le_one hL).mpr s.2.2⟩
      invFun := fun t ↦ ⟨t.val * L, mul_nonneg t.2.1 hL.le,
        (mul_le_iff_le_one_left hL).mpr t.2.2⟩
      left_inv := fun s ↦ Subtype.ext (div_mul_cancel₀ s.val hL.ne')
      right_inv := fun t ↦ Subtype.ext (mul_div_cancel_right₀ t.val hL.ne')
      continuous_toFun := (continuous_subtypeVal.div_const L).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.mul_const L).subtype_mk _ }
  exact e₁.symm.trans e₂

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem lift_self_mem_strip (p : ℂ → M)
    (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val))
    (hf : (∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (Φ t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t))
    {v₀ : S} {c₀ : ℝ → ℂ}
    (hc₀ : Continuous c₀ ∧ range c₀ ⊆ 𝔻 ∧ ∀ t : ℝ, p (c₀ t) = baseProjection g (Φ t v₀)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    (∃ C : ℝ, ∀ t : ℝ, d (c₀ t) (c₀ t) ≤ C) ∧
    Tendsto (fun t ↦ d (c₀ 0) (c₀ t) - t) atTop (𝓝 0) := by
  intro d
  let : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover (p 0)) IB
  let : MetricSpace (UniversalCover (p 0)) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover (p 0))
  let Φ_cov : 𝔻 ≃ₜ UniversalCover (p 0) := diskHomeomorphUniversalCover p hp
  refine ⟨⟨0, fun t ↦ ?_⟩, ?_⟩
  · have hd := diskDist_eq_dist g p hp ⟨c₀ t, hc₀.2.1 ⟨t, rfl⟩⟩ ⟨c₀ t, hc₀.2.1 ⟨t, rfl⟩⟩
    change d (c₀ t) (c₀ t) = _ at hd; rw [hd, dist_self]
  · obtain ⟨x_c, v_c, -, -, hvc_norm, hc_eq⟩ :=
      (lifts_iff_universalCover_geodesic g p hp v₀ c₀).mp hc₀
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop (0 : ℝ)] with t ht
    have hd := diskDist_eq_dist g p hp ⟨c₀ 0, hc₀.2.1 ⟨0, rfl⟩⟩ ⟨c₀ t, hc₀.2.1 ⟨t, rfl⟩⟩
    change d (c₀ 0) (c₀ t) = _ at hd
    rw [hd, show Φ_cov ⟨c₀ 0, hc₀.2.1 ⟨0, rfl⟩⟩ = riemannianExp IB (UniversalCover (p 0)) x_c
          ((0 : ℝ) • v_c) by
        rw [show (⟨c₀ 0, hc₀.2.1 ⟨0, rfl⟩⟩ : 𝔻) = Φ_cov.symm _ from Subtype.ext (hc_eq 0),
          Homeomorph.apply_symm_apply],
      show Φ_cov ⟨c₀ t, hc₀.2.1 ⟨t, rfl⟩⟩ = riemannianExp IB (UniversalCover (p 0)) x_c
          (t • v_c) by
        rw [show (⟨c₀ t, hc₀.2.1 ⟨t, rfl⟩⟩ : 𝔻) = Φ_cov.symm _ from Subtype.ext (hc_eq t),
          Homeomorph.apply_symm_apply],
      dist_geodesic_universalCover g (p 0) hf x_c v_c hvc_norm,
      zero_sub, abs_neg, abs_of_nonneg ht, sub_self]

private theorem fibre_subsingleton_or_strip (p : ℂ → M)
    (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) (hs : SurjOn p 𝔻 univ)
    (hχ : surfaceEuler B M < 0) (ho : Orientable IB M)
    (hf : (∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (Φ t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t))
    {X : Type} [MetricSpace X] (q : C(S, X)) (hsurj : Function.Surjective q)
    (hq_rel : let d := fun x y : ℂ ↦
        (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
          IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
      let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
        ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
      ∀ v w : S, q v = q w ↔ ∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧
        (∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C) ∧ Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0))
    (y : X) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
    (q ⁻¹' {y}).Subsingleton ∨
      ∃ L > (0 : ℝ), ∃ (v : ℝ → S) (c : ℝ → ℝ → ℂ),
        (∀ s ∈ Icc 0 L, lifts (v s) (c s)) ∧ v '' Icc 0 L = q ⁻¹' {y} ∧
        (∀ s ∈ Icc 0 L, ∀ r ∈ Icc 0 L, ∀ t u : ℝ,
          d (c s t) (c r u) = Real.sqrt ((s - r) ^ 2 + (t - u) ^ 2)) ∧
        Nonempty ((↥(q ⁻¹' {y})) ≃ₜ (↥(Icc (0 : ℝ) 1))) := by
  intro d lifts
  classical
  obtain ⟨hexists_lift, deckℂ, hdeckℂ_d, hdeckℂ_lifts, hdeck_between_lifts⟩ :=
    exists_deck_action_and_lift g p hp hs
  obtain ⟨_, _, hstrip⟩ := externalGRStrip g p hp hs hχ ho hf
  obtain ⟨v₀, hv₀⟩ := hsurj y
  obtain ⟨c₀, hc₀⟩ := hexists_lift v₀
  obtain ⟨L, hL0, -, a, ha_img, ha_dist, -⟩ := hstrip v₀ c₀ hc₀
  have hc₀_mem : c₀ ∈ a '' Icc 0 L := by
    rw [ha_img]
    obtain ⟨hbd0, htend0⟩ := lift_self_mem_strip g p hp hf hc₀
    exact ⟨⟨v₀, hc₀⟩, hbd0, htend0⟩
  obtain ⟨s₀, hs₀, ha_s₀⟩ := hc₀_mem
  have hw_to_s : ∀ w ∈ q ⁻¹' {y}, ∃ s ∈ Icc 0 L, lifts w (a s) := by
    intro w hw
    obtain ⟨c₁, b₁, hvc₁, hwb₁, ⟨C, hC⟩, htend⟩ := (hq_rel v₀ w).mp (hv₀.trans hw.symm)
    obtain ⟨h₁, hh₁⟩ := hdeck_between_lifts hvc₁ hc₀
    set b₂ : ℝ → ℂ := fun t ↦ deckℂ h₁ (b₁ t)
    have hb₂_lift : lifts w b₂ := hdeckℂ_lifts h₁ hwb₁
    have hb₂_mem : b₂ ∈ a '' Icc 0 L := by
      rw [ha_img]
      refine ⟨⟨w, hb₂_lift⟩, ⟨C, fun t ↦ ?_⟩, htend.congr fun t ↦ ?_⟩
      · have hd := hdeckℂ_d h₁ (hvc₁.2.1 ⟨t, rfl⟩) (hwb₁.2.1 ⟨t, rfl⟩)
        rw [hh₁ t] at hd; change d (c₀ t) (b₂ t) = d (c₁ t) (b₁ t) at hd
        dsimp only [d] at hd ⊢; rw [hd]; exact hC t
      · have hd := hdeckℂ_d h₁ (hwb₁.2.1 ⟨0, rfl⟩) (hvc₁.2.1 ⟨t, rfl⟩)
        rw [hh₁ t] at hd; change d (b₂ 0) (c₀ t) = d (b₁ 0) (c₁ t) at hd
        dsimp only [d] at hd ⊢; rw [hd]
    obtain ⟨s, hs_mem, has⟩ := hb₂_mem
    exact ⟨s, hs_mem, has ▸ hb₂_lift⟩
  rcases hL0.eq_or_lt with rfl | hL_pos
  · left
    intro w₁ hw₁ w₂ hw₂
    obtain ⟨s₁, hs₁, h₁⟩ := hw_to_s w₁ hw₁; obtain ⟨s₂, hs₂, h₂⟩ := hw_to_s w₂ hw₂
    rw [le_antisymm hs₁.2 hs₁.1] at h₁; rw [le_antisymm hs₂.2 hs₂.1] at h₂
    exact eq_of_baseProjection_geodesicFlow_eq g fun t ↦ (h₁.2.2 t).symm.trans (h₂.2.2 t)
  · right
    have ha_lifts : ∀ s ∈ Icc 0 L, ∃ w : S, lifts w (a s) := fun s hs_mem ↦ by
      have hmem : a s ∈ a '' Icc 0 L := ⟨s, hs_mem, rfl⟩; rw [ha_img] at hmem; exact hmem.1
    let v : ℝ → S := fun s ↦ if h : s ∈ Icc 0 L then (ha_lifts s h).choose else v₀
    have hv_lifts : ∀ s ∈ Icc 0 L, lifts (v s) (a s) := fun s hs_mem ↦ by
      simp only [v, hs_mem, ↓reduceDIte]; exact (ha_lifts s hs_mem).choose_spec
    have hv_img : v '' Icc 0 L = q ⁻¹' {y} := by
      ext w
      constructor
      · rintro ⟨s, hs_mem, rfl⟩
        have hmem : a s ∈ a '' Icc 0 L := ⟨s, hs_mem, rfl⟩; rw [ha_img] at hmem
        exact ((hq_rel v₀ (v s)).mpr
          ⟨c₀, a s, hc₀, hv_lifts s hs_mem, hmem.2.1, hmem.2.2⟩).symm.trans hv₀
      · intro hw; obtain ⟨s, hs_mem, hl⟩ := hw_to_s w hw
        exact ⟨s, hs_mem, eq_of_baseProjection_geodesicFlow_eq g fun t ↦
          ((hv_lifts s hs_mem).2.2 t).symm.trans (hl.2.2 t)⟩
    obtain ⟨hv_inj, hv_cont⟩ :=
      strip_section_inj_and_cont g p hp hχ hf hc₀ hs₀ ha_s₀ hv_lifts ha_dist
    exact ⟨L, hL_pos, v, a, hv_lifts, hv_img, ha_dist,
      ⟨homeoUnitIntervalOfImage hL_pos hv_img hv_inj hv_cont⟩⟩

/-- GE-S6-quotient provider: the time-preserving Gelfert–Ruggiero quotient with unshifted local
product up to orbit and flat-strip interval fibres. -/
theorem stripQuotient
    (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) (hs : SurjOn p 𝔻 univ)
    (hχ : surfaceEuler B M < 0) (ho : Orientable IB M)
    (hf : (∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (Φ t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
    let related := fun v w : S ↦ ∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧
      (∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C) ∧
      Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)
    ∃ (X : Type) (_ : MetricSpace X) (_ : CompactSpace X) (ψ : Flow ℝ X) (q : C(S, X)),
      Function.Surjective q ∧ (∀ (t : ℝ) (z : S), q (Φ t z) = ψ t (q z)) ∧
      (∀ v w : S, q v = q w ↔ related v w) ∧
      (∃ ε > (0 : ℝ), ∀ x y : X, ∀ ρ : ℝ → ℝ, Continuous ρ → Function.Surjective ρ →
        ρ 0 = 0 → (∀ t : ℝ, dist (ψ t x) (ψ (ρ t) y) ≤ ε) → ∃ s : ℝ, |s| < ε ∧ ψ s x = y) ∧
      (∀ᶠ ε in 𝓝[>] (0 : ℝ), ∃ δ > (0 : ℝ), ∀ x y : X, dist x y ≤ δ →
        let W := {z : X | (∀ t : ℝ, 0 ≤ t → dist (ψ t z) (ψ t x) ≤ ε) ∧
          (∀ t : ℝ, t ≤ 0 → dist (ψ t z) (ψ t y) ≤ ε)}
        ∃ z : X, z ∈ W ∧ W ⊆ ψ.orbit z) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
        ∀ᶠ t in atTop, (ψ t '' U ∩ V).Nonempty) ∧
      (∀ y : X, (q ⁻¹' {y}).Subsingleton ∨ Nonempty ((↥(q ⁻¹' {y})) ≃ₜ (↥(Icc (0 : ℝ) 1)))) ∧
      ∀ y : X, (q ⁻¹' {y}).Subsingleton ∨
        ∃ L > (0 : ℝ), ∃ (v : ℝ → S) (c : ℝ → ℝ → ℂ),
          (∀ s ∈ Icc 0 L, lifts (v s) (c s)) ∧ v '' Icc 0 L = q ⁻¹' {y} ∧
          ∀ s ∈ Icc 0 L, ∀ r ∈ Icc 0 L, ∀ t u : ℝ,
            d (c s t) (c r u) = Real.sqrt ((s - r) ^ 2 + (t - u) ^ 2) := by
  intro d lifts related
  have hrel_iff := grRelated_iff_related g p hp hs hχ ho hf
  obtain ⟨X, instM, instC, ψ, q, hsurj, hintert, hq_eq, hexp, hloc_shift, hmix⟩ :=
    externalGRModel g p hp hs hχ ho hf
  have hq_rel : ∀ v w : S, q v = q w ↔ related v w := fun v w ↦
    (hq_eq v w).trans (hrel_iff v w)
  have hloc_unshifted := unshifted_local_product ψ hexp hloc_shift
  have hfibre_param := fibre_subsingleton_or_strip g p hp hs hχ ho hf q hsurj hq_rel
  refine ⟨X, instM, instC, ψ, q, hsurj, hintert, hq_rel, hexp, hloc_unshifted, hmix, ?_, ?_⟩
  · intro y
    rcases hfibre_param y with hsub | ⟨-, -, -, -, -, -, -, hhomeo⟩
    · exact Or.inl hsub
    · exact Or.inr hhomeo
  · intro y
    rcases hfibre_param y with hsub | ⟨L, hL, v, c, hl, himg, hdist, -⟩
    · exact Or.inl hsub
    · exact Or.inr ⟨L, hL, v, c, hl, himg, hdist⟩

end GrassmannianYangyang.Provider
