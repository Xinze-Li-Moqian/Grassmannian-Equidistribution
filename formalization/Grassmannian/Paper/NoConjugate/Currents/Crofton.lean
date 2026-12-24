module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.GeodesicCurrents.ClosedCurveCurrent
public import Grassmannian.Geometry.GeodesicCurrents.CurrentLength
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Grassmannian.Paper.NoConjugate.Currents.ActualCrossingIntersection
import Grassmannian.Paper.NoConjugate.Currents.LiouvilleCrossingDensity
import Grassmannian.Paper.NoConjugate.Currents.OrbitalCurrent
import Grassmannian.Geometry.GeodesicCurrents.Crofton.CoverSection
import Grassmannian.Geometry.GeodesicCurrents.Crofton.CrossingMass

/-!
# Ordered Crofton identities

Evaluate the endpoint-current pairing on actual crossings through one Borel
section of the disk covering. The angle law and flow disintegration reduce
the pairing to the downstairs mass of the first source measure.
-/

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v w

local notation "Disk" => Metric.ball (0 : ℂ) 1
local notation "Paths" => C(ℝ, Disk)
local notation "EndPairs" => {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
local notation "crossingFactor" => ENNReal.ofReal (2 / Real.pi)

local instance instMeasurablePaths : MeasurableSpace Paths := borel Paths
local instance instBorelPaths : BorelSpace Paths := ⟨rfl⟩

section Crossings

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
variable (g : SmoothMetric B M) (p : C(Disk, M))

private def liftsFlow (c : Paths) (v : UnitSphere g) : Prop :=
  ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)

private def hasEnds (c : Paths) (q : EndPairs) : Prop :=
  ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
    Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = q.val

private def crossings {Γ : Type w} [Group Γ]
    (action : Γ →* (EndPairs ≃ₜ EndPairs)) (W : Set Disk)
    (ends₁ ends₂ : Paths → EndPairs) : Set (Paths × Paths) :=
  {q | (∃ v : UnitSphere g, liftsFlow g p q.1 v) ∧
    (∃ v : UnitSphere g, liftsFlow g p q.2 v) ∧
    hasEnds q.1 (ends₁ q.1) ∧ hasEnds q.2 (ends₂ q.2) ∧
    (ends₁ q.1, ends₂ q.2) ∈ (currentIntersection action).1 ∧
    ∃ s t : ℝ, q.1 s = q.2 t ∧ q.1 s ∈ W}

private def phase (initial : Paths → UnitSphere g) (q : Paths × ℝ) : Disk × UnitSphere g :=
  (q.1 q.2, geodesicFlow g q.2 (initial q.1))

private theorem measurable_phase (initial : Paths → UnitSphere g) (hi : Measurable initial) :
    Measurable (phase g initial) := by
  have heval : Measurable (fun q : Paths × ℝ ↦ q.1 q.2) := continuous_eval.measurable
  have hflow : Measurable (fun q : ℝ × UnitSphere g ↦ geodesicFlow g q.1 q.2) :=
    ((geodesicFlow g).continuous continuous_fst continuous_snd).measurable
  exact heval.prodMk (hflow.comp (measurable_snd.prodMk (hi.comp measurable_fst)))

