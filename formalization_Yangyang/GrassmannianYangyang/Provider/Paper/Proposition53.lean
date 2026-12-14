module

public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Frozen.Paper.AuxiliaryHyperbolicModel
import GrassmannianYangyang.Frozen.Paper.IntersectionFundamentalDomain
import GrassmannianYangyang.Frozen.Paper.EndpointCurrentRadon
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianYangyang.Frozen.Paper.FixedCurveCurrentSequence
import GrassmannianYangyang.Frozen.Paper.DiagonalSelection
import GrassmannianYangyang.Frozen.Paper.DiagonalMeasureLimit
import GrassmannianYangyang.Frozen.Paper.NormalizeWeightedOrbits

/-!
# Provider for `GE-P5.3`: Proposition 5.3 · Nearby metric selection

Wires the Section 5 pipeline (`GE-S4-hyp`, `GE-S4-domain`, `GE-S4-radon`, `GE-S2-liouville`,
`GE-S5-current`, `GE-S5-diagonal`, `GE-S5-limit`, `GE-S5-normalize`) into
`GrassmannianYangyang.proposition53`.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TopologicalSpace
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private abbrev unitCircle : Set ℂ := Metric.sphere 0 1

private abbrev endpointSpace : Type :=
  {q : ℂ × ℂ // ∃ u w : ℂ, ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = q}

private lemma unordered_pair_eq {u₁ w₁ u₂ w₂ : ℂ}
    (hs : u₁ + w₁ = u₂ + w₂) (hp : u₁ * w₁ = u₂ * w₂) :
    (u₁ = u₂ ∧ w₁ = w₂) ∨ (u₁ = w₂ ∧ w₁ = u₂) := by
  have hprod : (u₁ - u₂) * (u₁ - w₂) = 0 := by
    calc (u₁ - u₂) * (u₁ - w₂)
        = u₁ * u₁ - (u₂ + w₂) * u₁ + u₂ * w₂ := by ring
      _ = u₁ * u₁ - (u₁ + w₁) * u₁ + u₁ * w₁ := by rw [hs, hp]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hprod with h1 | h2
  · left; have hu : u₁ = u₂ := sub_eq_zero.mp h1; exact ⟨hu, by linear_combination hs - hu⟩
  · right; have hu : u₁ = w₂ := sub_eq_zero.mp h2; exact ⟨hu, by linear_combination hs - hu⟩

private lemma mapEndpoint_apply_eq (φ : unitCircle ≃ₜ unitCircle)
    {u₁ w₁ u₂ w₂ : unitCircle}
    (h : (u₁.val + w₁.val, u₁.val * w₁.val) = (u₂.val + w₂.val, u₂.val * w₂.val)) :
    ((φ u₁).val + (φ w₁).val, (φ u₁).val * (φ w₁).val) =
      ((φ u₂).val + (φ w₂).val, (φ u₂).val * (φ w₂).val) := by
  have hpair := Prod.mk.inj h
  rcases unordered_pair_eq hpair.1 hpair.2 with ⟨hu, hw⟩ | ⟨hu, hw⟩
  · rw [Subtype.ext hu, Subtype.ext hw]
  · rw [Subtype.ext hu, Subtype.ext hw, add_comm, mul_comm]

private def mapEndpointFun (φ : unitCircle ≃ₜ unitCircle) (q : endpointSpace) : endpointSpace :=
  let u : unitCircle := ⟨q.property.choose,
    by simpa [unitCircle] using q.property.choose_spec.choose_spec.1⟩
  let w : unitCircle := ⟨q.property.choose_spec.choose,
    by simpa [unitCircle] using q.property.choose_spec.choose_spec.2.1⟩
  ⟨((φ u).val + (φ w).val, (φ u).val * (φ w).val),
    ⟨(φ u).val, (φ w).val, by simp [unitCircle],
      by simp [unitCircle],
      fun hne ↦ q.property.choose_spec.choose_spec.2.2.1
        (congrArg Subtype.val (φ.injective (Subtype.ext hne))), rfl⟩⟩

private lemma mapEndpointFun_val (φ : unitCircle ≃ₜ unitCircle) (u w : unitCircle)
    (q : endpointSpace) (hq : q.val = (u.val + w.val, u.val * w.val)) :
    (mapEndpointFun φ q).val = ((φ u).val + (φ w).val, (φ u).val * (φ w).val) := by
  dsimp only [mapEndpointFun]
  exact mapEndpoint_apply_eq φ (q.property.choose_spec.choose_spec.2.2.2.trans hq)

private lemma continuous_mapEndpointFun (φ : unitCircle ≃ₜ unitCircle) :
    Continuous (mapEndpointFun φ) := by
  refine SeqContinuous.continuous fun x q hx ↦ ?_
  have hcomp : IsCompact (univ : Set (unitCircle × unitCircle)) := isCompact_univ
  have hpick : ∀ n : ℕ, ∃ p : unitCircle × unitCircle,
      (p.1.val + p.2.val, p.1.val * p.2.val) = (x n).val := fun n ↦ by
    obtain ⟨u, w, hu, hw, _, hq⟩ := (x n).property
    exact ⟨(⟨u, by simpa [unitCircle] using hu⟩, ⟨w, by simpa [unitCircle] using hw⟩), hq⟩
  choose p hp using hpick
  refine tendsto_of_subseq_tendsto fun ns hns ↦ ?_
  obtain ⟨⟨u, w⟩, -, k, hk, hlim⟩ := hcomp.tendsto_subseq (fun n ↦ mem_univ (p (ns n)))
  refine ⟨k, ?_⟩
  have h1 : Tendsto (fun j ↦ (p (ns (k j))).1) atTop (𝓝 u) :=
    continuous_fst.continuousAt.tendsto.comp hlim
  have h2 : Tendsto (fun j ↦ (p (ns (k j))).2) atTop (𝓝 w) :=
    continuous_snd.continuousAt.tendsto.comp hlim
  have hpair_lim : Tendsto (fun j ↦ ((p (ns (k j))).1.val + (p (ns (k j))).2.val,
      (p (ns (k j))).1.val * (p (ns (k j))).2.val)) atTop (𝓝 (u.val + w.val, u.val * w.val)) :=
    ((continuous_subtypeVal.continuousAt.tendsto.comp h1).add
      (continuous_subtypeVal.continuousAt.tendsto.comp h2)).prodMk_nhds
      ((continuous_subtypeVal.continuousAt.tendsto.comp h1).mul
        (continuous_subtypeVal.continuousAt.tendsto.comp h2))
  have hx_sub : Tendsto (fun j ↦ (x (ns (k j))).val) atTop (𝓝 q.val) :=
    (continuous_subtypeVal.continuousAt.tendsto.comp hx).comp (hns.comp hk.tendsto_atTop)
  have hq_eq : q.val = (u.val + w.val, u.val * w.val) :=
    tendsto_nhds_unique hx_sub (by simpa only [hp] using hpair_lim)
  have hφ1 : Tendsto (fun j ↦ (φ (p (ns (k j))).1).val) atTop (𝓝 (φ u).val) :=
    (continuous_subtypeVal.comp φ.continuous).continuousAt.tendsto.comp h1
  have hφ2 : Tendsto (fun j ↦ (φ (p (ns (k j))).2).val) atTop (𝓝 (φ w).val) :=
    (continuous_subtypeVal.comp φ.continuous).continuousAt.tendsto.comp h2
  have hval : Tendsto (fun j ↦ (mapEndpointFun φ (x (ns (k j)))).val) atTop
      (𝓝 (mapEndpointFun φ q).val) := by
    rw [mapEndpointFun_val φ u w q hq_eq]
    have hcongr : ∀ j, (mapEndpointFun φ (x (ns (k j)))).val =
        ((φ (p (ns (k j))).1).val + (φ (p (ns (k j))).2).val,
          (φ (p (ns (k j))).1).val * (φ (p (ns (k j))).2).val) := fun j ↦
      mapEndpointFun_val φ (p (ns (k j))).1 (p (ns (k j))).2 (x (ns (k j))) (hp (ns (k j))).symm
    simpa only [hcongr] using (hφ1.add hφ2).prodMk_nhds (hφ1.mul hφ2)
  exact tendsto_subtype_rng.mpr hval

private def inducedEndpointAction {Γ : Type*} [Group Γ]
    (boundary : Γ →* (unitCircle ≃ₜ unitCircle)) : Γ →* (endpointSpace ≃ₜ endpointSpace) where
  toFun δ :=
    { toFun := mapEndpointFun (boundary δ)
      invFun := mapEndpointFun (boundary δ⁻¹)
      left_inv := fun q ↦ Subtype.ext <| by
        obtain ⟨u, w, hu, hw, _, hq⟩ := q.property
        let u' : unitCircle := ⟨u, by simpa [unitCircle] using hu⟩
        let w' : unitCircle := ⟨w, by simpa [unitCircle] using hw⟩
        have h1 := mapEndpointFun_val (boundary δ) u' w' q hq.symm
        have h2 := mapEndpointFun_val (boundary δ⁻¹) (boundary δ u') (boundary δ w')
          (mapEndpointFun (boundary δ) q) h1
        have hcancel : ∀ z : unitCircle, boundary δ⁻¹ (boundary δ z) = z := fun z ↦ by
          have h1' : boundary δ⁻¹ * boundary δ = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
          have := Homeomorph.ext_iff.mp h1' z; simp
        simpa [hcancel, u', w', hq] using h2
      right_inv := fun q ↦ Subtype.ext <| by
        obtain ⟨u, w, hu, hw, _, hq⟩ := q.property
        let u' : unitCircle := ⟨u, by simpa [unitCircle] using hu⟩
        let w' : unitCircle := ⟨w, by simpa [unitCircle] using hw⟩
        have h1 := mapEndpointFun_val (boundary δ⁻¹) u' w' q hq.symm
        have h2 := mapEndpointFun_val (boundary δ) (boundary δ⁻¹ u') (boundary δ⁻¹ w')
          (mapEndpointFun (boundary δ⁻¹) q) h1
        have hcancel : ∀ z : unitCircle, boundary δ (boundary δ⁻¹ z) = z := fun z ↦ by
          have h1' : boundary δ * boundary δ⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
          have := Homeomorph.ext_iff.mp h1' z; simp
        simpa [hcancel, u', w', hq] using h2
      continuous_toFun := continuous_mapEndpointFun (boundary δ)
      continuous_invFun := continuous_mapEndpointFun (boundary δ⁻¹) }
  map_one' := Homeomorph.ext fun q ↦ Subtype.ext <| by
    obtain ⟨u, w, hu, hw, _, hq⟩ := q.property
    let u' : unitCircle := ⟨u, by simpa [unitCircle] using hu⟩
    let w' : unitCircle := ⟨w, by simpa [unitCircle] using hw⟩
    simpa [u', w', hq] using mapEndpointFun_val (boundary 1) u' w' q hq.symm
  map_mul' δ₁ δ₂ := Homeomorph.ext fun q ↦ Subtype.ext <| by
    obtain ⟨u, w, hu, hw, _, hq⟩ := q.property
    let u' : unitCircle := ⟨u, by simpa [unitCircle] using hu⟩
    let w' : unitCircle := ⟨w, by simpa [unitCircle] using hw⟩
    have h1 := mapEndpointFun_val (boundary (δ₁ * δ₂)) u' w' q hq.symm
    have h2 := mapEndpointFun_val (boundary δ₂) u' w' q hq.symm
    have h3 := mapEndpointFun_val (boundary δ₁) (boundary δ₂ u') (boundary δ₂ w')
      (mapEndpointFun (boundary δ₂) q) h2
    have hmul : ∀ z : unitCircle, boundary (δ₁ * δ₂) z = boundary δ₁ (boundary δ₂ z) := fun z ↦ by
      rw [map_mul]; rfl
    rw [hmul, hmul] at h1
    exact h1.trans h3.symm

private lemma unnormalizedLiouville_invariance
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) :
    ((unnormalizedLiouville g : Measure (UnitSphere g)).map (reversal g) =
      (unnormalizedLiouville g : Measure (UnitSphere g))) ∧
    ∀ t : ℝ, (unnormalizedLiouville g : Measure (UnitSphere g)).map (geodesicFlow g t) =
      (unnormalizedLiouville g : Measure (UnitSphere g)) := by
  have hAdm := GrassmannianYangyang.liouvilleMemAdmissible g
  refine ⟨?_, fun t ↦ ?_⟩
  · change (((area g).mass : ℝ≥0∞) • (liouville g : Measure (UnitSphere g))).map (reversal g) = _
    rw [Measure.map_smul, ← ProbabilityMeasure.toMeasure_map, hAdm.reversalInvariant]
    · rfl
    · exact (reversal g).continuous.aemeasurable
  · change (((area g).mass : ℝ≥0∞) •
      (liouville g : Measure (UnitSphere g))).map (geodesicFlow g t) = _
    rw [Measure.map_smul, ← ProbabilityMeasure.toMeasure_map, hAdm.flowInvariant t]
    · rfl
    · exact ((geodesicFlow g).toHomeomorph t).continuous.aemeasurable

