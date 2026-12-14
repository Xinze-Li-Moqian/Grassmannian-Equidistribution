module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Frozen.Paper.OrientedFrameBrackets
import GrassmannianYangyang.Frozen.Paper.ExternalSmoothProjection
import GrassmannianYangyang.Frozen.Paper.ExternalModeExpansion
import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.AngularTests
import Mathlib.Analysis.Calculus.ParametricIntegral

/-!
# Raising and lowering transport operators on vertical Fourier modes

Provider for `GE-S2-Fourier` (`GrassmannianYangyang.transportModes`).
We express `horizontalDerivative` in an `AngularFrame` chart via the oriented
frame bracket `GE-S2-frame`, derive the exact rotation equivariance of
`η_± = (X ∓ i H) / 2`, differentiate under the normalized angular integral to
obtain `dualMode o k (η s f) = η s (dualMode o (k + s) f)`, and deduce the
mode-shifting, transport decomposition, and distributional equivalence using
`GE-X-blpSmoothProjection` and `GE-X-blpExpansion`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set VectorField
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric ComplexConjugate RealInnerProductSpace

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution Surface Real Bundle Microlocal

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Transport the vertical-geodesic Lie bracket from `GE-S2-frame` (`B × ℝ`) to `ℰ`. -/
private theorem chart_lieBracket_VX
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞) {z : UnitSphere g}, z ∈ c.source →
      fderiv ℝ (c.X ι) (c.chart ι z) (ι (0, 1)) = c.H ι (c.chart ι z) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro c z hz
  let e₀ := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  let eι : (B × ℝ) ≃L[ℝ] ℰ := ι
  have hframe := (_root_.GrassmannianYangyang.orientedFrameBrackets g o).2.1 c z hz
  have hVX : lieBracket ℝ (fun _ : B × ℝ ↦ (0, 1)) (c.X e₀) (c.chart e₀ z) =
      c.H e₀ (c.chart e₀ z) := hframe.2.2.2.1
  have hbase_e : ∀ w : B × ℝ, baseCoord eι (eι w) = w.1 := fun w ↦ by
    simp [baseCoord, eι]
  have hang_e : ∀ w : B × ℝ, angleCoord eι (eι w) = w.2 := fun w ↦ by
    simp [angleCoord, eι]
  have hbase_e0 : ∀ w : B × ℝ, baseCoord e₀ w = w.1 := fun _ ↦ rfl
  have hang_e0 : ∀ w : B × ℝ, angleCoord e₀ w = w.2 := fun _ ↦ rfl
  have hXeq : ∀ w : B × ℝ, c.X eι (eι w) = eι (c.X e₀ w) := fun w ↦ by
    unfold AngularFrame.X geodesicField rotateFrame liftField
    rw [hbase_e, hang_e, hbase_e0, hang_e0, map_add, map_smul, map_smul]
    rfl
  have hHeq : ∀ w : B × ℝ, c.H eι (eι w) = eι (c.H e₀ w) := fun w ↦ by
    unfold AngularFrame.H normalField rotateNormal liftField
    rw [hbase_e, hang_e, hbase_e0, hang_e0, map_add, map_smul, map_smul]
    rfl
  have hchart : c.chart eι z = eι (c.chart e₀ z) := rfl
  let w₀ := c.chart e₀ z
  have hdiff : DifferentiableAt ℝ (c.X e₀) w₀ := by
    have heq := c.frame_equations_of_le e₀ le_rfl (c.read_mem e₀ hz)
    exact differentiableAt_rotateFrame (angleCoord e₀)
      (hasFDerivAt_liftField e₀ heq.da heq.dp).differentiableAt
      (hasFDerivAt_liftField e₀ heq.db heq.dq).differentiableAt
  have hdiffι : DifferentiableAt ℝ (c.X eι) (eι w₀) := by
    have hfun : c.X eι = (fun y ↦ eι (c.X e₀ (eι.symm y))) := funext fun y ↦ by
      simpa [eι.apply_symm_apply] using hXeq (eι.symm y)
    rw [hfun]
    have h1 : DifferentiableAt ℝ (c.X e₀ ∘ eι.symm) (eι w₀) := by
      refine hdiff.comp (eι w₀) ?_
      simpa using eι.symm.differentiableAt
    exact eι.differentiableAt.comp (eι w₀) h1
  have hcomp : HasFDerivAt (fun w : B × ℝ ↦ c.X eι (eι w))
      ((fderiv ℝ (c.X eι) (eι w₀)).comp eι.toContinuousLinearMap) w₀ :=
    hdiffι.hasFDerivAt.comp w₀ eι.hasFDerivAt
  have hcomp2 : HasFDerivAt (fun w : B × ℝ ↦ eι (c.X e₀ w))
      (eι.toContinuousLinearMap.comp (fderiv ℝ (c.X e₀) w₀)) w₀ :=
    eι.hasFDerivAt.comp w₀ hdiff.hasFDerivAt
  have hfun_eq : (fun w : B × ℝ ↦ c.X eι (eι w)) = (fun w : B × ℝ ↦ eι (c.X e₀ w)) := funext hXeq
  rw [hfun_eq] at hcomp
  have happly := congrArg (fun L : (B × ℝ) →L[ℝ] ℰ ↦ L (0, 1)) (hcomp.unique hcomp2)
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearEquiv.coe_coe] at happly
  have hlie : fderiv ℝ (c.X e₀) w₀ (0, 1) = c.H e₀ w₀ := by
    simpa [lieBracket, fderiv_const] using hVX
  change fderiv ℝ (c.X eι) (c.chart eι z) (eι (0, 1)) = c.H eι (c.chart eι z)
  rw [hchart, happly, hlie, ← hHeq]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- In an `AngularFrame` chart, `horizontalDerivative` is differentiation along `c.H ι`. -/
