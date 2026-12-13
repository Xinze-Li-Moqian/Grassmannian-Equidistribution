module

public import GrassmannianEquidistribution.Examples.FlatMotion
public import GrassmannianEquidistribution.Paper.ConjugatePoints.AnalyticAtlas
import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.ConstantTransport

/-!
# Testing the whole chart argument on flat geodesic flow

The singular fiber at the origin of the boundary series is precisely
the positive ray of the angle covector. This computes both the smooth
and the analytic wave front fiber using the chartwise theorem.
-/

@[expose] public section

noncomputable section

open Filter Set Real TopologicalSpace MeasureTheory Distribution
open scoped Topology Distributions InnerProduct RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal.FlatModel

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]
  {e : (B × ℝ) ≃L[ℝ] E} {a b : B} (he : MeasurePreserving e volume volume)
  (span : ∀ w, ∃ r s : ℝ, w = r • a + s • b)

def chart (he : MeasurePreserving e volume volume)
    (span : ∀ w, ∃ r s : ℝ, w = r • a + s • b) (t : ℝ) : AngularData B E where
  Ω := ⊤
  z := (motion e a b).e t 0
  mem := trivial
  u := hardySeries ⊤ e
  e := e
  expansion := ⟨_, hardySeries_expansion _ he⟩
  X := X e a b
  H := normalField e (fun _ ↦ a) (fun _ ↦ b) 0 0
  frame := by
    rw [congrFun (X_eq e a b) ((motion e a b).e t 0)]
    exact (surface_frame a b span _).frame_span e

theorem chart_zero : (chart he span 0).z = 0 := by
  change (motion e a b).e 0 0 = 0
  rw [motion_zero]
  rfl

/-- All charts have the same coordinates. Only the marked point moves. -/
def atlas (he : MeasurePreserving e volume volume)
    (span : ∀ w, ∃ r s : ℝ, w = r • a + s • b) : MotionAtlas B E where
  c := chart he span
  I := fun _ ↦ ⊤
  around _ := trivial
  connected _ := isPreconnected_univ
  U := fun _ ↦ ⊤
  mem _ := trivial
  subset _ := le_rfl
  motion _ := motion e a b
  image t := by rw [chart_zero]; rfl
  zero := motion_zero e a b
  overlap _ := .of_forall fun _ ↦ ⟨⊤, trivial, le_rfl, le_rfl, rfl⟩
  frameOverlap _ := .of_forall fun _ ↦ by rw [chart_zero]; exact ⟨rfl, rfl⟩

theorem analytic_overlaps : (atlas he span).AnalyticOverlaps := by
  intro t
  refine .of_forall fun s ↦ ?_
  let f := (motion e a b).e s
  have hh (y : E) : AnalyticAt ℝ (f.symm.trans f) y := by
    apply analyticAt_id.congr
    exact .of_forall fun z ↦ (f.right_inv (show z ∈ f.target from trivial)).symm
  exact ⟨hh _, hh _⟩

theorem has_frame (t : ℝ) : ((atlas he span).c t).HasSurfaceFrame 0 :=
  ⟨fun _ ↦ a, fun _ ↦ b, 0, 0, surface_frame a b span _,
    Filter.EventuallyEq.of_eq (X_eq e a b), .rfl⟩

/-- This uses the chartwise Lemma 3.3, including the local evolution
of the covector, on an actual invariant singular distribution. -/
theorem analytic_sign (he : MeasurePreserving e volume volume)
    (span : ∀ w, ∃ r s : ℝ, w = r • a + s • b) {ξ : E}
    (h : (0, ξ) ∈ chartAnalyticWaveFrontSet (hardySeries ⊤ e)) :
    0 < ⟪e (0, 1), ξ⟫ := by
  have hh := ((atlas he span).analytic_waveFront (K := fun _ ↦ 0) continuous_const
    (has_frame he span) (analytic_overlaps he span) (fun _ ↦ solves e a b he)).1 ξ
  have hw : ((chart he span 0).z, ξ) ∈ chartAnalyticWaveFrontSet (hardySeries ⊤ e) := by
    rw [chart_zero]
    exact h
  exact (hh hw).2

include he span

theorem waveFront_fiber (ξ : E) :
    ((0, ξ) ∈ chartAnalyticWaveFrontSet (hardySeries ⊤ e) ↔
      (∀ w : B, ⟪e (w, 0), ξ⟫ = 0) ∧ 0 < ⟪e (0, 1), ξ⟫) ∧
    ((0, ξ) ∈ (hardySeries ⊤ e).waveFrontSet ↔
      (∀ w : B, ⟪e (w, 0), ξ⟫ = 0) ∧ 0 < ⟪e (0, 1), ξ⟫) := by
  let P := fun η ↦ (∀ w : B, ⟪e (w, 0), η⟫ = 0) ∧ 0 < ⟪e (0, 1), η⟫
  have h₁ {η} (h : (0, η) ∈ chartAnalyticWaveFrontSet (hardySeries ⊤ e)) : P η :=
    ⟨fun w ↦ inner_eq_zero_of_analytic_transport
      (hardySeries_horizontal ⊤ he (angleCoord_apply e w 0)) h, analytic_sign he span h⟩
  have h₂ (h : P ξ) : (0, ξ) ∈ (hardySeries ⊤ e).waveFrontSet := by
    have hs : (0 : E) ∈ (hardySeries ⊤ e).singularSupport :=
      hardySeries_singular (by trivial) he (map_zero _)
    rw [← fst_image_waveFrontSet] at hs
    obtain ⟨⟨p, η⟩, hw, hp⟩ := hs
    change p = 0 at hp
    subst p
    have hh := h₁ (waveFrontSet_subset_chartAnalyticWaveFrontSet _ hw)
    let r := ⟪e (0, 1), ξ⟫ / ⟪e (0, 1), η⟫
    have hr : 0 < r := div_pos h.2 hh.2
    have heq : ξ = r • η := by
      apply (ext_iff_inner_left ℝ).mpr
      intro y
      obtain ⟨⟨w, t⟩, rfl⟩ := e.surjective y
      have ht : (w, t) = (w, (0 : ℝ)) + t • ((0 : B), (1 : ℝ)) := by ext <;> simp
      rw [ht, map_add, map_smul, real_inner_smul_right, inner_add_left, inner_add_left, h.1, hh.1,
        real_inner_smul_left, real_inner_smul_left, zero_add, zero_add, mul_left_comm,
        show r * ⟪e (0, 1), η⟫ = ⟪e (0, 1), ξ⟫ from div_mul_cancel₀ _ hh.2.ne']
    rw [heq]
    exact (smul_mem_waveFrontSet_iff hr).mpr hw
  have h₃ := waveFrontSet_subset_chartAnalyticWaveFrontSet (hardySeries ⊤ e)
  exact ⟨⟨h₁, fun h ↦ h₃ (h₂ h)⟩, ⟨fun h ↦ h₁ (h₃ h), h₂⟩⟩

end GrassmannianEquidistribution.Microlocal.FlatModel
