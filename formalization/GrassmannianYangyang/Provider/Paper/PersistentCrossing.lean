module

public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianEquidistribution.Dynamics.StableManifold.Homoclinic
import GrassmannianEquidistribution.Analysis.Calculus.RegularCrossing

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

open GrassmannianEquidistribution GrassmannianEquidistribution.EmbeddedFlow
namespace GrassmannianYangyang.Provider

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

variable [IsManifold I 1 Z] [T2Space N] [RegularSpace N]
variable {F : EmbeddedFlow I j φ} {D : SectionFamily F} {T : ℝ → ℝ}

section BranchCrossing

local notation "P" => ℝ × ℝ
local notation "W" => ℝ × P
variable {p : ℝ → N} {q : N}

/-- The initial transverse curve need only be differentiable at zero.
Use its velocity to choose one straight arc in the unstable chart. -/
private theorem chooseCrossingDirection (stable : BranchCoordinates F p q)
    (unstable : BranchCoordinates F.reverse p q)
    (ht : TransverseBranches I j (φ 0) (p 0) (p 0) q) :
    ∃ v : W, v.2.2 = 0 ∧ ∃ d : ℝ, d ≠ 0 ∧
      HasDerivAt (fun t ↦ stable.normal 0 (j (unstable.arc v 0 t))) d 0 := by
  obtain ⟨f,hf,hkill,c,hc,d,hd,hfd⟩ := ht
  obtain ⟨b,hb,hb'⟩ := stable.detects hf hkill hc.1 hc.2.1 hc.2.2.1 hd hfd
  have hn := (unstable.annihilates.self_of_nhds unstable.zero).2 c hc
  obtain ⟨v,hv,he⟩ := unstable.tangent_arc hc.1 hc.2.1 hc.2.2.1 hn
  exact ⟨v,hv,b,hb,he _ (stable.annihilates.self_of_nhds stable.zero).1 _ hb'⟩

/-- The continued crossing lies on the two specified immersed branches and
is transverse for each parameter. -/
private theorem crossingGraph (stable : BranchCoordinates F p q)
    (unstable : BranchCoordinates F.reverse p q)
    (ht : TransverseBranches I j (φ 0) (p 0) (p 0) q) :
    ∃ z : ℝ → N, z 0 = q ∧ Tendsto z (𝓝 0) (𝓝 q) ∧
      ∀ᶠ s in 𝓝 0, Approaches (φ s) (p s) (z s) atTop ∧
        Approaches (φ s) (p s) (z s) atBot ∧
        TransverseBranches I j (φ s) (p s) (p s) (z s) := by
  obtain ⟨v,hv,d,hd,hd'⟩ := chooseCrossingDirection stable unstable ht
  let f := fun u : ℝ × ℝ ↦ stable.normal u.1 (j (unstable.arc v u.1 u.2))
  have hf : ContDiffAt ℝ 1 f 0 := by
    have h1 : ContMDiffAt 𝓘(ℝ,ℝ × ℝ) 𝓘(ℝ) 1 Prod.fst 0 :=
      contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst
    exact contMDiffAt_iff_contDiffAt.mp (stable.smooth_normal.comp_of_eq
      (h1.prodMk (unstable.smooth_arc v)) (by simp [unstable.arc_zero]))
  have h0 : f 0 = 0 := by
    change stable.normal 0 (j (unstable.arc v 0 0)) = 0
    rw [unstable.arc_zero]; exact stable.zero
  obtain ⟨r,hr,hc,hz⟩ := regular_crossing hf h0 hd' hd
  let z := fun s ↦ unstable.arc v s (r s)
  have h1 : Tendsto (fun s ↦ (s,r s)) (𝓝 0) (𝓝 0) := by
    simpa only [id_eq,hr,Prod.mk_zero_zero] using
      (tendsto_id.prodMk_nhds hc.continuousAt.tendsto)
  have h2 : Tendsto z (𝓝 0) (𝓝 q) := (unstable.tendsto_arc v).comp h1
  have h3 := tendsto_id.prodMk_nhds h2
  refine ⟨z,by simp [z,hr],h2,?_⟩
  filter_upwards [hz,h3.eventually stable.approaches,h3.eventually unstable.approaches,
    h3.eventually stable.annihilates,h1.eventually (unstable.arc_in_sheet hv),
    h1.eventually (unstable.arc_branch hv)] with s hs ha hb hkill hu hc'
  obtain ⟨he,b,hn,hb'⟩ := hs
  obtain ⟨hm,hk⟩ := hkill he
  exact ⟨ha he,(hb hu).backward,stable.normal s,hm,hk,
    fun t ↦ unstable.arc v s (r s+t),hc',b,hn,hb'⟩

