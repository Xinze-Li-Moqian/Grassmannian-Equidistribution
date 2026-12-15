module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
import Mathlib.Tactic.Linarith

/-!
# Four-point characterization of Gromov hyperbolicity

The equivalence follows `Gromov_hyperbolic_subsetI2` and `hyperb_ineq` in
Sébastien Gouëzel's AFP development, which contains `Morse_Gromov_Theorem`.
The normalization is used in the quantitative Morse lemma of Gouëzel–Shchur,
arXiv:1810.04579.
-/

public section

open GrassmannianYangyang.Hyperbolic (ProductBound)

namespace GrassmannianYangyang.Library.Hyperbolic

/-- A Gromov product bound with parameter `δ` is equivalent to the four-point
distance inequality with additive term `2 * δ`. -/
theorem productBound_iff_fourPoint {X : Type*} [MetricSpace X] (δ : ℝ)
    (hδ : 0 ≤ δ) :
    ProductBound X δ ↔ ∀ x y z w : X,
      dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2 * δ := by
  have pointwise (x y z w : X) :
      min (Metric.gromovProduct w x y) (Metric.gromovProduct w y z) - δ ≤
          Metric.gromovProduct w x z ↔
        dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2 * δ := by
    rw [sub_le_iff_le_add, min_le_iff, ← max_add_add_right, le_max_iff]
    simp only [Metric.gromovProduct_eq, dist_comm w x, dist_comm w y, dist_comm w z]
    exact or_congr (by constructor <;> intro h <;> linarith only [h])
      (by constructor <;> intro h <;> linarith only [h])
  exact ⟨fun h x y z w => (pointwise x y z w).mp (h.2 x y z w),
    fun h => ⟨hδ, fun x y z w => (pointwise x y z w).mpr (h x y z w)⟩⟩

end GrassmannianYangyang.Library.Hyperbolic
