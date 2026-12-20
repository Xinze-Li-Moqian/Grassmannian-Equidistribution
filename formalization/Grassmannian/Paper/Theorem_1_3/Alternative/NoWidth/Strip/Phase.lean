module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Recurrence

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

/-- One representative per phase. No continuity of this choice is used. -/
def rep (x : Phase) : P :=
  ((AddCircle.equivIco (1:ℝ) 0 x.1).val, (AddCircle.equivIco (1:ℝ) 0 x.2).val)

theorem wrap_rep (x : Phase) : wrap (rep x) = x :=
  Prod.ext AddCircle.coe_equivIco AddCircle.coe_equivIco

theorem rep_wrap (x : P) : rep (wrap x) = (Int.fract x.1, Int.fract x.2) := by
  have ht (s : ℝ) : (AddCircle.equivIco (1:ℝ) 0 s).val = Int.fract s := by
    simp
  exact Prod.ext (ht _) (ht _)

theorem wrap_sum (x y : P) : wrap (x+y) = wrap x + wrap y :=
  Prod.ext (AddCircle.coe_add (1:ℝ) _ _) (AddCircle.coe_add (1:ℝ) _ _)

def F (z : Phase × ℝ) : g.Sphere :=
  let c := D.κ z.2
  let w := rep z.1
  band (D.d.strip c) (D.p c) (D.q c) (D.u c) (D.v c) w.1 w.2

theorem of_wrap (x : P) (i : ℝ) :
    D.F (wrap x,i) =
    band (D.d.strip (D.κ i)) (D.p (D.κ i)) (D.q (D.κ i)) (D.u (D.κ i)) (D.v (D.κ i)) x.1 x.2 := by
  simp only [F, rep_wrap, band, Int.fract_fract]

def speed : P := (D.period⁻¹, D.slope / D.period)

theorem move (i : ℝ) (hi : |i| < D.δ) (t : ℝ) (x : Phase) :
    g.flow t (D.F (x,i)) = D.F (x + wrap (t • D.speed), i) := by
  have h := D.params.layer i hi
  have e : x + wrap (t • D.speed) = wrap (rep x + t • D.speed) := by
    rw [wrap_sum, wrap_rep]
  rw [e, D.of_wrap]
  exact (band_flow (D.grid.first _ h) (D.grid.second _ h) (D.grid.small _ h) (fun a => g.flow a)
    (fun a b u _ => D.d.strip_flow _ a b u) (D.params.time i hi) (D.params.transverse i hi)
    (rep x).1 (rep x).2 t).symm

/-- Linear coordinates on each layer, expressed in the full-time strip. -/
def lin (z : Space) : ℝ × P :=
  let c := D.κ z.2
  (z.1.1 * D.p c + z.1.2 * D.q c, z.1.1 * D.u c + z.1.2 * D.v c, c)

def realMap (z : Space) := g.flow (D.lin z).1 (D.d.σ (D.lin z).2)

theorem lin_smooth (z : Space) (hi : |z.2| < D.δ) : ContDiffAt ℝ ∞ D.lin z := by
  have h := D.params.layer _ hi
  have hk : ContDiffAt ℝ ∞ (fun z : Space => D.κ z.2) z :=
    (D.params.smooth _ hi).comp z contDiffAt_snd
  have h₁ : ContDiffAt ℝ ∞ (fun z : Space => z.1.1) z := contDiffAt_fst.fst
  have h₂ : ContDiffAt ℝ ∞ (fun z : Space => z.1.2) z := contDiffAt_fst.snd
  exact ((h₁.mul ((D.grid.sp _ h).comp z hk)).add
    (h₂.mul ((D.grid.sq _ h).comp z hk))).prodMk
      (((h₁.mul ((D.grid.su _ h).comp z hk)).add
        (h₂.mul ((D.grid.sv _ h).comp z hk))).prodMk hk)

theorem rep_in (x : Phase) (i : ℝ) (hi : |i| < D.δ) :
    (D.lin (rep x,i)).2 ∈ box D.r := by
  have h := D.params.layer _ hi
  refine ⟨?_, (abs_lt.mpr h).trans_le D.ar⟩
  have hrep : (Int.fract (rep x).1, Int.fract (rep x).2) = rep x := by
    rw [← rep_wrap, wrap_rep]
  have hf := fraction_small (D.grid.small _ h) (rep x).1 (rep x).2
  rw [show Int.fract (rep x).1 = _ from congrArg Prod.fst hrep,
    show Int.fract (rep x).2 = _ from congrArg Prod.snd hrep] at hf
  exact hf

theorem local_lift (z : Space) (hi : |z.2| < D.δ) (hs : (D.lin z).2 ∈ box D.r) :
    D.F (wrap z.1,z.2) = D.realMap z := by
  have h := D.params.layer _ hi
  rw [D.of_wrap]
  exact band_eq (D.grid.first _ h) (D.grid.second _ h) (D.grid.small _ h) hs.1

theorem rep_eq (x : Phase) (i : ℝ) (hi : |i| < D.δ) :
    D.F (x,i) = D.realMap (rep x,i) := by
  simpa only [wrap_rep] using D.local_lift (rep x,i) hi (D.rep_in x i hi)

/-- Local smooth lifts across every seam of the chosen fundamental domain. -/
theorem germ (x : Phase) (i : ℝ) (hi : |i| < D.δ) :
    D.F ∘ shift x i =ᶠ[𝓝 (0:Space)] (fun w => D.realMap ((rep x,i)+w)) := by
  have ht : Tendsto (fun w : Space => (rep x,i) + w) (𝓝 0) (𝓝 (rep x,i)) := by
    simpa using (tendsto_const_nhds (x := (rep x,i))).add
      (show Tendsto (fun w : Space => w) (𝓝 0) (𝓝 0) from tendsto_id)
  have he : ∀ᶠ z : Space in 𝓝 (rep x,i), |z.2| < D.δ ∧ (D.lin z).2 ∈ box D.r :=
    (continuous_snd.abs.continuousAt.eventually (gt_mem_nhds hi)).and
      ((D.lin_smooth _ hi).continuousAt.snd.eventually ((open_box _).eventually_mem (D.rep_in x i hi)))
  filter_upwards [ht.eventually he] with w hw
  simpa only [Function.comp_apply, shift, Prod.fst_add, Prod.snd_add, wrap_sum, wrap_rep] using
    D.local_lift ((rep x,i)+w) hw.1 hw.2

theorem inK [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] (x : Phase) :
    g.conjugateDirection (D.F (x,0)) := by
  have h : |(0 : ℝ)| < D.δ := by simpa using D.params.pos
  rw [D.rep_eq x _ h]
  exact D.panel.conjugate (D.rep_in x _ h) _

end Strip
end Grassmannian.NoWidth
