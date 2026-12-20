module

public import Grassmannian.Dynamics.Contact.Band.UniformStep
public import Grassmannian.Dynamics.Flow.DiscreteDrift
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.PairLimits

/-! Control all intermediate points, then pass to the common-translation
limit at fixed slow time. -/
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

open DiscreteDrift

namespace Band

variable {g : SmoothMetric B M} (b : Band g)

def region : Set (Phase × ℝ) := univ ×ˢ Icc (-(b.r/2)) (b.r/2)

def levels : Set ℝ := Icc (-(b.r/4)) (b.r/4)

theorem level_bound {i : ℝ} (hi : i ∈ b.levels) : |i| ≤ b.r/4 := abs_le.mpr hi

theorem level_lt {i : ℝ} (hi : i ∈ b.levels) : |i| < b.r :=
  (b.level_bound hi).trans_lt (by linarith [b.pos])

theorem outer_compact : IsCompact b.region := isCompact_univ.prod isCompact_Icc

theorem outer_inside (p : Phase × ℝ) (hp : p ∈ b.region) : |p.2| < b.r :=
  (abs_le.mpr hp.2).trans_lt (half_lt_self b.pos)

theorem interior_level (i : ℝ) (hi : i ∈ b.levels) (x : Phase) :
    b.region ∈ 𝓝 (x,i) := by
  have h := b.level_bound hi
  have h' : |i| < b.r/2 := by linarith [b.pos]
  rw [nhds_prod_eq]
  exact prod_mem_prod univ_mem (Icc_mem_nhds (abs_lt.mp h').1 (abs_lt.mp h').2)

private theorem tick_next (x : Phase) (i : ℝ) (k : ℕ) (d e : Space) :
    b.tick (DiscreteDrift.move i (translate b.v k x) d) e =
      DiscreteDrift.move i (translate b.v (↑(k+1:ℕ)) x) (d+e) := by
  change shift ((shift (translate b.v k x) i d).1+wrap b.v) (shift (translate b.v k x) i d).2 e =
    shift (x + wrap ((↑(k+1:ℕ) : ℝ) • b.v)) i (d+e)
  rw [shift_add,Nat.cast_succ,add_smul,one_smul,wrap_add,← add_assoc]
  rfl

set_option maxHeartbeats 800000 in
theorem iterate_bound (φ : Flow ℝ g.Sphere) (s : ℝ) (V : ℝ → Phase × ℝ → Space)
    {K : ℝ} (hK : 0 ≤ K)
    (hstep : ∀ p ∈ b.region, ‖V s p‖ ≤ K ∧ b.F (b.tick p (s • V s p)) = φ 1 (b.F p))
    (hs : 0 ≤ s) {n : ℕ} (hm : (n : ℝ) * s * K ≤ b.r/4)
    {i : ℝ} (hi : i ∈ b.levels) (x : Phase) :
    let w := drift (fun k : ℕ ↦ translate b.v k)
      (fun a y d ↦ V a (DiscreteDrift.move i y d)) s x
    ∀ k, k ≤ n → ‖w k‖ ≤ (k : ℝ) * s * K ∧
      φ (k : ℝ) (b.F (x,i)) = b.F (DiscreteDrift.move i (translate b.v k x) (w k)) := by
  intro w k
  induction k with
  | zero =>
    intro _
    simp [w,drift,translate,cover, move_zero, φ.map_zero_apply,
      show ((0 : ℝ) : Circle) = 0 from rfl,Prod.mk_zero_zero]
  | succ k ih =>
    intro hk
    obtain ⟨hw,he⟩ := ih (Nat.le_of_succ_le hk)
    let p := DiscreteDrift.move i (translate b.v k x) (w k)
    have hw' : ‖w k‖ ≤ b.r/4 :=
      hw.trans ((mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
        (by exact_mod_cast Nat.le_of_succ_le hk : (k:ℝ) ≤ (n:ℝ)) hs) hK).trans hm)
    have hp : p ∈ b.region := by
      refine ⟨mem_univ _,abs_le.mp ?_⟩
      have hw'' : |(w k).2| ≤ b.r/4 := (norm_snd_le (w k)).trans hw'
      change |i + (w k).2| ≤ _
      exact (abs_add_le ..).trans (by linarith [b.level_bound hi])
    obtain ⟨hb,hm⟩ := hstep p hp
    have hrec : w (k+1) = w k + s • V s p := rfl
    rw [hrec,Nat.cast_succ]
    constructor
    · apply (norm_add_le _ _).trans
      rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg hs]
      linarith only [hw,mul_le_mul_of_nonneg_left hb hs]
    · rw [add_comm (k:ℝ),φ.map_add,he]
      change φ 1 (b.F p) = _
      rw [← hm]
      congr 1
      simpa only [Nat.cast_succ,add_comm (k:ℝ)] using! (b.tick_next x i k (w k) (s • V s p))

local notation "G" => SmoothMetric B M

def timeStep (g : G) (h : ℝ → G) (s : ℝ) := g.radialFlow (h s) 1

private theorem uniform_bound {U : Set (Phase × ℝ)} (hs : IsCompact U)
    {V : ℝ → Phase × ℝ → Space} (hc : ContinuousOn (V 0) U)
    (hu : TendstoUniformlyOn V (V 0) (𝓝[>] 0) U) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ s in 𝓝[>] (0:ℝ), ∀ p ∈ U, ‖V s p‖ ≤ K := by
  obtain ⟨K,hK⟩ := hs.exists_bound_of_continuousOn hc
  refine ⟨1 + max 0 K, by positivity, ?_⟩
  filter_upwards [Metric.tendstoUniformlyOn_iff.mp hu 1 one_pos] with s hs p hq
  have hd := hs p hq
  rw [dist_comm,dist_eq_norm] at hd
  exact (norm_le_norm_sub_add (V s p) (V 0 p)).trans
    (add_le_add hd.le ((hK p hq).trans (le_max_right _ _)))

theorem bounded_step (h : ℝ → G) (hp : b.RegularStep (timeStep g h)) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ s in 𝓝[>] (0:ℝ), ∀ p ∈ b.region,
      ‖b.field (timeStep g h) s p‖ ≤ K ∧
      b.F (b.tick p (s • b.field (timeStep g h) s p)) = g.radialFlow (h s) 1 (b.F p) := by
  obtain ⟨hc,hu,he⟩ := b.uniform_step (timeStep g h) hp b.outer_compact b.outer_inside
  obtain ⟨K,hK,hb⟩ := uniform_bound b.outer_compact hc hu
  refine ⟨K,hK,?_⟩
  filter_upwards [hb,he] with s hs hq p hmem
  exact ⟨hs p hmem,hq p hmem⟩

end Band
end Grassmannian.NoWidth
