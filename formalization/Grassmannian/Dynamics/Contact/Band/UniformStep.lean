module

public import Grassmannian.Dynamics.Contact.Band.LocalStep
public import Grassmannian.Analysis.Calculus.StepDerivative
public import Mathlib.Topology.UniformSpace.UniformConvergence

/-! The lifted time-one step admits an expansion uniform on compact subbands. -/
@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

namespace Band

variable {g : SmoothMetric B M} (b : Band g) (P : ℝ → g.Sphere → g.Sphere)

def field (s : ℝ) (p : Phase × ℝ) : Space :=
  if s = 0 then deriv (fun t ↦ b.liftStep P t p) 0
  else s⁻¹ • (b.liftStep P s p - b.liftStep P 0 p)

theorem lift_derivative (hP : b.RegularStep P) {i : ℝ} (hi : |i| < b.r) (x : Phase) :
    HasDerivAt (fun s ↦ b.liftStep P s (x,i)) (b.field P 0 (x,i)) 0 := by
  have h := (b.local_step P hP hi x).1
  have hd := partial_hasDeriv (u := (0:Space))
    (F := fun q : ℝ × Space ↦ b.liftStep P q.1 (shift x i q.2))
    (h.differentiableAt one_ne_zero)
  simp only [shift_zero] at hd
  simp only [field,↓reduceIte,hd.deriv]
  exact hd

theorem joint_cont (hP : b.RegularStep P) {i : ℝ} (hi : |i| < b.r) (x : Phase) :
    ContinuousAt (fun q : ℝ × Phase × ℝ ↦ b.field P q.1 q.2) (0,x,i) := by
  have hh := (difference_cont (b.local_step P hP hi x).1).tendsto
  change map _ (𝓝 (0,(x,i))) ≤ _
  rw [← joint_shift,map_map]
  let A := fun q : ℝ × Space ↦ b.liftStep P q.1 (shift x i q.2)
  have he : difference A 0 = b.field P 0 (x,i) := by
    change b.field P 0 (shift x i 0) = _
    rw [shift_zero]
  change Tendsto (difference A) (𝓝 0) (𝓝 (b.field P 0 (x,i)))
  rw [← he]
  exact hh

theorem exact_step (hP : b.RegularStep P) {i : ℝ} (hi : |i| < b.r) (x : Phase) :
    ∀ᶠ q : ℝ × Phase × ℝ in 𝓝 (0,x,i), b.F (b.tick q.2 (q.1 • b.field P q.1 q.2)) =
      P q.1 (b.F q.2) := by
  have hm : ∀ᶠ q : ℝ × Phase × ℝ in 𝓝 (0,x,i), |q.2.2| < b.r :=
    (continuous_snd.snd.tendsto ((0:ℝ),x,i)).abs.eventually (gt_mem_nhds hi)
  filter_upwards [(b.local_step P hP hi x).2,hm] with q hq hq'
  have h0 := b.zero_step P hP hq' q.2.1
  rw [← hq]
  congr 2
  rw [field]
  split
  · rename_i he
    rw [he,zero_smul]
    exact h0.symm
  · rw [smul_inv_smul₀ ‹_›,h0,sub_zero]

theorem uniform_step (hP : b.RegularStep P) {U : Set (Phase × ℝ)}
    (hc : IsCompact U) (hu : ∀ p ∈ U, |p.2| < b.r) :
    ContinuousOn (b.field P 0) U ∧
    TendstoUniformlyOn (b.field P) (b.field P 0) (𝓝[>] 0) U ∧
    ∀ᶠ s in 𝓝[>] (0:ℝ), ∀ p ∈ U,
      b.F (b.tick p (s • b.field P s p)) = P s (b.F p) := by
  have h0 (p) (hp : p ∈ U) : ContinuousAt (b.field P 0) p :=
    (b.joint_cont P hP (hu p hp) p.1).comp (f := fun a ↦ ((0:ℝ),a))
      (continuousAt_const.prodMk continuousAt_id)
  refine ⟨fun p hp ↦ (h0 p hp).continuousWithinAt,?_,?_⟩
  · rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    apply Eventually.filter_mono nhdsWithin_le_nhds
    apply compact_uniform hc (p := fun p s ↦ dist (b.field P 0 p) (b.field P s p) < ε)
    intro p hp
    have h1 := (h0 p hp).tendsto.comp (continuous_fst.tendsto (p,(0:ℝ)))
    have h2 := (b.joint_cont P hP (hu p hp) p.1).tendsto.comp
      (continuous_swap.tendsto (p,(0:ℝ)))
    exact (h1.dist h2).eventually (gt_mem_nhds (by simpa using hε))
  · apply Eventually.filter_mono nhdsWithin_le_nhds
    apply compact_uniform hc (p := fun p s ↦ b.F (b.tick p (s • b.field P s p)) = P s (b.F p))
    intro p hp
    exact (continuous_swap.tendsto (p,(0:ℝ))).eventually (b.exact_step P hP (hu p hp) p.1)

end Band
end Grassmannian.NoWidth
