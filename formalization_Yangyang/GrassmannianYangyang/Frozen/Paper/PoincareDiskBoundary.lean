module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Topology.Homeomorph.Defs
import GrassmannianYangyang.Provider.Paper.PoincareDiskBoundary

public noncomputable section

namespace GrassmannianYangyang

universe u

/-- Every Poincaré disk isometry extends uniquely to the closed disk, whose boundary
circle it preserves. The extensions and restrictions respect group actions. -/
theorem poincareDiskBoundary {Γ : Type u} [Group Γ] :
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let d : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    let preservesDistance : Equiv.Perm disk → Prop := fun F ↦
      ∀ z w : disk, d (F z) (F w) = d z w
    let extendsToClosedDisk : Equiv.Perm disk → (closedDisk ≃ₜ closedDisk) → Prop :=
      fun F A ↦
        (∀ z : disk, (A ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (F z).val) ∧
        ∀ z : closedDisk, ‖z.val‖ = 1 ↔ ‖(A z).val‖ = 1
    (∀ F : Equiv.Perm disk, preservesDistance F →
      ∃! A : closedDisk ≃ₜ closedDisk, extendsToClosedDisk F A) ∧
    ∀ action : Γ →* Equiv.Perm disk, (∀ a : Γ, preservesDistance (action a)) →
      ∃! extension : (Γ →* (closedDisk ≃ₜ closedDisk)) × (Γ →* (circle ≃ₜ circle)),
        (∀ a : Γ, extendsToClosedDisk (action a) (extension.1 a)) ∧
        ∀ (a : Γ) (z : circle),
          (extension.1 a ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (extension.2 a z).val :=
  Provider.poincareDiskBoundary

end GrassmannianYangyang
