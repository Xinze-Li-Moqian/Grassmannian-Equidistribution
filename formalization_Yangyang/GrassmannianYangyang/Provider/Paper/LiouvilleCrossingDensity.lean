module

public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.MeasureTheory.Measure.Count
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianYangyang.Frozen.Paper.LiouvilleCrossingFlowBox
import GrassmannianYangyang.Frozen.Paper.LinkedCrossingCriterion
import GrassmannianYangyang.Frozen.Paper.TransverseDisintegration
import GrassmannianYangyang.Frozen.Paper.UniversalCoverMinimization
import GrassmannianYangyang.Library.Angular.TangentFrames
import GrassmannianYangyang.Library.Measures.CoveringFlowDisintegration
import GrassmannianYangyang.Library.Measures.TransverseCounting
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Flow.Basic

public noncomputable section

open Bundle Filter Function Manifold MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal Manifold Topology GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang.Internal.CoveringFlow
open GrassmannianYangyang.Library.Measures.TransverseCounting

namespace GrassmannianYangyang.Provider

/-- A local sheet lift has an invariant realization on the incidence subtype.
The flow is the covering lift of the downstairs flow. -/
private theorem invariant_crossing_phase
    {X Y V : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace V]
    [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace V]
    [BorelSpace X] [BorelSpace Y] [BorelSpace V] [T2Space Y] [SecondCountableTopology X]
    [Nonempty X] (p : C(X, Y)) (hp : IsCoveringMap p) (b : C(V, Y)) (φ : Flow ℝ V)
    (ν : Measure V) (μ : Measure (X × V)) (hμ : SheetLift p b ν μ)
    (hν : ∀ t : ℝ, ν.map (φ t) = ν) :
    ∃ (Φ : Flow ℝ (Phase p b)) (ρ : Measure (Phase p b)),
      (∀ t z, (Φ t z).val.2 = φ t z.val.2) ∧ ρ.map Subtype.val = μ ∧
        ∀ t : ℝ, MeasurePreserving (Φ t) ρ ρ := by
  obtain ⟨Φ, hΦ⟩ := existsLiftedFlow p hp b φ
  obtain ⟨ρ, hρ, hlocal⟩ := existsPhaseLift p hp b ν
  obtain ⟨μ₀, -, huniq⟩ := existsUniqueSheetLift p hp b ν
  refine ⟨Φ, ρ, hΦ, (huniq _ hρ).trans (huniq _ hμ).symm, fun t ↦ ?_⟩
  let F := (Φ.toHomeomorph t).toMeasurableEquiv
  let f := (φ.toHomeomorph t).toMeasurableEquiv
  refine ⟨F.measurable, ?_⟩
  exact phaseLift_invariant p hp b ν ρ hlocal F f (hΦ t) (hν t)

/-- A continuous lifted line with a given initial vector is exactly the base
path of the lifted phase orbit. -/
private theorem crossing_phase_of_line {X Y V : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace V]
    (p : C(X, Y)) (hp : IsCoveringMap p) (b : C(V, Y)) (φ : Flow ℝ V)
    (Φ : Flow ℝ (Phase p b)) (hΦ : ∀ t z, (Φ t z).val.2 = φ t z.val.2)
    (c : C(ℝ, X)) (v : V) (hc : ∀ t : ℝ, p (c t) = b (φ t v)) :
    ∃ z : Phase p b, ∀ t : ℝ, (Φ t z).val = (c t, φ t v) := by
  let z : Phase p b := ⟨(c 0, v), by simpa using hc 0⟩
  let f (t : ℝ) := (Φ t z).val.1
  have hf : Continuous f :=
    continuous_fst.comp (continuous_subtypeVal.comp (Φ.continuous continuous_id continuous_const))
  have heq : f = c := hp.eq_of_comp_eq hf c.continuous (funext fun t ↦
    ((Φ t z).property.trans (congrArg b (hΦ t z))).trans (hc t).symm)
    0 (by simp [f, z])
  exact ⟨z, fun t ↦ Prod.ext (congrFun heq t) (hΦ t z)⟩

/-- Freeness and the bound on return times for the lifted base paths also
hold for the lifted phase flow. -/
private theorem crossing_phase_returns {X Y V : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace V]
    (p : C(X, Y)) (b : C(V, Y)) (φ : Flow ℝ V)
    (Φ : Flow ℝ (Phase p b)) (hΦ : ∀ t z, (Φ t z).val.2 = φ t z.val.2)
    (hfree : ∀ c : C(ℝ, X), (∃ v : V, ∀ t : ℝ, p (c t) = b (φ t v)) →
      ∀ t : ℝ, c t = c 0 → t = 0)
    (hproper : ∀ K : Set X, IsCompact K → ∃ R : ℝ, ∀ c : C(ℝ, X),
      (∃ v : V, ∀ t : ℝ, p (c t) = b (φ t v)) → c 0 ∈ K →
      ∀ t : ℝ, c t ∈ K → |t| ≤ R) :
    (∀ (z : Phase p b) (t : ℝ), Φ t z = z → t = 0) ∧
    ∀ K : Set X, IsCompact K → ∃ R : ℝ, ∀ (z : Phase p b) (t : ℝ),
      z.val.1 ∈ K → (Φ t z).val.1 ∈ K → |t| ≤ R := by
  let path (z : Phase p b) : C(ℝ, X) :=
    ⟨fun t ↦ (Φ t z).val.1,
      continuous_fst.comp
        (continuous_subtypeVal.comp (Φ.continuous continuous_id continuous_const))⟩
  have hlift (z : Phase p b) : ∃ v : V, ∀ t : ℝ, p (path z t) = b (φ t v) :=
    ⟨z.val.2, fun t ↦ (Φ t z).property.trans (congrArg b (hΦ t z))⟩
  have hzero (z : Phase p b) : path z 0 = z.val.1 := by simp [path]
  refine ⟨?_, ?_⟩
  · intro z t ht
    have hbase := congrArg (fun q : Phase p b ↦ q.val.1) ht
    exact hfree (path z) (hlift z) t (hbase.trans (hzero z).symm)
  · intro K hK
    obtain ⟨R, hR⟩ := hproper K hK
    exact ⟨R, fun z t hz ht ↦ hR (path z) (hlift z) ((hzero z).symm ▸ hz) t ht⟩

/-- The valid lifted paths form a Borel set. Equality of the projected path
and flow trajectory can be checked at rational times. -/
private theorem measurable_crossing_lifts {X Y V : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace V]
    [MeasurableSpace Y] [MeasurableSpace V] [BorelSpace Y] [BorelSpace V]
    [T2Space Y] [SecondCountableTopology Y]
    [MeasurableSpace C(ℝ, X)] [BorelSpace C(ℝ, X)]
    (p : C(X, Y)) (b : C(V, Y)) (φ : Flow ℝ V)
    (v : C(ℝ, X) → V) (hv : Measurable v) :
    MeasurableSet {c : C(ℝ, X) | ∀ t : ℝ, p (c t) = b (φ t (v c))} := by
  have hEq :
      {c : C(ℝ, X) | ∀ t : ℝ, p (c t) = b (φ t (v c))} =
        ⋂ r : ℚ, {c : C(ℝ, X) | p (c (r : ℝ)) = b (φ (r : ℝ) (v c))} := by
    ext c
    simp only [mem_ofPred_eq, mem_iInter]
    refine ⟨fun h r ↦ h r, fun h t ↦ ?_⟩
    let A : Set ℝ := {t | p (c t) = b (φ t (v c))}
    have hA : IsClosed A := isClosed_eq (p.continuous.comp c.continuous)
      (b.continuous.comp (φ.continuous continuous_id continuous_const))
    have hsub : range (fun r : ℚ ↦ (r : ℝ)) ⊆ A := by
      rintro _ ⟨r, rfl⟩
      exact h r
    exact closure_minimal hsub hA (Rat.denseRange_cast t)
  rw [hEq]
  exact MeasurableSet.iInter fun r ↦ measurableSet_eq_fun
    ((p.continuous.comp (continuous_eval_const (r : ℝ))).measurable)
    ((b.continuous.comp (φ.continuous continuous_const continuous_id)).measurable.comp hv)

section SurfaceCrossings

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [Nonempty M]

