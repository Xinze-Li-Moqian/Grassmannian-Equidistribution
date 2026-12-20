module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Inverse
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Coordinates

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

theorem smooth_coordinates (x : Phase) (i : ℝ) (hi : |i| < D.δ) :
    Coordinates g (D.F ∘ shift x i) 0 := by
  let z := (rep x,i)
  have hD := (D.panel.good _ (D.rep_in x i hi)).coordinates (D.lin z).1
  have hl : ∀ᶠ w in 𝓝 z, D.invLin (D.lin w) = w := by
    have he : ∀ᶠ w : Space in 𝓝 z, |w.2| < D.δ :=
      continuous_snd.abs.continuousAt.eventually (gt_mem_nhds hi)
    exact he.mono fun w hw => D.inv_lin w hw
  have hm : Coordinates g D.realMap z :=
    hD.change (h := D.lin) (k := D.invLin) (x := z) (D.lin_smooth z hi)
      (D.invLin_smooth _ (D.params.layer _ hi)) hl (D.lin_inv z hi)
  let h : Space → Space := fun w => z+w
  let k : Space → Space := fun w => w-z
  have hh : Coordinates g D.realMap (h 0) := by simpa only [h,add_zero] using hm
  have hh' : ContDiffAt ℝ ∞ h 0 := contDiffAt_const.add contDiffAt_id
  have hk : ContDiffAt ℝ ∞ k (h 0) := contDiffAt_id.sub contDiffAt_const
  exact (hh.change hh' hk (Eventually.of_forall fun w => by simp [h,k])
      (Eventually.of_forall fun w => by simp [h,k])).congr (D.germ x i hi)

theorem chart (i : ℝ) (hi : |i| < D.δ) (x : Phase) :
    LocalChart g (D.F ∘ shift x i) :=
  D.smooth_coordinates x i hi

end Strip
end Grassmannian.NoWidth