private theorem crossing_sections {Γ : Type w} [Group Γ]
    (action : Γ →* (EndPairs ≃ₜ EndPairs)) (W : Set Disk) (hW : MeasurableSet W)
    (τ₁ τ₂ : Measure Paths) (ends₁ ends₂ : Paths → EndPairs)
    (initial₁ initial₂ : Paths → UnitSphere g)
    (hlift₁ : ∀ᵐ c ∂τ₁, liftsFlow g p c (initial₁ c))
    (hlift₂ : ∀ᵐ c ∂τ₂, liftsFlow g p c (initial₂ c))
    (hends₁ : ∀ᵐ c ∂τ₁, hasEnds c (ends₁ c))
    (hends₂ : ∀ᵐ c ∂τ₂, hasEnds c (ends₂ c))
    (density : ∀ (c : Paths) (v : UnitSphere g) (x : EndPairs),
      liftsFlow g p c v → hasEnds c x → ∀ T : Set ℝ, MeasurableSet T →
        τ₂ {line | liftsFlow g p line (initial₂ line) ∧ hasEnds line (ends₂ line) ∧
          (x, ends₂ line) ∈ (currentIntersection action).1 ∧
          ∃ s ∈ T, ∃ t : ℝ, c s = line t} = crossingFactor * volume T) :
    ∀ᵐ c ∂τ₁, τ₂ (Prod.mk c ⁻¹' crossings g p action W ends₁ ends₂) =
      crossingFactor * volume (c ⁻¹' W) := by
  filter_upwards [hlift₁, hends₁] with c hc he
  rw [← density c (initial₁ c) (ends₁ c) hc he _ (c.continuous.measurable hW)]
  apply measure_congr
  filter_upwards [hlift₂, hends₂] with d hd hde
  simp only [mem_preimage, crossings, mem_ofPred_eq, show (∃ v, liftsFlow g p c v) from
    ⟨initial₁ c, hc⟩, show (∃ v, liftsFlow g p d v) from ⟨initial₂ d, hd⟩, he, hde, hd,
    true_and]
  apply and_congr_right'
  constructor
  · rintro ⟨s, t, hst, hs⟩
    exact ⟨s, hs, t, hst⟩
  · rintro ⟨s, hs, t, hst⟩
    exact ⟨s, t, hst, hs⟩

end Crossings

private theorem normalized_intersection {r : ℝ} (hr : 0 ≤ r) {I : ℝ≥0∞}
    (hI : I = crossingFactor * ENNReal.ofReal r) :
    I.toReal = (2 / Real.pi) * r ∧ (Real.pi / 2) * I.toReal = r := by
  have hp := Real.pi_pos
  have hreal : I.toReal = (2 / Real.pi) * r := by
    rw [hI, ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity), ENNReal.toReal_ofReal hr]
  refine ⟨hreal, ?_⟩
  rw [hreal]
  field_simp

section Assembly

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)

private theorem liouville_total_mass :
    (unnormalizedLiouville g : Measure (UnitSphere g)) univ =
      ENNReal.ofReal ((area g).mass : ℝ) := by
  rw [unnormalizedLiouville, FiniteMeasure.toMeasure_smul, smul_apply]
  simp

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem orbital_total_mass (γ : MarkedOrbit g) :
    ((Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure :
      FiniteMeasure (UnitSphere g)) : Measure (UnitSphere g)) univ =
      ENNReal.ofReal γ.period := by
  rw [FiniteMeasure.toMeasure_smul, smul_apply]
  simp
  rfl

private theorem pairing_from_masses {Γ : Type w} [Group Γ]
    (action : Γ →* (EndPairs ≃ₜ EndPairs))
    (D : {S : Set (EndPairs × EndPairs) // MeasurableSet S ∧
      S ⊆ (currentIntersection action).1 ∧ ∀ q : EndPairs × EndPairs,
        q ∈ (currentIntersection action).1 → ∃! z : EndPairs × EndPairs, z ∈ S ∧
          ∃ δ : Γ, z = (action δ q.1, action δ q.2)})
    (α C : (geodesicCurrents action).1) (hC : liouvilleCurrent g p hp C.val)
    (ν : FiniteMeasure (UnitSphere g)) {r : ℝ} (hr : 0 ≤ r)
    (hν : (ν : Measure (UnitSphere g)) univ = ENNReal.ofReal r)
    (h : (currentIntersection action).2 D α C =
      crossingFactor * (ν : Measure (UnitSphere g)) univ) :
    ((currentIntersection action).2 D α C).toReal = (2 / Real.pi) * r ∧
      currentLength g p hp action D α C hC = r := by
  rw [hν] at h
  exact normalized_intersection hr h

end Assembly

section DiskModel

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "ClosedDisk" => Metric.closedBall (0 : ℂ) 1
local notation "CircleBoundary" => Metric.sphere (0 : ℂ) 1

variable (h : SmoothMetric B M) (o : M)

