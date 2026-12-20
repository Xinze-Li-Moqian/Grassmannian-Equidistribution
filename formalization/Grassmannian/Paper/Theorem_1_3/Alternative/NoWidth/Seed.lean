module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.SeedPatch
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.SmoothBranch
public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericCriterion
public import Grassmannian.Analysis.Fourier.WeakInvariance

/-! A failure of rigidity yields a regular local first integral on a
periodic-point-free disk through a recurrent conjugate vector. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M

open Grassmannian.Surfaces Grassmannian.Surfaces.Alternative Grassmannian.Surface
open scoped Grassmannian.OrientationLift
open Grassmannian.OrientationLift

local notation "Mc" => TauCeti.Manifold.OrientationCover IB M

variable (g : SmoothMetric B M)
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)
local notation "k" => OrientationLift.metric g

/-- Approximation is used only to discard all periods on a nonempty open
piece of the conjugate locus. -/
theorem free_patch_of_failure (hg : ¬ g.noConjugatePoints) (ha : PeriodicApproximation g)
    (hf : g.admissible ≠ {g.liouville}) :
    ∃ U : Set g.Sphere, IsOpen U ∧ U.Nonempty ∧ U ⊆ K ∧
      ∀ z ∈ U, ∀ t : ℝ, g.flow t z = z → t = 0 := by
  have hK : IsOpen K := ((indexCriterion (B := B) (M := M)).2.2.1 g).1
  have hnot : ¬ K ⊆ closure (NondegenerateVectors g) := fun h ↦ hf (fixedMetric g hg h)
  obtain ⟨p, hp, hn⟩ := Set.not_subset.mp hnot
  refine ⟨K ∩ (closure (NondegenerateVectors g))ᶜ, hK.inter isClosed_closure.isOpen_compl,
    ⟨p,hp,hn⟩, inter_subset_left, ?_⟩
  intro z hz t ht
  rcases lt_trichotomy t 0 with h | h | h
  · exfalso
    apply hz.2
    apply ha z
    refine ⟨-t, neg_pos.mpr h, ?_⟩
    exact (congrArg (g.flow (-t)) ht.symm).trans (by
      rw [← g.flow.map_add, neg_add_cancel, g.flow.map_zero_apply])
  · exact h
  · exact (hz.2 (ha z ⟨t,h,ht⟩)).elim

/-- The disk lies downstairs in both orientation cases. On a nonorientable
surface we select a single branch whose values agree at both endpoints of
each return. The lifted orbit itself need not close. -/
theorem seed_of_failure (hg : ¬ g.noConjugatePoints) (ha : PeriodicApproximation g)
    (hf : g.admissible ≠ {g.liouville}) : Nonempty (Seed g) := by
  obtain ⟨U,hU,hne,hK,hfree⟩ := free_patch_of_failure g hg ha hf
  by_contra hn
  apply hf
  by_cases ho : TauCeti.Orientable IB M
  · have hor : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    apply oriented_of_germ g hor.some
    intro f hs hi
    obtain ⟨p,hp⟩ := hne
    refine ⟨p, hK hp, constant_of_no_seed g hn p U (hU.mem_nhds hp)
      (fun _ hz ↦ hK hz) hfree f ?_ (fun z hz t _ ↦ hi z (hK hz) t)⟩
    intro e he
    filter_upwards [he, e.slice_tendsto (hU.mem_nhds hp)] with y hy hy'
    exact SmoothAtDirection.comp_param (σ := e.slice) le_rfl (hs _ (hK hy')) hy
  let _ : ConnectedSpace Mc := OrientationLift.connected ho
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(k).toRiemannianMetric⟩
  apply (orientationDoubleCover g).2.2.2.2
  apply oriented_of_germ (k) (canonical B M)
  intro f hs hi
  have hconj (w : (k).Sphere) (hw : sphereProjection g w ∈ U) :
      (k).conjugateDirection w :=
    (conjugateDirection_lift_iff g ho w).mpr (hK hw)
  obtain ⟨w,hw,hbranch⟩ := (sphereTwoSheeted g).invariant_branch hU hne
    (k).flow g.flow (sphereProjection_flow g) f
    (fun w hw ↦ (hs w (hconj w hw)).continuousAt) (fun w hw ↦ hi w (hconj w hw))
  obtain ⟨σ,hσ,ht,hr,hl,_⟩ := localLift g w
  obtain ⟨V,hV,hVU,hinv⟩ := hbranch σ ht hr
  have hconst : ∀ᶠ y in 𝓝 (sphereProjection g w), f (σ y) = f (σ (sphereProjection g w)) := by
    refine constant_of_no_seed g hn (sphereProjection g w) V hV
      (fun _ hz ↦ hK (hVU hz)) (fun z hz ↦ hfree z (hVU hz)) (f ∘ σ) ?_ hinv
    intro e he
    filter_upwards [smooth_lift_param g ht hr e.slice_tendsto he,
      e.slice_tendsto.eventually hr, e.slice_tendsto hV] with y hy hr' hv
    exact SmoothAtDirection.comp_param (σ := σ ∘ e.slice) le_rfl
      (hs _ (hconj _ (by rw [Function.comp_apply,hr']; exact hVU hv))) hy
  refine ⟨w,hconj w hw,?_⟩
  filter_upwards [hl, ((sphereProjection g).continuous.tendsto w).eventually hconst]
    with z hz he
  rwa [hz,hσ] at he

end Grassmannian.NoWidth
