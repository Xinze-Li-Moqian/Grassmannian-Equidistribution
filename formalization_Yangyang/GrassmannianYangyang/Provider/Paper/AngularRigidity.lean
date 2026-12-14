module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.GeodesicCurrent
public import GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.Probability.Kernel.Basic
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.AngularLowerBound
import GrassmannianYangyang.Frozen.Paper.AngularMaximum
import GrassmannianYangyang.Frozen.Paper.Crofton
import Mathlib.Probability.Kernel.Disintegration.StandardBorel

/-!
# Proposition 4.3: Angular bound and rigidity (`GE-P4.3`)

Provider for `GrassmannianYangyang.angularRigidity`, assembling `GE-S4-first`
(`GrassmannianYangyang.angularLowerBound`), `GE-S4-max` (`GrassmannianYangyang.angularMaximum`),
and `GE-S4-crofton` (`GrassmannianYangyang.crofton`) together with Mathlib's
standard-Borel conditional-kernel disintegration.
-/

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module ProbabilityTheory Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

section Helpers

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private lemma exists_unitSphere_nonempty (g : SmoothMetric B M) (o : M) :
    Nonempty (UnitSphere g) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  exact ⟨GrassmannianEquidistribution.UnitTangent.framedDirection
    (I := 𝓘(ℝ, B)) ⟨o, GrassmannianEquidistribution.UnitTangent.frameAtPoint o⟩ 0⟩

omit [ConnectedSpace M] in
private lemma exists_markov_disintegration (g : SmoothMetric B M) (o : M)
    (ν : FiniteMeasure (UnitSphere g))
    (hm : (ν : Measure (UnitSphere g)).map (baseProjection g) = (area g : Measure M)) :
    ∃ κ : Kernel M (UnitSphere g), IsMarkovKernel κ ∧
      ((area g : Measure M)).bind κ = (ν : Measure (UnitSphere g)) ∧
      ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x := by
  let S := UnitSphere g
  let pBase : S → M := baseProjection g
  let A₀ : Measure M := (area g : Measure M)
  have _ : StandardBorelSpace S := by
    let _ : MetricSpace S := TopologicalSpace.metrizableSpaceMetric S
    infer_instance
  have _ : Nonempty S := exists_unitSphere_nonempty g o
  have hp_cont : Continuous pBase := (baseProjection g).continuous
  have hp_meas : Measurable pBase := hp_cont.measurable
  let f : S → M × S := fun z ↦ (pBase z, z)
  have hf_meas : Measurable f := hp_meas.prodMk measurable_id
  let ρ : Measure (M × S) := (ν : Measure S).map f
  have _ : IsFiniteMeasure ρ := Measure.isFiniteMeasure_map (ν : Measure S) f
  have hfst : ρ.fst = A₀ := by
    rw [Measure.fst, Measure.map_map measurable_fst hf_meas]
    exact hm
  have hsnd : ρ.snd = (ν : Measure S) := by
    rw [Measure.snd, Measure.map_map measurable_snd hf_meas]
    exact Measure.map_id
  let κ : Kernel M S := ρ.condKernel
  have hdis : A₀ ⊗ₘ κ = ρ := by
    rw [← hfst]
    exact ρ.disintegrate ρ.condKernel
  have hbind : A₀.bind κ = (ν : Measure S) := by
    ext E hE
    rw [Measure.bind_apply hE κ.measurable.aemeasurable]
    have h1 : (A₀ ⊗ₘ κ) (univ ×ˢ E) = ∫⁻ x, κ x E ∂A₀ := by
      rw [Measure.compProd_apply (MeasurableSet.univ.prod hE)]
      refine lintegral_congr fun x ↦ ?_
      have hsec : Prod.mk x ⁻¹' (univ ×ˢ E) = E := by ext z; simp
      rw [hsec]
    rw [← h1, hdis]
    have h2 : ρ (univ ×ˢ E) = ρ.snd E := by
      rw [Measure.snd, Measure.map_apply measurable_snd hE]
      congr 1
      ext q
      simp
    rw [h2, hsnd]
  have hfib : ∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, pBase z = x := by
    let G : Set (M × S) := {q | pBase q.2 = q.1}
    have hG_closed : IsClosed G := isClosed_eq (hp_cont.comp continuous_snd) continuous_fst
    have hGc_meas : MeasurableSet Gᶜ := hG_closed.measurableSet.compl
    have hzero : ∫⁻ x, κ x (Prod.mk x ⁻¹' Gᶜ) ∂A₀ = 0 := by
      rw [← Measure.compProd_apply hGc_meas, hdis,
        Measure.map_apply hf_meas hGc_meas]
      have hempty : f ⁻¹' Gᶜ = ∅ := by
        ext z
        simp [f, G]
      rw [hempty, measure_empty]
    have hae := (lintegral_eq_zero_iff (Kernel.measurable_kernel_prodMk_left hGc_meas)).mp hzero
    filter_upwards [hae] with x hx
    rw [ae_iff]
    exact hx
  exact ⟨κ, inferInstance, hbind, hfib⟩

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] in
private lemma area_mass_pos (g : SmoothMetric B M) : 0 < ((area g).mass : ℝ) := by
  have hmne : (area g).mass ≠ 0 := (area g).mass_ne_zero_iff.mpr g.area_ne_zero
  exact NNReal.coe_pos.mpr (pos_iff_ne_zero.mpr hmne)

