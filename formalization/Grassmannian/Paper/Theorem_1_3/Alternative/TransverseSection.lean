module

public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnGeometry
public import Grassmannian.Paper.Theorem_1_3.Alternative.LocalConstancy
public import Grassmannian.Analysis.Fourier.WeakInvariance
public import Grassmannian.Geometry.UnitTangentBundle.Surface

/-!
# Restricting a first integral to a transverse disk

The section is chosen at an arbitrary point, possibly nonperiodic. Only
points in the indicated invariant dense set supply return germs.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)

local notation "P" => ℝ × ℝ

/-- Local criterion for a function on a patch which may fail to be flow
invariant. Only equality at endpoints in the patch is required. -/
theorem constant_on_section (U : Set S) (p : S) (f : S → ℂ) (hp : U ∈ 𝓝 p)
    (hd : U ⊆ closure (NondegenerateVectors g))
    (hf : ∀ e : FlowCoordinates g.flow p P,
      ContMDiffAt 𝓘(ℝ, P) (𝓘(ℝ, B)).tangent 1 (fun y ↦ (e.slice y).val) 0 →
      ContDiffAt ℝ 1 (f ∘ e.slice) 0)
    (hi : ∀ z ∈ U, ∀ t, g.flow t z ∈ U → f (g.flow t z) = f z) :
    ∀ᶠ z in 𝓝 p, f z = f p := by
  obtain ⟨e,hs,hr⟩ := regularReturnBoxesAt g p
  refine PeriodicRigidity.local_constancy_of_dense_set e hp hd
    (fun s _ ↦ nondegenerateVectors_flow g s) ?_ (hf e hs) hi
  filter_upwards [hr] with x hx h
  obtain ⟨T,hT,he,hnd⟩ := h
  exact ⟨T,hT,he,hx T hT he hnd⟩

/-- Dense nondegenerate periods force a smooth first integral to be
locally constant at every point of the patch. -/
theorem constant_on_patch (U : Set S) (p : S) (f : S → ℂ) (hp : U ∈ 𝓝 p)
    (hd : U ⊆ closure (NondegenerateVectors g)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    SmoothAtDirection o f p →
    (∀ z ∈ U, ∀ t, g.flow t z ∈ U → f (g.flow t z) = f z) →
    ∀ᶠ z in 𝓝 p, f z = f p := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hf hi
  refine constant_on_section g U p f hp hd ?_ hi
  intro e hs
  exact SmoothAtDirection.comp_param (σ := e.slice) (by simp)
    (show SmoothAtDirection o f (e.slice 0) by rwa [e.slice_zero]) hs

end Grassmannian.Surfaces.Alternative
