module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.ConformalFamily
public import Grassmannian.Geometry.GeodesicCurrents.CurrentLength
public import Grassmannian.Paper.NoConjugate.LengthComparison.MixedIntersectionBound
public import Grassmannian.Paper.NoConjugate.Currents.Crofton
public import Grassmannian.Paper.NoConjugate.Currents.Probability
import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology

public noncomputable section

open Bundle MeasureTheory Module TauCeti
open Grassmannian.SmoothMetric
open scoped ContDiff ENNReal NNReal Manifold
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Conformal change makes the target speed a base function. The area-scaled
Liouville measure projects to the unnormalized area measure. -/
private theorem conformalSpeedIntegral
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (f : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) :
    (∫ z : UnitSphere g, Real.sqrt ((g.conformal f).inner z.val.proj z.val.snd z.val.snd)
      ∂(unnormalizedLiouville g : Measure (UnitSphere g))) =
      ∫ x, Real.exp (f x) ∂(area g : Measure M) := by
  have hmap : (unnormalizedLiouville g : Measure (UnitSphere g)).map (baseProjection g) =
      (area g : Measure M) := by
    change ((g.area.mass • g.liouville.toFiniteMeasure : FiniteMeasure g.Sphere) :
      Measure g.Sphere).map g.base = (g.area : Measure M)
    rw [FiniteMeasure.toMeasure_smul, Measure.map_smul _ g.base.continuous.measurable.aemeasurable]
    have hliouville :
        (g.liouville : Measure g.Sphere).map g.base = (g.areaProbability : Measure M) :=
      congrArg (fun μ : ProbabilityMeasure M ↦ (μ : Measure M)) g.liouville_base
    change g.area.mass • (g.liouville : Measure g.Sphere).map g.base = (g.area : Measure M)
    rw [hliouville]
    exact congrArg (fun μ : FiniteMeasure M ↦ (μ : Measure M))
      g.area.self_eq_mass_smul_normalize.symm
  calc
    _ = ∫ z, Real.exp (f (baseProjection g z))
        ∂(unnormalizedLiouville g : Measure (UnitSphere g)) := by
      apply integral_congr_ae
      exact Filter.Eventually.of_forall fun z ↦ by
        let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
          ⟨g.toRiemannianMetric⟩
        have hu : g.inner z.val.proj z.val.snd z.val.snd = 1 := by
          change inner ℝ z.val.snd z.val.snd = 1
          rw [real_inner_self_eq_norm_sq, z.property, one_pow]
        change Real.sqrt ((g.conformal f).inner z.val.proj z.val.snd z.val.snd) =
          Real.exp (f z.val.proj)
        rw [g.conformal_inner, hu, mul_one, two_mul, Real.exp_add,
          Real.sqrt_mul_self (Real.exp_nonneg _)]
    _ = ∫ x, Real.exp (f x) ∂(area g : Measure M) := by
      rw [← hmap]
      exact (integral_map_of_stronglyMeasurable (baseProjection g).continuous.measurable
        (Real.continuous_exp.comp f.contMDiff.continuous).stronglyMeasurable).symm

/-- Lemma 5.2. The length of the Liouville current of the source metric in the target metric
is at most the source Liouville integral of the target speed, with the area formula
for conformal changes. Both currents use the same auxiliary disk. -/
theorem currentLengthBound
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h k : SmoothMetric B M) (hg : NoConjugatePoints g) (hh : NoConjugatePoints h) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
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
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (C K : (geodesicCurrents action).1)
          (_hC : liouvilleCurrent g p hp C.val) (hK : liouvilleCurrent h p hp K.val),
          currentLength h p hp action D C K hK ≤
              ∫ z : UnitSphere g, Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
                ∂(unnormalizedLiouville g : Measure (UnitSphere g)) ∧
            ∀ f : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯, h = g.conformal f →
              currentLength h p hp action D C K hK ≤ ∫ x, Real.exp (f x) ∂(area g : Measure M) :=
  by
    dsimp only
    let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    intro e p hp hproj hdisk deck boundary action hdeck hboundary haction D C K hC hK
    let speed : UnitSphere g → ℝ := fun z ↦ Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
    let I := ∫ z, speed z ∂(unnormalizedLiouville g : Measure (UnitSphere g))
    have hI : 0 ≤ I := integral_nonneg fun z ↦ Real.sqrt_nonneg _
    have hcount : (currentIntersection action).2 D C K ≤ ENNReal.ofReal ((2 / Real.pi) * I) :=
      _root_.Grassmannian.Surfaces.mixedIntersectionBound g h k hg hh o e p hp hproj hdisk
        deck boundary action hdeck hboundary haction D C K hC hK
    have hmass : ((currentIntersection action).2 D C K).toReal ≤ (2 / Real.pi) * I :=
      ENNReal.toReal_le_of_le_ofReal (mul_nonneg (by positivity) hI) hcount
    have hbound : currentLength h p hp action D C K hK ≤ I := calc
      _ ≤ (Real.pi / 2) * ((2 / Real.pi) * I) :=
        mul_le_mul_of_nonneg_left hmass (by positivity)
      _ = I := by field_simp [Real.pi_ne_zero]
    refine ⟨hbound, ?_⟩
    intro f heq
    refine hbound.trans_eq ?_
    dsimp only [I, speed]
    rw [heq]
    exact conformalSpeedIntegral g f

