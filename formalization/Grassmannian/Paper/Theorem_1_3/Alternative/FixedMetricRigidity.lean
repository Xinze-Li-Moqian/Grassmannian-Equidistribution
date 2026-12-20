module

public import Grassmannian.Paper.Theorem_1_3.Alternative.SmoothRegularity
public import Grassmannian.Paper.Theorem_1_3.Alternative.TransverseSection

/-!
# A fixed oriented metric

A single constant germ in the regular set of each smooth invariant
representative suffices. The hypothesis on a dense set of returns is
needed only on one nonempty open subset of the conjugate directions.
-/

@[expose] public noncomputable section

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
local notation "Θ" => AddCircle (2 * π)
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)

open scoped ComplexConjugate

/-- A zero average first integral with one-sided spectrum and a constant
germ vanishes, including on tests supported outside the regular set. -/
theorem zero_of_constant_germ (u : D) (f : S → ℂ) (p : S) (hp : p ∈ K) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o u → WeakFirstIntegral o u →
    (∀ k : ℤ, k ≤ 0 → HasMode o u k (fun _ ↦ 0)) →
    RepresentsOn o (liouville g) u f K → (∀ᶠ z in 𝓝 p, f z = f p) →
    ∀ ψ, SmoothTest o ψ → u ψ = 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hd hX hmode hf he
  have hK : IsOpen K := ((indexCriterion (B := B) (M := M)).2.2.1 g).1
  obtain ⟨W,hW,ho,hw⟩ := mem_nhds_iff.mp (inter_mem (hK.mem_nhds hp) he)
  have hrep : RepresentsOn o (liouville g) u (fun _ ↦ f p) W := by
    refine ⟨fun z _ ↦ smoothTest_const _ z, fun ψ hψ hs ↦ ?_⟩
    rw [hf.2 ψ hψ (fun _ hz ↦ (hW (hs hz)).1)]
    apply integral_congr_ae
    filter_upwards with z
    by_cases hz : z ∈ W
    · exact congrArg (fun x ↦ x * ψ z) (hW hz).2
    · simp only [image_eq_zero_of_notMem_tsupport (mt (@hs z) hz), mul_zero]
  have hu := propagate g o u (f p) W hd hX (fun k hk ↦ hmode k hk.le) ho ⟨p,hw⟩ hrep
  have hzero := hmode 0 le_rfl (fun _ ↦ 1) (smoothTest_const 1)
  have hav : dualMode o 0 (fun _ ↦ 1) = fun _ ↦ 1 := by funext z; simp [dualMode_zero]
  rw [hav, hu.2 _ (smoothTest_const 1) (subset_univ _)] at hzero
  have hp0 : f p = 0 := by simpa [functionPairing] using hzero
  intro ψ hψ
  rw [hu.2 _ hψ (subset_univ _)]
  simp [functionPairing,hp0]

/-- Reduction to a constant germ. The probability in this argument is
arbitrary, even when the density input comes from a particular limit. -/
theorem oriented_of_germ :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, (∀ z ∈ K, SmoothAtDirection o f z) →
      (∀ z ∈ K, ∀ t, f (g.flow t z) = f z) →
      ∃ p ∈ K, ∀ᶠ z in 𝓝 p, f z = f p) →
    admissible g = {liouville g} := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hpatch
  ext μ
  rw [Set.mem_singleton_iff]
  constructor
  · intro hμ
    obtain ⟨F,_,hd,hX,hm,hs,hreal⟩ := positivePart_smooth g o μ hμ
    obtain ⟨f,hf⟩ := smooth_positive g o μ _ hd hX hs
    obtain ⟨p,hp,hc⟩ := hpatch f hf.1 (invariant_on_conjugate g o _ f hX hf)
    have hu := zero_of_constant_germ g o _ f p hp hd hX
      (fun k hk ↦ hm k (hk.trans zero_le_one)) hf hc
    apply probability_eq_of_smooth_tests g o μ (liouville g)
    intro ψ hψ
    rw [hreal ψ hψ, hu ψ hψ, hu (fun z ↦ conj (ψ z)) hψ.conj, map_zero, add_zero, add_zero]
  · rintro rfl
    exact liouvilleMemAdmissible g

include o in
/-- No restriction is imposed on the dynamics outside the chosen patch. -/
theorem oriented_on_patch (U : Set S) (hU : IsOpen U) (hne : U.Nonempty)
    (hK : U ⊆ K) (hd : U ⊆ closure (NondegenerateVectors g)) :
    admissible g = {liouville g} := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨p,hp⟩ := hne
  apply oriented_of_germ g o
  intro f hf hi
  exact ⟨p,hK hp,constant_on_patch g o U p f (hU.mem_nhds hp) hd (hf p (hK hp))
    (fun z hz t _ ↦ hi z (hK hz) t)⟩

end Grassmannian.Surfaces.Alternative