/-- Provider proof for `GE-P5.3` (`GrassmannianYangyang.proposition53`). -/
theorem proposition53
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (hχ : surfaceEuler B M < 0) (r : SmoothMetric B M) :
    ∀ g : interior {g : SmoothMetric B M | NoConjugatePoints g},
      ∃ (h : ℕ → interior {g : SmoothMetric B M | NoConjugatePoints g})
        (a : ∀ n : ℕ, MarkedOrbit (h n).val),
        Tendsto h atTop (𝓝 g) ∧
        Tendsto (fun n : ℕ ↦ referenceOrbit r (h n).val (a n)) atTop
          (𝓝 ((liouville g.val).map (radial g.val r))) := by
  intro g
  let o : M := Classical.arbitrary M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  obtain ⟨hAux, _, e, deck, boundary, hdist, hdeckE, hdeckB, _, _, _, _⟩ :=
    GrassmannianYangyang.auxiliaryHyperbolicModel o hχ
  let p : C(Metric.ball (0 : ℂ) 1, M) :=
    ⟨fun z ↦ UniversalCover.proj (e.symm z),
      (UniversalCover.isCoveringMap o).continuous.comp e.symm.continuous⟩
  have hp : IsCoveringMap p := (UniversalCover.isCoveringMap o).comp_homeomorph e.symm
  have hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x := fun x ↦ by
    simp [p]
  let action : FundamentalGroup M o →* (endpointSpace ≃ₜ endpointSpace) :=
    inducedEndpointAction boundary
  have hact : ∀ (δ : FundamentalGroup M o) (u w : unitCircle) (q : endpointSpace),
      q.val = (u.val + w.val, u.val * w.val) →
      (action δ q).val =
        ((boundary δ u).val + (boundary δ w).val, (boundary δ u).val * (boundary δ w).val) :=
    fun δ u w q hq ↦ mapEndpointFun_val (boundary δ) u w q hq
  obtain ⟨⟨D⟩, _⟩ := GrassmannianYangyang.intersectionFundamentalDomain hAux o e hdist
    deck boundary action hdeckE hdeckB hact
  have hInv := unnormalizedLiouville_invariance g.val
  obtain ⟨⟨Cg_val, hCg⟩, hCg_rad⟩ := (GrassmannianYangyang.endpointCurrentRadon g.val hAux
    (interior_subset g.property) o e p hp hpe hdist deck boundary action hdeckE hdeckB hact).2
    (unnormalizedLiouville g.val) hInv.1 hInv.2
  let Cg : (geodesicCurrents action).1 := ⟨Cg_val, hCg_rad Cg_val hCg⟩
  obtain ⟨w, δ, c, hw, hδ, hVag, hLim⟩ := GrassmannianYangyang.fixedCurveCurrentSequence g.val hAux
    o g.property e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg
  obtain ⟨i, h, a, _, hh_int, hh_lim, hEnd, hArea, hCur⟩ :=
    GrassmannianYangyang.diagonalSelection g.val hAux o g.property e p hp hpe hdist deck boundary
      action hdeckE hdeckB hact D Cg hCg w δ c hw hδ hVag hLim
  have hWeak := GrassmannianYangyang.diagonalMeasureLimit r g.val hAux o g.property h hh_int hh_lim
    e p hp hpe hdist action (fun m ↦ Real.toNNReal (w (i m) * (a m).period) •
      (symmetrizedOrbit (reversal (h m)) (a m)).toFiniteMeasure)
    (fun m ↦ ENNReal.ofReal (w (i m)) • (c (i m)).val) Cg.val hEnd hArea hCg hCur
  refine ⟨fun m ↦ ⟨h m, hh_int m⟩, a, tendsto_subtype_rng.mpr hh_lim, ?_⟩
  exact GrassmannianYangyang.normalizeWeightedOrbits r g.val h a (fun m ↦ w (i m))
    (fun m ↦ hw (i m)) hWeak

end GrassmannianYangyang.Provider
