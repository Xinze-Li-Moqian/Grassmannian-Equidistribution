module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_6.Szego
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_6.Admissible
public import GrassmannianEquidistribution.Paper.External.Liouville

/-!
# Lemma 2.6 (`lem:positive-modes`)

S is the nonnegative projector. The two terms at the boundary of
its commutator are computed on the actual modes, including −1.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric
local notation "IB" => 𝓘(ℝ, B)
open Finset Surface
open scoped ComplexConjugate
namespace SmoothMetric

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  {μ : ProbabilityMeasure g.Sphere}

/-- The positive-series identity, its real part, the transport equation
and both low modes, for arbitrary real distributions. -/
theorem positive_modes (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ u : (g.Sphere → ℂ) → ℂ, IsDistribution o u → IsRealDistribution o u →
      WeakFirstIntegral o u → HasMode o u 0 (pairing g.liouville) →
      HasMode o u 1 (fun _ ↦ 0) →
      ∃ F : (g.Sphere → ℂ) → ℂ, IsDistribution o F ∧
        (∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦ pairing g.liouville f +
          2 * ∑ k ∈ range n, u (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (F f))) ∧
        (∀ f, SmoothTest o f → (F f + conj (F (fun z ↦ conj (f z)))) / 2 = u f) ∧
        WeakFirstIntegral o F ∧ HasMode o F 0 (pairing g.liouville) ∧
        HasMode o F 1 (fun _ ↦ 0) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  intro u hu hr hX h0 h1
  have hc := hp g o
  have hn := negative_first_zero hr hc h1
  let m := (g.liouville : Measure g.Sphere)
  have a0 : HasMode o u 0 (functionPairing m (fun _ ↦ 1)) := by
    intro f hf
    simpa only [functionPairing, one_mul, m, pairing] using h0 _ hf
  have b0 : HasMode o u (-1) (functionPairing m (fun _ ↦ 0)) := by
    intro f hf
    rw [hn _ hf]
    simp [functionPairing]
  have c0 : HasMode o u 1 (functionPairing m (fun _ ↦ 0)) := by
    intro f hf
    rw [h1 _ hf]
    simp [functionPairing]
  obtain ⟨S,hS,hSX⟩ := hs g o u _ _ _ hu hX (smoothTest_const 1)
    (smoothTest_const 0) (smoothTest_const 0) a0 b0 c0
  have hW : WeakFirstIntegral o S := by
    intro f hf
    have hx := hSX _ hf
    simpa [functionPairing, horizontalDerivative, verticalDerivative, flowDerivative] using hx
  have hm := g.liouville_admissible_oriented hl o
  have hm0 := g.zero_admissible o hm
  have hm1 : HasMode o (pairing m) 1 (fun _ ↦ 0) :=
    g.odd_admissible o hp hm odd_one
  have hmX : WeakFirstIntegral o (pairing m) := g.firstIntegral_admissible o hm
  refine ⟨fun f ↦ 2 * S f - pairing m f,
    (hS.1.const_mul 2).sub (pairing_distribution m), ?_, ?_, ?_, ?_, ?_⟩
  · intro f hf
    have ht := ((hS.positive_part hf).const_mul 2).const_add (pairing m f)
    rw [h0 f hf] at ht
    convert ht using 2
    dsimp only [m]
    ring
  · intro f hf
    have hrec := hS.reconstruct hr hc (he g o u hu) hf
    rw [h0 f hf] at hrec
    have hrm := pairing_real (o := o) m _ hf
    dsimp only
    rw [hrm, map_sub, map_mul, map_ofNat, starRingEnd_self_apply]
    dsimp only [m]
    linear_combination hrec
  · intro f hf
    dsimp only
    rw [hW f hf, hmX f hf]
    ring
  · intro f hf
    have ht := hS.nonnegative_mode hu 0 (hc f 0 hf)
    simp only [Nat.cast_zero] at ht
    dsimp only [m]
    rw [ht, h0 _ hf, hm0 _ hf]
    ring
  · intro f hf
    have ht := hS.nonnegative_mode hu 1 (hc f 1 hf)
    simp only [Nat.cast_one] at ht
    dsimp only
    rw [ht, h1 _ hf, hm1 _ hf]
    ring

end SmoothMetric
end GrassmannianEquidistribution