private lemma angularRigidity_rigidity (g : SmoothMetric B M) (χ : surfaceEuler B M < 0)
    (hg : NoConjugatePoints g) (o : M) (ν : FiniteMeasure (UnitSphere g))
    (hr : (ν : Measure (UnitSphere g)).map (reversal g) = (ν : Measure (UnitSphere g)))
    (hi : ∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) =
      (ν : Measure (UnitSphere g)))
    (hm : (ν : Measure (UnitSphere g)).map (baseProjection g) = (area g : Measure M))
    (mval : ℝ≥0∞) (hcroft : mval.toReal = (2 / Real.pi) * ((area g).mass : ℝ))
    (hineq : ∀ (κ : Kernel M (UnitSphere g)), IsMarkovKernel κ →
      ((area g : Measure M)).bind κ = (ν : Measure (UnitSphere g)) →
      (∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x) →
      let dot : UnitSphere g → UnitSphere g → ℝ := fun z w ↦
        if hEq : z.val.proj = w.val.proj then
          g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0
      let sine : UnitSphere g → UnitSphere g → ℝ := fun z w ↦ Real.sqrt (1 - dot z w ^ 2)
      let J : ℝ := ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂(area g : Measure M)
      mval ≤ ENNReal.ofReal J ∧ J ≤ 2 / Real.pi * ((area g).mass : ℝ)) :
    ν = unnormalizedLiouville g := by
  have hreal_univ : (area g : Measure M).real univ = ((area g).mass : ℝ) := by
    rw [Measure.real_def]
    change (((area g).mass : ℝ≥0∞)).toReal = ((area g).mass : ℝ)
    exact ENNReal.coe_toReal _
  obtain ⟨κ, hk, hd, hf⟩ := exists_markov_disintegration g o ν hm
  obtain ⟨hlow, hup⟩ := hineq κ hk hd hf
  have hbound_pos : 0 < (2 / Real.pi) * ((area g).mass : ℝ) :=
    mul_pos (div_pos two_pos Real.pi_pos) (area_mass_pos g)
  have hne_top : mval ≠ ⊤ := by
    intro htop
    rw [htop, ENNReal.toReal_top] at hcroft
    linarith
  have hval : mval = ENNReal.ofReal ((2 / Real.pi) * ((area g).mass : ℝ)) := by
    rw [← hcroft, ENNReal.ofReal_toReal hne_top]
  rw [hval] at hlow
  have hJ_nn : 0 ≤ ∫ x, ∫ z, ∫ w, Real.sqrt (1 - (if hEq : z.val.proj = w.val.proj then
      g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0) ^ 2) ∂κ x ∂κ x ∂(area g : Measure M) :=
    integral_nonneg fun _ ↦ integral_nonneg fun _ ↦ integral_nonneg fun _ ↦ Real.sqrt_nonneg _
  have hge : (2 / Real.pi) * ((area g).mass : ℝ) ≤
      ∫ x, ∫ z, ∫ w, Real.sqrt (1 - (if hEq : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0) ^ 2) ∂κ x ∂κ x ∂(area g : Measure M) :=
    (ENNReal.ofReal_le_ofReal_iff hJ_nn).mp hlow
  have hJ_eq : (∫ x, ∫ z, ∫ w, Real.sqrt (1 - (if hEq : z.val.proj = w.val.proj then
      g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0) ^ 2) ∂κ x ∂κ x ∂(area g : Measure M)) =
      2 / Real.pi * (area g : Measure M).real univ := by
    rw [hreal_univ]
    exact le_antisymm hup hge
  have hmeas_eq := (GrassmannianYangyang.angularMaximum g χ hg (ν : Measure (UnitSphere g)) κ
    inferInstance hr hi hm hk hd hf).2.2.2.mp hJ_eq
  exact FiniteMeasure.toMeasure_injective hmeas_eq