section Probability

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {k : SmoothMetric B M} {o : M}

/-- Lemma 5.14, the length of a probability endpoint current equals one in its
own metric. The pairing uses the area-scaled Liouville current. -/
theorem CurrentDiskModel.currentLength_eq_one (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (D : Q.Domain)
    (α C : (geodesicCurrents Q.action).1) (m : ProbabilityMeasure (UnitSphere g))
    (hα : (endpointCurrent g Q.p Q.hp).2.2 m.toFiniteMeasure α.val)
    (hC : liouvilleCurrent g Q.p Q.hp C.val) :
    currentLength g Q.p Q.hp Q.action D α C hC = 1 := by
  have hm := Q.crofton_mass g hg D α C m.toFiniteMeasure hα hC
  change (Real.pi / 2) * ((currentIntersection Q.action).2 D α C).toReal = 1
  have hprob : (m.toFiniteMeasure : Measure (UnitSphere g)) Set.univ = 1 := by
    change (m : Measure (UnitSphere g)) Set.univ = 1
    exact measure_univ
  rw [hm, hprob, mul_one,
    ENNReal.toReal_ofReal (by positivity)]
  field_simp [Real.pi_ne_zero]

/-- The speed bound is an equality in the source metric, where unit vectors
have speed one. -/
theorem CurrentDiskModel.currentLength_eq_speed_self (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (D : Q.Domain)
    (α C : (geodesicCurrents Q.action).1) (m : ProbabilityMeasure (UnitSphere g))
    (hα : (endpointCurrent g Q.p Q.hp).2.2 m.toFiniteMeasure α.val)
    (hC : liouvilleCurrent g Q.p Q.hp C.val) :
    currentLength g Q.p Q.hp Q.action D α C hC =
      ∫ z : UnitSphere g, Real.sqrt (g.inner z.val.proj z.val.snd z.val.snd)
        ∂(m : Measure (UnitSphere g)) := by
  rw [Q.currentLength_eq_one g hg D α C m hα hC]
  have hspeed (z : UnitSphere g) : Real.sqrt (g.inner z.val.proj z.val.snd z.val.snd) = 1 := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    change Real.sqrt (inner ℝ z.val.snd z.val.snd) = 1
    rw [real_inner_self_eq_norm_sq, z.property, one_pow, Real.sqrt_one]
  simp only [hspeed, integral_const, probReal_univ, one_smul]

/-- Lemma 5.14, the length in a second metric is bounded by the integral of its
speed along the source orbits. The estimate uses only the endpoint
representation of the source law. -/
theorem CurrentDiskModel.currentLength_le_speed (Q : CurrentDiskModel k o)
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (hh : NoConjugatePoints h)
    (D : Q.Domain) (α C : (geodesicCurrents Q.action).1) (m : ProbabilityMeasure (UnitSphere g))
    (hα : (endpointCurrent g Q.p Q.hp).2.2 m.toFiniteMeasure α.val)
    (hC : liouvilleCurrent h Q.p Q.hp C.val) :
    currentLength h Q.p Q.hp Q.action D α C hC ≤
      ∫ z : UnitSphere g, Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
        ∂(m : Measure (UnitSphere g)) := by
  let I := ∫ z : UnitSphere g, Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
    ∂(m : Measure (UnitSphere g))
  have hI : 0 ≤ I := integral_nonneg fun _ ↦ Real.sqrt_nonneg _
  have hcount : (currentIntersection Q.action).2 D α C ≤ ENNReal.ofReal ((2 / Real.pi) * I) :=
    mixedIntersectionBound_of_endpointCurrent g h k hg hh o Q.e Q.p Q.hp Q.proj_eq
      Q.distance_eq Q.deck Q.boundary Q.action Q.deck_disk Q.deck_boundary Q.action_eq
      D α C m.toFiniteMeasure hα hC
  have hmass := ENNReal.toReal_le_of_le_ofReal (mul_nonneg (by positivity) hI) hcount
  calc
    _ ≤ (Real.pi / 2) * ((2 / Real.pi) * I) :=
      mul_le_mul_of_nonneg_left hmass (by positivity)
    _ = I := by field_simp [Real.pi_ne_zero]

/-- The length is homogeneous in its source current. -/
theorem CurrentDiskModel.currentLength_smul (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (D : Q.Domain) (α C : (geodesicCurrents Q.action).1)
    (hC : liouvilleCurrent g Q.p Q.hp C.val)
    (a : ℝ≥0) (β : (geodesicCurrents Q.action).1)
    (hβ : β.val = (a : ℝ≥0∞) • α.val) :
    currentLength g Q.p Q.hp Q.action D β C hC =
      (a : ℝ) * currentLength g Q.p Q.hp Q.action D α C hC := by
  let _ := KleinCover.ends_locallyCompact
  have _ := C.property.1
  change (Real.pi / 2) * ((β.val.prod C.val) D.val).toReal =
    (a : ℝ) * ((Real.pi / 2) * ((α.val.prod C.val) D.val).toReal)
  rw [hβ, Measure.prod_smul_left, smul_apply, smul_eq_mul,
    ENNReal.toReal_mul, ENNReal.coe_toReal]
  ring

/-- Lemma 5.14 for arbitrary flow-invariant probabilities. The unoriented
endpoint current is represented by the reversal-symmetrized source law,
which has the same integral of the target speed. -/
theorem CurrentDiskModel.currentLength_comparison (Q : CurrentDiskModel k o)
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (hh : NoConjugatePoints h)
    (D : Q.Domain) (C K : (geodesicCurrents Q.action).1)
    (hC : liouvilleCurrent g Q.p Q.hp C.val) (hK : liouvilleCurrent h Q.p Q.hp K.val)
    (m : ProbabilityMeasure (UnitSphere g))
    (hm : ∀ t : ℝ, m.map (geodesicFlow g t) = m) :
    ∃ α : (geodesicCurrents Q.action).1,
      (endpointCurrent g Q.p Q.hp).2.2
          (midpointProbability m (m.map (reversal g))).toFiniteMeasure α.val ∧
        currentLength g Q.p Q.hp Q.action D α C hC = 1 ∧
        currentLength h Q.p Q.hp Q.action D α K hK ≤
          ∫ z : UnitSphere g, Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
            ∂(m : Measure (UnitSphere g)) := by
  let s := midpointProbability m (m.map (reversal g))
  obtain ⟨hsR, hsF, hsInt⟩ := symmetrizeProbability_invariant g m hm
  have hmap (f : UnitSphere g → UnitSphere g)
      (he : s.map f = s) : s.toFiniteMeasure.map f = s.toFiniteMeasure :=
    congrArg ProbabilityMeasure.toFiniteMeasure he
  obtain ⟨α, hα⟩ := Q.exists_endpointCurrent g hg s.toFiniteMeasure
    (hmap _ hsR) (fun t ↦ hmap _ (hsF t))
  refine ⟨α, hα, Q.currentLength_eq_one g hg D α C s hα hC, ?_⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨h.toRiemannianMetric⟩
  have _ := h.continuous_metric
  have hv : Continuous (fun z : UnitSphere g ↦ TotalSpace.mk' B z.val.proj z.val.snd) :=
    continuous_subtypeVal
  let F : C(UnitSphere g, ℝ) :=
    ⟨fun z ↦ Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd), (hv.inner_bundle hv).sqrt⟩
  have hFR (z : UnitSphere g) : F (reversal g z) = F z := by
    change Real.sqrt (h.inner z.val.proj (-z.val.snd) (-z.val.snd)) =
      Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
    congr 1
    rw [map_neg (h.inner z.val.proj)]
    change -(h.inner z.val.proj z.val.snd (-z.val.snd)) = _
    rw [map_neg, neg_neg]
  exact (Q.currentLength_le_speed g h hg hh D α K s hα hK).trans_eq (hsInt F hFR)

end Probability

end Grassmannian.Surfaces
