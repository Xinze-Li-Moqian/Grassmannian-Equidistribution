module

public import Grassmannian.Geometry.Riemannian.AnalyticMetric
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Gap
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.LiftSupport
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.PositiveSolutions
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.PositivePart
import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Geometry.OrientationCover.DoubleCover
import Grassmannian.Analysis.Distribution.Representative

/-! # Support inclusion at analytic metrics

The angular series in Proposition 4.2 already has local analytic representatives.
Identify its affine normalization on tests, then use the smooth gap argument.
-/

noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle
open Grassmannian.Surface
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric Grassmannian.OrientationLift

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M]

local notation "IB" => 𝓘(ℝ, B)
variable (g : SmoothMetric B M) (ha : g.IsAnalytic)
local notation "S" => UnitSphere g

include ha in
private theorem analyticSupport_oriented
    (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) :
    {z | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))} ⊆
      (μ : Measure S).support := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let : IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x) := ha.bundle
  let : IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x) :=
    IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  let m : Measure S := liouville g
  obtain ⟨u, hpart, _, _, hnear⟩ := positivePart g o ha μ h
  have hpos := positiveModes g o
  obtain ⟨v, ⟨hv, hvlim⟩, _, hvX, _⟩ := hpos.1 _ (hpos.2 μ h)
  have heq (f : S → ℂ) (hf : SmoothTest o f) : v f = pairing m f + 2 * u f :=
    tendsto_nhds_unique (hvlim f hf) (((hpart.2 f hf).const_mul (2 : ℂ)).const_add (pairing m f))
  have hsing : ∀ w ∈ singularSupport o m v,
      ¬ HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t w)) := by
    intro w hw hc
    obtain ⟨b, hb, hs, hn⟩ := (indexCriterion (B := B) (M := M)).1 g w |>.mp hc
    obtain ⟨U, F, hU, hwU, hF, _⟩ := hnear w b hb hs hn
    refine hw ⟨U, fun y ↦ 1 + 2 * F y, hU, hwU, ?_, ?_⟩
    · intro y hy c hc
      exact contDiffAt_const.add (contDiffAt_const.mul (hF.1 y hy c hc))
    · intro f hf ht
      have hi := integrable_local_test (m := m)
        (fun y hy ↦ (hF.1 y hy).continuousAt) hf ht
      have hi' := hf.continuous.integrable_of_hasCompactSupport
        (μ := m) (HasCompactSupport.of_compactSpace _)
      rw [heq f hf, hF.2 f hf ht]
      unfold functionPairing pairing
      simp only [add_mul, one_mul, mul_assoc]
      rw [integral_add hi' (hi.const_mul _), integral_const_mul]
  intro z hz
  by_contra hs
  obtain ⟨W, F, hW, hOrb, hD, hRec, hX⟩ :=
    regular_of_completion g o μ h z hz hs v hv hvX hvlim hsing
  obtain ⟨hSmooth, hProp⟩ := positiveJacobi_in_gap g o μ F h z W hW hD hX hOrb hRec
  exact (positiveJacobiSolutions g z _
    (hSmooth.of_le (by norm_num : (2 : WithTop ℕ∞) ≤ ∞))
    (fun t ↦ lt_of_lt_of_le (by norm_num) (hProp t).1)
    (fun t ↦ by linarith [(hProp t).2])).2 hz

include ha in
/-- Analytic metrics satisfy the support conclusion without the smooth
singular-support input, including on nonorientable surfaces. -/
public theorem analyticSupportInclusion (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) :
    {z | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))} ⊆
      (μ : Measure S).support := by
  by_cases ho : TauCeti.Orientable IB M
  · obtain ⟨o⟩ : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    exact analyticSupport_oriented g ha o μ h
  · let : ConnectedSpace (TauCeti.Manifold.OrientationCover IB M) :=
      Grassmannian.OrientationLift.connected ho
    have hLift := liftSupport g μ ho h
    have hAdm := ((orientationDoubleCover g).1 μ h).1
    intro z hz
    obtain ⟨w, rfl⟩ := (Grassmannian.OrientationLift.sphereTwoSheeted g).surjective z
    have hw := analyticSupport_oriented (orientationCover g).2.2.1 ha.lift
      (Grassmannian.OrientationLift.canonical B M) _ hAdm (hLift.1 w hz)
    exact hLift.2 ⟨w, hw, rfl⟩

end Grassmannian.Surfaces
