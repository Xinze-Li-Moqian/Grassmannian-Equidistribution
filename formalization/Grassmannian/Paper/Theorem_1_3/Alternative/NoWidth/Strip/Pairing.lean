module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Chart
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Action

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

def clock (z w : Space) : ℝ := (D.lin (z+w)).1
def location (z w : Space) : P := (D.lin (z+w)).2

theorem lin_translate (z : Space) (hi : |z.2| < D.δ) :
    ContDiffAt ℝ ∞ (D.clock z) 0 ∧ ContDiffAt ℝ ∞ (D.location z) 0 := by
  have hc : ContDiffAt ℝ ∞ (fun w : Space => z+w) 0 := contDiffAt_const.add contDiffAt_id
  have he : ContDiffAt ℝ ∞ D.lin (z+0) := by rw [add_zero]; exact D.lin_smooth _ hi
  exact ⟨(he.comp _ hc).fst,(he.comp _ hc).snd⟩

/-- The derivative in the layer variable cancels because the transverse
translations are precisely the negatives of the derivatives of the times. -/
theorem cancellation (z : Space) (hi : |z.2| < D.δ) (u : Space) :
    fderiv ℝ (D.clock z) 0 u + (D.location z 0).1 * (fderiv ℝ (D.location z) 0 u).2 =
      D.p (D.κ z.2) * u.1.1 + D.q (D.κ z.2) * u.1.2 := by
  obtain ⟨ha,hU⟩ := D.lin_translate z hi
  have hline : HasDerivAt (fun t : ℝ => t • u) u 0 := by
    simpa using (hasDerivAt_id' (0:ℝ)).smul_const u
  have hT := (ha.differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt_of_eq
    0 hline (by simp)
  have hV := (hU.differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt_of_eq
    0 hline (by simp)
  have hC := (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt 0 hV
  have hxy (x v : ℝ) : HasDerivAt (fun t : ℝ => x+t*v) v 0 := by
    simpa using ((hasDerivAt_id' (0:ℝ)).mul_const v).const_add x
  let dc := deriv D.κ z.2 * u.2
  let K (t : ℝ) := D.κ (z.2+t*u.2)
  have hk : HasDerivAt K dc 0 :=
    ((D.params.smooth _ hi).differentiableAt (by simp)).hasDerivAt.comp_of_eq 0
      (hxy z.2 u.2) (by simp)
  have h₁ : (fderiv ℝ (D.location z) 0 u).2 = dc := hC.unique hk
  have h := D.params.layer _ hi
  have hp := (D.grid.dp _ h).comp_of_eq 0 hk (by simp [K])
  have hq := (D.grid.dq _ h).comp_of_eq 0 hk (by simp [K])
  have h₂ := hT.unique (((hxy z.1.1 u.1.1).mul hp).add ((hxy z.1.2 u.1.2).mul hq))
  rw [h₂,h₁]
  simp only [location,lin,add_zero,Function.comp_apply,K,zero_mul,zero_smul]
  ring

def first : Space →L[ℝ] ℝ :=
  (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ P ℝ)

def second : Space →L[ℝ] ℝ :=
  (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ P ℝ)

def A : Space →L[ℝ] ℝ := D.p 0 • first + D.q 0 • second

def C : Space →L[ℝ] ℝ := (-D.slope) • first + second

theorem pairing (i : ℝ) (hi : |i| < D.δ) (x : Phase) (w : ℝ → Space)
    (h₀ : w 0 = 0) (u : Space) (hw : HasDerivAt w u 0) :
    action g (D.F ∘ shift x i ∘ w) = D.A u + i * D.C u := by
  let z := (rep x,i)
  have hd : Good D.d (D.location z 0) := by
    rw [location,add_zero]
    exact D.panel.good _ (D.rep_in x i hi)
  obtain ⟨ha,hU⟩ := D.lin_translate z hi
  change action g ((D.F ∘ shift x i) ∘ w) = _
  rw [action_lift (D.smooth_coordinates x i hi).1 hd ha hU (D.germ x i hi) h₀ hw,
    D.cancellation z hi]
  change D.p (D.κ i) * u.1.1 + D.q (D.κ i) * u.1.2 =
    (D.p 0 * u.1.1 + D.q 0 * u.1.2) + i * ((-D.slope) * u.1.1 + u.1.2)
  rw [D.params.fst i hi,D.params.snd i hi]
  ring

end Strip
end Grassmannian.NoWidth