local notation "CrossingDisk" => {z : ℂ // z ∈ Metric.ball (0 : ℂ) 1}
local notation "CrossingPaths" => C(ℝ, CrossingDisk)
local notation "CrossingEnds" => {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

local instance crossingPathsMeasurableSpace : MeasurableSpace CrossingPaths := borel CrossingPaths
local instance crossingPathsBorelSpace : BorelSpace CrossingPaths := ⟨rfl⟩

variable (g : SmoothMetric B M) (p : C(CrossingDisk, M))

private def crossingHasEnds (c : CrossingPaths) (x : CrossingEnds) : Prop :=
  ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
    Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val

private def crossingAngleHit (a b : ℝ) (arc : CrossingPaths)
    (tangent normal : ℝ → UnitSphere g) (initial : CrossingPaths → UnitSphere g)
    (line : CrossingPaths) (q : ℝ × ℝ) (θ : ℝ) : Prop :=
  q.1 ∈ Ioo a b ∧ (∀ t : ℝ, p (line t) = baseProjection g (geodesicFlow g t (initial line))) ∧
    arc q.1 = line q.2 ∧ θ ∈ Ioo 0 (2 * Real.pi) ∧ θ ≠ Real.pi ∧
    ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc q.1)),
      (tangent q.1).val = ⟨p (arc q.1), u⟩ ∧ (normal q.1).val = ⟨p (arc q.1), n⟩ ∧
      (geodesicFlow g q.2 (initial line)).val =
        ⟨p (arc q.1), Real.cos θ • u + Real.sin θ • n⟩

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [Nonempty M] in
private theorem crossing_frame_unit {x : M} {v : UnitSphere g}
    {u : TangentSpace 𝓘(ℝ, B) x} (h : v.val = ⟨x, u⟩) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ‖u‖ = 1 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hv := v.property
  rw [h] at hv
  exact hv

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] [Nonempty M] in
private theorem crossing_fiber_mk_inj {x : M} {u w : TangentSpace 𝓘(ℝ, B) x}
    (h : (⟨x, u⟩ : TangentBundle 𝓘(ℝ, B) M) = ⟨x, w⟩) : u = w := by
  injection h

private theorem crossing_liouville_time_map (t : ℝ) :
    (unnormalizedLiouville g : Measure (UnitSphere g)).map (geodesicFlow g t) =
      (unnormalizedLiouville g : Measure (UnitSphere g)) := by
  have h := GrassmannianYangyang.liouvilleMemAdmissible g
  change (((area g).mass : ℝ≥0∞) •
      (liouville g : Measure (UnitSphere g))).map (geodesicFlow g t) = _
  rw [Measure.map_smul, ← ProbabilityMeasure.toMeasure_map, h.flowInvariant t]
  · rfl
  · exact ((geodesicFlow g).toHomeomorph t).continuous.aemeasurable