end BranchCrossing

private theorem excludesMovingOrbit (h : D.Periodic T) {q : N}
    (ho : q ∉ (φ 0).orbit (D.slice 0 0))
    {z : ℝ → N} (hz : Tendsto z (𝓝 0) (𝓝 q)) :
    ∀ᶠ s in 𝓝 0, z s ∉ (φ s).orbit (D.slice s 0) := by
  have hsep : ∀ᶠ s in 𝓝 0, ∀ t ∈ Icc 0 (T 0 + 1), φ s t (D.slice s 0) ≠ z s := by
    apply isCompact_Icc.eventually_forall_of_forall_eventually
    intro t _
    have ht : Tendsto (fun v : ℝ × ℝ ↦ φ v.1 v.2 (D.slice v.1 0))
        (𝓝 (0,t)) (𝓝 (φ 0 t (D.slice 0 0))) :=
      F.tendsto_comp continuousAt_fst.tendsto continuousAt_snd.tendsto
        (D.center_tendsto.comp continuousAt_fst.tendsto)
    have hz' : Tendsto (fun v : ℝ × ℝ ↦ z v.1) (𝓝 (0,t)) (𝓝 q) :=
      hz.comp continuousAt_fst.tendsto
    have hne : (φ 0 t (D.slice 0 0),q) ∈ (Set.diagonal N)ᶜ := fun he ↦ ho ⟨t,he⟩
    exact (ht.prodMk_nhds hz').eventually (isClosed_diagonal.isOpen_compl.mem_nhds hne)
  filter_upwards [hsep,h.closes,h.eventually_pos,h.smooth.continuousAt.eventually
    (eventually_lt_nhds (show T 0 < T 0 + 1 by linarith))] with s hs he hp hb
  have hper : Function.Periodic (fun t ↦ φ s t (D.slice s 0)) (T s) := by
    intro t
    change φ s (t+T s) (D.slice s 0) = _
    rw [(φ s).map_add,he]
  rintro ⟨t,ht⟩
  obtain ⟨y,hy,hye⟩ := hper.exists_mem_Ico₀ hp t
  exact hs y ⟨hy.1,(hy.2.trans hb).le⟩ (hye.symm.trans ht)

/-- Continue the prescribed transverse homoclinic crossing away from the whole moving orbit. -/
theorem persistentCrossing (h : D.Periodic T)
    (hd : DiagonalSaddle (D.returns T 0))
    {q : N} (ho : q ∉ (φ 0).orbit (D.slice 0 0))
    (hs : Approaches (φ 0) (D.slice 0 0) q atTop)
    (hu : Approaches (φ 0) (D.slice 0 0) q atBot)
    (ht : TransverseBranches I j (φ 0) (D.slice 0 0) (D.slice 0 0) q) :
    ∃ z : ℝ → N, z 0 = q ∧ Tendsto z (𝓝 0) (𝓝 q) ∧
      ∀ᶠ s in 𝓝 0, z s ∉ (φ s).orbit (D.slice s 0) ∧
        Approaches (φ s) (D.slice s 0) (z s) atTop ∧
        Approaches (φ s) (D.slice s 0) (z s) atBot ∧
        TransverseBranches I j (φ s) (D.slice s 0) (D.slice s 0) (z s) := by
  obtain ⟨B⟩ := h.coordinates hd hs ho
  have hrev : Approaches (φ 0).reverse (D.slice 0 0) q atTop := by
    unfold Approaches at hu ⊢
    rw [Flow.orbit_reverse]
    exact (hu.comp tendsto_neg_atTop_atBot).congr fun t ↦ by simp [Flow.reverse_apply]
  have hOff : q ∉ (φ 0).reverse.orbit (D.flipped.slice 0 0) := by
    rwa [D.flipped_center, Flow.orbit_reverse]
  rw [← D.flipped_center 0] at hrev
  obtain ⟨U⟩ := h.flipped.coordinates (h.flipped_saddle hd) hrev hOff
  have hCenter : (fun s ↦ D.flipped.slice s 0) = fun s ↦ D.slice s 0 :=
    funext D.flipped_center
  rw [hCenter] at U
  obtain ⟨z, hzero, hz, hb⟩ := crossingGraph B U ht
  refine ⟨z, hzero, hz, ?_⟩
  filter_upwards [excludesMovingOrbit h ho hz, hb] with s hnot hbranches
  exact ⟨hnot, hbranches⟩

end GrassmannianYangyang.Provider
