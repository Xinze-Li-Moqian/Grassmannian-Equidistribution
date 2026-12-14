module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
import GrassmannianYangyang.Frozen.Paper.UniversalCoverMinimization
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.LengthLift
import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Length
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Exponential
import TauCeti.Geometry.Manifold.Topology

public noncomputable section

open Bundle MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti TauCeti.MetricCInfty Topology
open GrassmannianEquidistribution (HasMonodromy)
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

section Auxiliary

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

private theorem liftUnitGeodesic
    [RiemannianBundle (fun x : M ↦ TangentSpace IB x)]
    [IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x)]
    {X : Type*} [TopologicalSpace X] [T2Space X] [ChartedSpace B X] [IsManifold IB ∞ X]
    [RiemannianBundle (fun x : X ↦ TangentSpace IB x)]
    [IsContMDiffRiemannianBundle IB ∞ B (fun x : X ↦ TangentSpace IB x)]
    {q : X → M} (cover : IsCoveringMap q) (localIsometry : IsLocalRiemannianIsometry IB IB q)
    (x : X) {m : M} (hx : q x = m) (v : TangentSpace IB m) (hv : ‖v‖ = 1) :
    ∃ c : ℝ → X, Continuous c ∧ c 0 = x ∧ q ∘ c = maximalGeodesic IB M m v ∧
      IsGeodesicCurve IB c ∧ ∀ t : ℝ, ‖curveVelocity IB c t‖ = 1 := by
  subst m
  obtain ⟨u, hu⟩ := localIsometry.mfderiv_surjective x v
  have complete := localIsometry.isGeodesicallyCompleteAt_of_isCoveringMap cover
    (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (q x))
  have full := complete.geodesicInterval_eq_univ u
  let c := maximalGeodesic IB X x u
  have geodesic : IsGeodesicCurve IB c := isGeodesicCurveOn_univ.mp
    (full ▸ (isGeodesicCurveOnFrom_maximalGeodesic x u).isGeodesicCurveOn)
  refine ⟨c, geodesic.contMDiff.continuous, maximalGeodesic_zero x u, ?_, geodesic, ?_⟩
  · funext t
    simp only [Function.comp_apply, c, ← riemannianExp_smul]
    rw [← localIsometry.riemannianExp_mfderiv complete, map_smul, hu]
  · intro t
    calc
      ‖curveVelocity IB c t‖ = ‖u‖ := norm_curveVelocity_maximalGeodesic (full.symm ▸ mem_univ t)
      _ = ‖v‖ := hu ▸ (localIsometry.norm_mfderiv x u).symm
      _ = 1 := hv

private theorem extendCompetitorLift
    {X Y G : Type*} [TopologicalSpace X] [Group G] [MulAction G X]
    {q : X → Y} {a : G} {b : ℝ → Y}
    (monodromy : HasMonodromy q a (fun t ↦ b t.val)) :
    ∃ p : ℝ → X, Continuous p ∧ EqOn (q ∘ p) b (Icc 0 1) ∧ p 1 = a • p 0 := by
  obtain ⟨lift, hproj, hend⟩ := monodromy
  let p := lift ∘ projIcc (0 : ℝ) 1 zero_le_one
  have restricted (t : unitInterval) : p t.val = lift t := by simp [p]
  refine ⟨p, lift.continuous.comp continuous_projIcc, ?_, ?_⟩
  · intro t ht
    change q (p (⟨t, ht⟩ : unitInterval).val) = b t
    rw [restricted]
    exact congrFun hproj ⟨t, ht⟩
  · change p (1 : unitInterval).val = a • p (0 : unitInterval).val
    simpa only [restricted] using hend

