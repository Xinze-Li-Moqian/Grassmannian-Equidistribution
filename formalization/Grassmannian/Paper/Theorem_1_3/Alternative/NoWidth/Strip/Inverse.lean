module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Phase

@[expose] public noncomputable section
open Bundle Filter MeasureTheory Module Set TopologicalSpace TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth
open Grassmannian.Surfaces.Dynamics

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  {g : SmoothMetric B M}

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "P" => Plane

open Grassmannian.Surfaces.TorusBand

namespace Strip
variable (D : Strip g)

/-- Invert the period matrix on each layer, then read off the action variable. -/
def invLin (w : ℝ × P) : Space :=
  let c := w.2.2
  let Δ := D.p c * D.v c - D.q c * D.u c
  (((w.1 * D.v c - w.2.1 * D.q c) / Δ, (w.2.1 * D.p c - w.1 * D.u c) / Δ),
    D.q c - D.q 0)

theorem invLin_smooth (w : ℝ × P) (hc : w.2.2 ∈ Ioo (-D.a) D.a) :
    ContDiffAt ℝ ∞ D.invLin w := by
  have h₁ : ContDiffAt ℝ ∞ (fun w : ℝ × P => w.1) w := contDiffAt_fst
  have h₂ : ContDiffAt ℝ ∞ (fun w : ℝ × P => w.2.1) w := contDiffAt_snd.fst
  have h₃ : ContDiffAt ℝ ∞ (fun w : ℝ × P => w.2.2) w := contDiffAt_snd.snd
  have hp := (D.grid.sp _ hc).comp w h₃
  have hq := (D.grid.sq _ hc).comp w h₃
  have hu := (D.grid.su _ hc).comp w h₃
  have hv := (D.grid.sv _ hc).comp w h₃
  have hΔ := (hp.mul hv).sub (hq.mul hu)
  have hne := D.grid.independent _ hc
  exact ((((h₁.mul hv).sub (h₂.mul hq)).div hΔ hne).prodMk
    (((h₂.mul hp).sub (h₁.mul hu)).div hΔ hne)).prodMk (hq.sub contDiffAt_const)

theorem inv_lin (z : Space) (hi : |z.2| < D.δ) : D.invLin (D.lin z) = z := by
  have hne := D.grid.independent _ (D.params.layer _ hi)
  apply Prod.ext
  · apply Prod.ext
    · dsimp only [invLin, lin]
      rw [div_eq_iff hne]
      ring
    · dsimp only [invLin, lin]
      rw [div_eq_iff hne]
      ring
  · dsimp only [invLin, lin]
    rw [D.params.snd _ hi]
    ring

theorem lin_inv (z : Space) (hi : |z.2| < D.δ) :
    ∀ᶠ w in 𝓝 (D.lin z), D.lin (D.invLin w) = w := by
  have ht : Tendsto (fun w : ℝ × P => w.2.2) (𝓝 (D.lin z)) (𝓝 (D.κ z.2)) :=
    continuous_snd.snd.tendsto _
  filter_upwards [ht.eventually (D.params.left _ hi),
    ht.eventually (isOpen_Ioo.eventually_mem (D.params.layer _ hi))] with w hw hc
  have hne := D.grid.independent _ hc
  apply Prod.ext
  · dsimp only [invLin, lin]
    rw [hw]
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hne]
    ring
  · apply Prod.ext
    · dsimp only [invLin, lin]
      rw [hw]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hne]
      ring
    · exact hw

end Strip
end Grassmannian.NoWidth
