module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
import GrassmannianYangyang.Provider.Paper.Displacement

@[expose] public noncomputable section

open Set
namespace GrassmannianYangyang

/-- GE-S5-displacement. All positive powers and the asymptotic bound. -/
theorem displacement
    {Y : Type*} [MetricSpace Y] (d : Y ≃ᵢ Y) (x y : Y) (T L : ℝ)
    (hx : ∀ n : ℕ, dist x (d^[n] x) = n*T) (hy : dist y (d y) ≤ L) :
    (∀ n : ℕ, n*T ≤ 2*dist x y + n*L) ∧ T ≤ L :=
  GrassmannianYangyang.Provider.displacement d x y T L hx hy

end GrassmannianYangyang