private theorem rescaledOrbitLength (g : SmoothMetric B M) (γ : MarkedOrbit g)
    (r : ℝ) (hr : 0 ≤ r) :
    let f := fun s ↦ baseProjection g (geodesicFlow g (r * s) γ.point)
    IsPiecewiseContMDiffOn IB 1 f 0 1 ∧ g.loopLength f = ENNReal.ofReal r := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  let : EMetricSpace M := .ofRiemannianMetric IB M
  let v := r • γ.point.val.snd
  have full := (isGeodesicallyCompleteAt_of_compactSpace (I := IB)
    γ.point.val.proj).geodesicInterval_eq_univ v
  change IsPiecewiseContMDiffOn IB 1 _ 0 1 ∧ g.loopLength _ = ENNReal.ofReal r
  have hcurve : (fun s ↦ baseProjection g (geodesicFlow g (r * s) γ.point)) =
      maximalGeodesic IB M γ.point.val.proj v := by
    funext s
    exact (g.geodesic_unit γ.point _).symm.trans (g.geodesic_smul γ.point.val r s).symm
  rw [hcurve]
  have smooth := (isGeodesicCurveOnFrom_maximalGeodesic γ.point.val.proj v).isGeodesicCurveOn
  refine ⟨IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one
    (((full ▸ smooth.contMDiffOn).mono (subset_univ _)).of_le (by simp)), ?_⟩
  change Manifold.pathELength IB (maximalGeodesic IB M γ.point.val.proj v) 0 1 = _
  rw [pathELength_maximalGeodesic (full.symm ▸ mem_univ 0) (full.symm ▸ mem_univ 1),
    ← ofReal_norm]
  simp [v, norm_smul, Real.norm_of_nonneg hr, γ.point.property]

end Auxiliary

