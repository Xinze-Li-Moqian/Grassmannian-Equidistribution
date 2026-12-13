module

public import GrassmannianEquidistribution.Dynamics.StableManifold.Variation
public import GrassmannianEquidistribution.Dynamics.StableManifold.Homoclinic

/-! # Persistence of a marked saddle with a transverse homoclinic -/

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

namespace EmbeddedFlow

local notation "P" => ℝ × ℝ
local notation "W" => ℝ × P

namespace SectionFamily

variable {F : EmbeddedFlow I j φ}

variable [IsManifold I 1 Z] [T2Space N] [RegularSpace N]

theorem persistence {p : N} (hchart : ∃ D : SectionFamily F, D.slice 0 0 = p)
    {t : ℝ} (ht : 0 < t) (hclose : φ 0 t p = p)
    (hsad : ∃ e : FlowCoordinates (φ 0) p P, e.Regular I j ∧ DiagonalSaddle (e.poincare t))
    (hh : ∀ e : FlowCoordinates (φ 0) p P, e.Regular I j → DifferentiableAt ℝ (e.poincare t) 0 →
      ∀ z, Planar.Multiplier (fderiv ℝ (e.poincare t) 0).toLinearMap z → ‖z‖ ≠ 1)
    {q : N} (ho : q ∉ (φ 0).orbit p) (hs : Approaches (φ 0) p q atTop)
    (hu : Approaches (φ 0) p q atBot) (hx : TransverseBranches I j (φ 0) p p q) :
    ∃ x : ℝ → N, Tendsto x (𝓝 0) (𝓝 p) ∧ ∀ᶠ s in 𝓝 0,
      (∃ T : ℝ, 0 < T ∧ φ s T (x s) = x s ∧
        ∃ e : FlowCoordinates (φ s) (x s) P, e.Regular I j ∧ DifferentiableAt ℝ (e.poincare T) 0 ∧
          ∀ z, Planar.Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap z → ‖z‖ ≠ 1) ∧
      ∃ y, y ∉ (φ s).orbit (x s) ∧ Approaches (φ s) (x s) y atTop ∧
        Approaches (φ s) (x s) y atBot ∧ TransverseBranches I j (φ s) (x s) (x s) y := by
  obtain ⟨D,hD⟩ := hchart
  obtain ⟨e,he,hed⟩ := hsad
  obtain ⟨A,hA,hAd⟩ := D.diagonalize hD hclose he hed
  obtain ⟨C,T,hC,hT,hP,hCd⟩ := periodic_continuation ht (by rwa [hA]) hAd
  have heq := hC.trans hA
  have hinit : ∀ z, Planar.Multiplier (fderiv ℝ (C.returns T 0) 0).toLinearMap z → ‖z‖ ≠ 1 := by
    have hu' : ∀ d : FlowCoordinates (φ 0) (C.slice 0 0) P, d.Regular I j →
        DifferentiableAt ℝ (d.poincare (T 0)) 0 → ∀ z,
          Planar.Multiplier (fderiv ℝ (d.poincare (T 0)) 0).toLinearMap z → ‖z‖ ≠ 1 := by
      rwa [heq,hT]
    obtain ⟨d,hd,hds,hdr⟩ := C.fiber.self_of_nhds
    specialize hu' d hd
    rw [C.poincare_eq hds hdr T] at hu'
    exact hu' hP.return_diff
  rw [← heq] at ho hs hu hx
  refine ⟨fun s ↦ C.slice s 0,by rw [← heq]; exact C.center_tendsto,?_⟩
  filter_upwards [hP.homoclinic hCd ho hs hu hx,hP.hyperbolic hinit,hP.derivative,
    hP.closes,hP.eventually_pos,C.fiber] with s hb hh' hd hf hp hsec
  obtain ⟨d,hr,hs',hr'⟩ := hsec
  refine ⟨⟨T s,hp,hf,d,hr,?_⟩,hb⟩
  rw [C.poincare_eq hs' hr' T]
  exact ⟨hd.1,hh'⟩

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
