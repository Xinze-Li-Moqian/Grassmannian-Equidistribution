module

public import Grassmannian.Analysis.Microlocal.OneSided
public import Grassmannian.Paper.Theorem_1_3.Alternative.FixedMetricRigidity
import Grassmannian.Analysis.Fourier.Expansion
import Grassmannian.Analysis.Fourier.Projection
import Grassmannian.Analysis.Fourier.Generator
import Grassmannian.Paper.Preliminaries.PositiveModes
import all Grassmannian.Analysis.Fourier.Szego

/-!
# Rigidity for invariant distributions

No positivity, finite-measure representative or absolute continuity is required.
An invariant one-sided distribution is smooth in the conjugate directions.
One constant germ makes it a constant on every smooth test. For real invariant
distributions this implies injectivity of the pair of modes zero and one.
-/

@[expose] public noncomputable section

open scoped ComplexConjugate Distributions RealInnerProductSpace
open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "m₀" => pairing (liouville g)
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)

/-- Smooth regularity for the entire class of one-sided invariant distributions. -/
theorem smooth_oneSided (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o u → WeakFirstIntegral o u →
    (∀ k : ℤ, k < 0 → HasMode o u k (fun _ ↦ 0)) →
    ∃ f : S → ℂ, RepresentsOn o (liouville g) u f K ∧
      ∀ z ∈ K, ∀ t, f (g.flow t z) = f z := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hu hX hn
  obtain ⟨f,hf⟩ := smooth_of_cone g o u hu hX fun c _ _ hw ↦
    hu.nonnegative_waveFront hn c hw
  exact ⟨f,hf,invariant_on_conjugate g o _ _ hX hf⟩

/-- All identities are tested against smooth functions on the entire sphere bundle. -/
def OneSidedRigidity : Prop :=
  letI : R := ⟨g.toRiemannianMetric⟩
  ∀ u : D, IsDistribution o u → WeakFirstIntegral o u →
    (∀ k : ℤ, k < 0 → HasMode o u k (fun _ ↦ 0)) →
      ∃ a : ℂ, ∀ f, SmoothTest o f → u f = a * m₀ f

/-- Two real invariant distributions with the same low modes agree.
The order-one mode is complex, so reality supplies the opposite mode. -/
def LowModeInjectivity : Prop :=
  letI : R := ⟨g.toRiemannianMetric⟩
  ∀ u v : D, IsDistribution o u → IsRealDistribution o u → WeakFirstIntegral o u →
    IsDistribution o v → IsRealDistribution o v → WeakFirstIntegral o v →
    (∀ f, SmoothTest o f → u (dualMode o 0 f) = v (dualMode o 0 f)) →
    (∀ f, SmoothTest o f → u (dualMode o 1 f) = v (dualMode o 1 f)) →
    ∀ f, SmoothTest o f → u f = v f

/-- A common criterion for periodic density and for simultaneous observations. -/
theorem oneSided_of_germ :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, (∀ z ∈ K, SmoothAtDirection o f z) →
      (∀ z ∈ K, ∀ t, f (g.flow t z) = f z) →
      ∃ p ∈ K, ∀ᶠ z in 𝓝 p, f z = f p) →
    OneSidedRigidity g o := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro h u hu hX hn
  obtain ⟨f,hf,hi⟩ := smooth_oneSided g o u hu hX hn
  obtain ⟨p,hp,hc⟩ := h f hf.1 hi
  have hK : IsOpen K := ((indexCriterion (B := B) (M := M)).2.2.1 g).1
  obtain ⟨W,hW,ho,hw⟩ := mem_nhds_iff.mp (inter_mem (hK.mem_nhds hp) hc)
  have hrep : RepresentsOn o (liouville g) u (fun _ ↦ f p) W := by
    refine ⟨fun z _ ↦ smoothTest_const _ z, fun ψ hψ hs ↦ ?_⟩
    rw [hf.2 ψ hψ (fun _ hz ↦ (hW (hs hz)).1)]
    apply integral_congr_ae
    filter_upwards with z
    by_cases hz : z ∈ W
    · exact congrArg (fun x ↦ x * ψ z) (hW hz).2
    · simp only [image_eq_zero_of_notMem_tsupport (mt (@hs z) hz), mul_zero]
  have hglobal := propagate g o u (f p) W hu hX hn ho ⟨p,hw⟩ hrep
  refine ⟨f p,fun ψ hψ ↦ ?_⟩
  rw [hglobal.2 ψ hψ (subset_univ _), functionPairing, pairing, integral_const_mul]

