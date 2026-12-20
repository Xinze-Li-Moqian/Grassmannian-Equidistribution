import Grassmannian.Geometry.Jacobi.CotangentTransport
import Grassmannian.Geometry.Surface.JointAction
import Grassmannian.Geometry.OrientationCover.Equivariance
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.PositiveSolutions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Loss of rank for a two-parameter family crossing a conjugate direction

The coordinate domain is the covering plane of the angle torus. No
periodicity or global lift of the torus is required. The proof transports
the conormal of the initial two-plane on the orientation cover. The
vertical component is a Jacobi solution along the original geodesic.
-/

noncomputable section

open Bundle Filter Set Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surfaces.Alternative.Torus

open Grassmannian.Surface Grassmannian.OrientationLift

local notation "P" => ℝ × ℝ
local notation "IP" => 𝓘(ℝ, P)

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]

/-- Normalize the conormal of a graphical plane on the unit vertical. -/
private theorem graphCovector [Fact (finrank ℝ B = 2)] (D : P →L[ℝ] B × ℝ)
    (hinj : Function.Injective (fun u ↦ (D u).1)) :
    ∃ ξ : (B × ℝ) →L[ℝ] ℝ, ξ (0, 1) = 1 ∧
      ∀ w, ξ w = 0 → ∃ u, D u = w := by
  let A := (ContinuousLinearMap.fst ℝ B ℝ).comp D
  have hdim : finrank ℝ P = finrank ℝ B := by
    rw [Fact.out (p := finrank ℝ B = 2), Module.finrank_prod]
    simp
  let e : P ≃L[ℝ] B :=
    (A.toLinearMap.linearEquivOfInjective hinj hdim).toContinuousLinearEquiv
  let ξ := ContinuousLinearMap.snd ℝ B ℝ -
    (ContinuousLinearMap.snd ℝ B ℝ).comp
      (D.comp (e.symm.toContinuousLinearMap.comp (ContinuousLinearMap.fst ℝ B ℝ)))
  refine ⟨ξ, by simp [ξ], fun w hw ↦ ⟨e.symm w.1, ?_⟩⟩
  apply Prod.ext
  · exact e.apply_symm_apply _
  · exact (sub_eq_zero.mp (show w.2 - (D (e.symm w.1)).2 = 0 from hw)).symm

variable {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)
local notation "ε" => ContinuousLinearEquiv.refl ℝ (B × ℝ)

private theorem flowing (g : SmoothMetric B M) (F : P → g.Sphere) {x : P}
    (hF : MDifferentiableAt IP (IB).tangent (fun y ↦ (F y).val) x) (t : ℝ) :
    MDifferentiableAt IP (IB).tangent (fun y ↦ (g.flow t (F y)).val) x := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  have ha : MDifferentiableAt IP (𝓘(ℝ).prod (IB).tangent)
      (fun y ↦ (t, (F y).val)) x := mdifferentiableAt_const.prodMk hF
  have hb : ContMDiffAt (𝓘(ℝ).prod (IB).tangent) (IB).tangent ∞
      (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) (t, (F x).val) :=
    UnitTangent.smooth_sprayFlow (I := IB) (M := M) _
  have hc := (hb.mdifferentiableAt (by simp)).comp x ha
  exact hc

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem projected (g : SmoothMetric B M) (F : P → g.Sphere) {x : P}
    (hF : MDifferentiableAt IP (IB).tangent (fun y ↦ (F y).val) x) :
    MDifferentiableAt IP IB (fun y ↦ g.base (F y)) x :=
  ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp x hF

omit [FiniteDimensional ℝ B] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] in
/-- For a smooth map out of the angle plane, test injectivity in a
centered chart on the base. -/
theorem chart_injective_iff {f : P → M} {x : P}
    (hf : MDifferentiableAt IP IB f x) :
    Function.Injective (mfderiv IP IB f x) ↔
      Function.Injective (fderiv ℝ (fun y ↦ chartAt B (f x) (f y)) x) := by
  simp only [mfderiv, hf, ↓reduceIte, modelWithCornersSelf_coe, range_id, fderivWithin_univ]
  rfl

