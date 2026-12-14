module

public import Mathlib.Analysis.Analytic.Basic
public import Mathlib.Analysis.Complex.Basic
import GrassmannianYangyang.Provider.Paper.ZeroGerm

@[expose] public noncomputable section

open Filter
open scoped Topology
namespace GrassmannianYangyang
local notation "Plane" => ℝ × ℝ

/-- GE-S3-factor. Complex-valued real analytic identity on the straightened graph. -/
theorem zeroGerm
    (f : Plane → ℂ) (ha : AnalyticAt ℝ f 0) (hz : ∀ᶠ x in 𝓝 (0:ℝ), f (x,0) = 0)
    (hx : ∃ᶠ x in 𝓝[≠] (0:ℝ), (x,0) ∈ closure {p : Plane | p.2 ≠ 0 ∧ f p = 0}) :
    ∀ᶠ p in 𝓝 (0:Plane), f p = 0 :=
  Provider.zeroGerm f ha hz hx

end GrassmannianYangyang
