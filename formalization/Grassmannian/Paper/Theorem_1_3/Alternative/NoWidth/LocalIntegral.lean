module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Obstruction
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Proof
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.SeedPatch
public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericApproximation
public import Grassmannian.Paper.Theorem_1_3.Alternative.TransverseSection

/-!
# Generic local rigidity of smooth first integrals

The metric has a single residual property independent of the open patch and
the choice of function. Both statements use only equality at orbit endpoints
in the chosen patch. No condition is imposed on the intervening segment.
-/

@[expose] public noncomputable section
open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth
open Grassmannian.Surfaces.Alternative


/-- A first integral need only be invariant at endpoints. If the points with
a constant germ are dense, a continuous transverse differential cannot be
nonzero on the complement. No density on the disk is postulated. -/
theorem constant_if_dense_germs {Y : Type*} [TopologicalSpace Y] {φ : Flow ℝ Y} {p : Y}
    (e : FlowCoordinates φ p Plane) {U : Set Y} (hU : IsOpen U) (hp : p ∈ U) (f : Y → ℂ)
    (hs : ∀ᶠ x in 𝓝 (0:Plane), ContDiffAt ℝ ∞ (f ∘ e.slice) x)
    (hi : ∀ z ∈ U, ∀ t, φ t z ∈ U → f (φ t z) = f z)
    (hd : ∀ z ∈ U, z ∈ closure {y | ∀ᶠ w in 𝓝 y, f w = f y}) :
    ∀ᶠ y in 𝓝 p, f y = f p := by
  let H := f ∘ e.slice
  have hι : Tendsto (fun x : Plane => ((0:ℝ),x)) (𝓝 0) (𝓝 0) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  have hnear : ∀ᶠ x in 𝓝 (0:Plane), ContDiffAt ℝ ∞ H x ∧
      ((0:ℝ),x) ∈ e.toOpenPartialHomeomorph.target ∧
      e.slice x ∈ U ∧ e.project (e.slice x) = x ∧
      ∀ᶠ z in 𝓝 (e.slice x), φ (e.clock z) (e.slice (e.project z)) = z :=
    hs.and ((hι.eventually (e.toOpenPartialHomeomorph.open_target.eventually_mem e.target_zero)).and
      ((e.slice_tendsto.eventually (hU.eventually_mem hp)).and
        (e.project_slice.and (e.slice_tendsto.eventually e.flow_slice.eventually_nhds))))
  obtain ⟨r,hr,good⟩ := Metric.mem_nhds_iff.mp hnear
  let A := Metric.ball (0:Plane) r
  have ho : IsOpen A := Metric.isOpen_ball
  have hc : ContDiffOn ℝ 1 H A :=
    fun _ hx => ((good hx).1.of_le (by simp)).contDiffWithinAt
  have hz : EqOn (fderiv ℝ H) 0 A := by
    intro x hx
    change fderiv ℝ H x = 0
    by_contra hn
    obtain ⟨_,hxT,hxU,hxP,hbox⟩ := good hx
    have ht : Tendsto e.project (𝓝 (e.slice x)) (𝓝 x) := by
      have hh : ContinuousAt e.project (e.slice x) :=
        (e.toOpenPartialHomeomorph.continuousAt (e.toOpenPartialHomeomorph.map_target hxT)).snd
      simpa only [hxP] using hh.tendsto
    have hne := ((hc.continuousOn_fderiv_of_isOpen ho le_rfl).continuousAt
      (ho.mem_nhds hx)).eventually_ne hn
    obtain ⟨z,hz,hzU,hzP,hxz,hnz⟩ := ((mem_closure_iff_frequently.mp (hd _ hxU)).and_eventually
      ((hU.eventually_mem hxU).and (hbox.and ((ht.eventually (ho.eventually_mem hx)).and
        (ht.eventually hne))))).exists
    obtain ⟨_,ht',hu',_⟩ := good hxz
    have hsl : ContinuousAt e.slice (e.project z) :=
      (e.toOpenPartialHomeomorph.symm.continuousAt ht').comp_of_eq
        (continuousAt_const.prodMk continuousAt_id) rfl
    have hfl : Tendsto (fun y => φ (e.clock z) (e.slice y)) (𝓝 (e.project z)) (𝓝 z) := by
      have hl := ((φ.continuous_toFun (e.clock z)).tendsto _).comp hsl.tendsto
      rw [hzP] at hl
      exact hl
    have hge : H =ᶠ[𝓝 (e.project z)] (fun _ => f z) := by
      filter_upwards [hsl.eventually (hU.eventually_mem hu'),hfl.eventually (hU.eventually_mem hzU),
        hfl.eventually hz] with y hy hw he
      exact (hi _ hy _ hw).symm.trans he
    apply hnz
    rw [hge.fderiv_eq, fderiv_const_apply]
  have h0 : (0:Plane) ∈ A := Metric.mem_ball_self hr
  have he (x) (hx : x ∈ A) : H x = H 0 :=
    ho.is_const_of_fderiv_eq_zero (convex_ball (0:Plane) r).isPreconnected
      (hc.differentiableOn one_ne_zero) hz hx h0
  filter_upwards [e.project_tendsto.eventually (ho.eventually_mem h0), e.flow_slice,
    hU.eventually_mem hp] with y hy hbox hyU
  have hh := hi _ (good hy).2.2.1 _ (hbox.symm ▸ hyU :
    φ (e.clock y) (e.slice (e.project y)) ∈ U)
  rw [hbox] at hh
  exact hh.trans ((he _ hy).trans (congrArg f e.slice_zero))


variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  {g : SmoothMetric B M}

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M

/-- Smoothness tested on surface disks in the sphere bundle. -/
def SmoothOnDisks (g : SmoothMetric B M) (U : Set g.Sphere) (f : g.Sphere → ℂ) : Prop :=
  ∀ (σ : Plane → g.Sphere) (x : Plane), σ x ∈ U → ∀ n : ℕ∞ω, n ≤ ∞ →
    ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent n (fun y => (σ y).val) x →
    ContDiffAt ℝ n (f ∘ σ) x

/-- An intrinsic smooth function on an embedded sphere bundle admits such
local ambient extensions. Only their restrictions to the unit locus are used. -/
def AmbientSmoothOn (g : SmoothMetric B M) (U : Set g.Sphere) (f : g.Sphere → ℂ) : Prop :=
  ∀ z ∈ U, ∃ F : TM → ℂ,
    ContMDiffAt (IB).tangent 𝓘(ℝ, ℂ) ∞ F z.val ∧
    ∀ᶠ y : g.Sphere in 𝓝 z, F y.val = f y

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem AmbientSmoothOn.disks {U : Set g.Sphere} {f : g.Sphere → ℂ}
    (h : AmbientSmoothOn g U f) : SmoothOnDisks g U f := by
  intro σ x hx n hn hσ
  obtain ⟨F,hF,he⟩ := h _ hx
  have ht : ContinuousAt σ x :=
    (Topology.IsInducing.induced (Subtype.val : g.Sphere → TM)).continuousAt_iff.mpr hσ.continuousAt
  exact (contMDiffAt_iff_contDiffAt.mp ((hF.of_le hn).comp (f := fun y => (σ y).val) x hσ)).congr_of_eventuallyEq
    ((ht.eventually he).mono fun _ hy => hy.symm)

variable [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- Every open subpatch contains a constant germ. The two alternatives are
density of nondegenerate periods there, or an open subpatch without periods. -/
theorem dense_germs_of_pair_stability (g : SmoothMetric B M) (ha : PeriodicApproximation g)
    (hb : PairStable g) (U : Set g.Sphere) (hU : IsOpen U)
    (hK : ∀ z ∈ U, g.conjugateDirection z) (f : g.Sphere → ℂ) (hf : SmoothOnDisks g U f)
    (hi : ∀ z ∈ U, ∀ t, g.flow t z ∈ U → f (g.flow t z) = f z) :
    ∀ z ∈ U, z ∈ closure {w | ∀ᶠ y in 𝓝 w, f y = f w} := by
  intro z hz
  apply mem_closure_iff.mpr
  intro V hv hzV
  let W := V ∩ U
  have hw : IsOpen W := hv.inter hU
  have hmem : z ∈ W := ⟨hzV,hz⟩
  by_cases hd : W ⊆ closure (NondegenerateVectors g)
  · refine ⟨z,hzV,constant_on_section g W z f (hw.mem_nhds hmem) hd ?_ ?_⟩
    · intro e hs
      exact hf e.slice 0 (by rwa [e.slice_zero]) _ (by simp) hs
    · exact fun w hw' t ht => hi _ hw'.2 _ ht.2
  obtain ⟨p,hp,hp'⟩ := Set.not_subset.mp hd
  let A := W ∩ (closure (NondegenerateVectors g))ᶜ
  have hA : A ∈ 𝓝 p :=
    (hw.inter isClosed_closure.isOpen_compl).mem_nhds ⟨hp,hp'⟩
  have hn : ¬ Nonempty (Seed g) := by
    rintro ⟨s⟩
    obtain ⟨b⟩ := band_of_seed s
    exact b.impossible hb
  have hfree (w) (hw' : w ∈ A) (t : ℝ) (ht : g.flow t w = w) : t = 0 := by
    rcases lt_trichotomy t 0 with h|h|h
    · exfalso
      apply hw'.2
      apply ha w
      refine ⟨-t,neg_pos.mpr h,?_⟩
      exact (congrArg (g.flow (-t)) ht.symm).trans (by
        rw [← g.flow.map_add,neg_add_cancel,g.flow.map_zero_apply])
    · exact h
    · exact (hw'.2 (ha w ⟨t,h,ht⟩)).elim
  refine ⟨p,hp.1,constant_of_no_seed g hn p A hA (fun w hw' => hK w hw'.1.2) hfree f ?_ ?_⟩
  · intro e hs
    filter_upwards [hs, e.slice_tendsto hA] with y hy hy'
    exact hf _ _ hy'.1.2 _ le_rfl hy
  · exact fun w hw' t ht => hi _ hw'.1.2 _ ht.1.2

/-- The two metric properties force every smooth first integral on an open
subset of the conjugate locus to be locally constant. Orbit segments may
leave the subset between the two endpoints. -/
theorem locally_constant_of_pair_stability (g : SmoothMetric B M)
    (ha : PeriodicApproximation g) (hb : PairStable g)
    (U : Set g.Sphere) (hU : IsOpen U) (hK : ∀ z ∈ U, g.conjugateDirection z)
    (f : g.Sphere → ℂ) (hf : SmoothOnDisks g U f)
    (hi : ∀ z ∈ U, ∀ t, g.flow t z ∈ U → f (g.flow t z) = f z) :
    ∀ z ∈ U, ∀ᶠ y in 𝓝 z, f y = f z := by
  intro z hz
  obtain ⟨e,_,_,hs,_⟩ := Surfaces.Dynamics.exists_smooth_surface_flowBox g z
  apply constant_if_dense_germs e hU hz f _ hi (dense_germs_of_pair_stability g ha hb U hU hK f hf hi)
  filter_upwards [hs, e.slice_tendsto (hU.mem_nhds hz)] with y hy hy'
  exact hf _ _ hy' _ le_rfl hy

variable (B M) in
/-- One residual set works for all open patches and all smooth functions.
No orientability or existence of an equidistributed sequence is assumed. -/
theorem genericLocalIntegralRigidity :
    ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M),
      ∀ U : Set g.Sphere, IsOpen U → (∀ z ∈ U, g.conjugateDirection z) →
      ∀ f : g.Sphere → ℂ, AmbientSmoothOn g U f →
      (∀ z ∈ U, ∀ t, g.flow t z ∈ U → f (g.flow t z) = f z) →
      ∀ z ∈ U, ∀ᶠ y in 𝓝 z, f y = f z := by
  filter_upwards [genericPeriodicApproximation, genericPairStable] with g ha hb
  exact fun U hu hk f hf hi => locally_constant_of_pair_stability g ha hb U hu hk f hf.disks hi


/-- Connected subsets may meet the boundary of the closure of the
nondegenerate periodic points. No connectedness of the whole locus is used. -/
theorem constant_on_connected_patch {Y Z : Type*} [TopologicalSpace Y]
    {U : Set Y} (hU : IsOpen U) (f : Y → Z)
    (h : ∀ z ∈ U, ∀ᶠ y in 𝓝 z, f y = f z)
    {V : Set Y} (hV : IsPreconnected V) (hVU : V ⊆ U)
    {x y : Y} (hx : x ∈ V) (hy : y ∈ V) : f x = f y := by
  let A := {z | z ∈ U ∧ f z = f x}
  let C := {z | z ∈ U ∧ f z ≠ f x}
  have ha : IsOpen A := by
    apply isOpen_iff_mem_nhds.mpr
    rintro z ⟨hz,he⟩
    exact (hU.eventually_mem hz).and ((h z hz).mono fun _ h' => h'.trans he)
  have hc : IsOpen C := by
    apply isOpen_iff_mem_nhds.mpr
    rintro z ⟨hz,he⟩
    exact (hU.eventually_mem hz).and ((h z hz).mono fun _ h' => fun he' =>
      he (h'.symm.trans he'))
  have hd : Disjoint A C := Set.disjoint_left.mpr fun _ hz hz' => hz'.2 hz.2
  have hh : V ⊆ A ∪ C := fun z hz =>
    (eq_or_ne (f z) (f x)).imp (fun he => ⟨hVU hz,he⟩) (fun he => ⟨hVU hz,he⟩)
  exact (hV.subset_left_of_subset_union ha hc hd hh ⟨x,hx,hVU hx,rfl⟩ hy).2.symm

end Grassmannian.NoWidth
