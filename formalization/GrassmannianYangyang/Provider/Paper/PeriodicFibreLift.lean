module

public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
import GrassmannianYangyang.Frozen.Paper.UniformPeriodLowerBound
import Mathlib.Topology.Order.IntermediateValue

/-!
# Lift quotient periods (`GE-S6-lift`)

Proves `GrassmannianYangyang.Provider.periodicFibreLift`: every periodic fibre of the quotient
flow `ψ` admits a fixed point of `geodesicFlow g` at the same period (directly if the fibre is
a subsingleton, and by the intermediate value theorem on `[0, 1]` if it is homeomorphic to
`[0, 1]`), and consequently no point of `X` is stationary under `ψ` by the uniform period lower
bound `GE-S6-lower`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti TauCeti.Manifold Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
open scoped TauCeti
local notation "𝔻" => (Metric.ball (0 : ℂ) 1)
variable (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val))
  (hs : SurjOn p 𝔻 univ)
variable {X : Type*} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X)

/-- Every continuous self-map of `[0, 1]` has a fixed point (via the intermediate value theorem). -/
private lemma exists_fixed_point_unit_interval (h : C(Icc (0 : ℝ) 1, Icc (0 : ℝ) 1)) :
    ∃ s : Icc (0 : ℝ) 1, h s = s := by
  let φ : ℝ → ℝ := fun t ↦ (h (Set.projIcc (0 : ℝ) 1 zero_le_one t)).val - t
  have hφ_cont : Continuous φ :=
    (continuous_subtypeVal.comp (h.continuous.comp continuous_projIcc)).sub continuous_id
  have hφ0 : 0 ≤ φ 0 := by
    dsimp only [φ]
    linarith [(h (Set.projIcc (0 : ℝ) 1 zero_le_one 0)).property.1]
  have hφ1 : φ 1 ≤ 0 := by
    dsimp only [φ]
    linarith [(h (Set.projIcc (0 : ℝ) 1 zero_le_one 1)).property.2]
  obtain ⟨t, ht, hφt⟩ := intermediate_value_Icc' zero_le_one hφ_cont.continuousOn ⟨hφ1, hφ0⟩
  refine ⟨⟨t, ht⟩, Subtype.ext ?_⟩
  have hproj : Set.projIcc (0 : ℝ) 1 zero_le_one t = ⟨t, ht⟩ := Set.projIcc_of_mem zero_le_one ht
  dsimp only [φ] at hφt
  rw [hproj] at hφt
  linarith

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] [CompactSpace X] in
/-- Step 1 of `GE-S6-lift`: a fibre over a `T`-periodic quotient point that is either a
subsingleton or homeomorphic to `[0, 1]` contains a point fixed by `Φ T`. -/
private lemma exists_fixed_lift_of_fibre (q : C(S, X))
    (hsurj : Function.Surjective q) (hconj : ∀ (t : ℝ) (z : S), q (Φ t z) = ψ t (q z))
    (hfib : ∀ y : X, (q ⁻¹' {y}).Subsingleton ∨ Nonempty ((↥(q ⁻¹' {y})) ≃ₜ (↥(Icc (0 : ℝ) 1))))
    (y : X) (T : ℝ) (hyT : ψ T y = y) :
    ∃ z : S, q z = y ∧ Φ T z = z := by
  let F : Set S := q ⁻¹' {y}
  let fF : F → F := fun z ↦ ⟨Φ T z.val, by
    change q (Φ T z.val) = y
    rw [hconj T z.val, show q z.val = y from z.property, hyT]⟩
  have hfF_cont : Continuous fF :=
    (((geodesicFlow g).continuous_toFun T).comp continuous_subtypeVal).subtype_mk _
  rcases hfib y with hsub | hne
  · obtain ⟨z₀, hz₀⟩ := hsurj y
    refine ⟨z₀, hz₀, ?_⟩
    have hz₀F : z₀ ∈ F := hz₀
    have hFz₀ : Φ T z₀ ∈ F := (fF ⟨z₀, hz₀F⟩).property
    exact hsub hFz₀ hz₀F
  · obtain ⟨e⟩ := hne
    let h : C(Icc (0 : ℝ) 1, Icc (0 : ℝ) 1) :=
      ⟨fun s ↦ e (fF (e.symm s)), e.continuous.comp (hfF_cont.comp e.symm.continuous)⟩
    obtain ⟨s, hs⟩ := exists_fixed_point_unit_interval h
    let z : F := e.symm s
    refine ⟨z.val, z.property, ?_⟩
    have hfz : fF z = z := e.injective (by simpa [h, z] using hs)
    exact congrArg Subtype.val hfz

include hp hs in
/-- GE-S6-lift. A fixed point in every periodic fibre at its given time. -/
theorem periodicFibreLift
    (q : C(S,X)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
    let related := fun v w : S ↦ ∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧
      (∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C) ∧
      Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)
    (Function.Surjective q ∧ (∀ (t : ℝ) (z : S), q (Φ t z) = ψ t (q z)) ∧
      (∀ v w : S, q v = q w ↔ related v w)) →
    (∀ y : X, (q ⁻¹' {y}).Subsingleton ∨ Nonempty ((↥(q ⁻¹' {y})) ≃ₜ (↥(Icc (0:ℝ) 1)))) →
    (∀ y : X, ∀ T > 0, ψ T y = y → ∃ z : S, q z = y ∧ Φ T z = z) ∧
      ∀ y : X, ¬∀ t : ℝ, ψ t y = y := by
  intro _ _ _
  rintro ⟨hsurj, hconj, _⟩ hfib
  have hstep1 : ∀ y : X, ∀ T > 0, ψ T y = y → ∃ z : S, q z = y ∧ Φ T z = z :=
    fun y T _ hyT ↦ exists_fixed_lift_of_fibre g ψ q hsurj hconj hfib y T hyT
  refine ⟨hstep1, fun y hy ↦ ?_⟩
  obtain ⟨b, hb_pos, hb⟩ := GrassmannianYangyang.existsUniformPeriodLowerBound g
  obtain ⟨z, _, hz⟩ := hstep1 y (b / 2) (half_pos hb_pos) (hy (b / 2))
  let γ : MarkedOrbit g := ⟨z, b / 2, half_pos hb_pos, hz, g.exists_flow_ne z⟩
  have hle : b ≤ γ.period := hb γ
  dsimp only [γ] at hle
  linarith

end GrassmannianYangyang.Provider
