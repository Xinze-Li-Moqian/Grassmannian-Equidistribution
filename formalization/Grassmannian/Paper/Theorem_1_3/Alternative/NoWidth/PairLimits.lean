module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Observation
public import Grassmannian.Dynamics.Contact.Band.SmallLifts

/-! Pair stability makes the discrepancy of two lifted displacements tend to zero. -/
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

variable {g : SmoothMetric B M} (b : Band g)
local notation "G" => SmoothMetric B M

theorem phase_limit {i : ℝ} {d : Space} (hi : |i + d.2| < b.r) (x : Phase)
    {a : Phase} {w : ℕ → Space} {u : ℕ → Phase} (hw : Tendsto w atTop (𝓝 d))
    (hu : Tendsto u atTop (𝓝 a)) {z : ℕ → g.Sphere}
    (he : ∀ᶠ n in atTop, z n = b.F (shift (x + u n) i (w n))) :
    Tendsto z atTop (𝓝 (b.F (shift (x+a) i d))) := by
  let v := fun n ↦ shift (x+u n) i (w n)
  have hv : Tendsto v atTop (𝓝 (shift (x+a) i d)) :=
    ((tendsto_const_nhds.add hu).add ((wrap_cont.tendsto _).comp hw.fst_nhds)).prodMk_nhds
      (tendsto_const_nhds.add hw.snd_nhds)
  exact ((b.cont hi _).tendsto.comp hv).congr' (he.mono fun _ h ↦ h.symm)

theorem pair_limit [SecondCountableTopology M] (hs : PairStable g)
    {i j : ℝ} (hi : |i| < b.r) (hj : |j| < b.r) (x y : Phase) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ (h : ℕ → G) (t : ℕ → ℝ) (u : ℕ → Phase) (d e : ℕ → Space),
      Tendsto h atTop (𝓝 g) →
      (∀ᶠ n in atTop, ‖d n‖ ≤ ε ∧
        g.radialFlow (h n) (t n) (b.F (x,i)) = b.F (shift (x+u n) i (d n))) →
      (∀ᶠ n in atTop, ‖e n‖ ≤ ε ∧
        g.radialFlow (h n) (t n) (b.F (y,j)) = b.F (shift (y+u n) j (e n))) →
      Tendsto (fun n ↦ d n - e n) atTop (𝓝 0) := by
  obtain ⟨δ,hδ,heq⟩ := b.equal_offsets hi hj x y
  let ε := min δ (min ((b.r - |i|)/2) ((b.r - |j|)/2))
  have hε : 0 < ε := lt_min hδ (lt_min (half_pos (sub_pos.mpr hi)) (half_pos (sub_pos.mpr hj)))
  have heδ : ε ≤ δ := min_le_left _ _
  have hεi : |i| + ε < b.r := by
    have h : ε ≤ (b.r-|i|)/2 := (min_le_right _ _).trans (min_le_left _ _)
    linarith
  have hεj : |j| + ε < b.r := by
    have h : ε ≤ (b.r-|j|)/2 := (min_le_right _ _).trans (min_le_right _ _)
    linarith
  refine ⟨ε,hε,?_⟩
  intro h t u d e hh hd he
  apply tendsto_of_subseq_tendsto
  intro k hk
  let S := Metric.closedBall (0 : Space) ε
  have hc : IsCompact (S ×ˢ S ×ˢ (univ : Set Phase)) :=
    (isCompact_closedBall _ _).prod ((isCompact_closedBall _ _).prod isCompact_univ)
  let seq := fun n ↦ (d (k n), e (k n), u (k n))
  have hm : ∀ᶠ n in atTop, seq n ∈ S ×ˢ S ×ˢ (univ : Set Phase) := by
    filter_upwards [hk.eventually hd,hk.eventually he] with n hn hn'
    exact ⟨Metric.mem_closedBall.mpr (by simpa using hn.1),
      Metric.mem_closedBall.mpr (by simpa using hn'.1),mem_univ _⟩
  obtain ⟨⟨p,q,a⟩,⟨hp,hq,_⟩,m,hmono,hlim⟩ := hc.tendsto_subseq' hm.frequently
  have hk' : Tendsto (k ∘ m) atTop atTop := hk.comp hmono.tendsto_atTop
  have hp' : ‖p‖ ≤ ε := by simpa [S,Metric.mem_closedBall] using hp
  have hq' : ‖q‖ ≤ ε := by simpa [S,Metric.mem_closedBall] using hq
  have hpi : |i+p.2| < b.r := by
    apply (abs_add_le ..).trans_lt
    apply lt_of_le_of_lt _ hεi
    exact add_le_add le_rfl ((norm_snd_le p).trans hp')
  have hqj : |j+q.2| < b.r := by
    apply (abs_add_le ..).trans_lt
    apply lt_of_le_of_lt _ hεj
    exact add_le_add le_rfl ((norm_snd_le q).trans hq')
  have hx := b.phase_limit hpi x hlim.fst_nhds hlim.snd_nhds.snd_nhds
    (hk'.eventually (hd.mono fun _ h ↦ h.2))
  have hy := b.phase_limit hqj y hlim.snd_nhds.fst_nhds hlim.snd_nhds.snd_nhds
    (hk'.eventually (he.mono fun _ h ↦ h.2))
  have hpairs := hs (h ∘ k ∘ m) (t ∘ k ∘ m) (b.F (x,i)) (b.F (y,j)) _ _ (hh.comp hk') hx hy
  obtain ⟨c,hx',hy'⟩ := b.observation_limit hi hj hpairs
  have he' := heq a c p q (hp'.trans heδ) (hq'.trans heδ) hx' hy'
  refine ⟨m,?_⟩
  have hzero : p - q = 0 := sub_eq_zero.mpr he'
  rw [← hzero]
  exact hlim.fst_nhds.sub hlim.snd_nhds.fst_nhds

end Band
end Grassmannian.NoWidth
