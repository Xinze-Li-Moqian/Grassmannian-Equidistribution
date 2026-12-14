-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Representative.lean (last changed 7f9e95840, sha256 58c6d484dfb374a730dbdeba6df4870f54541bf2d922a57c9f652e8e70b22f25).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Section03.Lemma_3_1.Separation

/-!
# A single representative on the regular locus of a distribution

Local functions agree pointwise on overlaps. The resulting function
is only used locally off the singular support.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {z : UnitTangent 𝓘(ℝ, B) M}
  {f g : UnitTangent 𝓘(ℝ, B) M → ℂ}

variable [T2Space M] [CompactSpace M]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  {m : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure m] [Measure.IsOpenPosMeasure m]
  {U : Set (UnitTangent 𝓘(ℝ, B) M)}
variable {u S : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

omit [T2Space M] [Measure.IsOpenPosMeasure m] in
theorem integrable_local_test (h : ∀ y ∈ U, ContinuousAt f y)
    (hg : SmoothTest o g) (hs : tsupport g ⊆ U) : Integrable (fun y ↦ f y * g y) m := by
  have := UnitTangent.compactSpace IB M
  exact (continuous_mul_local h hg.continuous hs).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

theorem RepresentsOn.eq_on {W : Set SM}
    (h : RepresentsOn o m u f U) (k : RepresentsOn o m u g W)
    (hU : IsOpen U) (hW : IsOpen W) (hz : z ∈ U) (hw : z ∈ W) : f z = g z := by
  apply sub_eq_zero.mp
  apply zero_of_local_tests (m := m) (f := fun y ↦ f y - g y) o (hU.inter hW) ⟨hz,hw⟩
  · exact fun y hy ↦ (h.1 y hy.1).continuousAt.sub (k.1 y hy.2).continuousAt
  intro ψ hψ hs
  have hr := hs.trans inter_subset_left
  have hl := hs.trans inter_subset_right
  have hf := integrable_local_test (m := m) (fun y h' ↦ (h.1 y h').continuousAt) hψ hr
  have hg := integrable_local_test (m := m) (fun y h' ↦ (k.1 y h').continuousAt) hψ hl
  unfold functionPairing
  simp_rw [sub_mul]
  rw [integral_sub hf hg]
  exact sub_eq_zero.mpr ((h.2 ψ hψ hr).symm.trans (k.2 ψ hψ hl))

theorem exists_representative (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (m : Measure SM) [IsFiniteMeasure m] [Measure.IsOpenPosMeasure m] (u : (SM → ℂ) → ℂ) :
    ∃ F : SM → ℂ, ∀ z ∉ singularSupport o m u, ∃ U, IsOpen U ∧ z ∈ U ∧
      RepresentsOn o m u F U := by
  classical
  have h : ∀ z ∉ singularSupport o m u,
      ∃ (W : Set SM) (f : SM → ℂ), IsOpen W ∧ z ∈ W ∧ RepresentsOn o m u f W :=
    fun _ hz ↦ not_not.mp hz
  choose! W H hW using h
  refine ⟨fun y ↦ H y y, ?_⟩
  intro z hz
  obtain ⟨ho,hm,hr⟩ := hW z hz
  have e (y) (hy : y ∈ W z) : H y y = H z y := by
    have hy' : y ∉ singularSupport o m u := fun hn ↦ hn ⟨W z, H z, ho, hy, hr⟩
    obtain ⟨ho',hm',hr'⟩ := hW y hy'
    exact hr'.eq_on hr ho' ho hm' hy
  refine ⟨W z,ho,hm,?_,?_⟩
  · intro y hy
    exact (hr.1 y hy).congr ((ho.eventually_mem hy).mono (fun x hx ↦ e x hx))
  · intro ψ hψ hs
    rw [hr.2 ψ hψ hs]
    apply integral_congr_ae
    filter_upwards with x
    by_cases hx : x ∈ tsupport ψ
    · rw [e x (hs hx)]
    · simp [image_eq_zero_of_notMem_tsupport hx]

end GrassmannianEquidistribution.Surface