theorem oneSided_of_patch (U : Set S) (hU : IsOpen U) (hne : U.Nonempty)
    (hK : U ⊆ K) (hd : U ⊆ closure (NondegenerateVectors g)) :
    OneSidedRigidity g o := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨p,hp⟩ := hne
  apply oneSided_of_germ g o
  intro f hf hi
  exact ⟨p,hK hp,constant_on_patch g o U p f (hU.mem_nhds hp) hd (hf p (hK hp))
    (fun z hz t _ ↦ hi z (hK hz) t)⟩

/-- The Szegő construction applies to the translated difference of two
distributions. The translation restores exactly the normalized zero mode. -/
theorem lowModes_of_oneSided (h : OneSidedRigidity g o) : LowModeInjectivity g o := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro u v hu hru hXu hv hrv hXv h0 h1
  let w : D := fun f ↦ m₀ f - (v f - u f)
  have hw : IsDistribution o w := (pairing_distribution _).sub (hv.sub hu)
  have hr : IsRealDistribution o w := by
    intro f hf
    simp only [w,pairing_real _ _ hf, hrv _ hf, hru _ hf,map_sub]
  have hL := (positiveModes g o).2 (liouville g) (liouvilleMemAdmissible g)
  have hx : WeakFirstIntegral o w := by
    intro f hf
    simp only [w,hL.2.2.1 f hf,hXu f hf,hXv f hf,sub_zero]
  have hz : HasMode o w 0 m₀ := by
    intro f hf
    simp only [w,liouville_modes g o hf 0,h0 f hf,sub_self,sub_zero,ite_true]
  have ho : HasMode o w 1 (fun _ ↦ 0) := by
    intro f hf
    simp [w,liouville_modes g o hf 1,h1 f hf]
  let F := positiveCompletion (o := o) m₀ w
  have hF : IsDistribution o F := positive_distribution (pairing_distribution _) hw
    (fun hf k ↦ smooth_dualMode hf k) (fun hf ↦ positive_summable (hasSum_dualMode hw hf))
  have hFX : WeakFirstIntegral o F := positive_invariant g o w hw hF hx hz ho
  have hn (k : ℤ) (hk : k < 0) : HasMode o F k (fun _ ↦ 0) := by
    intro f hf
    simp only [F,positive_mode hw (liouville_modes g o hf k),hk.ne,not_lt_of_ge hk.le,ite_false]
  obtain ⟨a,ha⟩ := h F hF hFX hn
  have he : a = 1 := by
    have hh := ha (dualMode o 0 (fun _ ↦ 1)) (smooth_dualMode (smoothTest_const 1) 0)
    unfold F at hh
    rw [positive_mode hw (liouville_modes g o (smoothTest_const 1) 0),
      liouville_modes g o (smoothTest_const 1) 0] at hh
    simpa [pairing] using hh.symm
  intro f hf
  have heq : (F f + conj (F (fun z ↦ conj (f z)))) / 2 = w f :=
    positive_reconstruct (pairing_real _) hr hz (fun ht k ↦ smooth_dualMode ht k) hf
      (hasSum_dualMode hw hf)
  rw [ha _ hf,ha (fun z ↦ conj (f z)) hf.conj,he,one_mul,one_mul,pairing_real _ _ hf,starRingEnd_self_apply] at heq
  unfold w at heq
  linear_combination -heq

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Reversal makes the first mode vanish. Equality on smooth tests which
factor through the base therefore determines a real even first integral. -/
theorem even_distributions_of_projection (h : LowModeInjectivity g o) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ u v : D, IsDistribution o u → IsRealDistribution o u → WeakFirstIntegral o u →
      IsDistribution o v → IsRealDistribution o v → WeakFirstIntegral o v →
      (∀ f, SmoothTest o f → u (f ∘ g.reverse) = u f) →
      (∀ f, SmoothTest o f → v (f ∘ g.reverse) = v f) →
      (∀ H : M → ℂ, SmoothTest o (H ∘ g.base) → u (H ∘ g.base) = v (H ∘ g.base)) →
      ∀ f, SmoothTest o f → u f = v f := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro u v hu hru hXu hv hrv hXv heu hev hp
  refine h u v hu hru hXu hv hrv hXv ?_ ?_
  · intro f hf
    let H := fun x ↦ ∫ w, f w ∂(g.angular x : Measure S)
    have he : dualMode o 0 f = H ∘ g.base := by
      funext z
      rw [dualMode_zero]
      change _ = ∫ w, f w ∂(UnitTangent.angularLaw (I := 𝓘(ℝ, B)) (M := M) z.val.proj :
        Measure S)
      rw [← map_turn_haar o z]
      exact (integral_map ((continuous_turn o).comp
        (continuous_id.prodMk continuous_const)).measurable.aemeasurable
        hf.continuous.aestronglyMeasurable).symm
    rw [he]
    exact hp H (by rw [← he]; exact smooth_dualMode hf 0)
  · intro f hf
    have h₁ (w : D) (hw : IsDistribution o w)
        (he : ∀ ψ, SmoothTest o ψ → w (ψ ∘ g.reverse) = w ψ) :
        w (dualMode o 1 f) = 0 := by
      have hψ := smooth_dualMode hf 1
      have heq : (dualMode o 1 f) ∘ g.reverse = fun z ↦ (-1 : ℂ) * dualMode o 1 f z := by
        funext z
        rw [Function.comp_apply,neg_one_mul]
        exact dualMode_turn_pi odd_one f z
      have hi := he _ hψ
      rw [heq,hw.2.1 _ _ hψ,neg_one_mul] at hi
      exact neg_eq_self.mp hi
    exact (h₁ u hu heu).trans (h₁ v hv hev).symm

