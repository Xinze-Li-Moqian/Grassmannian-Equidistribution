module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace
import GrassmannianYangyang.Provider.Paper.DiskGeometry

public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianYangyang

/-- The Poincaré metric on the open disk is proper and compatible with the disk
topology. Its Möbius parametrizations give all rays and ordered geodesics, and its
Gromov product satisfies the four-point inequality with constant `log 64`. -/
theorem diskGeometry :
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let ray : Set ℝ := Ici 0
    let d : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    let gp : disk → disk → disk → ℝ := fun z w o ↦ (d z o + d w o - d z w) / 2
    let move : disk → ℂ → ℂ := fun a z ↦ (z - a.val) / (1 - (star a.val) * z)
    let back : disk → ℂ → ℂ := fun a z ↦ (z + a.val) / (1 + (star a.val) * z)
    (∃ μ : MetricSpace disk,
      μ.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace =
        inferInstanceAs (TopologicalSpace disk) ∧
      @ProperSpace disk μ.toPseudoMetricSpace ∧
      ∀ x y : disk, μ.toDist.dist x y = d x y) ∧
    (∀ x y z o : disk, min (gp x y o) (gp y z o) - Real.log 64 ≤ gp x z o) ∧
    ∃ line : C(disk × circle × ℝ, disk),
      (∀ (a : disk) (u : circle) (t : ℝ),
        (line (a, u, t)).val = back a ((Real.tanh (t / 2) : ℂ) * u.val)) ∧
      (∀ (a : disk) (u : circle), line (a, u, 0) = a ∧
        (∀ s t : ℝ, d (line (a, u, s)) (line (a, u, t)) = |t - s|) ∧
        back a (-u.val) ∈ circle ∧ back a u.val ∈ circle ∧
        Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atBot (𝓝 (back a (-u.val))) ∧
        Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atTop (𝓝 (back a u.val))) ∧
      (∀ x y : disk, x ≠ y →
        ∃ (u : circle) (t : ℝ), 0 < t ∧ line (x, u, t) = y) ∧
      (∀ (a : disk) (c : C(ray, disk)), c ⟨0, le_rfl⟩ = a →
        (∀ s t : ray, d (c s) (c t) = |t.val - s.val|) →
        (∃! u : circle, ∀ t : ray, c t = line (a, u, t.val)) ∧
        ∀ b : circle, Tendsto (fun t : ray ↦ (c t).val) atTop (𝓝 b.val) →
          ∀ t : ray, (c t).val = back a ((Real.tanh (t.val / 2) : ℂ) * move a b.val)) :=
  Provider.diskGeometry

end GrassmannianYangyang