/-- An auxiliary hyperbolic disk used for all endpoint currents on the surface. -/
structure CurrentDiskModel where
  e : UniversalCover o ≃ₜ Disk
  p : C(Disk, M)
  hp : IsCoveringMap p
  proj_eq : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x
  distance_eq :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    ∀ x y : UniversalCover o,
      let z : ℂ := (e x).val
      let w : ℂ := (e y).val
      Manifold.riemannianEDist 𝓘(ℝ, B) x y =
        ENNReal.ofReal
          (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))
  deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk)
  boundary : FundamentalGroup M o →* (CircleBoundary ≃ₜ CircleBoundary)
  action : FundamentalGroup M o →* (EndPairs ≃ₜ EndPairs)
  deck_disk : ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
    (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val = (e (δ • x)).val
  deck_boundary : ∀ (δ : FundamentalGroup M o) (z : CircleBoundary),
    (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val
  action_eq : ∀ (δ : FundamentalGroup M o) (a b : CircleBoundary) (q : EndPairs),
    q.val = (a.val + b.val, a.val * b.val) →
      (action δ q).val =
        ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] in
theorem CurrentDiskModel.surjective (Q : CurrentDiskModel h o) : Function.Surjective Q.p := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  intro x
  obtain ⟨y, hy⟩ := UniversalCover.proj_surjective_of_preconnectedSpace o x
  exact ⟨Q.e y, (Q.proj_eq y).trans hy⟩

abbrev CurrentDiskModel.Domain (Q : CurrentDiskModel h o) :=
  {S : Set (EndPairs × EndPairs) // MeasurableSet S ∧ S ⊆ (currentIntersection Q.action).1 ∧
    ∀ q : EndPairs × EndPairs, q ∈ (currentIntersection Q.action).1 → ∃! z : EndPairs × EndPairs,
      z ∈ S ∧ ∃ δ : FundamentalGroup M o, z = (Q.action δ q.1, Q.action δ q.2)}

variable {h o} in
/-- Pairing a represented invariant measure with the Liouville current gives the
Crofton factor times the mass of the source measure. -/
theorem CurrentDiskModel.crofton_mass (Q : CurrentDiskModel h o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (D : Q.Domain) (α C : (geodesicCurrents Q.action).1)
    (ν : FiniteMeasure (UnitSphere g))
    (hα : (endpointCurrent g Q.p Q.hp).2.2 ν α.val) (hC : liouvilleCurrent g Q.p Q.hp C.val) :
    (currentIntersection Q.action).2 D α C =
      crossingFactor * (ν : Measure (UnitSphere g)) univ := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  let W := Crofton.coverSection Q.p Q.hp Q.surjective
  have hW : MeasurableSet W := Crofton.measurableSet_coverSection Q.p Q.hp Q.surjective
  have hsec : ∀ x : M, ∃! z : Disk, z ∈ W ∧ Q.p z = x :=
    Crofton.existsUnique_mem_coverSection Q.p Q.hp Q.surjective
  let νL := unnormalizedLiouville g
  have hC' : (endpointCurrent g Q.p Q.hp).2.2 νL C.val := hC
  obtain ⟨_, hrev₁, hflow₁, τ₁, ends₁, hτ₁, hm₁, he₁, hg₁⟩ := hα
  obtain ⟨_, hrev₂, hflow₂, τ₂, ends₂, hτ₂, hm₂, he₂, hg₂⟩ := hC'
  have hpair := actualCrossingIntersection g h hg o Q.e Q.p Q.hp Q.proj_eq Q.distance_eq
    Q.deck Q.boundary Q.action Q.deck_disk Q.deck_boundary Q.action_eq D W hW hsec
    α C ν νL τ₁ τ₂ ends₁ ends₂ ⟨hrev₁, hflow₁, hτ₁, hm₁, he₁, hg₁⟩
    ⟨hrev₂, hflow₂, hτ₂, hm₂, he₂, hg₂⟩
  have hpairs : MeasurableSet (crossings g Q.p Q.action W ends₁ ends₂) ∧
      (currentIntersection Q.action).2 D α C =
        (τ₁.prod τ₂) (crossings g Q.p Q.action W ends₁ ends₂) := hpair
  obtain ⟨hσ₁, init₁, hinit₁, hlift₁, hlocal₁⟩ := hτ₁
  obtain ⟨hσ₂, init₂, hinit₂, hlift₂, hlocal₂⟩ := hτ₂
  have _ : SigmaFinite τ₁ := hσ₁
  have _ : SigmaFinite τ₂ := hσ₂
  have hL₁ : ∀ᵐ c ∂τ₁, liftsFlow g Q.p c (init₁ c) :=
    hlift₁.mono fun c hc t ↦ (hc t).1
  have hL₂ : ∀ᵐ c ∂τ₂, liftsFlow g Q.p c (init₂ c) :=
    hlift₂.mono fun c hc t ↦ (hc t).1
  have hangle := (liouvilleCrossingDensity g h hg o Q.e Q.p Q.hp Q.proj_eq Q.distance_eq
    Q.action C.val τ₂ ends₂ init₂ hC ⟨hσ₂, init₂, hinit₂, hlift₂, hlocal₂⟩
    hm₂ he₂ hg₂ hinit₂ hL₂ hlocal₂).2
  have hslice := crossing_sections g Q.p Q.action W hW τ₁ τ₂ ends₁ ends₂ init₁ init₂
    hL₁ hL₂ he₁ he₂ hangle
  have hproduct := Crofton.crossingMass_eq hpairs.1 (measurable_phase g init₁ hinit₁) hW hslice
  let μ := (τ₁.prod (volume : Measure ℝ)).map (phase g init₁)
  have hlocal : (endpointCurrent g Q.p Q.hp).1 ν μ := hlocal₁
  have hWmass : μ (W ×ˢ univ) = (ν : Measure (UnitSphere g)) univ :=
    Crofton.measure_coverSection_prod_univ Q.p Q.hp Q.surjective (baseProjection g)
      (baseProjection g).continuous.measurable μ ν hlocal.1 hlocal.2
  rw [hpairs.2, hproduct, hWmass]

end DiskModel

/-- The Liouville intersection with a marked curve is its period times
`2 / π`, and the Liouville self-intersection is its total area times the
same factor. The disk covering and both actions use one auxiliary model. -/
theorem crofton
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
          ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (C : (geodesicCurrents action).1) (hC : liouvilleCurrent g p hp C.val),
          ((currentIntersection action).2 D C C).toReal =
              (2 / Real.pi) * ((area g).mass : ℝ) ∧
            currentLength g p hp action D C C hC = ((area g).mass : ℝ) ∧
            ∀ (γ : MarkedOrbit g) (α : (geodesicCurrents action).1),
              (closedCurveCurrent g o boundary).2 γ α.val →
              ((currentIntersection action).2 D α C).toReal = (2 / Real.pi) * γ.period ∧
                currentLength g p hp action D α C hC = γ.period := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  intro disk closedDisk circle E e p hp hproj hdist deck boundary action hdeck hboundary haction
    D C hC
  let Q : CurrentDiskModel h o := ⟨e, p, hp, hproj, hdist, deck, boundary, action, hdeck, hboundary,
    haction⟩
  have hLiouv : (endpointCurrent g Q.p Q.hp).2.2 (unnormalizedLiouville g) C.val := hC
  have hself := pairing_from_masses g p hp action D C C hC (unnormalizedLiouville g)
    (NNReal.coe_nonneg ((area g).mass)) (liouville_total_mass g)
    (Q.crofton_mass g hg D C C _ hLiouv hC)
  refine ⟨hself.1, hself.2, fun γ α hγα ↦ ?_⟩
  let ν := Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure
  have hα : (endpointCurrent g Q.p Q.hp).2.2 ν α.val :=
    orbitalCurrent g h hg o e p hp hproj hdist deck boundary hdeck hboundary γ α.val hγα
  exact pairing_from_masses g p hp action D α C hC ν γ.period_pos.le
    (orbital_total_mass g γ) (Q.crofton_mass g hg D α C ν hα hC)

end Grassmannian.Surfaces
