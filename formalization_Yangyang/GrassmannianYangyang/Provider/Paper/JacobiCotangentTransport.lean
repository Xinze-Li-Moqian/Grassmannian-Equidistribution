module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation
import GrassmannianYangyang.Frozen.Paper.CovectorTransport
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.JointAction

@[expose] public noncomputable section

open Bundle Filter GrassmannianEquidistribution.Surface Set
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang.Provider

universe u v

/-- Nearby trajectories stay in the first integral's domain for the same
finite interval, so the endpoint equality holds as a germ. -/
private theorem firstIntegral_germ {S : Type*} [TopologicalSpace S]
    (φ : Flow ℝ S) (h : S → ℝ) {U : Set S} (hU : IsOpen U)
    (hderiv : ∀ (w : S) (s : ℝ), φ s w ∈ U →
      HasDerivAt (fun r ↦ h (φ r w)) 0 s)
    (q : S) (t : ℝ) (hstay : ∀ s : ℝ, φ s q ∈ U) :
    (fun w ↦ h (φ t w)) =ᶠ[𝓝 q] h := by
  let I := Icc (min 0 t) (max 0 t)
  have hcover : I ×ˢ {q} ⊆ (fun p : ℝ × S ↦ φ p.1 p.2) ⁻¹' U := by
    rintro ⟨s, w⟩ ⟨_, hw⟩
    change φ s w ∈ U
    obtain rfl : w = q := mem_singleton_iff.mp hw
    exact hstay s
  obtain ⟨A, N, _, hN, hIA, hq, hbox⟩ :=
    generalized_tube_lemma (show IsCompact I from isCompact_Icc) isCompact_singleton
      (hU.preimage φ.cont') hcover
  filter_upwards [hN.mem_nhds (hq (mem_singleton q))] with w hw
  have hzero (s : ℝ) (hs : s ∈ I) : HasDerivAt (fun r ↦ h (φ r w)) 0 s :=
    hderiv w s (hbox (show (s, w) ∈ A ×ˢ N from ⟨hIA hs, hw⟩))
  have hconst := constant_of_has_deriv_right_zero
    (fun s hs ↦ (hzero s hs).continuousAt.continuousWithinAt)
    (fun s hs ↦ (hzero s ⟨hs.1, hs.2.le⟩).hasDerivWithinAt)
  have ht : t ∈ I := ⟨min_le_right _ _, le_max_right _ _⟩
  have hz : (0 : ℝ) ∈ I := ⟨min_le_left _ _, le_max_left _ _⟩
  simpa only [Flow.map_zero_apply] using (hconst t ht).trans (hconst 0 hz).symm

/-- Lemma 2.5 in smooth oriented angular charts, including evaluation of
the transported negative differential of a real local first integral. -/
theorem jacobiCotangentTransport
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let orbit : ℝ → UnitSphere g := fun t ↦ geodesicFlow g t z
    ∀ (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
      (c : AngularFrame o ∞) (d : ℝ → AngularFrame o ∞),
      z ∈ c.source → (∀ (t : ℝ), orbit t ∈ (d t).source) →
      let pairing (ξ : (B × ℝ) →L[ℝ] ℝ) (t : ℝ) (v : B × ℝ) : ℝ :=
        let a := d t
        ξ (fderiv ℝ (fun y ↦ c.chart e (geodesicFlow g (-t) ((a.chart e).symm y)))
          (a.chart e (orbit t)) v)
      let j (ξ : (B × ℝ) →L[ℝ] ℝ) : ℝ → ℝ := fun t ↦ pairing ξ t (0, 1)
      (∀ (ξ : (B × ℝ) →L[ℝ] ℝ),
        (∀ (t : ℝ), HasDerivAt (j ξ)
          (-pairing ξ t ((d t).H e ((d t).chart e (orbit t)))) t) ∧
        ContDiff ℝ 2 (j ξ) ∧
        (∀ (t : ℝ), deriv (deriv (j ξ)) t =
          -gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj * j ξ t) ∧
        (ξ ≠ 0 → ξ (c.X e (c.chart e z)) = 0 →
          ∀ (t : ℝ), j ξ t = 0 → deriv (j ξ) t ≠ 0)) ∧
      (∀ (U : Set (UnitSphere g)) (h : UnitSphere g → ℝ),
        IsOpen U → (∀ (t : ℝ), orbit t ∈ U) →
        (∀ (q : UnitSphere g) (a : AngularFrame o ∞), q ∈ U → q ∈ a.source →
          let y := a.chart e q
          let hLocal := h ∘ (a.chart e).symm
          ContDiffAt ℝ ∞ hLocal y ∧ fderiv ℝ hLocal y (a.X e y) = 0) →
        let ξ := -fderiv ℝ (h ∘ (c.chart e).symm) (c.chart e z)
        ∀ (t : ℝ), j ξ t =
          -fderiv ℝ (h ∘ ((d t).chart e).symm) ((d t).chart e (orbit t)) (0, 1)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  let φ := geodesicFlow g
  dsimp only
  intro o c d hc hd
  refine ⟨fun ξ ↦ (_root_.GrassmannianYangyang.covectorTransport g z o c d hc hd ξ).2, ?_⟩
  intro U h hU horbit hlocal t
  have hderiv (w : UnitSphere g) (s : ℝ) (hs : φ s w ∈ U) :
      HasDerivAt (fun r ↦ h (φ r w)) 0 s := by
    obtain ⟨a, ha, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o (φ s w)
    obtain ⟨hsmooth, hvanish⟩ := hlocal (φ s w) a hs ha
    have hdiff := (hsmooth.differentiableAt (by simp)).hasFDerivAt
    have hcurve : HasDerivAt (fun r ↦ a.chart e (φ r w))
        (a.X e (a.chart e (φ s w))) s :=
      a.hasDerivAt_orbit_of_le e le_rfl (z := w) (t := s) ha
    change fderiv ℝ (h ∘ (a.chart e).symm) (a.chart e (φ s w))
      (a.X e (a.chart e (φ s w))) = 0 at hvanish
    have hchain := hdiff.comp_hasDerivAt s hcurve
    rw [hvanish] at hchain
    refine hchain.congr_of_eventuallyEq ?_
    have hcont : Continuous (fun r : ℝ ↦ φ r w) := φ.continuous continuous_id continuous_const
    filter_upwards [hcont.continuousAt.eventually (a.open_source.eventually_mem ha)] with r hr
    exact (congrArg h ((a.chart e).left_inv hr)).symm
  let a := d t
  let q := φ t z
  let x := c.chart e z
  let y := a.chart e q
  let G := fun v ↦ c.chart e (φ (-t) ((a.chart e).symm v))
  have ha : q ∈ a.source := hd t
  have hy : y ∈ (a.chart e).target := (a.chart e).map_source ha
  have hback : φ (-t) q = z := by
    change φ (-t) (φ t z) = z
    rw [← φ.map_add, neg_add_cancel, Flow.map_zero_apply]
  have hread : (a.chart e).symm y = q := (a.chart e).left_inv ha
  have hG : G y = x := by simp only [G, hread, hback, x]
  have hjoint := a.joint_flow e c le_rfl (p := (-t, y)) hy
    (show φ (-t) ((a.chart e).symm y) ∈ c.source by rwa [hread, hback])
  have hGdiff : DifferentiableAt ℝ G y :=
    ((hjoint.comp y (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt (by simp))
  have hgerm := firstIntegral_germ φ h hU hderiv q (-t)
    (fun s ↦ by change φ s (φ t z) ∈ U; rw [← φ.map_add]; exact horbit (s + t))
  have hreadCont : ContinuousAt (a.chart e).symm y := (a.chart e).continuousAt_symm hy
  have hreadTendsto : Tendsto (a.chart e).symm (𝓝 y) (𝓝 q) := by
    rw [← hread]
    exact hreadCont.tendsto
  have hbackCont : ContinuousAt (fun v ↦ φ (-t) ((a.chart e).symm v)) y :=
    (φ.continuous_toFun (-t)).continuousAt.comp hreadCont
  have heq : h ∘ (a.chart e).symm =ᶠ[𝓝 y] (h ∘ (c.chart e).symm) ∘ G := by
    filter_upwards
      [hreadTendsto.eventually hgerm,
       hbackCont.eventually (c.open_source.eventually_mem
         (show φ (-t) ((a.chart e).symm y) ∈ c.source by rwa [hread, hback]))] with v hv hv'
    exact hv.symm.trans (congrArg h ((c.chart e).left_inv hv')).symm
  have hstart := (hlocal z c (by simpa only [Flow.map_zero_apply] using horbit 0) hc).1
  have hchain : HasFDerivAt (h ∘ (c.chart e).symm)
      (fderiv ℝ (h ∘ (c.chart e).symm) x) (G y) := by
    rw [hG]
    exact (hstart.differentiableAt (by simp)).hasFDerivAt
  have heval := (hchain.comp y hGdiff.hasFDerivAt).congr_of_eventuallyEq heq
  change (-fderiv ℝ (h ∘ (c.chart e).symm) x) (fderiv ℝ G y (0, 1)) =
    -fderiv ℝ (h ∘ (a.chart e).symm) y (0, 1)
  rw [heval.fderiv]
  rfl

end GrassmannianYangyang.Provider
