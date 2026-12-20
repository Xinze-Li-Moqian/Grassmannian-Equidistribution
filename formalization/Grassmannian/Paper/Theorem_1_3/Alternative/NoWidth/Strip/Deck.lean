module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Chart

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

/-- Equal values on the same layer stay equal under simultaneous small
translations in both strip coordinates. -/
theorem shifted_equal {t t' s s' c : ℝ} (hx : (s,c) ∈ box D.r) (hy : (s',c) ∈ box D.r)
    (he : D.d.strip c t s = D.d.strip c t' s') :
    ∀ᶠ b in 𝓝 (0:ℝ), ∀ a, D.d.strip c (t+a) (s+b) = D.d.strip c (t'+a) (s'+b) := by
  have he' : g.flow (t - t') (D.d.σ (s,c)) = D.d.σ (s',c) := by
    unfold Disk.strip at he
    rw [sub_eq_neg_add, g.flow.map_add, he, ← g.flow.map_add,
      neg_add_cancel, Flow.map_zero_apply]
  have ht : Tendsto (fun b => s+b) (𝓝 0) (𝓝 s) := by
    simpa using (tendsto_const_nhds (x := s)).add
      (show Tendsto (fun b : ℝ => b) (𝓝 0) (𝓝 0) from tendsto_id)
  filter_upwards [ht.eventually (D.panel.translation hx hy he')] with b hb
  intro a
  simp only [add_sub_cancel_left] at hb
  unfold Disk.strip
  rw [show t+a = (t'+a)+(t-t') by ring, g.flow.map_add, hb]

theorem angular (i : ℝ) (hi : |i| < D.δ) (x : Phase) :
    ∀ᶠ a in 𝓝 (0:P), D.F (x+wrap a,i) =
      D.d.strip (D.κ i) ((D.lin (rep x,i)).1 + (D.lin (a,i)).1)
        ((D.lin (rep x,i)).2.1 + (D.lin (a,i)).2.1) := by
  have ht : Tendsto (fun a : P => (a,(0:ℝ))) (𝓝 0) (𝓝 0) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  filter_upwards [ht.eventually (D.germ x i hi)] with a ha
  simp only [Function.comp_apply, shift, realMap, Prod.fst_add, Prod.snd_add, lin, add_zero] at ha
  rw [ha]
  unfold Disk.strip
  simp only [lin]
  simp only [add_mul]
  congr 1
  · ring
  · congr 2
    ring

theorem deck_germ (i : ℝ) (hi : |i| < D.δ) {x y : Phase}
    (he : D.F (x,i) = D.F (y,i)) :
    ∀ᶠ a in 𝓝 (0:P), D.F (x+wrap a,i) = D.F (y+wrap a,i) := by
  rw [D.rep_eq x i hi, D.rep_eq y i hi] at he
  have hm := D.shifted_equal (t := (D.lin (rep x,i)).1) (t' := (D.lin (rep y,i)).1)
    (c := D.κ i) (s := (D.lin (rep x,i)).2.1) (s' := (D.lin (rep y,i)).2.1)
    (D.rep_in x i hi) (D.rep_in y i hi) he
  have ht : Tendsto (fun a : P => (D.lin (a,i)).2.1) (𝓝 0) (𝓝 0) := by
    have hc : Continuous (fun a : P => (D.lin (a,i)).2.1) :=
      by simp only [lin]; fun_prop
    simpa [lin] using hc.tendsto 0
  filter_upwards [D.angular i hi x, D.angular i hi y, ht.eventually hm] with a ha hb hc
  rw [ha,hb,hc]

/-- Every equality propagates to all angular translates. This argument uses
contact transition maps and avoids a density theorem for rotations. -/
theorem deck (i : ℝ) (hi : |i| < D.δ) (x y : Phase)
    (he : D.F (x,i) = D.F (y,i)) (a : Phase) :
    D.F (x+a,i) = D.F (y+a,i) := by
  have hp : wrap 0 = 0 := by ext <;> simp [wrap]
  let A (t : ℝ) := t • rep a
  let f (x : Phase) (t : ℝ) := D.F (x+wrap (A t),i)
  have ht (t) : Tendsto (fun s => A s - A t) (𝓝 t) (𝓝 0) := by
    have hA : Continuous A := continuous_id.smul continuous_const
    simpa using (hA.tendsto t).sub (tendsto_const_nhds (x := A t))
  have e (z : Phase) (s t : ℝ) :
      z+wrap (A s) = z+wrap (A t)+wrap (A s - A t) := by
    rw [add_assoc, ← wrap_sum, add_sub_cancel]
  have hc (z : Phase) (t : ℝ) (_ : t ∈ (univ : Set ℝ)) : ContinuousAt (f z) t := by
    have hl := (D.smooth_coordinates (z + wrap (A t)) i hi).1.cont
    have hh : Tendsto (fun s => (A s - A t,(0:ℝ))) (𝓝 t) (𝓝 (0:Space)) :=
      (ht t).prodMk_nhds tendsto_const_nhds
    have hf := hl.tendsto.comp hh
    have heq : (D.F ∘ shift (z + wrap (A t)) i) ∘ (fun s => (A s - A t,(0:ℝ))) = f z := by
      funext s
      simp only [Function.comp_apply,shift,f,add_zero,← e]
    rw [heq] at hf
    simpa [ContinuousAt, f, shift, hp] using hf
  have hg (t : ℝ) (_ : t ∈ (univ : Set ℝ)) (he' : f x t = f y t) :
      f x =ᶠ[𝓝 t] f y := by
    filter_upwards [(ht t).eventually (D.deck_germ i hi he')] with s hs
    exact (by simpa only [f,← e] using hs)
  have h₀ : f x 0 = f y 0 := by simpa [f,A,hp] using he
  have h₁ := propagate_overlap isOpen_univ isPreconnected_univ (hc x) (hc y) hg
    (mem_univ 0) h₀ (mem_univ 1)
  simpa [f,A,wrap_rep] using h₁

end Strip
end Grassmannian.NoWidth
