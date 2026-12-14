module

public import GrassmannianYangyang.Frozen.Paper.KupkaSmale

@[expose] public noncomputable section

open Filter Set
open scoped ContDiff Topology
namespace GrassmannianYangyang
local notation "Plane" => ℝ × ℝ

/-- GE-S3-cross. Persistence in a section avoiding the continued orbit. -/
theorem persistentCrossing
    (a b : ℕ → ℝ → Plane) (f h : ℝ → Plane) (r : ℝ) (hr : 0 < r)
    (ha : ContDiffOn ℝ 1 f (Ioo (-r) r) ∧
      (∀ n : ℕ, ContDiffOn ℝ 1 (a n) (Ioo (-r) r)) ∧
      TendstoUniformlyOn a f atTop (Ioo (-r) r) ∧
      TendstoUniformlyOn (fun n ↦ fderiv ℝ (a n)) (fderiv ℝ f) atTop (Ioo (-r) r))
    (hb : ContDiffOn ℝ 1 h (Ioo (-r) r) ∧
      (∀ n : ℕ, ContDiffOn ℝ 1 (b n) (Ioo (-r) r)) ∧
      TendstoUniformlyOn b h atTop (Ioo (-r) r) ∧
      TendstoUniformlyOn (fun n ↦ fderiv ℝ (b n)) (fderiv ℝ h) atTop (Ioo (-r) r))
    (he : f 0 = h 0) (hd : (fderiv ℝ (fun p : Plane ↦ f p.1 - h p.2) 0).det ≠ 0)
    (U : Set Plane) (hu : U ∈ 𝓝 (f 0)) :
    ∀ᶠ n in atTop, ∃ x y : ℝ, x ∈ Ioo (-r) r ∧ y ∈ Ioo (-r) r ∧
       a n x = b n y ∧ a n x ∈ U ∧
      (fderiv ℝ (fun p : Plane ↦ a n p.1 - b n p.2) (x,y)).det ≠ 0 := by sorry

end GrassmannianYangyang