omit [ConnectedSpace M] in
/-- Fix any probability on the base. There is at most one invariant
reversal-symmetric probability on the sphere bundle above it. -/
theorem probabilities_of_projection (h : LowModeInjectivity g o) (ρ : ProbabilityMeasure M) :
    (admissibleProbabilities g.flow g.reverse g.base ρ).Subsingleton := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent 𝓘(ℝ,B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ,B) M) := g.sphereBorel
  have := g.sphere_compact
  have hsurj : Function.Surjective g.base := fun x ↦
    ⟨UnitTangent.framedDirection (I := 𝓘(ℝ,B)) (M := M) ⟨x, UnitTangent.frameAtPoint x⟩ 0, rfl⟩
  have aux (μ : ProbabilityMeasure S) (hμ : IsAdmissible g.flow g.reverse g.base ρ μ) :
      WeakFirstIntegral o (pairing μ.toMeasure) ∧
      (∀ f, SmoothTest o f → pairing μ.toMeasure (f ∘ g.reverse) = pairing μ.toMeasure f) ∧
      (∀ H : M → ℂ, Continuous H → pairing μ.toMeasure (H ∘ g.base) = ∫ x, H x ∂(ρ : Measure M)) := by
    refine ⟨fun f hf ↦ integral_flowDerivative_zero
      (fun t ↦ congrArg ProbabilityMeasure.toMeasure (hμ.flowInvariant t)) hf, ?_, ?_⟩
    · intro f hf
      have he : (μ : Measure S).map g.reverse = (μ : Measure S) :=
        congrArg ProbabilityMeasure.toMeasure hμ.reversalInvariant
      simp only [pairing, Function.comp_apply]
      rw [← integral_map g.reverse.continuous.measurable.aemeasurable
        hf.continuous.aestronglyMeasurable, he]
    · intro H hH
      have he : (μ : Measure S).map g.base = (ρ : Measure M) :=
        congrArg ProbabilityMeasure.toMeasure hμ.areaProjection
      simp only [pairing, Function.comp_apply]
      rw [← integral_map g.base.continuous.measurable.aemeasurable hH.aestronglyMeasurable, he]
  intro μ hμ ν hν
  obtain ⟨hXu,heu,hpu⟩ := aux μ hμ
  obtain ⟨hXv,hev,hpv⟩ := aux ν hν
  apply probability_eq_of_smooth_tests g o μ ν
  apply even_distributions_of_projection g o h _ _ (pairing_distribution _) (pairing_real _)
    hXu (pairing_distribution _) (pairing_real _) hXv heu hev
  intro H hH
  have hc : Continuous H :=
    (g.base.continuous.isClosedMap.isQuotientMap g.base.continuous hsurj).continuous_iff.mpr
      hH.continuous
  exact (hpu H hc).trans (hpv H hc).symm

/-- Specialize the projection theorem to normalized area. -/
theorem probabilities_of_lowModes (h : LowModeInjectivity g o) :
    g.admissible = {g.liouville} := by
  ext μ
  rw [Set.mem_singleton_iff]
  constructor
  · exact fun hμ ↦ probabilities_of_projection g o h g.areaProbability hμ (liouvilleMemAdmissible g)
  · rintro rfl
    exact liouvilleMemAdmissible g

end Grassmannian.Surfaces.Alternative