end Helpers

/-- Proposition 4.3 (`prop:angular`, `eq:angular-bound`): angular bound and rigidity. -/
theorem angularRigidity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (χ : surfaceEuler B M < 0)
    (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    let S : Type _ := UnitSphere g
    let pBase : S → M := baseProjection g
    let A₀ : Measure M := (area g : Measure M)
    let dot : S → S → ℝ := fun z w ↦
      if hEq : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0
    let sine : S → S → ℝ := fun z w ↦ Real.sqrt (1 - dot z w ^ 2)
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val,
                (boundary δ a).val * (boundary δ b).val)) →
        ∀ (D : {U : Set (E × E) // MeasurableSet U ∧ U ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ U ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (ν : FiniteMeasure S),
          (ν : Measure S).map (reversal g) = (ν : Measure S) →
          (∀ t : ℝ, (ν : Measure S).map (geodesicFlow g t) = (ν : Measure S)) →
          (ν : Measure S).map pBase = A₀ →
          ∀ (α : (geodesicCurrents action).1), (endpointCurrent g p hp).2.2 ν α.val →
            (∀ (κ : Kernel M S), IsMarkovKernel κ → A₀.bind κ = (ν : Measure S) →
              (∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, pBase z = x) →
              let J : ℝ := ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂A₀
              (currentIntersection action).2 D α α ≤ ENNReal.ofReal J ∧
                J ≤ 2 / Real.pi * ((area g).mass : ℝ)) ∧
            (liouvilleCurrent g p hp α.val → ν = unnormalizedLiouville g) := by
  dsimp only
  intro e p hp hproj hdist deck boundary action hdeck hbdy hact D ν hr hi hm α hα
  have hreal_univ : (area g : Measure M).real univ = ((area g).mass : ℝ) := by
    rw [Measure.real_def]
    change (((area g).mass : ℝ≥0∞)).toReal = ((area g).mass : ℝ)
    exact ENNReal.coe_toReal _
  have hineq : ∀ (κ : Kernel M (UnitSphere g)), IsMarkovKernel κ →
      ((area g : Measure M)).bind κ = (ν : Measure (UnitSphere g)) →
      (∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x) →
      let dot : UnitSphere g → UnitSphere g → ℝ := fun z w ↦
        if hEq : z.val.proj = w.val.proj then
          g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0
      let sine : UnitSphere g → UnitSphere g → ℝ := fun z w ↦ Real.sqrt (1 - dot z w ^ 2)
      let J : ℝ := ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂(area g : Measure M)
      (currentIntersection action).2 D α α ≤ ENNReal.ofReal J ∧
        J ≤ 2 / Real.pi * ((area g).mass : ℝ) := by
    intro κ hk hd hf
    have hlow := GrassmannianYangyang.angularLowerBound g h χ hg o ν hr hi hm κ hk hd hf
      e p hp hproj hdist deck boundary action hdeck hbdy hact α hα D
    have hmax := (GrassmannianYangyang.angularMaximum g χ hg (ν : Measure (UnitSphere g)) κ
      inferInstance hr hi hm hk hd hf).2.1
    rw [hreal_univ] at hmax
    exact ⟨hlow, hmax⟩
  refine ⟨hineq, fun hC ↦ angularRigidity_rigidity g χ hg o ν hr hi hm
    ((currentIntersection action).2 D α α)
    (GrassmannianYangyang.crofton g h hg o e p hp hproj hdist
      deck boundary action hdeck hbdy hact D α hC).1 hineq⟩

end GrassmannianYangyang.Provider
