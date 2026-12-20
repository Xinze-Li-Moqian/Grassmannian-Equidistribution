module

public import Grassmannian.Dynamics.Contact.Band.Coordinates
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.PairRelation
public import Mathlib.Topology.Sequences

/-! The limit of observations on a band uses a common translation. -/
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

theorem lifted_path {α : Type*} {l : Filter α} {p : α → g.Sphere}
    {i : ℝ} (hi : |i| < b.r) {x : Phase} (hp : Tendsto p l (𝓝 (b.F (x,i)))) :
    ∃ v : α → Phase × ℝ, Tendsto v l (𝓝 (x,i)) ∧
      ∀ᶠ n in l, |(v n).2| < b.r ∧ b.F (v n) = p n := by
  obtain ⟨L,hL,he⟩ := b.near_lift hi x
  have hm := hL.comp hp
  refine ⟨L ∘ p,hm,?_⟩
  filter_upwards [hp.eventually he,hm.snd_nhds.abs.eventually (gt_mem_nhds hi)] with n hn h
  exact ⟨h,hn⟩

theorem moved_limit {p : ℕ → g.Sphere} {t : ℕ → ℝ} {z : g.Sphere}
    {i : ℝ} (hi : |i| < b.r) {x c : Phase}
    (hp : Tendsto p atTop (𝓝 (b.F (x,i))))
    (hc : Tendsto (fun n ↦ wrap (t n • b.v)) atTop (𝓝 c))
    (hz : Tendsto (fun n ↦ g.flow (t n) (p n)) atTop (𝓝 z)) :
    z = b.F (x+c,i) := by
  obtain ⟨v,hv,he⟩ := b.lifted_path hi hp
  apply tendsto_nhds_unique_of_eventuallyEq hz
    ((b.cont hi (x+c)).tendsto.comp ((hv.fst_nhds.add hc).prodMk_nhds hv.snd_nhds))
  filter_upwards [he] with n hn
  change g.flow (t n) (p n) = b.F ((v n).1 + wrap (t n • b.v), (v n).2)
  rw [← hn.2]
  exact b.move _ hn.1 _ _

theorem observation_limit [SecondCountableTopology M] {x y : Phase} {i j : ℝ}
    (hi : |i| < b.r) (hj : |j| < b.r) {z w : g.Sphere}
    (h : ((b.F (x,i),b.F (y,j)),z,w) ∈ closure (observations g.flow)) :
    ∃ c : Phase, z = b.F (x+c,i) ∧ w = b.F (y+c,j) := by
  let _ : SecondCountableTopology g.Sphere := g.sphereSecondCountable
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp h
  choose t ht1 ht2 using (show ∀ n : ℕ, ∃ t : ℝ,
      g.flow t (u n).1.1 = (u n).2.1 ∧ g.flow t (u n).1.2 = (u n).2.2 from hu)
  obtain ⟨c,k,hk,hc⟩ := CompactSpace.tendsto_subseq (fun n ↦ wrap (t n • b.v))
  have hk' := ht.comp hk.tendsto_atTop
  refine ⟨c,b.moved_limit (t := t ∘ k) hi hk'.fst_nhds.fst_nhds hc ?_,
    b.moved_limit (t := t ∘ k) hj hk'.fst_nhds.snd_nhds hc ?_⟩
  · exact hk'.snd_nhds.fst_nhds.congr' (Eventually.of_forall fun n ↦ (ht1 (k n)).symm)
  · exact hk'.snd_nhds.snd_nhds.congr' (Eventually.of_forall fun n ↦ (ht2 (k n)).symm)

end Band
end Grassmannian.NoWidth
