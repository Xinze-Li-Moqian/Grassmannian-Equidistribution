module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Minors
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.WeakGap
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.LiftSupport
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.FlowInvariance
import Grassmannian.Paper.Preliminaries.NegativeIndex
import Grassmannian.MeasureTheory.Disintegration.SurfaceDisintegration
import Grassmannian.Analysis.Fourier.AngularTests
import TauCeti.MeasureTheory.Measure.Support
import Grassmannian.Geometry.OrientationCover.DoubleCover

/-!
# Lemma 3.1: Support on conjugate directions (`GE-L3.1`)

Provides `Grassmannian.Surfaces.supportInclusion`: for every smooth
metric `g` on a closed connected surface `M` and every admissible probability
`μ ∈ admissible g`, every direction whose complete geodesic has conjugate points
lies in the closed support of `μ`.
-/

noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open scoped Grassmannian.OrientationLift

namespace Grassmannian.Surfaces

section Helpers

open Transport Surface StrictPositive Bundle

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]

/-- Steps 1–2: oriented support inclusion on an arbitrary closed connected surface. -/
private theorem supportInclusion_oriented
    {N : Type*} [TopologicalSpace N] [ChartedSpace B N]
    [IsManifold 𝓘(ℝ, B) ∞ N] [CompactSpace N] [T2Space N] [SecondCountableTopology N]
    [MeasurableSpace N] [BorelSpace N] [ConnectedSpace N]
    (k : SmoothMetric B N) (o : Orientation 𝓘(ℝ, B) N (Fin 2))
    (ν : ProbabilityMeasure (UnitSphere k)) (hν : ν ∈ admissible k) :
    {z | HasConjugatePoints k (fun t ↦ baseProjection k (geodesicFlow k t z))} ⊆
      (ν : Measure (UnitSphere k)).support := by
  intro z hz
  by_contra hs
  let : RiemannianBundle (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨k.toRiemannianMetric⟩
  obtain ⟨β, hβ, hcomp, hn⟩ := (conjugateDirection_iff_negativeIndex k z).mp hz
  obtain ⟨s,l,r,a,b,c,ha,hb,hc,hY⟩ := relation k o z
    (Measure.isClosed_support.isOpen_compl.mem_nhds hs)
    (hβ.of_le (by simp : (1 : WithTop ℕ∞) ≤ ∞)) hcomp hn
  have had := adjoint k o ha.1 hb.1 hc.1 s l r hY
  have hpos := positiveModes k o
  obtain ⟨u, ⟨hu, huLim⟩, huRe, huX, -⟩ := hpos.1 _ (hpos.2 ν hν)
  let φ := geodesicFlow k
  let D := fun (t : ℝ) f x ↦ (Y k o t f x : ℂ)
  have positive (t : ℝ) (f : UnitSphere k → ℝ) (hf : Test k o f)
      (hp : ∀ x, 0 ≤ f x) (hfz : 0 < f z) (ht : tsupport f ⊆ ν.toMeasure.supportᶜ) :
      0 < (u (D t f)).im := by
    have hf' := smoothTest_comp_flow o hf (-t)
    have he : D t f = fun x ↦ verticalDerivative o
        (fun w ↦ (f (φ (-t) w) : ℂ)) (φ t x) := funext (Y_cast k o hf t)
    erw [he, global_flow_invariance o u hu huX hf'.vertical t]
    apply weakGap k o ν hν u huLim huRe (fun x ↦ f (φ (-t) x)) hf' (fun _ ↦ hp _)
    · exact ⟨φ t z, by simpa only [← φ.map_add, neg_add_cancel, Flow.map_zero_apply] using hfz⟩
    · intro x hx hmem
      exact ht (tsupport_comp_subset_preimage f (φ.continuous_toFun (-t)) hx)
        ((k.support_flow_iff hν (-t) x).mpr hmem)
  have hp := add_pos (add_pos (positive s a ha.1 ha.2.1 ha.2.2.1 ha.2.2.2)
    (positive l b hb.1 hb.2.1 hb.2.2.1 hb.2.2.2))
    (positive r c hc.1 hc.2.1 hc.2.2.1 hc.2.2.2)
  have ha' : SmoothTest o (D s a) := ha.1.transported k o s
  have hb' : SmoothTest o (D l b) := hb.1.transported k o l
  have hc' : SmoothTest o (D r c) := hc.1.transported k o r
  have he : (fun x ↦ D s a x + D l b x + D r c x) = fun _ ↦ (0 : ℂ) := by
    funext x
    simp only [D, ← Complex.ofReal_add, had x, Complex.ofReal_zero]
  have hzero : u (fun _ ↦ 0) = 0 := by simpa using hu.2.1 0 _ ha'
  rw [← Complex.add_im, ← Complex.add_im, ← hu.1 _ _ ha' hb',
    ← hu.1 _ _ (ha'.add hb') hc', he, hzero, Complex.zero_im] at hp
  exact lt_irrefl _ hp

/-- Step 2 helper: extract a `Fin 2`-indexed orientation from `TauCeti.Orientable`. -/
private theorem exists_orientation_fin2
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (ho : TauCeti.Orientable 𝓘(ℝ, B) M) :
    Nonempty (Orientation 𝓘(ℝ, B) M (Fin 2)) := by
  have hdim : finrank ℝ B = 2 := Fact.out
  obtain ⟨o⟩ := ho
  rw [← hdim]
  exact o

omit [Fact (finrank ℝ B = 2)] in
/-- Step 3 helper: the orientation double cover of a connected surface is nonempty. -/
private theorem orientationCover_nonempty
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [ConnectedSpace M] :
    Nonempty (OrientationCover 𝓘(ℝ, B) M) := by
  obtain ⟨x, _⟩ := (Grassmannian.OrientationLift.twoSheeted B M).surjective
    (Classical.arbitrary M)
  exact ⟨x⟩

end Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
variable (μ : ProbabilityMeasure (UnitSphere g))

/-- Proof of `Grassmannian.Surfaces.supportInclusion` (`GE-L3.1`). -/
public theorem supportInclusion
    (h : μ ∈ admissible g) :
    {z | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))} ⊆
      (μ : Measure S).support := by
  by_cases ho : TauCeti.Orientable 𝓘(ℝ, B) M
  · obtain ⟨o⟩ := exists_orientation_fin2 (B := B) (M := M) ho
    exact supportInclusion_oriented g o μ h
  · have _ : Nonempty (OrientationCover 𝓘(ℝ, B) M) :=
      orientationCover_nonempty (B := B) (M := M)
    have _ : ConnectedSpace (OrientationCover 𝓘(ℝ, B) M) :=
      Grassmannian.OrientationLift.connected ho
    have hLift := Grassmannian.Surfaces.liftSupport g μ ho h
    have hAdm : (orientationCover g).2.2.2.2.2 μ ∈ admissible (orientationCover g).2.2.1 :=
      ((Grassmannian.Surfaces.orientationDoubleCover g).1 μ h).1
    intro z hz
    obtain ⟨w, rfl⟩ :=
      (Grassmannian.OrientationLift.sphereTwoSheeted g).surjective z
    have hwConj := hLift.1 w hz
    have hwSupp := supportInclusion_oriented (orientationCover g).2.2.1
      (Grassmannian.OrientationLift.canonical B M)
      ((orientationCover g).2.2.2.2.2 μ) hAdm hwConj
    exact hLift.2 ⟨w, hwSupp, rfl⟩

end Grassmannian.Surfaces
