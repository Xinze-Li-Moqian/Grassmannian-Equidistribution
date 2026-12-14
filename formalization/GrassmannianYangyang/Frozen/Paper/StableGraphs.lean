module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianEquidistribution.Dynamics.Flow.Saddle
import GrassmannianYangyang.Provider.Paper.StableGraphs

@[expose] public noncomputable section

open Set Filter GrassmannianEquidistribution
open scoped Topology ContDiff
namespace GrassmannianYangyang
local notation "Plane" => ℝ × ℝ

/-- C¹ continuity of stable graphs for recentered planar saddles in a fixed eigenbasis.
The nearby derivatives need not be diagonal. Both squares use the product max norm.
The same statement applies to the inverse in coordinates with the two axes exchanged. -/
theorem stableGraphs
    (F : Plane → Plane) (G : ℕ → Plane → Plane) (hF : F 0 = 0) (hG : ∀ n : ℕ, G n 0 = 0)
    (hd : DiagonalSaddle F) (U : Set Plane) (hu : U ∈ 𝓝 0)
    (hf : ContDiffOn ℝ 1 F U) (hg : ∀ n : ℕ, ContDiffOn ℝ 1 (G n) U)
    (hc : TendstoUniformlyOn G F atTop U)
    (hc' : TendstoUniformlyOn (fun n ↦ fderiv ℝ (G n)) (fderiv ℝ F) atTop U) :
    ∃ R r : ℝ, 0 < r ∧ r < R ∧ ∃ (a : ℕ → ℝ → ℝ) (b : ℝ → ℝ),
      ContDiffOn ℝ 1 b (Ioo (-r) r) ∧ (∀ n : ℕ, ContDiffOn ℝ 1 (a n) (Ioo (-r) r)) ∧
      TendstoUniformlyOn a b atTop (Ioo (-r) r) ∧
      TendstoUniformlyOn (fun n ↦ fderiv ℝ (a n)) (fderiv ℝ b) atTop (Ioo (-r) r) ∧
      (∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable F R ↔ p.2 = b p.1)) ∧
      ∀ᶠ n in atTop, ∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable (G n) R ↔ p.2 = a n p.1) :=
  Provider.stableGraphs F G hF hG hd U hu hf hg hc hc'

end GrassmannianYangyang