/-- The marked geodesic and its competitors lift with the specified deck endpoints.
The projected length infimum between the axis endpoints is the entire iterated period. -/
theorem liftedAxis
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) {o : M} (δ : FundamentalGroup M o)
    (hg : NoConjugatePoints g) (γ : MarkedOrbit g) :
    let lifts := fun c : ℝ → UniversalCover o ↦ Continuous c ∧
      (∀ t : ℝ, UniversalCover.proj (c t) = baseProjection g (geodesicFlow g t γ.point)) ∧
      c γ.period = δ • c 0
    (g.represents δ γ → ∃ c : ℝ → UniversalCover o, lifts c) ∧
    (∀ (b : ℝ → M) (a : FundamentalGroup M o), a = δ ∨ a = δ⁻¹ →
      IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 b 0 1 →
      HasMonodromy (UniversalCover.proj (x₀ := o)) a (fun t ↦ b t.val) →
      ∃ p : ℝ → UniversalCover o, Continuous p ∧
        EqOn (UniversalCover.proj ∘ p) b (Icc 0 1) ∧ p 1 = a • p 0) ∧
    ∀ c : ℝ → UniversalCover o, lifts c →
      (∀ t : ℝ, c (t + γ.period) = δ • c t) ∧
      ∀ n : ℕ, (⨅ p : ℝ → UniversalCover o, ⨅ (_ : Continuous p ∧ p 0 = c 0 ∧
        p 1 = δ^n • c 0 ∧ IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (UniversalCover.proj ∘ p) 0 1),
        g.loopLength (UniversalCover.proj ∘ p)) = ENNReal.ofReal (n*γ.period) := by
  have : LocallyPathConnectedSpace M := (𝓘(ℝ, B)).locallyPathConnectedSpace_of_chartedSpace M
  have : SemilocallySimplyConnectedSpace M := (𝓘(ℝ, B)).semilocallySimplyConnectedSpace M
  have : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover o) 𝓘(ℝ, B)
  let : MetricSpace (UniversalCover o) :=
    TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) (UniversalCover o)
  let q : UniversalCover o → M := UniversalCover.proj
  have cover : IsQuotientCoveringMap q (FundamentalGroup M o) :=
    UniversalCover.isQuotientCoveringMap
  have localIsometry : IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q :=
    UniversalCover.isLocalRiemannianIsometry_proj (I := 𝓘(ℝ, B)) o
  let β := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
  have baseCurve : β = maximalGeodesic 𝓘(ℝ, B) M γ.point.val.proj γ.point.val.snd :=
    funext fun t ↦ (g.geodesic_unit γ.point t).symm
  have atPoint (x : UniversalCover o) (hx : q x = β 0) :
      ∃ c : ℝ → UniversalCover o, Continuous c ∧ c 0 = x ∧ q ∘ c = β ∧
        IsGeodesicCurve 𝓘(ℝ, B) c ∧ ∀ t : ℝ, ‖curveVelocity 𝓘(ℝ, B) c t‖ = 1 := by
    rw [baseCurve, maximalGeodesic_zero] at hx
    rw [baseCurve]
    exact liftUnitGeodesic cover.isCoveringMap localIsometry x hx _ γ.point.property
  refine ⟨?_, fun _ _ _ _ h ↦ extendCompetitorLift h, ?_⟩
  · rintro ⟨lift, hproj, hend⟩
    have hx : q (lift 0) = β 0 := by
      simpa [q, β, GrassmannianEquidistribution.SmoothMetric.traversal] using congrFun hproj 0
    obtain ⟨c, hc, hc0, hcproj, -, -⟩ := atPoint (lift 0) hx
    have same : (fun s : unitInterval ↦ c (s.val * γ.period)) = lift :=
      cover.isCoveringMap.eq_of_comp_eq (hc.comp (continuous_subtypeVal.mul continuous_const))
        lift.continuous (funext fun s ↦ (congrFun hcproj _).trans (congrFun hproj s).symm)
        0 (by simpa using hc0)
    exact ⟨c, hc, fun t ↦ congrFun hcproj t, by simpa [hc0] using (congrFun same 1).trans hend⟩
  · rintro c ⟨hc, hcproj, hcT⟩
    have := cover.toContinuousConstSMul
    have periodic : Function.Periodic β γ.period := by
      intro t
      simp only [β, baseProjection, geodesicFlow, g.flow.map_add, γ.apply_period]
    have translate : ∀ t : ℝ, c (t + γ.period) = δ • c t := congrFun
      (cover.isCoveringMap.eq_of_comp_eq (hc.comp (continuous_id.add continuous_const))
        (hc.const_smul δ) (funext fun t ↦ by
          change q (c (t + γ.period)) = q (δ • c t)
          rw [cover.map_smul]
          exact (hcproj _).trans ((periodic t).trans (hcproj t).symm)) 0 (by simpa using hcT))
    obtain ⟨σ, hσ, hσ0, hσproj, geodesic, speed⟩ := atPoint (c 0) (hcproj 0)
    have same : σ = c := cover.isCoveringMap.eq_of_comp_eq hσ hc
      (hσproj.trans (funext hcproj).symm) 0 hσ0
    rw [same] at geodesic speed
    have minDist := (GrassmannianYangyang.universalCoverMinimization g hg q
      cover.isCoveringMap localIsometry).2.2.2 c geodesic speed
    have powerEndpoint (n : ℕ) : c (n * γ.period) = δ ^ n • c 0 := by
      induction n with
      | zero => simp
      | succ n ih => rw [Nat.cast_succ, add_mul, one_mul, translate, ih, pow_succ', mul_smul]
    refine ⟨translate, fun n ↦ ?_⟩
    let r : ℝ := n * γ.period
    have hr : 0 ≤ r := mul_nonneg (Nat.cast_nonneg n) γ.period_pos.le
    have endpoint : c r = δ ^ n • c 0 := powerEndpoint n
    have distance : edist (c 0) (δ ^ n • c 0) = ENNReal.ofReal r := by
      rw [← endpoint, edist_dist, minDist, sub_zero, abs_of_nonneg hr]
    apply le_antisymm
    · let p := fun s : ℝ ↦ c (r * s)
      have hp : q ∘ p = fun s ↦ β (r * s) := funext fun s ↦ hcproj (r * s)
      obtain ⟨piecewise, length⟩ := rescaledOrbitLength g γ r hr
      have admissible : Continuous p ∧ p 0 = c 0 ∧ p 1 = δ ^ n • c 0 ∧
          IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (q ∘ p) 0 1 :=
        ⟨hc.comp (continuous_const.mul continuous_id), by simp [p], by simpa [p] using endpoint,
          hp.symm ▸ piecewise⟩
      refine iInf_le_of_le p (iInf_le_of_le admissible ?_)
      change g.loopLength (q ∘ p) ≤ ENNReal.ofReal r
      rw [hp]
      exact length.le
    · refine le_iInf fun p ↦ le_iInf fun ⟨hp, hp0, hp1, hsmooth⟩ ↦ ?_
      calc
        ENNReal.ofReal r = edist (p 0) (p 1) := by rw [hp0, hp1, distance]
        _ ≤ g.loopLength (q ∘ p) :=
          GrassmannianEquidistribution.lift_edist_le_length localIsometry hsmooth hp (fun _ _ ↦ rfl)

end GrassmannianYangyang.Provider
