module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Topology.ContinuousMap.Basic
import GrassmannianYangyang.Provider.Paper.TrackLimits

public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianYangyang

/-- Compact interval matching in the Poincaré disk passes to a full line and
two based rays with the same bound. The two ordered ideal ends are distinct. -/
theorem trackLimits :
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let ray : Set ℝ := Ici 0
    let d : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    let back : disk → ℂ → ℂ := fun a z ↦ (z + a.val) / (1 + (star a.val) * z)
    ∀ (c : C(ℝ, disk)) (scale D : ℝ), 1 ≤ scale → 0 ≤ D →
      (∀ s t : ℝ,
        |t - s| / scale ≤ d (c s) (c t) ∧ d (c s) (c t) ≤ scale * |t - s|) →
      (∀ a b : ℝ, a ≤ b →
        ∃ (u : circle) (line : C(ℝ, disk)),
          (∀ t : ℝ, (line t).val = back (c a) ((Real.tanh (t / 2) : ℂ) * u.val)) ∧
          line 0 = c a ∧ line (d (c a) (c b)) = c b ∧
          (∀ s t : ℝ, d (line s) (line t) = |t - s|) ∧
          (∀ s : ℝ, s ∈ Icc a b →
            ∃ t : ℝ, t ∈ Icc 0 (d (c a) (c b)) ∧ d (c s) (line t) ≤ D) ∧
          (∀ t : ℝ, t ∈ Icc 0 (d (c a) (c b)) →
            ∃ s : ℝ, s ∈ Icc a b ∧ d (line t) (c s) ≤ D)) →
      ∃ a b : circle, a ≠ b ∧
        Tendsto (fun t : ℝ ↦ (c t).val) atBot (𝓝 a.val) ∧
        Tendsto (fun t : ℝ ↦ (c t).val) atTop (𝓝 b.val) ∧
        (∃ line : C(ℝ, disk), (∀ s t : ℝ, d (line s) (line t) = |t - s|) ∧
          Tendsto (fun t : ℝ ↦ (line t).val) atBot (𝓝 a.val) ∧
          Tendsto (fun t : ℝ ↦ (line t).val) atTop (𝓝 b.val) ∧
          (∀ s : ℝ, ∃ t : ℝ, d (c s) (line t) ≤ D) ∧
          (∀ t : ℝ, ∃ s : ℝ, d (line t) (c s) ≤ D)) ∧
        ∀ ε : ℝ, ε = 1 ∨ ε = -1 →
          ∃ l : C(ray, disk), l ⟨0, le_rfl⟩ = c 0 ∧
            (∀ s t : ray, d (l s) (l t) = |t.val - s.val|) ∧
            Tendsto (fun t : ray ↦ (l t).val) atTop (𝓝 (if ε = 1 then b.val else a.val)) ∧
            (∀ s : ray, ∃ t : ray, d (c (ε * s.val)) (l t) ≤ D) ∧
            (∀ t : ray, ∃ s : ray, d (l t) (c (ε * s.val)) ≤ D) :=
  Provider.trackLimits

end GrassmannianYangyang