omit [CompactSpace M] [T2Space M] in
private theorem first_injective (g : SmoothMetric B M) (F : P → g.Sphere) {x : P}
    (hF : MDifferentiableAt IP (IB).tangent (fun y ↦ (F y).val) x)
    (hinj : Function.Injective (mfderiv IP IB (fun y ↦ g.base (F y)) x))
    (o : Orientation IB M (Fin 2)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ c : AngularFrame o ∞, F x ∈ c.source → c.center = g.base (F x) →
      Function.Injective (fun u ↦ (fderiv ℝ (fun y ↦ c.chart ε (F y)) x u).1) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro c hc he
  have h := (chart_injective_iff (projected g F hF)).mp hinj
  have hr := ((c.analytic_read ε hc).mdifferentiableAt (by simp)).comp x hF
  have hread : DifferentiableAt ℝ (fun y ↦ c.chart ε (F y)) x :=
    mdifferentiableAt_iff_differentiableAt.mp hr
  have hfst : (fun y ↦ chartAt B (g.base (F x)) (g.base (F y))) =
      (ContinuousLinearMap.fst ℝ B ℝ) ∘ (fun y ↦ c.chart ε (F y)) := by
    rw [← he]
    rfl
  rw [hfst, fderiv_comp x (ContinuousLinearMap.fst ℝ B ℝ).differentiableAt hread,
    ContinuousLinearMap.fderiv] at h
  exact h

omit [FiniteDimensional ℝ B] in
/-- Pull a vertical vector back from the endpoint. If it belongs to the
initial tangent plane, the endpoint projection loses rank. -/
private theorem vertical_forbidden {S : Type*} [TopologicalSpace S] (φ : Flow ℝ S) (t : ℝ)
    (F : P → S) (x : P) (c d : OpenPartialHomeomorph S (B × ℝ))
    (hc : F x ∈ c.source) (hd : φ t (F x) ∈ d.source)
    (hF : ContinuousAt F x)
    (h₁ : DifferentiableAt ℝ (fun y ↦ c (F y)) x)
    (hplus : DifferentiableAt ℝ (fun y ↦ d (φ t (c.symm y))) (c (F x)))
    (hminus : DifferentiableAt ℝ (fun y ↦ c (φ (-t) (d.symm y))) (d (φ t (F x))))
    (hinj : Function.Injective (fun v ↦ (fderiv ℝ (fun y ↦ d (φ t (F y))) x v).1))
    (u : P) (hu : fderiv ℝ (fun y ↦ c (F y)) x u =
      fderiv ℝ (fun y ↦ c (φ (-t) (d.symm y))) (d (φ t (F x))) (0, 1)) : False := by
  let H := fun y ↦ d (φ t (c.symm y))
  let G := fun y ↦ c (φ (-t) (d.symm y))
  let z := d (φ t (F x))
  have he : φ (-t) (d.symm z) = F x := by
    rw [d.left_inv hd, ← φ.map_add, neg_add_cancel, φ.map_zero_apply]
  have hG : G z = c (F x) := congrArg c he
  have hc' : ContinuousAt (fun y ↦ φ (-t) (d.symm y)) z :=
    (φ.continuous_toFun (-t)).continuousAt.comp (d.symm.continuousAt (d.map_source hd))
  have hid : H ∘ G =ᶠ[𝓝 z] id := by
    filter_upwards [d.open_target.mem_nhds (d.map_source hd), hc'.eventually
      (c.open_source.eventually_mem (show φ (-t) (d.symm z) ∈ c.source by rwa [he]))]
      with y hy hy'
    change d (φ t (c.symm (c (φ (-t) (d.symm y))))) = y
    rw [c.left_inv hy', ← φ.map_add, add_neg_cancel, φ.map_zero_apply, d.right_inv hy]
  have hback := hid.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp z (show DifferentiableAt ℝ H (G z) by rw [hG]; exact hplus)
    hminus, hG, fderiv_id] at hback
  have hsurf : H ∘ (fun y ↦ c (F y)) =ᶠ[𝓝 x] (fun y ↦ d (φ t (F y))) := by
    filter_upwards [hF.eventually (c.open_source.eventually_mem hc)] with y hy
    change d (φ t (c.symm (c (F y)))) = _
    rw [c.left_inv hy]
  have h := hsurf.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp x hplus h₁] at h
  have hv : fderiv ℝ (fun y ↦ d (φ t (F y))) x u = (0, 1) := by
    rw [← h, ContinuousLinearMap.comp_apply, hu]
    exact DFunLike.congr_fun hback (0, 1)
  have hu0 : u = 0 := hinj (by simp only [hv, map_zero]; rfl)
  rw [hu0, map_zero] at hv
  exact zero_ne_one (congrArg Prod.snd hv)