private theorem crossing_phase_setup (hp : IsCoveringMap p)
    {m : Measure (CrossingDisk × UnitSphere g)}
    (hm : (endpointCurrent g p hp).1 (unnormalizedLiouville g) m) :
    ∃ (Φ : Flow ℝ (Phase p (baseProjection g))) (ρ : Measure (Phase p (baseProjection g))),
      (∀ t z, (Φ t z).val.2 = geodesicFlow g t z.val.2) ∧ ρ.map Subtype.val = m ∧
      (∀ t : ℝ, ρ.map (Φ t) = ρ) ∧
      (endpointCurrent g p hp).1 (unnormalizedLiouville g) (ρ.map Subtype.val) := by
  obtain ⟨Φ, ρ, hΦ, hρ, hpres⟩ := invariant_crossing_phase p hp (baseProjection g)
    (geodesicFlow g) (unnormalizedLiouville g) m hm (crossing_liouville_time_map g)
  exact ⟨Φ, ρ, hΦ, hρ, fun t ↦ (hpres t).map_eq, hρ.symm ▸ hm⟩

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [Nonempty M] in
private theorem crossing_slice_angle_injective {s : ℝ} {α β : ℝ} {arc : CrossingPaths}
    {tangent normal : ℝ → UnitSphere g} {v w : UnitSphere g}
    (hα : α ∈ Ioo 0 (2 * Real.pi)) (hβ : β ∈ Ioo 0 (2 * Real.pi))
    (hframe : ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
      (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
        g.inner (p (arc s)) u n = 0)
    (hαform : ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
      (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
        v.val = ⟨p (arc s), Real.cos α • u + Real.sin α • n⟩)
    (hβform : ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
      (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
        w.val = ⟨p (arc s), Real.cos β • u + Real.sin β • n⟩)
    (hvw : v = w) : α = β := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨u, n, hu, hn, hun⟩ := hframe
  obtain ⟨uα, nα, huα, hnα, hv⟩ := hαform
  obtain ⟨uβ, nβ, huβ, hnβ, hw⟩ := hβform
  have huvα : uα = u := crossing_fiber_mk_inj (huα.symm.trans hu)
  have hnvα : nα = n := crossing_fiber_mk_inj (hnα.symm.trans hn)
  have huvβ : uβ = u := crossing_fiber_mk_inj (huβ.symm.trans hu)
  have hnvβ : nβ = n := crossing_fiber_mk_inj (hnβ.symm.trans hn)
  subst uα nα uβ nβ w
  exact crossing_angle_eq (crossing_frame_unit g hu) (crossing_frame_unit g hn)
    hun hα hβ (crossing_fiber_mk_inj (hv.symm.trans hw))

private def crossingFrame (a b : ℝ) (arc : CrossingPaths)
    (tangent normal : ℝ → UnitSphere g) : Prop :=
  ∀ s ∈ Ioo a b,
    (tangent s).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨s, 1⟩ ∧
    ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
      (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
        g.inner (p (arc s)) u n = 0

private def crossingCountLaw (τ : Measure CrossingPaths) (initial : CrossingPaths → UnitSphere g)
    (a b : ℝ) (arc : CrossingPaths) (tangent normal : ℝ → UnitSphere g)
    (angle : ℝ → ℝ) (upper : ℝ) : Prop :=
  ∀ S : Set (ℝ × ℝ), MeasurableSet S →
    let hit := crossingAngleHit g p a b arc tangent normal initial
    let visits : CrossingPaths → Set (ℝ × ℝ) :=
      fun c ↦ {q | ∃ θ, hit c q θ ∧ (q.1, angle θ) ∈ S}
    Measurable (fun c ↦ Measure.count (visits c)) ∧
      (∫⁻ c, Measure.count (visits c) ∂τ) =
        ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 upper), ENNReal.ofReal (|Real.sin z.2| / upper)

private def crossingArcLaw (τ : Measure CrossingPaths) (initial : CrossingPaths → UnitSphere g)
    (angle : ℝ → ℝ) (upper : ℝ) : Prop :=
  ∀ (a b : ℝ) (arc : CrossingPaths) (tangent normal : ℝ → UnitSphere g),
    ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) (Ioo a b) →
    ContinuousOn tangent (Ioo a b) → ContinuousOn normal (Ioo a b) →
    crossingFrame g p a b arc tangent normal →
    crossingCountLaw g p τ initial a b arc tangent normal angle upper

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] [Nonempty M] in
private theorem crossing_visits_eq (a b : ℝ) (arc : CrossingPaths)
    (tangent normal : ℝ → UnitSphere g) (initial : CrossingPaths → UnitSphere g)
    (σ : (ℝ × ℝ) → Phase p (baseProjection g)) (S : Set (ℝ × ℝ)) (c : CrossingPaths)
    (hσ : ∀ q ∈ Ioo a b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi}),
      (σ q).val.1 = arc q.1 ∧
        ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc q.1)),
          (tangent q.1).val = ⟨p (arc q.1), u⟩ ∧ (normal q.1).val = ⟨p (arc q.1), n⟩ ∧
          (σ q).val.2.val = ⟨p (arc q.1), Real.cos q.2 • u + Real.sin q.2 • n⟩) :
    let D : Set (ℝ × ℝ) := Ioo a b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})
    let valid : Set CrossingPaths :=
      {d | ∀ t : ℝ, p (d t) = baseProjection g (geodesicFlow g t (initial d))}
    let eval : CrossingPaths × ℝ → CrossingDisk × UnitSphere g :=
      fun q ↦ (q.1 q.2, geodesicFlow g q.2 (initial q.1))
    let phaseVal : Phase p (baseProjection g) → CrossingDisk × UnitSphere g := Subtype.val
    {z | ∃ θ, crossingAngleHit g p a b arc tangent normal initial c z θ ∧ (z.1, θ) ∈ S} =
      {z | c ∈ valid ∧ ∃ q ∈ S ∩ D, q.1 = z.1 ∧ eval (c, z.2) = phaseVal (σ q)} := by
  intro D valid eval phaseVal
  ext z
  constructor
  · rintro ⟨θ, ⟨hs, hc, hmeet, hθ, hθπ, u, n, hu, hn, hv⟩, hSθ⟩
    have hq : (z.1, θ) ∈ D := ⟨hs, hθ, hθπ⟩
    obtain ⟨hbase, u', n', hu', hn', hv'⟩ := hσ _ hq
    have huEq : u' = u := crossing_fiber_mk_inj (hu'.symm.trans hu)
    have hnEq : n' = n := crossing_fiber_mk_inj (hn'.symm.trans hn)
    subst u' n'
    exact ⟨hc, (z.1, θ), ⟨hSθ, hq⟩, rfl,
      Prod.ext (hmeet.symm.trans hbase.symm) (Subtype.ext (hv.trans hv'.symm))⟩
  · rintro ⟨hc, ⟨s, θ⟩, ⟨hSθ, hq⟩, hs, he⟩
    change s = z.1 at hs
    subst s
    obtain ⟨hbase, u, n, hu, hn, hv⟩ := hσ _ hq
    have hmeet : arc z.1 = c z.2 := hbase.symm.trans (congrArg Prod.fst he).symm
    have hvec := congrArg (fun v : CrossingDisk × UnitSphere g ↦ v.2.val) he
    exact ⟨θ, ⟨hq.1, hc, hmeet, hq.2.1, hq.2.2, u, n, hu, hn, hvec.trans hv⟩, hSθ⟩

private theorem oriented_crossing_law (hp : IsCoveringMap p)
    (Φ : Flow ℝ (Phase p (baseProjection g))) (ρ : Measure (Phase p (baseProjection g)))
    (hΦ : ∀ t z, (Φ t z).val.2 = geodesicFlow g t z.val.2)
    (hρinv : ∀ t : ℝ, ρ.map (Φ t) = ρ)
    (hρlift : (endpointCurrent g p hp).1 (unnormalizedLiouville g) (ρ.map Subtype.val))
    (hfree : ∀ (z : Phase p (baseProjection g)) (t : ℝ), Φ t z = z → t = 0)
    (hproper : ∀ K : Set CrossingDisk, IsCompact K → ∃ R : ℝ,
      ∀ (z : Phase p (baseProjection g)) (t : ℝ),
        z.val.1 ∈ K → (Φ t z).val.1 ∈ K → |t| ≤ R)
    (τ : Measure CrossingPaths) (initial : CrossingPaths → UnitSphere g)
    (hinitial : Measurable initial)
    (hfull : ∀ᵐ c ∂τ, ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t (initial c)))
    (hmap : (τ.prod (volume : Measure ℝ)).map (fun q ↦
      (q.1 q.2, geodesicFlow g q.2 (initial q.1))) = ρ.map Subtype.val)
    (a b : ℝ) (arc : CrossingPaths) (tangent normal : ℝ → UnitSphere g)
    (hsmooth : ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) (Ioo a b))
    (htangent : ContinuousOn tangent (Ioo a b)) (hnormal : ContinuousOn normal (Ioo a b))
    (hframe : crossingFrame g p a b arc tangent normal) :
    crossingCountLaw g p τ initial a b arc tangent normal id (2 * Real.pi) := by
  dsimp only [crossingCountLaw, id_eq]
  intro S hS
  by_cases hab : a < b
  swap
  · have hempty : Ioo a b = ∅ := Ioo_eq_empty hab
    simp [crossingAngleHit, hempty]
  obtain ⟨σ, hσ, hboxes⟩ := liouvilleCrossingFlowBox g p hp Φ ρ hΦ hρinv hρlift
    a b arc tangent normal hab hsmooth htangent hnormal hframe
  let D : Set (ℝ × ℝ) := Ioo a b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})
  let density (z : ℝ × ℝ) : ℝ≥0∞ := ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi))
  let μ : Measure (ℝ × ℝ) := volume.withDensity density
  let valid : Set CrossingPaths :=
    {c | ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t (initial c))}
  let eval : CrossingPaths × ℝ → CrossingDisk × UnitSphere g :=
    fun q ↦ (q.1 q.2, geodesicFlow g q.2 (initial q.1))
  let phaseVal : Phase p (baseProjection g) → CrossingDisk × UnitSphere g := Subtype.val
  have hphaseVal : MeasurableEmbedding phaseVal :=
    MeasurableEmbedding.subtypeVal (measurable_incidence p (baseProjection g))
  have heval : Measurable eval := Continuous.measurable (by fun_prop : Continuous
      (fun q : CrossingPaths × ℝ ↦ q.1 q.2)) |>.prodMk
      (((geodesicFlow g).continuous continuous_fst continuous_snd).measurable.comp
        (measurable_snd.prodMk (hinitial.comp measurable_fst)))
  have hvalid : MeasurableSet valid :=
    measurable_crossing_lifts p (baseProjection g) (geodesicFlow g) initial hinitial
  have horbit c (hc : c ∈ valid) : ∃ z : Phase p (baseProjection g),
      ∀ t : ℝ, eval (c, t) = phaseVal (Φ t z) := by
    obtain ⟨z, hz⟩ := crossing_phase_of_line p hp (baseProjection g) (geodesicFlow g) Φ hΦ
      c (initial c) hc
    exact ⟨z, fun t ↦ (hz t).symm⟩
  have hDn : D.Nonempty := by
    refine ⟨((a + b) / 2, Real.pi / 2), ⟨by linarith, by linarith⟩,
      ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩, ?_⟩
    exact fun he ↦ by have := Set.mem_singleton_iff.mp he; linarith [Real.pi_pos]
  have hangle : ∀ q ∈ D, ∀ q' ∈ D, q.1 = q'.1 → phaseVal (σ q) = phaseVal (σ q') → q = q' := by
    rintro ⟨s, θ⟩ hq ⟨s', θ'⟩ hq' hs he
    change s = s' at hs
    subst s'
    exact Prod.ext rfl (crossing_slice_angle_injective g p hq.2.1 hq'.2.1
      (hframe s hq.1).2 (hσ _ hq).2 (hσ _ hq').2 (congrArg Prod.snd he))
  have hloc q (hq : q ∈ D) : ∃ U : Set (ℝ × ℝ), IsOpen U ∧ q ∈ U ∧ U ⊆ D ∧
      (∀ c ∈ valid, ∀ x ∈ U, ∀ t : ℝ, eval (c, t) = phaseVal (σ x) →
        ∀ y ∈ U, ∀ t' : ℝ, eval (c, t') = phaseVal (σ y) → x = y ∧ t = t') ∧
      ∀ A : Set (ℝ × ℝ), MeasurableSet A → A ⊆ U →
        let hits := {c ∈ valid | ∃ x ∈ A, ∃ t : ℝ, eval (c, t) = phaseVal (σ x)}
        MeasurableSet hits ∧ τ hits = μ A := by
    obtain ⟨V, ε, ho, hqV, hVD, hε, hcont, hinj, hmass⟩ := hboxes q hq
    have hmass' A J (hA : MeasurableSet A) (hAV : A ⊆ V) (hJ : MeasurableSet J)
        (hJV : J ⊆ Ioo (-ε) ε) :
        let box := (fun z : (ℝ × ℝ) × ℝ ↦ Φ z.2 (σ z.1)) '' (A ×ˢ J)
        MeasurableSet box ∧ ρ box = (volume : Measure ℝ) J * μ A := by
      simpa only [μ, withDensity_apply _ hA] using hmass A J hA hAV hJ hJV
    obtain ⟨U, hU, hqU, hUV, hUinj, hhits⟩ := measured_crossing_slice τ ρ μ Φ σ
      (fun z ↦ z.val.1) (continuous_fst.comp continuous_subtypeVal) eval heval phaseVal hphaseVal
      hmap valid hvalid hfull horbit ho q hqV hε (hfree (σ q)) hproper hcont hinj hmass'
    refine ⟨U, hU, hqU, hUV.trans hVD, ?_, hhits⟩
    intro c hc x hx t ht y hy t' ht'
    obtain ⟨z, hz⟩ := horbit c hc
    have hx' : Φ t z = σ x := hphaseVal.injective ((hz t).symm.trans ht)
    have hy' : Φ t' z = σ y := hphaseVal.injective ((hz t').symm.trans ht')
    have hshift : Φ (t' - t) (σ x) = σ y := by
      rw [← hx', ← Φ.map_add, sub_add_cancel, hy']
    obtain ⟨hxy, ht'⟩ := hUinj x hx y hy _ hshift
    exact ⟨hxy, (sub_eq_zero.mp ht').symm⟩
  have hcounts := crossing_count_open_cover τ μ valid eval (phaseVal ∘ σ) Prod.fst D S hDn hS
    hangle hloc
  have hvisits (c : CrossingPaths) :
      {z | ∃ θ, crossingAngleHit g p a b arc tangent normal initial c z θ ∧ (z.1, θ) ∈ S} =
        {z | c ∈ valid ∧ ∃ q ∈ S ∩ D, q.1 = z.1 ∧ eval (c, z.2) = phaseVal (σ q)} :=
    crossing_visits_eq g p a b arc tangent normal initial σ S c hσ
  simp_rw [hvisits]
  refine ⟨hcounts.1, hcounts.2.trans ?_⟩
  change volume.withDensity density (S ∩ D) = _
  rw [withDensity_apply _ (hS.inter
    (measurableSet_Ioo.prod (measurableSet_Ioo.diff (measurableSet_singleton _))))]
  exact crossing_integral_without_pi hS

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
/-- A lifted unit-speed geodesic is an isometric copy of its time axis in the
lifted metric. -/
private theorem crossing_lift_isometry {X : Type*} [MetricSpace X] [ChartedSpace B X]
    [IsManifold 𝓘(ℝ, B) ∞ X] [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsRiemannianManifold 𝓘(ℝ, B) X] [SimplyConnectedSpace X]
    (hg : NoConjugatePoints g) (q : X → M) (hq : IsCoveringMap q) (γ : C(ℝ, X))
    (v : UnitSphere g) (hproj : ∀ t, q (γ t) = baseProjection g (geodesicFlow g t v)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q → Isometry γ := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle g
  intro hi
  have hproj' : q ∘ γ = fun t ↦ baseProjection g (geodesicFlow g t v) := funext hproj
  have hbase : IsGeodesicCurveOn I (q ∘ γ) univ := by
    rw [hproj']
    exact (GrassmannianEquidistribution.UnitTangent.geodesic v).isGeodesicCurveOn
  have hγ : ContMDiffOn 𝓘(ℝ) I 2 γ univ :=
    ((hi.isLocalDiffeomorph (n := 2) (by norm_num) (by simp)).comp_contMDiffOn_iff
      γ.continuous.continuousOn).mp hbase.contMDiffOn
  have hgeo : IsGeodesicCurve I γ :=
    isGeodesicCurveOn_univ.mp ((hi.isGeodesicCurveOn_comp_iff hγ).mp hbase)
  have hunit t : ‖curveVelocity I γ t‖ = 1 := by
    have hspeed : ‖curveVelocity I (q ∘ γ) t‖ = ‖curveVelocity I γ t‖ := by
      rw [curveVelocity_map (hi.mdifferentiableAt (γ t))
        ((contMDiffOn_univ.mp hγ).mdifferentiable (by norm_num) t)]
      exact hi.norm_mfderiv _ _
    have hmax : (fun t ↦ baseProjection g (geodesicFlow g t v)) =
        maximalGeodesic I M v.val.proj v.val.snd := by
      funext t
      exact congrArg TotalSpace.proj (GrassmannianEquidistribution.UnitTangent.velocity_lift v t)
    rw [← hspeed, hproj', hmax]
    exact (congrArg (fun z : TangentBundle I M ↦ ‖z.snd‖)
      (GrassmannianEquidistribution.UnitTangent.velocity_lift v t)).symm.trans
        (geodesicFlow g t v).property
  obtain ⟨_, _, _, hdist⟩ := GrassmannianYangyang.universalCoverMinimization g hg q hq hi
  exact Isometry.of_dist_eq fun s t ↦ (hdist γ hgeo hunit s t).trans (abs_sub_comm t s)

/-- Unit-speed parametrizations of one line differ by a translation or a
reflection followed by a translation. -/
private theorem crossing_same_range_params {X : Type*} [MetricSpace X] {γ η : ℝ → X}
    (hγ : Isometry γ) (hη : Isometry η) (hrange : range γ = range η) :
    ∃ b : ℝ, (∀ t : ℝ, η t = γ (t + b)) ∨ (∀ t : ℝ, η t = γ (b - t)) := by
  have hex t : ∃ s : ℝ, γ s = η t := by rw [← mem_range, hrange]; exact mem_range_self t
  choose f hf using hex
  have hdist (s t : ℝ) : |f s - f t| = |s - t| := by
    simpa only [Real.dist_eq] using (hγ.dist_eq (f s) (f t)).symm.trans
      ((by rw [hf, hf] : dist (γ (f s)) (γ (f t)) = _).trans (hη.dist_eq s t))
  have hsign : f 1 - f 0 = 1 ∨ f 1 - f 0 = -1 := abs_eq (by norm_num : 0 ≤ (1 : ℝ)) |>.mp
    (by simpa using hdist 1 0)
  have hsquare (s t : ℝ) : (f s - f t) ^ 2 = (s - t) ^ 2 := by
    have hs : |f s - f t| ^ 2 = |s - t| ^ 2 := congrArg (fun r : ℝ ↦ r ^ 2) (hdist s t)
    rwa [sq_abs, sq_abs] at hs
  refine ⟨f 0, ?_⟩
  rcases hsign with h | h
  · left
    intro t
    have h₁ : f 1 = f 0 + 1 := by linarith
    have hd₁ := hsquare t 1
    rw [h₁] at hd₁
    have he : f t = t + f 0 := by nlinarith [hsquare t 0]
    rw [← he, hf]
  · right
    intro t
    have h₁ : f 1 = f 0 - 1 := by linarith
    have hd₁ := hsquare t 1
    rw [h₁] at hd₁
    have he : f t = f 0 - t := by nlinarith [hsquare t 0]
    rw [← he, hf]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] [Nonempty M] in
private theorem crossing_projected_velocity (c : CrossingPaths) (v : UnitSphere g)
    (hc : ∀ t, p (c t) = baseProjection g (geodesicFlow g t v)) (s : ℝ) :
    (geodesicFlow g s v).val = ⟨p (c s), curveVelocity 𝓘(ℝ, B) (p ∘ c) s⟩ := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle g
  have he : p ∘ c = maximalGeodesic I M v.val.proj v.val.snd := by
    funext t
    exact (hc t).trans (congrArg TotalSpace.proj
      (GrassmannianEquidistribution.UnitTangent.velocity_lift v t))
  change _ = (⟨(p ∘ c) s, curveVelocity I (p ∘ c) s⟩ : TangentBundle I M)
  rw [he]
  exact GrassmannianEquidistribution.UnitTangent.velocity_lift v s

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [Nonempty M] in
private theorem crossing_dot_of_vectors {x : M} {v w : UnitSphere g}
    {u n : TangentSpace 𝓘(ℝ, B) x} (hv : v.val = ⟨x, u⟩) (hw : w.val = ⟨x, n⟩) :
    GrassmannianYangyang.Library.Angular.lbDot g v w = g.inner x u n := by
  rcases v with ⟨z, hz⟩
  rcases w with ⟨z', hz'⟩
  dsimp only at hv hw
  subst z z'
  simp [GrassmannianYangyang.Library.Angular.lbDot]

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] [Nonempty M] in
private theorem crossing_direction_angle {x : M} {v n w : UnitSphere g}
    {u e : TangentSpace 𝓘(ℝ, B) x} (hu : v.val = ⟨x, u⟩) (hn : n.val = ⟨x, e⟩)
    (hun : g.inner x u e = 0) (hw : w.val.proj = x) :
    (w ≠ v ∧ w ≠ reversal g v) ↔
      ∃ θ ∈ Ioo 0 (2 * Real.pi), θ ≠ Real.pi ∧
        w.val = ⟨x, Real.cos θ • u + Real.sin θ • e⟩ := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  have hu₁ := crossing_frame_unit g hu
  have he₁ := crossing_frame_unit g hn
  have hun' : inner ℝ u e = 0 := hun
  have heu : inner ℝ e u = 0 := (real_inner_comm _ _).trans hun'
  have hvr : (reversal g v).val = ⟨x, -u⟩ := by
    change (⟨v.val.proj, -v.val.snd⟩ : TangentBundle I M) = _
    rw [hu]
  generalize hwv : w.val = z at hw ⊢
  rcases z with ⟨y, z⟩
  change y = x at hw
  subst y
  have hz₁ := crossing_frame_unit g hwv
  have hd : finrank ℝ (TangentSpace I x) = 2 := by
    change finrank ℝ B = 2
    exact Fact.out
  constructor
  · rintro ⟨hw₁, hw₂⟩
    have hne : z ≠ u := fun he ↦ hw₁ (Subtype.ext (by rw [hwv, he, hu]))
    have hnr : z ≠ -u := fun he ↦ hw₂ (Subtype.ext (by rw [hwv, he, hvr]))
    obtain ⟨θ, ⟨hθ, hθπ, hθz⟩, _⟩ := transverse_angle_of_frame hd hu₁ he₁ hun' hz₁ hne hnr
    exact ⟨θ, hθ, hθπ, congrArg (TotalSpace.mk x) hθz⟩
  · rintro ⟨θ, hθ, hθπ, hz⟩
    have hsin : Real.sin θ ≠ 0 := by
      rcases lt_or_gt_of_ne hθπ with h | h
      · exact (Real.sin_pos_of_pos_of_lt_pi hθ.1 h).ne'
      · have hpos := Real.sin_pos_of_pos_of_lt_pi (sub_pos.mpr h) (by linarith [hθ.2])
        rw [Real.sin_sub_pi] at hpos
        exact (neg_pos.mp hpos).ne
    have heq : z = Real.cos θ • u + Real.sin θ • e := crossing_fiber_mk_inj hz
    have hdot : inner ℝ e z = Real.sin θ := by
      rw [heq]
      simp [inner_add_right, real_inner_smul_right, heu, he₁]
    refine ⟨?_, ?_⟩
    · intro h
      have hz' : z = u := crossing_fiber_mk_inj ((h ▸ hwv).symm.trans hu)
      exact hsin (hdot.symm.trans (hz'.symm ▸ heu))
    · intro h
      have hz' : z = -u := crossing_fiber_mk_inj ((h ▸ hwv).symm.trans hvr)
      apply hsin
      rw [← hdot, hz', inner_neg_right, heu, neg_zero]

omit [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private theorem crossing_local_normal (c : CrossingPaths) (v : UnitSphere g)
    (hc : ∀ t, p (c t) = baseProjection g (geodesicFlow g t v)) (s₀ : ℝ) :
    ∃ (a b : ℝ) (normal : ℝ → UnitSphere g), s₀ ∈ Ioo a b ∧
      ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ c) (Ioo a b) ∧
      ContinuousOn (fun s ↦ geodesicFlow g s v) (Ioo a b) ∧ ContinuousOn normal (Ioo a b) ∧
      ∀ s ∈ Ioo a b,
        (geodesicFlow g s v).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ c) ⟨s, 1⟩ ∧
        ∃ u n : TangentSpace 𝓘(ℝ, B) (p (c s)),
          (geodesicFlow g s v).val = ⟨p (c s), u⟩ ∧ (normal s).val = ⟨p (c s), n⟩ ∧
            g.inner (p (c s)) u n = 0 := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle g
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric I M
  open GrassmannianYangyang.Library.Angular in
  obtain ⟨m, U, V, frame, r, hr, _, hcover, hprops⟩ := exists_open_frame_cover g 1 zero_lt_one
  obtain ⟨i, hi⟩ := hcover (p (c s₀))
  obtain ⟨hU, _, hframe, horth, hball⟩ := hprops i
  have hcenter : p (c s₀) ∈ U i := hball _ hi (Metric.mem_ball_self hr)
  let tangent (t : ℝ) := geodesicFlow g t v
  have ht : Continuous tangent := (geodesicFlow g).continuous continuous_id continuous_const
  let openTimes := (p ∘ c) ⁻¹' U i
  have hopen : IsOpen openTimes := hU.preimage (p.continuous.comp c.continuous)
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hopen s₀ hcenter
  let a := s₀ - ε
  let b := s₀ + ε
  have htime : Ioo a b ⊆ openTimes := by simpa only [a, b, ← Real.ball_eq_Ioo] using hsub
  let normal := GrassmannianYangyang.Library.Angular.rotUnit g (U i) (frame i) horth ∘ tangent
  have hlocal (s : ℝ) (hs : s ∈ Ioo a b) : (tangent s).val.proj ∈ U i := by
    change baseProjection g (tangent s) ∈ U i
    rw [← hc s]
    exact htime hs
  have hn : ContinuousOn normal (Ioo a b) := fun s hs ↦
    ((GrassmannianYangyang.Library.Angular.continuousAt_rotUnit g (U i) hU (frame i)
      hframe horth (hlocal s hs)).comp ht.continuousAt).continuousWithinAt
  have hproj : p ∘ c = fun t ↦ baseProjection g (geodesicFlow g t v) := funext hc
  have hsm : ContMDiff 𝓘(ℝ) I ∞ (p ∘ c) := by
    have hmax : p ∘ c = maximalGeodesic I M v.val.proj v.val.snd := by
      rw [hproj]
      funext t
      exact congrArg TotalSpace.proj (GrassmannianEquidistribution.UnitTangent.velocity_lift v t)
    rw [hmax, ← contMDiffOn_univ]
    refine (contMDiffOn_maximalGeodesic (I := I) (M := M)).comp
      ((contMDiff_const (c := v.val)).prodMk contMDiff_id).contMDiffOn ?_
    intro t _
    change t ∈ geodesicInterval I M v.val.proj v.val.snd
    rw [(isGeodesicallyCompleteAt_of_compactSpace (I := I) v.val.proj).geodesicInterval_eq_univ]
    exact mem_univ _
  refine ⟨a, b, normal, ⟨by dsimp [a]; linarith, by dsimp [b]; linarith⟩,
    hsm.contMDiffOn, ht.continuousOn, hn, ?_⟩
  intro s hs
  have hv := crossing_projected_velocity g p c v hc s
  have hN := GrassmannianYangyang.Library.Angular.rotUnit_props g (U i) (frame i) horth (tangent s)
    (hlocal s hs)
  have hbase : (normal s).val.proj = p (c s) := hN.1.trans (hc s).symm
  generalize hw : (normal s).val = w at hbase hN ⊢
  rcases w with ⟨x, w⟩
  change x = p (c s) at hbase
  subst x
  refine ⟨?_, curveVelocity I (p ∘ c) s, w, hv, rfl, ?_⟩
  · unfold tangentMap
    change _ = (⟨p (c s), mfderiv 𝓘(ℝ) I (p ∘ c) s (1 : ℝ)⟩ : TangentBundle I M)
    rw [← curveVelocity_apply]
    exact hv
  · exact (crossing_dot_of_vectors g hv hw).symm.trans hN.2

private theorem crossing_same_ends {c d : CrossingPaths} {x y : CrossingEnds}
    (hc : crossingHasEnds c x) (hd : crossingHasEnds d y) (s : ℝ)
    (hparam : (∀ t : ℝ, d t = c (t + s)) ∨ (∀ t : ℝ, d t = c (s - t))) : x = y := by
  obtain ⟨a, b, ha, hb, hx⟩ := hc
  obtain ⟨a', b', ha', hb', hy⟩ := hd
  apply Subtype.ext
  rw [← hx, ← hy]
  rcases hparam with h | h
  · have ha₁ : Tendsto (fun t ↦ (d t).val) atBot (𝓝 a) :=
      (ha.comp (tendsto_atBot_add_const_right atBot s tendsto_id)).congr fun t ↦ by
        change (c (t + s)).val = (d t).val
        rw [h]
    have hb₁ : Tendsto (fun t ↦ (d t).val) atTop (𝓝 b) :=
      (hb.comp (tendsto_atTop_add_const_right atTop s tendsto_id)).congr fun t ↦ by
        change (c (t + s)).val = (d t).val
        rw [h]
    rw [tendsto_nhds_unique ha' ha₁, tendsto_nhds_unique hb' hb₁]
  · have ha₁ : Tendsto (fun t ↦ (d t).val) atTop (𝓝 a) :=
      (ha.comp (tendsto_atBot_add_const_left atTop s tendsto_neg_atTop_atBot)).congr
        fun t ↦ by rw [h, sub_eq_add_neg]; rfl
    have hb₁ : Tendsto (fun t ↦ (d t).val) atBot (𝓝 b) :=
      (hb.comp (tendsto_atTop_add_const_left atBot s tendsto_neg_atBot_atTop)).congr
        fun t ↦ by rw [h, sub_eq_add_neg]; rfl
    rw [tendsto_nhds_unique ha' hb₁, tendsto_nhds_unique hb' ha₁, add_comm, mul_comm]

private theorem crossing_not_linked_self {Γ : Type*} [Group Γ]
    (action : Γ →* (CrossingEnds ≃ₜ CrossingEnds)) (x : CrossingEnds) :
    (x, x) ∉ (currentIntersection action).1 := by
  rintro ⟨a, b, c, d, _, _, _, _, hab, hcd, hdet⟩
  have hsum : a + b = c + d := congrArg Prod.fst (hab.trans hcd.symm)
  have hmul : a * b = c * d := congrArg Prod.snd (hab.trans hcd.symm)
  have hfact : (c - a) * (c - b) = 0 := by
    calc
      (c - a) * (c - b) = c * c - c * (a + b) + a * b := by ring
      _ = c * c - c * (c + d) + c * d := by rw [hsum, hmul]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hfact with h | h
  · have he : c = a := sub_eq_zero.mp h
    subst c
    simp at hdet
  · have he : c = b := sub_eq_zero.mp h
    subst c
    simp [mul_comm] at hdet

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] [Nonempty M] in
private theorem crossing_same_line_velocity {c d : CrossingPaths} {v w : UnitSphere g}
    (hc : ∀ t, p (c t) = baseProjection g (geodesicFlow g t v))
    (hd : ∀ t, p (d t) = baseProjection g (geodesicFlow g t w)) (hinj : Injective c)
    (r : ℝ) (hparam : (∀ t : ℝ, d t = c (t + r)) ∨ (∀ t : ℝ, d t = c (r - t)))
    {s t : ℝ} (hmeet : c s = d t) :
    geodesicFlow g t w = geodesicFlow g s v ∨
      geodesicFlow g t w = reversal g (geodesicFlow g s v) := by
  let I := 𝓘(ℝ, B)
  rcases hparam with h | h
  · left
    have he : s = t + r := hinj (hmeet.trans (h t))
    have hp : p ∘ d = fun u ↦ (p ∘ c) (u + r) := funext fun u ↦ congrArg p (h u)
    apply Subtype.ext
    rw [crossing_projected_velocity g p d w hd, crossing_projected_velocity g p c v hc]
    change (⟨(p ∘ d) t, curveVelocity I (p ∘ d) t⟩ : TangentBundle I M) = _
    rw [hp, curveVelocity_comp_add_right, he]
    rfl
  · right
    have he : s = r - t := hinj (hmeet.trans (h t))
    have hp : p ∘ d = fun u ↦ (p ∘ c) (r - u) := funext fun u ↦ congrArg p (h u)
    apply Subtype.ext
    change (geodesicFlow g t w).val = ⟨(geodesicFlow g s v).val.proj, -(geodesicFlow g s v).val.snd⟩
    rw [crossing_projected_velocity g p d w hd, crossing_projected_velocity g p c v hc]
    change (⟨(p ∘ d) t, curveVelocity I (p ∘ d) t⟩ : TangentBundle I M) = _
    rw [hp, curveVelocity_comp_const_sub, he]
    rfl

private def crossingIsLift (c : CrossingPaths) (v : UnitSphere g) : Prop :=
  ∀ t, p (c t) = baseProjection g (geodesicFlow g t v)

private def LinkedCrossingData {Γ : Type*} [Group Γ]
    (action : Γ →* (CrossingEnds ≃ₜ CrossingEnds)) (ends : CrossingPaths → CrossingEnds)
    (initial : CrossingPaths → UnitSphere g) (c : CrossingPaths)
    (v : UnitSphere g) (x : CrossingEnds) :
    Prop :=
  ∀ line, crossingIsLift g p line (initial line) → crossingHasEnds line (ends line) →
    range c ≠ range line →
      ((∃ s t : ℝ, c s = line t) ↔ (x, ends line) ∈ (currentIntersection action).1) ∧
      {q : ℝ × ℝ | c q.1 = line q.2}.Subsingleton ∧
      ∀ s t, c s = line t → geodesicFlow g s v ≠ geodesicFlow g t (initial line) ∧
        geodesicFlow g s v ≠ reversal g (geodesicFlow g t (initial line))

private def linkedHit {Γ : Type*} [Group Γ]
    (action : Γ →* (CrossingEnds ≃ₜ CrossingEnds)) (ends : CrossingPaths → CrossingEnds)
    (initial : CrossingPaths → UnitSphere g) (c : CrossingPaths) (x : CrossingEnds)
    (line : CrossingPaths) (s : ℝ) : Prop :=
  crossingIsLift g p line (initial line) ∧ crossingHasEnds line (ends line) ∧
    (x, ends line) ∈ (currentIntersection action).1 ∧ ∃ t : ℝ, c s = line t

omit [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private theorem linked_crossing_marginal {Γ X : Type*} [Group Γ] [MetricSpace X]
    (e : CrossingDisk ≃ₜ X) (action : Γ →* (CrossingEnds ≃ₜ CrossingEnds))
    (τ : Measure CrossingPaths) (ends : CrossingPaths → CrossingEnds)
    (initial : CrossingPaths → UnitSphere g)
    (hae : ∀ᵐ line ∂τ, crossingHasEnds line (ends line))
    (c : CrossingPaths) (v : UnitSphere g) (x : CrossingEnds)
    (hc : crossingIsLift g p c v) (hcx : crossingHasEnds c x)
    (hiso : ∀ line w, crossingIsLift g p line w → Isometry (e ∘ line))
    (hlinked : LinkedCrossingData g p action ends initial c v x)
    (hfold : crossingArcLaw g p τ initial foldAngle Real.pi)
    (S : Set ℝ) (hS : MeasurableSet S) :
    τ {line | ∃ s ∈ S, linkedHit g p action ends initial c x line s} =
      ENNReal.ofReal (2 / Real.pi) * volume S := by
  let hit := linkedHit g p action ends initial c x
  have hciso := hiso c v hc
  have hcinj : Injective c := fun s t h ↦ hciso.injective (congrArg e h)
  have hsame d (hd : crossingIsLift g p d (initial d)) (h : range c = range d) :
      ∃ r : ℝ, (∀ t : ℝ, d t = c (t + r)) ∨ (∀ t : ℝ, d t = c (r - t)) := by
    obtain ⟨r, hr⟩ := crossing_same_range_params hciso (hiso d (initial d) hd) (by
      rw [range_comp, range_comp, h])
    exact ⟨r, hr.imp (fun he t ↦ e.injective (he t)) (fun he t ↦ e.injective (he t))⟩
  have hne d (hd : crossingIsLift g p d (initial d)) (hy : crossingHasEnds d (ends d))
      (h : (x, ends d) ∈ (currentIntersection action).1) : range c ≠ range d := by
    intro he
    obtain ⟨r, hr⟩ := hsame d hd he
    have hend := crossing_same_ends hcx hy r hr
    exact crossing_not_linked_self action x (hend.symm ▸ h)
  have huniq : ∀ d, {s | hit d s}.Subsingleton := by
    rintro d s ⟨hd, hy, hl, t, ht⟩ s' ⟨_, _, _, t', ht'⟩
    exact congrArg Prod.fst ((hlinked d hd hy (hne d hd hy hl)).2.1 ht ht' : (s, t) = (s', t'))
  refine crossing_arclength_glue τ hit _ huniq ?_ S hS
  intro s
  obtain ⟨a, b, normal, hs, hcs, htc, hnc, hframe⟩ := crossing_local_normal g p c v hc s
  refine ⟨Ioo a b, isOpen_Ioo, hs, ?_⟩
  intro A hA hAI
  let event : Set CrossingPaths := {d | ∃ s ∈ A, hit d s}
  let visit (d : CrossingPaths) : Set (ℝ × ℝ) := {q | ∃ θ,
    crossingAngleHit g p a b c (fun t ↦ geodesicFlow g t v) normal initial d q θ ∧
      (q.1, foldAngle θ) ∈ A ×ˢ Ioo 0 Real.pi}
  have haeVisit : ∀ᵐ d ∂τ, ∀ q : ℝ × ℝ, q ∈ visit d ↔
      q.1 ∈ A ∧ crossingIsLift g p d (initial d) ∧
        (x, ends d) ∈ (currentIntersection action).1 ∧ c q.1 = d q.2 := by
    filter_upwards [hae] with d hy q
    constructor
    · rintro ⟨θ, ⟨hs, hd, hmeet, hθ, hθπ, u, n, hu, hn, hw⟩, hAθ⟩
      obtain ⟨u', n', hu', hn', hinner⟩ := (hframe q.1 hs).2
      have huEq : u = u' := crossing_fiber_mk_inj (hu.symm.trans hu')
      have hnEq : n = n' := crossing_fiber_mk_inj (hn.symm.trans hn')
      subst u' n'
      have hbase := congrArg TotalSpace.proj hw
      have hvel := (crossing_direction_angle g hu hn hinner hbase).mpr ⟨θ, hθ, hθπ, hw⟩
      have hdist : range c ≠ range d := by
        intro he
        obtain ⟨r, hr⟩ := hsame d hd he
        rcases crossing_same_line_velocity g p hc hd hcinj r hr hmeet with h | h
        · exact hvel.1 h
        · exact hvel.2 h
      exact ⟨hAθ.1, hd, (hlinked d hd hy hdist).1.mp ⟨q.1, q.2, hmeet⟩, hmeet⟩
    · rintro ⟨hqa, hd, hl, hmeet⟩
      have hqs := hAI hqa
      obtain ⟨u, n, hu, hn, hinner⟩ := (hframe q.1 hqs).2
      have hbase := (hd q.2).symm.trans (congrArg p hmeet.symm)
      obtain ⟨hplus, hminus⟩ := (hlinked d hd hy (hne d hd hy hl)).2.2 _ _ hmeet
      have hminus' : geodesicFlow g q.2 (initial d) ≠ reversal g (geodesicFlow g q.1 v) := by
        intro he
        apply hminus
        simpa only [he] using (g.reverse_involutive (geodesicFlow g q.1 v)).symm
      obtain ⟨θ, hθ, hθπ, hw⟩ := (crossing_direction_angle g hu hn hinner hbase).mp
        ⟨hplus.symm, hminus'⟩
      have hfoldθ : foldAngle θ ∈ Ioo 0 Real.pi := by
        rcases lt_or_gt_of_ne hθπ with h | h
        · rw [foldAngle, ite_eq_left h]
          exact ⟨hθ.1, h⟩
        · rw [foldAngle, ite_eq_right h.not_gt]
          exact ⟨sub_pos.mpr h, by linarith [hθ.2]⟩
      exact ⟨θ, ⟨hqs, hd, hmeet, hθ, hθπ, u, n, hu, hn, hw⟩, hqa, hfoldθ⟩
  have hvisit : ∀ᵐ d ∂τ, (d ∈ event → ∃ q, visit d = {q}) ∧ (d ∉ event → visit d = ∅) := by
    filter_upwards [hae, haeVisit] with d hy hD
    constructor
    · rintro ⟨s, hs, hd, _, hl, t, ht⟩
      refine ⟨(s, t), Subset.antisymm ?_ ?_⟩
      · intro q hq
        have he : q = (s, t) := (hlinked d hd hy (hne d hd hy hl)).2.1 (hD q |>.mp hq).2.2.2 ht
        exact mem_singleton_iff.mpr he
      · rintro q (rfl : q = _)
        exact (hD _).mpr ⟨hs, hd, hl, ht⟩
    · intro hmiss
      apply Set.eq_empty_iff_forall_notMem.mpr
      intro q hq
      obtain ⟨hs, hd, hl, ht⟩ := (hD q).mp hq
      exact hmiss ⟨q.1, hs, hd, hy, hl, q.2, ht⟩
  obtain ⟨hm, hmass⟩ := hfold a b c (fun t ↦ geodesicFlow g t v) normal hcs htc hnc hframe
    _ (hA.prod measurableSet_Ioo)
  obtain ⟨hnull, hint⟩ := measure_of_ae_single_visits τ event visit hm hvisit
  refine ⟨hnull, hint.symm.trans (hmass.trans ?_)⟩
  have hset : (A ×ˢ Ioo 0 Real.pi) ∩ (Ioo a b ×ˢ Ioo 0 Real.pi) = A ×ˢ Ioo 0 Real.pi :=
    inter_eq_left.mpr (prod_mono hAI Subset.rfl)
  rw [hset]
  exact crossing_angle_arclength A

private theorem crossing_laws_on_cover [LocallyPathConnectedSpace M]
    [SemilocallySimplyConnectedSpace M]
    (o : M) (hg : NoConjugatePoints g) (e : UniversalCover o ≃ₜ CrossingDisk)
    (hp : IsCoveringMap p) (he_proj : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (τ : Measure CrossingPaths) (initial : CrossingPaths → UnitSphere g)
    (hinit : Measurable initial) (hlift : ∀ᵐ c ∂τ, crossingIsLift g p c (initial c))
    (hphase : (endpointCurrent g p hp).1 (unnormalizedLiouville g)
      ((τ.prod (volume : Measure ℝ)).map (fun q ↦ (q.1 q.2, geodesicFlow g q.2 (initial q.1))))) :
    crossingArcLaw g p τ initial id (2 * Real.pi) ∧
      crossingArcLaw g p τ initial foldAngle Real.pi := by
  obtain ⟨Φ, ρ, hΦ, hρ, hρinv, hρlift⟩ := crossing_phase_setup g p hp hphase
  let _ : PathConnectedSpace M := PathConnectedSpace.of_locallyPathConnectedSpace
  have hcov := UniversalCover.isQuotientCoveringMap (x₀ := o)
  have _ := hcov.toContinuousConstSMul
  let deck : FundamentalGroup M o →* (CrossingDisk ≃ₜ CrossingDisk) :=
    { toFun := fun δ ↦ (e.symm.trans (Homeomorph.smul δ)).trans e
      map_one' := by ext z; simp
      map_mul' := fun δ₁ δ₂ ↦ by ext z; simp [mul_smul] }
  have hdeck δ (x : UniversalCover o) : deck δ (e x) = e (δ • x) := by simp [deck]
  have hLift := transverseDisintegration g hg o e p hp deck he_proj hdeck
  obtain ⟨hfree, hproper⟩ := crossing_phase_returns p (baseProjection g) (geodesicFlow g)
    Φ hΦ hLift.1 hLift.2.1
  have horiented := oriented_crossing_law g p hp Φ ρ hΦ hρinv hρlift hfree hproper
    τ initial hinit hlift hρ.symm
  refine ⟨horiented, ?_⟩
  intro a b arc tangent normal hcs htc hnc hframe
  exact
    fold_crossing_law τ (crossingAngleHit g p a b arc tangent normal initial)
      (horiented a b arc tangent normal hcs htc hnc hframe)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] [Nonempty M] in
private theorem crossing_count_matches_source (τ : Measure CrossingPaths)
    (initial : CrossingPaths → UnitSphere g) (a b : ℝ) (arc : CrossingPaths)
    (tangent normal : ℝ → UnitSphere g) (angle : ℝ → ℝ) (upper : ℝ)
    (h : crossingCountLaw g p τ initial a b arc tangent normal angle upper) :
    ∀ S : Set (ℝ × ℝ), MeasurableSet S →
      let visits : CrossingPaths → Set (ℝ × ℝ) := fun line ↦ {q |
        q.1 ∈ Ioo a b ∧ crossingIsLift g p line (initial line) ∧ arc q.1 = line q.2 ∧
        ∃ θ ∈ Ioo (0 : ℝ) (2 * Real.pi), θ ≠ Real.pi ∧ (q.1, angle θ) ∈ S ∧
          ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc q.1)),
            (tangent q.1).val = ⟨p (arc q.1), u⟩ ∧ (normal q.1).val = ⟨p (arc q.1), n⟩ ∧
            (geodesicFlow g q.2 (initial line)).val =
              ⟨p (arc q.1), Real.cos θ • u + Real.sin θ • n⟩}
      Measurable (fun line ↦ Measure.count (visits line)) ∧
        (∫⁻ line, Measure.count (visits line) ∂τ) =
          ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 upper), ENNReal.ofReal (|Real.sin z.2| / upper) := by
  intro S hS
  dsimp only
  have hvisits :
      (fun line : CrossingPaths ↦ {q | q.1 ∈ Ioo a b ∧ crossingIsLift g p line (initial line) ∧
        arc q.1 = line q.2 ∧ ∃ θ ∈ Ioo 0 (2 * Real.pi), θ ≠ Real.pi ∧ (q.1, angle θ) ∈ S ∧
          ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc q.1)),
            (tangent q.1).val = ⟨p (arc q.1), u⟩ ∧ (normal q.1).val = ⟨p (arc q.1), n⟩ ∧
              (geodesicFlow g q.2 (initial line)).val =
                ⟨p (arc q.1), Real.cos θ • u + Real.sin θ • n⟩}) =
      fun line ↦ {q | ∃ θ, crossingAngleHit g p a b arc tangent normal initial line q θ ∧
        (q.1, angle θ) ∈ S} := by
    funext line
    ext q
    constructor
    · rintro ⟨hq, hd, he, θ, hθ, hθπ, hSθ, hvec⟩
      exact ⟨θ, ⟨hq, hd, he, hθ, hθπ, hvec⟩, hSθ⟩
    · rintro ⟨θ, ⟨hq, hd, he, hθ, hθπ, hvec⟩, hSθ⟩
      exact ⟨hq, hd, he, θ, hθ, hθπ, hSθ, hvec⟩
  exact congrArg (fun visits : CrossingPaths → Set (ℝ × ℝ) ↦
    Measurable (fun line ↦ Measure.count (visits line)) ∧
      (∫⁻ line, Measure.count (visits line) ∂τ) =
        ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 upper), ENNReal.ofReal (|Real.sin z.2| / upper))
    hvisits.symm ▸ h S hS

omit [Nonempty M] in
private theorem crossing_cover_marginal [LocallyPathConnectedSpace M]
    [SemilocallySimplyConnectedSpace M]
    (o : M) (h : SmoothMetric B M) (hg : NoConjugatePoints g) (e : UniversalCover o ≃ₜ CrossingDisk)
    (he_proj : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (he_dist : letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))))
    (action : FundamentalGroup M o →* (CrossingEnds ≃ₜ CrossingEnds)) (τ : Measure CrossingPaths)
    (ends : CrossingPaths → CrossingEnds) (initial : CrossingPaths → UnitSphere g)
    (hae : ∀ᵐ c ∂τ, crossingHasEnds c (ends c))
    (folded : crossingArcLaw g p τ initial foldAngle Real.pi)
    (c : CrossingPaths) (v : UnitSphere g) (x : CrossingEnds)
    (hc : crossingIsLift g p c v) (hx : crossingHasEnds c x) (S : Set ℝ) (hS : MeasurableSet S) :
    τ {line | crossingIsLift g p line (initial line) ∧ crossingHasEnds line (ends line) ∧
      (x, ends line) ∈ (currentIntersection action).1 ∧ ∃ s ∈ S, ∃ t : ℝ, c s = line t} =
      ENNReal.ofReal (2 / Real.pi) * volume S := by
  let I := 𝓘(ℝ, B)
  let U := UniversalCover o
  let k := g.universalCover o
  let _ : RiemannianBundle (fun y : U ↦ TangentSpace I y) := ⟨k.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun y : U ↦ TangentSpace I y) :=
    instIsContMDiffRiemannianBundle k
  let _ : IsContinuousRiemannianBundle B (fun y : U ↦ TangentSpace I y) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := I) (n := ∞)
  let _ : LocallyCompactSpace U := Manifold.locallyCompact_of_finiteDimensional I
  let _ : MetricSpace U := TauCeti.MetricSpace.ofRiemannianMetric I U
  let _ : IsRiemannianManifold I U := ⟨fun _ _ ↦ rfl⟩
  let q : U → M := UniversalCover.proj
  have hq : IsCoveringMap q := UniversalCover.isCoveringMap o
  have hIso (d : CrossingPaths) (w : UnitSphere g) (hd : crossingIsLift g p d w) :
      Isometry (e.symm ∘ d) :=
    crossing_lift_isometry g hg q hq ⟨e.symm ∘ d, e.symm.continuous.comp d.continuous⟩ w
      (fun t ↦ (he_proj (e.symm (d t))).symm.trans (by simpa using hd t))
      (g.isLocalRiemannianIsometry_universalCoverProj o)
  let hlink := linkedCrossingCriterion o g h hg e he_dist action
  rw [show {line | crossingIsLift g p line (initial line) ∧ crossingHasEnds line (ends line) ∧
      (x, ends line) ∈ (currentIntersection action).1 ∧ ∃ s ∈ S, ∃ t : ℝ, c s = line t} =
      {line | ∃ s ∈ S, linkedHit g p action ends initial c x line s} by
    ext line
    exact ⟨fun ⟨hd, hy, hl, s, hs, t, ht⟩ ↦ ⟨s, hs, hd, hy, hl, t, ht⟩,
      fun ⟨s, hs, hd, hy, hl, t, ht⟩ ↦ ⟨hd, hy, hl, s, hs, t, ht⟩⟩]
  exact linked_crossing_marginal g p e.symm action τ ends initial hae c v x hc hx hIso
    (fun d hd hy hne ↦ hlink c d v (initial d)
      (fun t ↦ (he_proj (e.symm (c t))).symm.trans (by simpa using hc t))
      (fun t ↦ (he_proj (e.symm (d t))).symm.trans (by simpa using hd t))
      hne x (ends d) hx hy)
    folded S hS

