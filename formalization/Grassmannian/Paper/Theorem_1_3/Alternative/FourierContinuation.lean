module

public import Grassmannian.Paper.Theorem_1_3.Alternative.RotatedTests
public import Grassmannian.Paper.Theorem_1_3.Alternative.Recovery
public import Grassmannian.Analysis.Fourier.WeakInvariance
public import Grassmannian.Geometry.Surface.RotationReach
public import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Grassmannian.Analysis.Distribution.Locality

/-!
# Global propagation with a one-sided spectrum

Rotate a regular patch above its base, transport by a single geodesic
segment and rotate at the other end. Both operations are on distributions.
The intermediate orbit can leave the regular locus.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "m₀" => pairing (liouville g)
local notation "Θ" => AddCircle (2 * π)

theorem liouville_map (t : ℝ) :
    (liouville g).toMeasure.map (g.flow t) = (liouville g).toMeasure :=
  congrArg ProbabilityMeasure.toMeasure ((liouvilleMemAdmissible g).flowInvariant t)

/-- Glue the local identifications by cutting a test on its compact support. -/
theorem glue (F : D) (f : S → ℂ) (W : Set S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o F →
    (∀ z ∈ W, ∃ V : Set S, IsOpen V ∧ z ∈ V ∧ RepresentsOn o (liouville g) F f V) →
    RepresentsOn o (liouville g) F f W := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro h hl
  exact representsOn_of_local h hl

/-- Neither finite order of the input nor any analytic regularity of a metric
is assumed separately. -/
theorem propagate (F : D) (c : ℂ) (U : Set S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o F → WeakFirstIntegral o F →
    (∀ k : ℤ, k < 0 → HasMode o F k (fun _ ↦ 0)) →
    IsOpen U → U.Nonempty → RepresentsOn o (liouville g) F (fun _ ↦ c) U →
    RepresentsOn o (liouville g) F (fun _ ↦ c) univ := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  rintro hd hX hneg hU ⟨p,hp⟩ hu
  apply glue g o F _ _ hd
  intro z _
  obtain ⟨α,s,β,he⟩ := turn_flow_turn g o p z
  have h₁ := rotated_constant_of_nonnegative g o F c U hd hneg hU hu α
  have ho₁ := turn_open g o α U hU
  have h₂ := h₁.flow_constant hX hd (liouville_map g) s
  have ho₂ := (g.flow.toHomeomorph s).isOpenMap _ ho₁
  have h₃ := rotated_constant_of_nonnegative g o F c _ hd hneg ho₂ h₂ β
  exact ⟨_,turn_open g o β _ ho₂,
    ⟨_,⟨_,⟨p,hp,rfl⟩,rfl⟩,he⟩,h₃⟩

end Grassmannian.Surfaces.Alternative