private theorem horizontalDerivative_in_chart
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ {f : UnitSphere g → ℂ}, SmoothTest o f →
      ∀ (c : AngularFrame o ∞) {z : UnitSphere g}, z ∈ c.source →
        horizontalDerivative o f z =
          fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z) (c.H ι (c.chart ι z)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro f hf c z hz
  let p := c.chart ι
  let F : ℰ → ℂ := f ∘ p.symm
  let w := p z
  have hF : ContDiffAt ℝ ∞ F w := hf z c hz
  have hF2 : ContDiffAt ℝ 2 F w := hF.of_le (by simp)
  have hXdiff : DifferentiableAt ℝ (c.X ι) w := by
    have heq := c.frame_equations_of_le ι le_rfl (c.read_mem ι hz)
    exact differentiableAt_rotateFrame (angleCoord ι)
      (hasFDerivAt_liftField ι heq.da heq.dp).differentiableAt
      (hasFDerivAt_liftField ι heq.db heq.dq).differentiableAt
  have hF'diff : DifferentiableAt ℝ (fderiv ℝ F) w :=
    (hF.fderiv_right (m := 1) (by simp)).differentiableAt (by simp)
  have hVf : verticalDerivative o (flowDerivative f) z =
      fderiv ℝ (fun y ↦ fderiv ℝ F y (c.X ι y)) w (ι (0, 1)) := by
    rw [(hf.flowDerivative z).verticalDerivative_in_chart hz]
    have heq : (flowDerivative f ∘ p.symm) =ᶠ[𝓝 w] (fun y ↦ fderiv ℝ F y (c.X ι y)) := by
      filter_upwards [(c.open_target ι).eventually_mem (c.read_mem ι hz)] with y hy
      have hmem : p.symm y ∈ c.source := p.map_target hy
      rw [Function.comp_apply, (hf (p.symm y)).flowDerivative_in_chart hmem, p.right_inv hy]
    exact congrArg (fun L : ℰ →L[ℝ] ℂ ↦ L (ι (0, 1))) heq.fderiv_eq
  have hXf : flowDerivative (verticalDerivative o f) z =
      fderiv ℝ (fun y ↦ fderiv ℝ F y (ι (0, 1))) w (c.X ι w) := by
    rw [(hf.vertical z).flowDerivative_in_chart hz]
    have heq : (verticalDerivative o f ∘ p.symm) =ᶠ[𝓝 w] (fun y ↦ fderiv ℝ F y (ι (0, 1))) := by
      filter_upwards [(c.open_target ι).eventually_mem (c.read_mem ι hz)] with y hy
      have hmem : p.symm y ∈ c.source := p.map_target hy
      rw [Function.comp_apply, (hf (p.symm y)).verticalDerivative_in_chart hmem, p.right_inv hy]
    exact congrArg (fun L : ℰ →L[ℝ] ℂ ↦ L (c.X ι w)) heq.fderiv_eq
  have h1 : fderiv ℝ (fun y ↦ fderiv ℝ F y (c.X ι y)) w (ι (0, 1)) =
      fderiv ℝ (fderiv ℝ F) w (ι (0, 1)) (c.X ι w) +
      fderiv ℝ F w (fderiv ℝ (c.X ι) w (ι (0, 1))) := by
    rw [(hF'diff.hasFDerivAt.clm_apply hXdiff.hasFDerivAt).fderiv]
    simp [add_comm]
  have h2 : fderiv ℝ (fun y ↦ fderiv ℝ F y (ι (0, 1))) w (c.X ι w) =
      fderiv ℝ (fderiv ℝ F) w (c.X ι w) (ι (0, 1)) := by
    rw [(hF'diff.hasFDerivAt.clm_apply (hasFDerivAt_const (ι (0, 1)) w)).fderiv]
    simp
  have hsymm : fderiv ℝ (fderiv ℝ F) w (ι (0, 1)) (c.X ι w) =
      fderiv ℝ (fderiv ℝ F) w (c.X ι w) (ι (0, 1)) :=
    (hF2.isSymmSndFDerivAt (by simp)).eq (ι (0, 1)) (c.X ι w)
  rw [horizontalDerivative, hVf, hXf, h1, h2, hsymm, add_sub_cancel_left,
    chart_lieBracket_VX g o c hz]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Smoothness of `horizontalDerivative o f` and `η s f` for a smooth test `f`. -/
private theorem smoothTest_eta
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ {f : UnitSphere g → ℂ}, SmoothTest o f → ∀ s : ℤ,
      SmoothTest o (fun z : UnitSphere g ↦
        (flowDerivative f z - s * Complex.I * horizontalDerivative o f z) / 2) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro f hf s
  have hhoriz : SmoothTest o (horizontalDerivative o f) := by
    have hneg : SmoothTest o (fun z ↦ (-1 : ℂ) * flowDerivative (verticalDerivative o f) z) :=
      (smoothTest_const (-1 : ℂ)).mul hf.vertical.flowDerivative
    convert hf.flowDerivative.vertical.add hneg using 1
    funext z
    simp [horizontalDerivative, sub_eq_add_neg]
  have h2 := (smoothTest_const (-(s : ℂ) * Complex.I)).mul hhoriz
  convert (hf.flowDerivative.add h2).mul (smoothTest_const ((2 : ℂ)⁻¹)) using 1
  funext z
  ring

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Translating the angular coordinate by `t` rotates `(c.X ι, c.H ι)` by angle `t`. -/
private theorem chart_XH_shift
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞) (w : ℰ) (t : ℝ),
      c.X ι (w + t • ι (0, 1)) = cos t • c.X ι w + sin t • c.H ι w ∧
      c.H ι (w + t • ι (0, 1)) = -sin t • c.X ι w + cos t • c.H ι w := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro c w t
  have hbase : baseCoord ι (w + t • ι (0, 1)) = baseCoord ι w := by simp [baseCoord]
  have hang : angleCoord ι (w + t • ι (0, 1)) = angleCoord ι w + t := by simp [angleCoord]
  have hlift : ∀ i : Fin 2,
      liftField ι (mpullback 𝓘(ℝ, B) 𝓘(ℝ, B) (chartAt B c.center).symm (c.s i))
        (spin c.s i ∘ (chartAt B c.center).symm) (w + t • ι (0, 1)) =
      liftField ι (mpullback 𝓘(ℝ, B) 𝓘(ℝ, B) (chartAt B c.center).symm (c.s i))
        (spin c.s i ∘ (chartAt B c.center).symm) w := fun i ↦ by
    unfold liftField
    rw [hbase]
  constructor <;>
  · dsimp only [AngularFrame.X, AngularFrame.H, geodesicField, normalField,
      rotateFrame, rotateNormal]
    rw [hlift 0, hlift 1, hang, Real.cos_add, Real.sin_add]
    module

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Local derivative of `f ∘ rotate o t` in chart `c` equals the derivative of `f`
in the shifted chart `c.shift t₀` at the translated point. -/
private theorem fderiv_rotate_in_shift
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ {f : UnitSphere g → ℂ}, SmoothTest o f →
      ∀ (c : AngularFrame o ∞) {w : ℰ} {t t₀ : ℝ},
        w ∈ c.target ι → w + t • ι (0, 1) ∈ (c.shift t₀).target ι →
        fderiv ℝ ((fun y ↦ f (rotate o t y)) ∘ (c.chart ι).symm) w =
          fderiv ℝ (f ∘ ((c.shift t₀).chart ι).symm) (w + t • ι (0, 1)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro f hf c w t t₀ hw hw'
  let d := c.shift t₀
  have htrans : ((fun y ↦ f (rotate o t y)) ∘ (c.chart ι).symm) =ᶠ[𝓝 w]
      ((f ∘ (d.chart ι).symm) ∘ (fun y : ℰ ↦ y + t • ι (0, 1))) := by
    have h1 : ∀ᶠ y in 𝓝 w, y ∈ c.target ι := (c.open_target ι).mem_nhds hw
    have h2 : ∀ᶠ y in 𝓝 w, y + t • ι (0, 1) ∈ d.target ι :=
      (continuousAt_id.add continuousAt_const).eventually ((d.open_target ι).mem_nhds hw')
    filter_upwards [h1, h2] with y hy1 hy2
    have htb := c.turn_in_branch ι ((c.chart ι).map_target hy1) (r := t) (s := t₀) (by
      rw [(c.chart ι).right_inv hy1]; exact hy2)
    rw [(c.chart ι).right_inv hy1] at htb
    exact congrArg f htb
  have hdiff : DifferentiableAt ℝ (f ∘ (d.chart ι).symm) (w + t • ι (0, 1)) := by
    have hh := hf _ d ((d.chart ι).map_target hw')
    rw [(d.chart ι).right_inv hw'] at hh
    exact hh.differentiableAt (by simp)
  have hadd : HasFDerivAt (fun y : ℰ ↦ y + t • ι (0, 1)) (ContinuousLinearMap.id ℝ ℰ) w :=
    (hasFDerivAt_id w).add_const (t • ι (0, 1))
  rw [htrans.fderiv_eq, (hdiff.hasFDerivAt.comp w hadd).fderiv, ContinuousLinearMap.comp_id]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Rotation equivariance of `η s` for `s ∈ {1, -1}` under `rotate o t`. -/
private theorem eta_rotate
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ {f : UnitSphere g → ℂ}, SmoothTest o f → ∀ {s : ℤ}, s = 1 ∨ s = -1 →
      ∀ (t : ℝ) (z : UnitSphere g),
        let η := fun (h : UnitSphere g → ℂ) (y : UnitSphere g) ↦
          (flowDerivative h y - s * Complex.I * horizontalDerivative o h y) / 2
        η f (rotate o t z) =
          Complex.exp (s * t * Complex.I) * η (fun y ↦ f (rotate o t y)) z := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro f hf s hs t z η
  obtain ⟨c, hz, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  let d := c.shift t
  let w := c.chart ι z
  let w' := w + t • ι (0, 1)
  have hw : w ∈ c.target ι := c.read_mem ι hz
  have hw' : w' ∈ d.target ι := c.shift_mem ι t hw
  have hrot_eq : rotate o t z = (d.chart ι).symm w' := c.turn_in_branch ι hz hw'
  have hz' : rotate o t z ∈ d.source := hrot_eq ▸ (d.chart ι).map_target hw'
  have hchart' : d.chart ι (rotate o t z) = w' := by rw [hrot_eq, (d.chart ι).right_inv hw']
  have hder_eq := fderiv_rotate_in_shift g o hf c hw hw'
  have hX1 : flowDerivative f (rotate o t z) = fderiv ℝ (f ∘ (d.chart ι).symm) w' (c.X ι w') := by
    rw [(hf (rotate o t z)).flowDerivative_in_chart hz', hchart']; rfl
  have hH1 : horizontalDerivative o f (rotate o t z) =
      fderiv ℝ (f ∘ (d.chart ι).symm) w' (c.H ι w') := by
    rw [horizontalDerivative_in_chart g o hf d hz', hchart']; rfl
  have hX2 : flowDerivative (fun y ↦ f (rotate o t y)) z =
      fderiv ℝ (f ∘ (d.chart ι).symm) w' (c.X ι w) := by
    rw [(hf.rotate t z).flowDerivative_in_chart hz, hder_eq]
  have hH2 : horizontalDerivative o (fun y ↦ f (rotate o t y)) z =
      fderiv ℝ (f ∘ (d.chart ι).symm) w' (c.H ι w) := by
    rw [horizontalDerivative_in_chart g o (hf.rotate t) c hz, hder_eq]
  obtain ⟨hXs, hHs⟩ := chart_XH_shift g o c w t
  have hXrel : flowDerivative f (rotate o t z) =
      (cos t : ℂ) * flowDerivative (fun y ↦ f (rotate o t y)) z +
      (sin t : ℂ) * horizontalDerivative o (fun y ↦ f (rotate o t y)) z := by
    rw [hX1, hXs, map_add, map_smul, map_smul, hX2, hH2]
    simp [Complex.real_smul]
  have hHrel : horizontalDerivative o f (rotate o t z) =
      -(sin t : ℂ) * flowDerivative (fun y ↦ f (rotate o t y)) z +
      (cos t : ℂ) * horizontalDerivative o (fun y ↦ f (rotate o t y)) z := by
    rw [hH1, hHs, map_add, map_smul, map_smul, hX2, hH2]
    simp [Complex.real_smul]
  dsimp only [η]
  rw [hXrel, hHrel, Complex.ofReal_cos, Complex.ofReal_sin]
  rcases hs with rfl | rfl
  · push_cast
    have hexp : Complex.exp ((1 : ℂ) * (t : ℂ) * Complex.I) =
        Complex.cos (t : ℂ) + Complex.sin (t : ℂ) * Complex.I := by
      rw [one_mul, Complex.exp_mul_I]
    rw [hexp]
    linear_combination
      (Complex.sin (t : ℂ) * horizontalDerivative o (fun y ↦ f (rotate o t y)) z / 2) *
        Complex.I_sq
  · push_cast
    have hexp : Complex.exp (-(1 : ℂ) * (t : ℂ) * Complex.I) =
        Complex.cos (t : ℂ) - Complex.sin (t : ℂ) * Complex.I := by
      have : -(1 : ℂ) * (t : ℂ) * Complex.I = ((-t : ℝ) : ℂ) * Complex.I := by
        push_cast; ring
      rw [this, Complex.exp_mul_I]
      simp [sub_eq_add_neg]
    rw [hexp]
    linear_combination
      (Complex.sin (t : ℂ) * horizontalDerivative o (fun y ↦ f (rotate o t y)) z / 2) *
        Complex.I_sq

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Joint continuity of `(y, t) ↦ fderiv ℝ ((f ∘ rotate o t) ∘ c.chart.symm) y v`
on `c.target × ℝ`. -/
private theorem continuousAt_fderiv_rotate
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ {f : UnitSphere g → ℂ}, SmoothTest o f →
      ∀ (c : AngularFrame o ∞) (v : ℰ) {y₀ : ℰ} {t₀ : ℝ}, y₀ ∈ c.target ι →
        ContinuousAt (fun q : ℰ × ℝ ↦
          fderiv ℝ ((fun z ↦ f (rotate o q.2 z)) ∘ (c.chart ι).symm) q.1 v) (y₀, t₀) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro f hf c v y₀ t₀ hy₀
  let d := c.shift t₀
  have hy₀' : y₀ + t₀ • ι (0, 1) ∈ d.target ι := c.shift_mem ι t₀ hy₀
  have hopen : ∀ᶠ q : ℰ × ℝ in 𝓝 (y₀, t₀),
      q.1 ∈ c.target ι ∧ q.1 + q.2 • ι (0, 1) ∈ d.target ι := by
    have h1 : ContinuousAt (fun q : ℰ × ℝ ↦ q.1) (y₀, t₀) := continuousAt_fst
    have h2 : ContinuousAt (fun q : ℰ × ℝ ↦ q.1 + q.2 • ι (0, 1)) (y₀, t₀) := by fun_prop
    exact (h1.eventually ((c.open_target ι).mem_nhds hy₀)).and
      (h2.eventually ((d.open_target ι).mem_nhds hy₀'))
  have hloc : ContinuousAt (fun q : ℰ × ℝ ↦
      fderiv ℝ (f ∘ (d.chart ι).symm) (q.1 + q.2 • ι (0, 1)) v) (y₀, t₀) := by
    have hh := hf _ d ((d.chart ι).map_target hy₀')
    rw [(d.chart ι).right_inv hy₀'] at hh
    have hmap : ContinuousAt (fun q : ℰ × ℝ ↦ q.1 + q.2 • ι (0, 1)) (y₀, t₀) := by fun_prop
    have hcomp : ContinuousAt (fun q : ℰ × ℝ ↦
        fderiv ℝ (f ∘ (d.chart ι).symm) (q.1 + q.2 • ι (0, 1))) (y₀, t₀) :=
      ContinuousAt.comp (g := fderiv ℝ (f ∘ (d.chart ι).symm))
        (f := fun q : ℰ × ℝ ↦ q.1 + q.2 • ι (0, 1))
        (hh.fderiv_right (m := 1) (by simp)).continuousAt hmap
    exact hcomp.clm_apply continuousAt_const
  refine hloc.congr ?_
  filter_upwards [hopen] with q ⟨hq1, hq2⟩
  rw [fderiv_rotate_in_shift g o hf c hq1 hq2]

/-- Differentiating `dualMode o m f` in an angular chart pulls the directional derivative
under the normalized angular integral. -/
private theorem fderiv_dualMode_in_chart
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ {f : UnitSphere g → ℂ}, SmoothTest o f → ∀ (m : ℤ) (c : AngularFrame o ∞)
      {z : UnitSphere g}, z ∈ c.source → ∀ v : ℰ,
      fderiv ℝ (dualMode o m f ∘ (c.chart ι).symm) (c.chart ι z) v =
        ∫ θ : Θ, AddCircle.fourier m θ *
          fderiv ℝ ((fun y ↦ f (turn o θ y)) ∘ (c.chart ι).symm) (c.chart ι z) v ∂𝕙 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro f hf m c z hz v
  let p := c.chart ι
  let w := p z
  have hsm : SmoothTest o (dualMode o m f) := by
    have hsp := (_root_.GrassmannianYangyang.externalSmoothProjection g o f hf).2 (-m)
    simpa using hsp.1
  have hLHS : HasDerivAt (fun r : ℝ ↦ dualMode o m f (p.symm (w + r • v)))
      (fderiv ℝ (dualMode o m f ∘ p.symm) w v) 0 :=
    ((hsm z c hz).differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt_of_eq 0
      (by simpa using (hasDerivAt_id (0 : ℝ)).smul_const v |>.const_add w) (by simp [w, p])
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (c.open_target ι) w (c.read_mem ι hz)
  let δ : ℝ := ε / (2 * (‖v‖ + 1))
  have hδ : 0 < δ := by positivity
  have hmem : ∀ r ∈ Metric.closedBall (0 : ℝ) δ, w + r • v ∈ c.target ι := fun r hr ↦ by
    apply hball
    rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs]
    have hr' : |r| ≤ δ := by simpa [Metric.mem_closedBall, dist_zero_right] using hr
    calc |r| * ‖v‖ ≤ δ * (‖v‖ + 1) := mul_le_mul hr' (lt_add_one ‖v‖).le (norm_nonneg _) hδ.le
      _ = ε / 2 := by dsimp only [δ]; field_simp
      _ < ε := half_lt_self hε
  let G : ℝ → ℝ → ℂ := fun r t ↦ AddCircle.fourier m (t : Θ) * f (rotate o t (p.symm (w + r • v)))
  let G' : ℝ → ℝ → ℂ := fun r t ↦
    AddCircle.fourier m (t : Θ) * fderiv ℝ ((fun y ↦ f (rotate o t y)) ∘ p.symm) (w + r • v) v
  have hG'_cont : ContinuousOn (fun q : ℝ × ℝ ↦ G' q.1 q.2)
      (Metric.closedBall (0 : ℝ) δ ×ˢ Set.Icc (0 : ℝ) (2 * π)) := fun ⟨r₀, t₀⟩ ⟨hr₀, _⟩ ↦ by
    apply ContinuousAt.continuousWithinAt
    have h1 : ContinuousAt (fun q : ℝ × ℝ ↦ AddCircle.fourier m (q.2 : Θ)) (r₀, t₀) :=
      ((AddCircle.fourier m).continuous.comp
        (QuotientAddGroup.continuous_mk.comp continuous_snd)).continuousAt
    have h3 : ContinuousAt (fun q : ℝ × ℝ ↦
        fderiv ℝ ((fun y ↦ f (rotate o q.2 y)) ∘ p.symm) (w + q.1 • v) v) (r₀, t₀) :=
      ContinuousAt.comp
        (g := fun q : ℰ × ℝ ↦ fderiv ℝ ((fun y ↦ f (rotate o q.2 y)) ∘ p.symm) q.1 v)
        (f := fun q : ℝ × ℝ ↦ (w + q.1 • v, q.2))
        (continuousAt_fderiv_rotate g o hf c v (hmem r₀ hr₀)) (by fun_prop)
    exact h1.mul h3
  have hcomp : IsCompact (Metric.closedBall (0 : ℝ) δ ×ˢ Set.Icc (0 : ℝ) (2 * π)) :=
    (isCompact_closedBall (0 : ℝ) δ).prod isCompact_Icc
  obtain ⟨C, hC⟩ := hcomp.exists_bound_of_continuousOn hG'_cont
  have hG_cont : ∀ r : ℝ, Continuous (G r) := fun r ↦
    ((AddCircle.fourier m).continuous.comp QuotientAddGroup.continuous_mk).mul
      (hf.continuous.comp ((continuous_rotate o).comp (continuous_id.prodMk continuous_const)))
  have hint_deriv : HasDerivAt (fun r : ℝ ↦ ∫ t in Set.Ioc (0 : ℝ) (2 * π), G r t)
      (∫ t in Set.Ioc (0 : ℝ) (2 * π), G' 0 t) 0 := by
    refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le (F := G) (F' := G')
      (bound := fun _ ↦ max C 0) (s := Metric.ball (0 : ℝ) δ)
      (Metric.ball_mem_nhds 0 hδ)
      (Eventually.of_forall fun r ↦ (hG_cont r).aestronglyMeasurable)
      ((hG_cont 0).continuousOn.integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self) ?_ ?_
      (integrableOn_const (hs := measure_Ioc_lt_top.ne)) ?_).2
    · have hG'0 : ContinuousOn (G' 0) (Set.Icc (0 : ℝ) (2 * π)) :=
        hG'_cont.comp (continuousOn_const.prodMk continuousOn_id)
          (fun t ht ↦ ⟨Metric.mem_closedBall_self hδ.le, ht⟩)
      exact (hG'0.mono Set.Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc
    · exact ae_restrict_of_forall_mem measurableSet_Ioc fun t ht r hr ↦
        (hC (r, t) ⟨Metric.ball_subset_closedBall hr, Set.Ioc_subset_Icc_self ht⟩).trans
          (le_max_left C 0)
    · refine ae_restrict_of_forall_mem measurableSet_Ioc fun t _ r hr ↦ ?_
      have hrm := hmem r (Metric.ball_subset_closedBall hr)
      have hh := hf.rotate t (p.symm (w + r • v)) c (p.map_target hrm)
      rw [p.right_inv hrm] at hh
      have hline : HasDerivAt (fun s : ℝ ↦ w + s • v) v r := by
        simpa using (hasDerivAt_id r).smul_const v |>.const_add w
      exact ((hh.differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt r hline).const_mul _
  have : Fact ((0 : ℝ) < 2 * π) := ⟨by positivity⟩
  have hLHS_eq : ∀ r : ℝ,
      dualMode o m f (p.symm (w + r • v)) =
        (2 * π)⁻¹ • ∫ t in Set.Ioc (0 : ℝ) (2 * π), G r t := fun r ↦ by
    unfold dualMode
    rw [AddCircle.integral_haarAddCircle, ← AddCircle.integral_preimage (2 * π) 0, zero_add]
    congr 1
    exact setIntegral_congr_fun measurableSet_Ioc fun t _ ↦ by simp [G, turn_coe]
  have hRHS_eq : (2 * π)⁻¹ • ∫ t in Set.Ioc (0 : ℝ) (2 * π), G' 0 t =
      ∫ θ : Θ, AddCircle.fourier m θ *
        fderiv ℝ ((fun y ↦ f (turn o θ y)) ∘ p.symm) w v ∂𝕙 := by
    rw [AddCircle.integral_haarAddCircle, ← AddCircle.integral_preimage (2 * π) 0, zero_add]
    congr 1
    refine setIntegral_congr_fun measurableSet_Ioc fun t _ ↦ ?_
    have hfn : (fun y ↦ f (rotate o t y)) = (fun y ↦ f (turn o (t : Θ) y)) :=
      funext fun y ↦ congrArg f (turn_coe o t y).symm
    simp only [G', zero_smul, add_zero, hfn]
  have hLHS' : HasDerivAt (fun r : ℝ ↦ (2 * π)⁻¹ • ∫ t in Set.Ioc (0 : ℝ) (2 * π), G r t)
      (fderiv ℝ (dualMode o m f ∘ p.symm) w v) 0 := by
    simpa only [hLHS_eq] using hLHS
  exact (hLHS'.unique (hint_deriv.const_smul (2 * π)⁻¹)).trans hRHS_eq

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Integrability of the rotated directional derivative on the circle `AddCircle (2 * π)`. -/
private theorem integrable_fderiv_turn
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ {f : UnitSphere g → ℂ}, SmoothTest o f → ∀ (m : ℤ) (c : AngularFrame o ∞)
      {z : UnitSphere g}, z ∈ c.source → ∀ v : ℰ,
      Integrable (fun θ : Θ ↦ AddCircle.fourier m θ *
        fderiv ℝ ((fun y ↦ f (turn o θ y)) ∘ (c.chart ι).symm) (c.chart ι z) v) 𝕙 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro f hf m c z hz v
  have : Fact ((0 : ℝ) < 2 * π) := ⟨by positivity⟩
  have hcont : Continuous (fun θ : Θ ↦ AddCircle.fourier m θ *
      fderiv ℝ ((fun y ↦ f (turn o θ y)) ∘ (c.chart ι).symm) (c.chart ι z) v) := by
    rw [continuous_iff_continuousAt]
    intro θ₀
    obtain ⟨t₀, rfl⟩ := QuotientAddGroup.mk_surjective θ₀
    rw [← (QuotientAddGroup.isOpenQuotientMap_mk (G := ℝ)
      (N := AddSubgroup.zmultiples (2 * π))).continuousAt_comp_iff]
    have hcf : ContinuousAt (fun t : ℝ ↦ AddCircle.fourier m (t : Θ)) t₀ :=
      ((AddCircle.fourier m).continuous.comp QuotientAddGroup.continuous_mk).continuousAt
    have hmap : ContinuousAt (fun t : ℝ ↦ (c.chart ι z, t)) t₀ :=
      continuousAt_const.prodMk continuousAt_id
    have hder : ContinuousAt (fun t : ℝ ↦
        fderiv ℝ ((fun y ↦ f (rotate o t y)) ∘ (c.chart ι).symm) (c.chart ι z) v) t₀ :=
      ContinuousAt.comp
        (g := fun q : ℰ × ℝ ↦ fderiv ℝ ((fun y ↦ f (rotate o q.2 y)) ∘ (c.chart ι).symm) q.1 v)
        (f := fun t : ℝ ↦ (c.chart ι z, t))
        (continuousAt_fderiv_rotate g o hf c v (c.read_mem ι hz)) hmap
    refine (hcf.mul hder).congr (Eventually.of_forall fun t ↦ ?_)
    have hfn : (fun y ↦ f (rotate o t y)) = (fun y ↦ f (turn o (t : Θ) y)) :=
      funext fun y ↦ congrArg f (turn_coe o t y).symm
    dsimp only [Function.comp_apply, Pi.mul_apply]
    rw [hfn]
  exact hcont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

/-- Key commutation identity: `dualMode o k (η s f) = η s (dualMode o (k + s) f)`. -/
private theorem dualMode_eta
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ {f : UnitSphere g → ℂ}, SmoothTest o f → ∀ (k : ℤ) {s : ℤ}, s = 1 ∨ s = -1 →
      let η := fun (h : UnitSphere g → ℂ) (y : UnitSphere g) ↦
        (flowDerivative h y - s * Complex.I * horizontalDerivative o h y) / 2
      dualMode o k (η f) = η (dualMode o (k + s) f) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro f hf k s hs η
  funext z
  obtain ⟨c, hz, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  have hsm : SmoothTest o (dualMode o (k + s) f) := by
    have hsp := (_root_.GrassmannianYangyang.externalSmoothProjection g o f hf).2 (-(k + s))
    simpa using hsp.1
  have hXeq : ∀ θ : Θ,
      fderiv ℝ ((fun y ↦ f (turn o θ y)) ∘ (c.chart ι).symm) (c.chart ι z) (c.X ι (c.chart ι z)) =
        flowDerivative (fun y ↦ f (turn o θ y)) z := fun θ ↦ by
    obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective θ
    have hrt : (fun y ↦ f (turn o (t : Θ) y)) = fun y ↦ f (rotate o t y) :=
      funext fun y ↦ congrArg f (turn_coe o t y)
    rw [hrt, (hf.rotate t z).flowDerivative_in_chart hz]
  have hHeq : ∀ θ : Θ,
      fderiv ℝ ((fun y ↦ f (turn o θ y)) ∘ (c.chart ι).symm) (c.chart ι z) (c.H ι (c.chart ι z)) =
        horizontalDerivative o (fun y ↦ f (turn o θ y)) z := fun θ ↦ by
    obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective θ
    have hrt : (fun y ↦ f (turn o (t : Θ) y)) = fun y ↦ f (rotate o t y) :=
      funext fun y ↦ congrArg f (turn_coe o t y)
    rw [hrt, horizontalDerivative_in_chart g o (hf.rotate t) c hz]
  have hX : flowDerivative (dualMode o (k + s) f) z =
      ∫ θ : Θ, AddCircle.fourier (k + s) θ * flowDerivative (fun y ↦ f (turn o θ y)) z ∂𝕙 := by
    rw [(hsm z).flowDerivative_in_chart hz, fderiv_dualMode_in_chart g o hf (k + s) c hz]
    exact integral_congr_ae (Eventually.of_forall fun θ ↦ by dsimp only; rw [hXeq θ])
  have hH : horizontalDerivative o (dualMode o (k + s) f) z =
      ∫ θ : Θ, AddCircle.fourier (k + s) θ *
        horizontalDerivative o (fun y ↦ f (turn o θ y)) z ∂𝕙 := by
    rw [horizontalDerivative_in_chart g o hsm c hz, fderiv_dualMode_in_chart g o hf (k + s) c hz]
    exact integral_congr_ae (Eventually.of_forall fun θ ↦ by dsimp only; rw [hHeq θ])
  have hintX : Integrable (fun θ : Θ ↦ AddCircle.fourier (k + s) θ *
      flowDerivative (fun y ↦ f (turn o θ y)) z) 𝕙 :=
    (integrable_fderiv_turn g o hf (k + s) c hz (c.X ι (c.chart ι z))).congr
      (Eventually.of_forall fun θ ↦ by dsimp only; rw [hXeq θ])
  have hintH : Integrable (fun θ : Θ ↦ AddCircle.fourier (k + s) θ *
      horizontalDerivative o (fun y ↦ f (turn o θ y)) z) 𝕙 :=
    (integrable_fderiv_turn g o hf (k + s) c hz (c.H ι (c.chart ι z))).congr
      (Eventually.of_forall fun θ ↦ by dsimp only; rw [hHeq θ])
  symm
  dsimp only [η]
  rw [hX, hH, ← integral_const_mul (s * Complex.I),
    ← integral_sub hintX (hintH.const_mul (s * Complex.I)), ← integral_div]
  unfold dualMode
  refine integral_congr_ae (Eventually.of_forall fun θ ↦ ?_)
  dsimp only
  obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective θ
  have hrt : (fun y ↦ f (turn o (t : Θ) y)) = fun y ↦ f (rotate o t y) :=
    funext fun y ↦ congrArg f (turn_coe o t y)
  have hfour : AddCircle.fourier s (t : Θ) = Complex.exp (s * t * Complex.I) := by
    rw [fourier_radians, angularVector_coe, ← Complex.exp_intCast_mul]
    congr 1
    ring
  have heta := eta_rotate g o hf hs t z
  dsimp only at heta
  rw [turn_coe, hrt, heta, ← hfour, AddCircle.fourier_add]
  ring

end Helpers

/-- GE-S2-Fourier provider: mode-shifting, bilinear transport decomposition, and
distributional first-integral characterization via `GE-S2-frame`, `GE-X-blpSmoothProjection`,
and `GE-X-blpExpansion`. -/
theorem transportModes
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : GrassmannianYangyang.SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ u : (UnitSphere g → ℂ) → ℂ, (verticalModes g o u).1 →
    let mode := (verticalModes g o u).2.1
    let η := fun (s : ℤ) (f : UnitSphere g → ℂ) (z : UnitSphere g) ↦
      (flowDerivative f z - s * Complex.I * horizontalDerivative o f z) / 2
    (∀ k s : ℤ, s = 1 ∨ s = -1 →
      HasMode o (fun f ↦ -mode k (η s f)) (k + s) (fun f ↦ -mode k (η s f))) ∧
    (∀ (k : ℤ) (f : UnitSphere g → ℂ), SmoothTest o f →
      u (flowDerivative (dualMode o k f)) =
      mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f)) ∧
    (WeakFirstIntegral o u ↔ ∀ (k : ℤ) (f : UnitSphere g → ℂ), SmoothTest o f →
      mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f) = 0) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro u hu mode η
  have hsmooth_proj : ∀ (f : UnitSphere g → ℂ) (k : ℤ),
      SmoothTest o f → SmoothTest o (dualMode o k f) := fun f k hf ↦ by
    have hsp := (_root_.GrassmannianYangyang.externalSmoothProjection g o f hf).2 (-k)
    simpa using hsp.1
  have hmode_eta : ∀ (k s : ℤ), s = 1 ∨ s = -1 → ∀ f, SmoothTest o f →
      dualMode o k (η s f) = η s (dualMode o (k + s) f) :=
    fun k s hs f hf ↦ dualMode_eta g o hf k hs
  have h1 : ∀ k s : ℤ, s = 1 ∨ s = -1 →
      HasMode o (fun f ↦ -mode k (η s f)) (k + s) (fun f ↦ -mode k (η s f)) := by
    intro k s hs f hf
    change -u (dualMode o k (η s (dualMode o (k + s) f))) = -u (dualMode o k (η s f))
    rw [hmode_eta k s hs _ (hsmooth_proj f (k + s) hf), dualMode_dualMode,
      ite_eq_left rfl, ← hmode_eta k s hs f hf]
  have hX_split : ∀ (h : UnitSphere g → ℂ),
      flowDerivative h = fun z ↦ η 1 h z + η (-1) h z := fun h ↦ by
    funext z; dsimp only [η]; push_cast; ring
  have h2 : ∀ (k : ℤ) (f : UnitSphere g → ℂ), SmoothTest o f →
      u (flowDerivative (dualMode o k f)) =
      mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f) := by
    intro k f hf
    have h1eq : η 1 (dualMode o k f) = dualMode o (k - 1) (η 1 f) := by
      have h := (hmode_eta (k - 1) 1 (Or.inl rfl) f hf).symm
      rwa [sub_add_cancel] at h
    have h2eq : η (-1) (dualMode o k f) = dualMode o (k + 1) (η (-1) f) := by
      have h := (hmode_eta (k + 1) (-1) (Or.inr rfl) f hf).symm
      rwa [add_neg_cancel_right] at h
    rw [hX_split (dualMode o k f), h1eq, h2eq]
    exact hu.1 _ _
      (hsmooth_proj _ (k - 1) (smoothTest_eta g o hf 1))
      (hsmooth_proj _ (k + 1) (smoothTest_eta g o hf (-1)))
  have h3 : WeakFirstIntegral o u ↔ ∀ (k : ℤ) (f : UnitSphere g → ℂ), SmoothTest o f →
      mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f) = 0 := by
    constructor
    · intro hW k f hf
      rw [← h2 k f hf]
      exact hW (dualMode o k f) (hsmooth_proj f k hf)
    · intro hM f hf
      have hexp : ∀ h : UnitSphere g → ℂ, SmoothTest o h →
          HasSum (fun k : ℤ ↦ mode k h) (u h) := by
        intro h hh
        obtain ⟨v, _, hv⟩ := _root_.GrassmannianYangyang.externalModeExpansion g o u hu
        obtain ⟨hv_eq, hv_sum⟩ := hv (fun z ↦ conj (h z)) hh.conj
        have hanti_u : u (fun z ↦ conj (conj (h z))) = u h := by
          congr 1; funext z; exact star_star (h z)
        have hterm : ∀ k : ℤ, v k (fun z ↦ conj (conj (h z))) = mode k h := fun k ↦ by
          have hk := hv_eq k
          dsimp only at hk
          rw [hk, dualMode_conj]
          congr 1; funext z; exact star_star (dualMode o k h z)
        have hsum' : HasSum (fun k : ℤ ↦ v k (fun z ↦ conj (conj (h z)))) (u h) := by
          simpa only [hanti_u] using hv_sum
        exact hsum'.congr_fun fun k ↦ (hterm k).symm
      have hs1 : HasSum (fun k : ℤ ↦ mode (k - 1) (η 1 f)) (u (η 1 f)) :=
        (Equiv.subRight (1 : ℤ)).hasSum_iff.mpr (hexp (η 1 f) (smoothTest_eta g o hf 1))
      have hs2 : HasSum (fun k : ℤ ↦ mode (k + 1) (η (-1) f)) (u (η (-1) f)) :=
        (Equiv.addRight (1 : ℤ)).hasSum_iff.mpr (hexp (η (-1) f) (smoothTest_eta g o hf (-1)))
      have hzero : u (η 1 f) + u (η (-1) f) = 0 :=
        (hs1.add hs2).unique (by simpa only [funext fun k ↦ hM k f hf] using hasSum_zero)
      rw [hX_split f, hu.1 _ _ (smoothTest_eta g o hf 1) (smoothTest_eta g o hf (-1)), hzero]
  exact ⟨h1, h2, h3⟩

end GrassmannianYangyang.Provider