universe u v

/-- The Liouville transverse law of crossings has density given by the absolute sine
of the angle. On a complete first line its linked crossing marginal is
`2 / π` times arclength. -/
theorem liouvilleCrossingDensity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [ConnectedSpace M] [Nonempty M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    let paths := C(ℝ, disk)
    letI : MeasurableSpace paths := borel paths
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (action : FundamentalGroup M o →* (E ≃ₜ E)) (C : Measure E) (τ : Measure paths)
        (ends : paths → E) (initial : paths → UnitSphere g),
        let hasEnds : paths → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        let isLift : paths → UnitSphere g → Prop := fun c v ↦ ∀ t : ℝ,
          p (c t) = baseProjection g (geodesicFlow g t v)
        liouvilleCurrent g p hp C →
        (endpointCurrent g p hp).2.1 (unnormalizedLiouville g) τ →
        Measurable ends → (∀ᵐ c ∂τ, hasEnds c (ends c)) → τ.map ends = C →
        Measurable initial → (∀ᵐ c ∂τ, isLift c (initial c)) →
        (endpointCurrent g p hp).1 (unnormalizedLiouville g)
          ((τ.prod (volume : Measure ℝ)).map (fun q ↦
            (q.1 q.2, geodesicFlow g q.2 (initial q.1)))) →
        (∀ (a b : ℝ) (arc : paths) (tangent normal : ℝ → UnitSphere g),
          ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) (Ioo a b) →
          ContinuousOn tangent (Ioo a b) → ContinuousOn normal (Ioo a b) →
          (∀ s ∈ Ioo a b,
            (tangent s).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨s, 1⟩ ∧
            ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
              (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
                g.inner (p (arc s)) u n = 0) →
          let law : (ℝ → ℝ) → ℝ → Prop := fun angle upper ↦
            ∀ S : Set (ℝ × ℝ), MeasurableSet S →
              let visits : paths → Set (ℝ × ℝ) := fun line ↦ {q |
                q.1 ∈ Ioo a b ∧ isLift line (initial line) ∧ arc q.1 = line q.2 ∧
                ∃ θ ∈ Ioo (0 : ℝ) (2 * Real.pi), θ ≠ Real.pi ∧ (q.1, angle θ) ∈ S ∧
                  ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc q.1)),
                    (tangent q.1).val = ⟨p (arc q.1), u⟩ ∧
                    (normal q.1).val = ⟨p (arc q.1), n⟩ ∧
                    (geodesicFlow g q.2 (initial line)).val =
                      ⟨p (arc q.1), Real.cos θ • u + Real.sin θ • n⟩}
              Measurable (fun line ↦ Measure.count (visits line)) ∧
                (∫⁻ line, Measure.count (visits line) ∂τ) =
                  ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 upper),
                    ENNReal.ofReal (|Real.sin z.2| / upper) ∂(volume : Measure (ℝ × ℝ))
          law id (2 * Real.pi) ∧ law (fun θ ↦ if θ < Real.pi then θ else θ - Real.pi) Real.pi) ∧
        (∀ (c : paths) (v : UnitSphere g) (x : E), isLift c v → hasEnds c x →
          ∀ S : Set ℝ, MeasurableSet S →
            τ {line | isLift line (initial line) ∧ hasEnds line (ends line) ∧
              (x, ends line) ∈ (currentIntersection action).1 ∧
              ∃ s ∈ S, ∃ t : ℝ, c s = line t} =
              ENNReal.ofReal (2 / Real.pi) * volume S) := by
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  dsimp only
  intro e p hp he_proj he_dist action C τ ends initial _ _ _ hae _ hinit hlift hphase
  obtain ⟨horiented, hfolded⟩ :=
    crossing_laws_on_cover g p o hg e hp he_proj τ initial hinit hlift hphase
  refine ⟨?_, crossing_cover_marginal g p o h hg e he_proj he_dist action τ
    ends initial hae hfolded⟩
  intro a b arc tangent normal hs ht hn hframe
  exact ⟨crossing_count_matches_source g p τ initial a b arc tangent normal id _
      (horiented a b arc tangent normal hs ht hn hframe),
    crossing_count_matches_source g p τ initial a b arc tangent normal foldAngle _
      (hfolded a b arc tangent normal hs ht hn hframe)⟩
end SurfaceCrossings

end GrassmannianYangyang.Provider