variable [Fact (finrank ℝ B = 2)]

/-- If the projection is regular at every time, the vertical component of
the conormal constructed at time zero is everywhere positive. -/
private theorem positive_of_regular (g : SmoothMetric B M) (o : Orientation IB M (Fin 2))
    (F : P → g.Sphere) {x : P}
    (hF : MDifferentiableAt IP (IB).tangent (fun y ↦ (F y).val) x)
    (hi : ∀ t : ℝ, Function.Injective
      (mfderiv IP IB (fun y ↦ g.base (g.flow t (F y))) x)) :
    ∃ j : ℝ → ℝ, ContDiff ℝ 2 j ∧ (∀ t, 0 < j t) ∧
      ∀ t, deriv (deriv j) t = -(g.scalarCurvature (g.base (g.flow t (F x))) / 2) * j t := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  choose a ha hcenter _ using fun p : g.Sphere ↦
    AngularFrame.exists_centered_of_order (n := ∞) o p
  let c := a (F x)
  let d := fun t : ℝ ↦ a (g.flow t (F x))
  have hc : F x ∈ c.source := ha _
  have hd (t : ℝ) : g.flow t (F x) ∈ (d t).source := ha _
  have h₀ : Function.Injective (mfderiv IP IB (fun y ↦ g.base (F y)) x) := by
    have he : (fun y ↦ g.base (g.flow 0 (F y))) = (fun y ↦ g.base (F y)) := by
      funext y; rw [g.flow.map_zero_apply]
    exact (congrArg (fun A : P → M ↦ Function.Injective (mfderiv IP IB A x)) he).mp (hi 0)
  let D := fderiv ℝ (fun y ↦ c.chart ε (F y)) x
  obtain ⟨ξ, hξ, hker⟩ :=
    graphCovector D (first_injective g F hF h₀ o c hc (hcenter _))
  let G := fun t y ↦ c.chart ε (g.flow (-t) (((d t).chart ε).symm y))
  let z := fun t ↦ (d t).chart ε (g.flow t (F x))
  let j := fun t ↦ ξ (fderiv ℝ (G t) (z t) (0, 1))
  obtain ⟨_, hs, hj, _⟩ := (jacobiCotangentTransport g (F x) o c d hc hd).1 ξ
  have h₁ : j 0 = 1 := by
    have hz : z 0 = c.chart ε (F x) := by unfold z d c; rw [g.flow.map_zero_apply]
    have he : G 0 =ᶠ[𝓝 (c.chart ε (F x))] id := by
      filter_upwards [(c.chart ε).open_target.mem_nhds ((c.chart ε).map_source hc)] with y hy
      unfold G d
      rw [neg_zero, g.flow.map_zero_apply, g.flow.map_zero_apply]
      exact (c.chart ε).right_inv hy
    unfold j
    rw [hz, he.fderiv_eq, fderiv_id]
    exact hξ
  have hne (t : ℝ) : j t ≠ 0 := by
    intro hz
    obtain ⟨u, hu⟩ := hker _ hz
    have hback : g.flow (-t) (g.flow t (F x)) = F x := by
      rw [← g.flow.map_add, neg_add_cancel, g.flow.map_zero_apply]
    have hp := c.joint_flow ε (d t) le_rfl (p := (t, c.chart ε (F x)))
      ((c.chart ε).map_source hc)
      (show g.flow t ((c.chart ε).symm (c.chart ε (F x))) ∈ (d t).source by
        rw [(c.chart ε).left_inv hc]; exact hd t)
    have hm := (d t).joint_flow ε c le_rfl (p := (-t, z t))
      (((d t).chart ε).map_source (hd t))
      (show g.flow (-t) (((d t).chart ε).symm (z t)) ∈ c.source by
        unfold z; rwa [((d t).chart ε).left_inv (hd t), hback])
    have hread := ((c.analytic_read ε hc).mdifferentiableAt (by simp)).comp x hF
    have hi' := first_injective g (fun y ↦ g.flow t (F y)) (flowing g F hF t)
      (hi t) o (d t) (hd t) (hcenter _)
    refine vertical_forbidden g.flow t F x (c.chart ε) ((d t).chart ε) hc (hd t)
      ?_ (mdifferentiableAt_iff_differentiableAt.mp hread) ?_ ?_ hi' u hu
    · exact (show Topology.IsInducing (Subtype.val : g.Sphere → TM) from ⟨rfl⟩).continuousAt_iff.mpr
        hF.continuousAt
    · exact (hp.comp _ (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt (by simp)
    · exact (hm.comp _ (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt (by simp)
  refine ⟨j, hs, fun t ↦ ?_, fun t ↦ ?_⟩
  · by_contra! hn
    obtain ⟨s, hz⟩ := intermediate_value_univ t 0 (show Continuous j from hs.continuous)
      (show 0 ∈ Icc (j t) (j 0) from ⟨hn, h₁.symm ▸ zero_le_one⟩)
    exact hne s hz
  · rw [ContMDiffRiemannianMetric.scalarCurvature_def]
    exact hj t

omit [Fact (finrank ℝ B = 2)] in
/-- Lift only the initial parameter germ, without a global lift of a
torus or any assertion about periods on the cover. -/
private theorem liftPatch (g : SmoothMetric B M) (F : P → g.Sphere) {x : P}
    (hF : MDifferentiableAt IP (IB).tangent (fun y ↦ (F y).val) x) :
    ∃ G : P → (metric g).Sphere,
      MDifferentiableAt IP (IB).tangent (fun y ↦ (G y).val) x ∧
      ∀ᶠ y in 𝓝 x, sphereProjection g (G y) = F y := by
  obtain ⟨w, hw⟩ := (sphereTwoSheeted g).surjective (F x)
  obtain ⟨a, ha, hp⟩ := Dynamics.local_sphereProjection g w
  obtain ⟨Q, hQ, hinv⟩ := Dynamics.ambient_inverse g w
  have hx : F x = a w := hw.symm.trans (congrFun hp w)
  have hc : ContinuousAt F x :=
    (show Topology.IsInducing (Subtype.val : g.Sphere → TM) from ⟨rfl⟩).continuousAt_iff.mpr
      hF.continuousAt
  have htarget : F x ∈ a.target := hx.symm ▸ a.map_source ha
  let G := fun y ↦ a.symm (F y)
  have hright : ∀ᶠ y in 𝓝 x, sphereProjection g (G y) = F y := by
    filter_upwards [hc.eventually (a.open_target.eventually_mem htarget)] with y hy
    rw [hp]; exact a.right_inv hy
  have ht : Tendsto G (𝓝 x) (𝓝 w) := by
    have h := (a.symm.continuousAt htarget).tendsto.comp hc.tendsto
    rw [hx, a.left_inv ha] at h
    exact h
  refine ⟨G, ?_, hright⟩
  have hs := hQ.comp_of_eq x hF (congrArg Subtype.val hw.symm)
  apply hs.congr_of_eventuallyEq
  filter_upwards [ht.eventually hinv, hright] with y hy hy'
  change Q (sphereProjection g (G y)).val = (G y).val at hy
  rw [hy'] at hy
  exact hy.symm

omit [Fact (finrank ℝ B = 2)] in
private theorem regular_lift (g : SmoothMetric B M) (F : P → g.Sphere) {x : P}
    (G : P → (metric g).Sphere)
    (hG : MDifferentiableAt IP (IB).tangent (fun y ↦ (G y).val) x)
    (hproj : ∀ᶠ y in 𝓝 x, sphereProjection g (G y) = F y) (t : ℝ)
    (hi : Function.Injective (mfderiv IP IB (fun y ↦ g.base (g.flow t (F y))) x)) :
    Function.Injective
      (mfderiv IP IB (fun y ↦ (metric g).base ((metric g).flow t (G y))) x) := by
  let f := fun y ↦ (metric g).base ((metric g).flow t (G y))
  have h₁ : MDifferentiableAt IP IB f x :=
    projected (metric g) _ (flowing (metric g) G hG t)
  have h₂ : MDifferentiableAt IB IB (projection B M) (f x) :=
    (OrientationCover.contMDiff_proj (n := ∞)).mdifferentiable (by simp) _
  have he : (fun y ↦ g.base (g.flow t (F y))) =ᶠ[𝓝 x] (projection B M) ∘ f := by
    filter_upwards [hproj] with y hy
    rw [← hy, ← sphereProjection_flow]
    rfl
  have he' := he.mfderiv_eq (I := IP) (I' := IB)
  rw [mfderiv_comp x h₂ h₁] at he'
  change Function.Injective (mfderiv IP IB f x)
  intro v u huv
  apply hi
  rw [he']
  simp only [ContinuousLinearMap.comp_apply, huv]

/-- A single conjugate direction forces loss of projected rank at some
time in every differentiable two-parameter family through it. -/
theorem exists_singular_time [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (F : P → g.Sphere) {x : P}
    (hF : MDifferentiableAt IP (IB).tangent (fun y ↦ (F y).val) x)
    (hK : g.conjugateDirection (F x)) :
    ∃ t : ℝ, ¬ Function.Injective (mfderiv IP IB (fun y ↦ g.base (g.flow t (F y))) x) := by
  by_contra! hreg
  obtain ⟨G, hG, hp⟩ := liftPatch g F hF
  obtain ⟨j, hs, hpos, hj⟩ := positive_of_regular (metric g) (canonical B M) G hG
    (fun t ↦ regular_lift g F G hG hp t (hreg t))
  refine (positiveJacobiSolutions g (F x) j hs hpos (fun t ↦ ?_)).2 hK
  have hsc (p : OrientationCover IB M) :
      (metric g).scalarCurvature p = g.scalarCurvature (projection B M p) :=
    g.scalarCurvature_pullback_of_isInvertible OrientationCover.contMDiff_proj (invertible B M) p
  rw [hj t, hsc, ← hp.self_of_nhds, ← sphereProjection_flow]
  rfl

#print axioms exists_singular_time

/-- The flat angle torus and its local coordinates. -/
abbrev Angles := AddCircle (1 : ℝ) × AddCircle (1 : ℝ)

def wrap (y : P) : Angles := (y.1, y.2)

@[simp] theorem wrap_zero : wrap 0 = 0 := by simp [wrap]

/-- One conjugate direction on one invariant torus is enough. Smoothness
is used only at that angle and along its translated orbit. The shifts
need not be ergodic, or even linear in time. -/
theorem singular_angle [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (F : Angles → g.Sphere) (shift : ℝ → Angles) (θ : Angles)
    (hF : MDifferentiableAt IP (IB).tangent (fun y ↦ (F (θ + wrap y)).val) 0)
    (hK : g.conjugateDirection (F θ))
    (htr : ∀ t a, g.flow t (F a) = F (a + shift t)) :
    ∃ t : ℝ, ¬ Function.Injective (mfderiv IP IB
      (fun y ↦ g.base (F ((θ + shift t) + wrap y))) 0) := by
  obtain ⟨t, ht⟩ := exists_singular_time g (fun y ↦ F (θ + wrap y)) hF
    (by rw [wrap_zero, add_zero]; exact hK)
  have he : (fun y ↦ g.base (g.flow t (F (θ + wrap y)))) =
      (fun y ↦ g.base (F ((θ + shift t) + wrap y))) := by
    funext y
    rw [htr, add_right_comm]
  exact ⟨t, (congrArg (fun f : P → M ↦ ¬ Function.Injective (mfderiv IP IB f 0)) he).mp ht⟩

/-- Concrete specialization to an action-angle band. Only the central
slice is used. It need not be embedded, and no orientation is chosen. -/
theorem central_rank_loss [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (F : Angles → ℝ → g.Sphere) (v : P)
    (hF : ∀ θ : Angles, MDifferentiableAt IP (IB).tangent
      (fun y ↦ (F (θ + wrap y) 0).val) 0)
    (hK : ∀ θ, g.conjugateDirection (F θ 0))
    (htr : ∀ t a, g.flow t (F a 0) = F (a + wrap (t • v)) 0) :
    ∃ θ : Angles, ¬ Function.Injective (mfderiv IP IB
      (fun y ↦ g.base (F (θ + wrap y) 0)) 0) := by
  obtain ⟨t, ht⟩ := singular_angle g (fun a ↦ F a 0) (fun t ↦ wrap (t • v)) 0
    (hF 0) (hK 0) htr
  exact ⟨0 + wrap (t • v), ht⟩

#print axioms singular_angle
#print axioms central_rank_loss

end Grassmannian.Surfaces.Alternative.Torus
