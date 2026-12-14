module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation
import GrassmannianEquidistribution.Analysis.Calculus.VectorField
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Vertical
import Mathlib.LinearAlgebra.Dimension.OrzechProperty

@[expose] public noncomputable section

open Bundle Filter GrassmannianEquidistribution.Surface Set TauCeti.Manifold VectorField
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang.Provider

universe u v

section ChartTransitions

open GrassmannianEquidistribution GrassmannianEquidistribution.Microlocal

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

local notation "e" => ContinuousLinearEquiv.refl ℝ (B × ℝ)

private theorem changeVelocity (c d : AngularFrame o ∞) {w v v' : B × ℝ}
    (hw : w ∈ ((c.chart e).symm.trans (d.chart e)).source)
    {γ : ℝ → UnitTangent 𝓘(ℝ, B) M} (hzero : γ 0 = (c.chart e).symm w)
    (hsource : ∀ᶠ t in 𝓝 0, γ t ∈ c.source)
    (hc : HasDerivAt (fun t ↦ c.chart e (γ t)) v 0)
    (hd : HasDerivAt (fun t ↦ d.chart e (γ t)) v' 0) :
    fderiv ℝ ((c.chart e).symm.trans (d.chart e)) w v = v' := by
  let τ := (c.chart e).symm.trans (d.chart e)
  have he : w = c.chart e (γ 0) := by rw [hzero, (c.chart e).right_inv hw.1]
  have hτ := (c.change_regular e d hw).differentiableAt (by simp)
  have h := hτ.hasFDerivAt.comp_hasDerivAt_of_eq 0 hc he
  have hcharts : (fun t ↦ d.chart e (γ t)) =ᶠ[𝓝 0] τ ∘ (fun t ↦ c.chart e (γ t)) := by
    filter_upwards [hsource] with t ht
    exact congrArg (d.chart e) ((c.chart e).left_inv ht).symm
  exact (h.congr_of_eventuallyEq hcharts).unique hd

private theorem chartGeodesicDifferentiable [T2Space M] (c : AngularFrame o ∞) {w : B × ℝ}
    (hw : w ∈ c.target e) : DifferentiableAt ℝ (c.X e) w := by
  have h := c.frame_equations_of_le e le_rfl hw
  exact differentiableAt_rotateFrame (angleCoord e)
    (hasFDerivAt_liftField e h.da h.dp).differentiableAt
    (hasFDerivAt_liftField e h.db h.dq).differentiableAt

private theorem changeGeodesic [T2Space M] [CompactSpace M] (c d : AngularFrame o ∞) (w : B × ℝ)
    (hw : w ∈ ((c.chart e).symm.trans (d.chart e)).source) :
    let τ := (c.chart e).symm.trans (d.chart e)
    fderiv ℝ τ w (c.X e w) = d.X e (τ w) := by
  let τ := (c.chart e).symm.trans (d.chart e)
  let z := (c.chart e).symm w
  let Φ := UnitTangent.flow 𝓘(ℝ, B) M
  have hz : z ∈ c.source := (c.chart e).map_target hw.1
  have hc : Φ 0 z ∈ c.source := by rwa [Flow.map_zero_apply]
  have hd : Φ 0 z ∈ d.source := by rw [Flow.map_zero_apply]; exact hw.2
  have hwz : c.chart e z = w := (c.chart e).right_inv hw.1
  have hΦ : Continuous (fun t ↦ Φ t z) := Φ.continuous continuous_id continuous_const
  refine changeVelocity c d hw (Φ.map_zero_apply z)
    (hΦ.continuousAt.eventually (c.open_source.eventually_mem hc)) ?_ ?_
  · simpa only [Flow.map_zero_apply, hwz] using c.hasDerivAt_orbit_of_le e le_rfl hc
  · change HasDerivAt (fun t ↦ d.chart e (Φ t z)) (d.X e (d.chart e z)) 0
    simpa only [Flow.map_zero_apply] using d.hasDerivAt_orbit_of_le e le_rfl hd

private theorem changeVertical (c d : AngularFrame o ∞) (w : B × ℝ)
    (hw : w ∈ ((c.chart e).symm.trans (d.chart e)).source) :
    fderiv ℝ ((c.chart e).symm.trans (d.chart e)) w (0, 1) = (0, 1) := by
  let z := (c.chart e).symm w
  have hz : z ∈ c.source := (c.chart e).map_target hw.1
  exact changeVelocity c d hw (rotate_zero o z)
    ((c.eventually_rotate e hz).mono fun _ h ↦ h.1)
    (c.hasDerivAt_rotate e hz) (d.hasDerivAt_rotate e (z := z) hw.2)

private theorem changeNormal [T2Space M] [CompactSpace M] (c d : AngularFrame o ∞) (w : B × ℝ)
    (hw : w ∈ ((c.chart e).symm.trans (d.chart e)).source) :
    let τ := (c.chart e).symm.trans (d.chart e)
    fderiv ℝ τ w (c.H e w) = d.H e (τ w) := by
  let τ := (c.chart e).symm.trans (d.chart e)
  have hwc : w ∈ c.target e := hw.1
  have hw' : τ w ∈ d.target e := (d.chart e).map_source hw.2
  have hτ : ContDiffAt ℝ 2 τ w := (c.change_regular e d hw).of_le (by simp)
  let V : B × ℝ → B × ℝ := fun _ ↦ (0, 1)
  have hcFrame := c.frame_equations_of_le e le_rfl hwc
  have hdFrame := d.frame_equations_of_le e le_rfl hw'
  have hcBracket : lieBracket ℝ V (c.X e) w = c.H e w := hcFrame.bracket_VX
  have hdBracket : lieBracket ℝ V (d.X e) (τ w) = d.H e (τ w) :=
    hdFrame.bracket_VX
  have hV : ∀ᶠ y in 𝓝 w, fderiv ℝ τ y (V y) = V (τ y) :=
    (τ.open_source.eventually_mem hw).mono (changeVertical c d)
  have hX : ∀ᶠ y in 𝓝 w, fderiv ℝ τ y (c.X e y) = d.X e (τ y) :=
    (τ.open_source.eventually_mem hw).mono (changeGeodesic c d)
  have hLie : fderiv ℝ τ w (lieBracket ℝ V (c.X e) w) = lieBracket ℝ V (d.X e) (τ w) :=
    fderiv_lieBracket_of_eventually_related (f := τ) (x := w)
      (V := V) (V' := V) (W := c.X e) (W' := d.X e) hτ
      (differentiableAt_const (0, 1)) (chartGeodesicDifferentiable c hwc)
      (differentiableAt_const (0, 1)) (chartGeodesicDifferentiable d hw') hV hX
  exact (congrArg (fderiv ℝ τ w) hcBracket.symm).trans (hLie.trans hdBracket)

end ChartTransitions

/-- The smooth oriented frame and bracket relations, assembled from the
strict library's local frame formulas and the transition laws. -/
theorem orientedFrameBrackets
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let V : B × ℝ → B × ℝ := fun _ ↦ (0, 1)
    ∀ (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)),
      (∀ (z : UnitSphere g),
        ∃ (c : GrassmannianEquidistribution.Surface.AngularFrame o ∞), z ∈ c.source) ∧
      (∀ (c : GrassmannianEquidistribution.Surface.AngularFrame o ∞) (z : UnitSphere g),
        z ∈ c.source →
        let w := c.chart e z
        let X := c.X e
        let H := c.H e
        HasDerivAt (fun t : ℝ ↦ c.chart e (geodesicFlow g t z)) (X w) 0 ∧
        LinearIndependent ℝ ![X w, H w, V w] ∧
        Submodule.span ℝ ({X w, H w, V w} : Set (B × ℝ)) = ⊤ ∧
        lieBracket ℝ V X w = H w ∧
        lieBracket ℝ X H w =
          GrassmannianEquidistribution.Surface.gaussianCurvature 𝓘(ℝ, B) z.val.proj • V w ∧
        lieBracket ℝ H V w = X w) ∧
      (∀ (c d : GrassmannianEquidistribution.Surface.AngularFrame o ∞) (w : B × ℝ),
        let transition := (c.chart e).symm.trans (d.chart e)
        w ∈ transition.source →
        fderiv ℝ transition w (c.X e w) = d.X e (transition w) ∧
        fderiv ℝ transition w (c.H e w) = d.H e (transition w) ∧
        fderiv ℝ transition w (V w) = V (transition w)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  dsimp only
  intro o
  refine ⟨?_, ?_, ?_⟩
  · intro z
    obtain ⟨c, hc, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
    exact ⟨c, hc⟩
  · intro c z hz
    let w := c.chart e z
    have hw : w ∈ c.target e := c.read_mem e hz
    have hframe := c.frame_equations_of_le e le_rfl hw
    have hdecode : c.decode e w = z.val := c.decode_read e hz
    have hspan : Submodule.span ℝ ({c.X e w, c.H e w, (0, 1)} : Set (B × ℝ)) = ⊤ :=
      hframe.frame_span
    have hzero : GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M 0 z ∈ c.source := by
      rwa [Flow.map_zero_apply]
    refine ⟨?_, ?_, hspan, hframe.bracket_VX, ?_, hframe.bracket_HV⟩
    · change HasDerivAt (fun t ↦ c.chart e
          (GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M t z)) (c.X e w) 0
      simpa only [Flow.map_zero_apply] using c.hasDerivAt_orbit_of_le e le_rfl hzero
    · refine linearIndependent_of_top_le_span_of_card_eq_finrank ?_ ?_
      · change ⊤ ≤ Submodule.span ℝ (Set.range ![c.X e w, c.H e w, (0, 1)])
        rw [Matrix.range_cons, Matrix.range_cons, Matrix.range_cons_empty, Set.singleton_union,
          Set.singleton_union, hspan]
      · rw [Fintype.card_fin, Module.finrank_prod, Fact.out (p := Module.finrank ℝ B = 2),
          Module.finrank_self]
    · have hbracket : lieBracket ℝ (c.X e) (c.H e) w =
          gaussianCurvature 𝓘(ℝ, B) (c.decode e w).proj • e (0, 1) := hframe.bracket_XH
      rw [hdecode] at hbracket
      exact hbracket
  · intro c d w hw
    exact ⟨changeGeodesic c d w hw, changeNormal c d w hw, changeVertical c d w hw⟩

end GrassmannianYangyang.Provider
