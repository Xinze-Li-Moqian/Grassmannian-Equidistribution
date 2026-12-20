module

public import Grassmannian.Analysis.Distribution.Representative
public import Grassmannian.Analysis.Fourier.Tests.Bump
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct

/-!
# Locality for smooth representatives

Cut a test into two pieces by an angular test identically one on a
smaller patch. A finite cover of its support suffices for gluing, even
if the chosen open set is disconnected.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter MeasureTheory
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent IB M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

/-- A test with a prescribed support bound, equal to one on a neighbourhood. -/
theorem exists_direction_cutoff (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    {U : Set SM} {z : SM} (hU : U ∈ 𝓝 z) :
    ∃ (χ : SM → ℂ) (V : Set SM), SmoothTest o χ ∧ tsupport χ ⊆ U ∧
      IsOpen V ∧ z ∈ V ∧ ∀ y ∈ V, χ y = 1 := by
  obtain ⟨ψ,hψ,hs,_,hz⟩ := exists_direction_bump o hU
  let ρ : ContDiffBump (1 : ℂ) := ⟨1/4,1/2,by norm_num,by norm_num⟩
  let χ := fun y ↦ (ρ (ψ y : ℂ) : ℂ)
  have hm : SmoothTest o χ := by
    intro y c hy
    exact Complex.ofRealCLM.contDiff.contDiffAt.comp _
      (ρ.contDiffAt.comp _ (hψ y c hy))
  have hb : tsupport χ ⊆ U := by
    apply Subset.trans _ hs
    apply closure_mono
    intro y hy
    by_contra h
    have he : ψ y = 0 := not_ne_iff.mp h
    have hρ : ρ 0 = 0 := by
      apply not_ne_iff.mp
      change (0 : ℂ) ∉ Function.support ρ
      rw [ρ.support_eq]
      norm_num [Metric.mem_ball,ρ]
    exact hy (by simp [χ,he,hρ])
  have ht : Tendsto (fun y ↦ (ψ y : ℂ)) (𝓝 z) (𝓝 1) := by
    simpa only [hz,Complex.ofReal_one] using hψ.continuous.tendsto z
  have hone : ∀ᶠ y in 𝓝 z, χ y = 1 :=
    (ht.eventually ρ.eventuallyEq_one).mono fun y h ↦ by
      change ρ (ψ y : ℂ) = 1 at h
      simp [χ,h]
  obtain ⟨V,hV,ho,hz⟩ := mem_nhds_iff.mp hone
  exact ⟨χ,V,hm,hb,ho,hz,fun _ hy ↦ hV hy⟩

variable [CompactSpace M] [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)]
  [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  {m : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure m]
  {u : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ} {F : UnitTangent 𝓘(ℝ, B) M → ℂ}
  {W : Set (UnitTangent 𝓘(ℝ, B) M)}

/-- A function representing a distribution locally on W represents it on W. -/
theorem representsOn_of_local (hu : IsDistribution o u)
    (hl : ∀ z ∈ W, ∃ U : Set SM, IsOpen U ∧ z ∈ U ∧ RepresentsOn o m u F U) :
    RepresentsOn o m u F W := by
  classical
  let _ := UnitTangent.compactSpace IB M
  choose U ho hz hr using fun z : W ↦ hl z z.property
  have hs : ∀ z ∈ W, SmoothAtDirection o F z := fun z h ↦ (hr ⟨z,h⟩).1 z (hz ⟨z,h⟩)
  refine ⟨hs,?_⟩
  choose χ V hχ hU hV hv hone using fun i : W ↦
    exists_direction_cutoff o ((ho i).mem_nhds (hz i))
  intro ψ hψ hw
  obtain ⟨s,hcover⟩ := (isClosed_tsupport ψ).isCompact.elim_finite_subcover V hV
    (fun z h ↦ mem_iUnion.mpr ⟨⟨z,hw h⟩,hv ⟨z,hw h⟩⟩)
  induction s using Finset.induction_on generalizing ψ with
  | empty =>
    have he : ψ = fun _ ↦ 0 := by
      funext z
      exact image_eq_zero_of_notMem_tsupport (fun h ↦ by simpa using hcover h)
    rw [he]
    have hu0 := hu.2.1 0 (fun _ ↦ 0) (smoothTest_const 0)
    simpa [functionPairing] using hu0
  | @insert i s _ ih =>
    let p := fun y ↦ χ i y * ψ y
    let q := fun y ↦ (1 - χ i y) * ψ y
    have hp : SmoothTest o p := (hχ i).mul hψ
    have hneg : SmoothTest o (fun y ↦ 1 - χ i y) :=
      fun y c hy ↦ contDiffAt_const.sub (hχ i y c hy)
    have hq : SmoothTest o q := hneg.mul hψ
    have hpu : tsupport p ⊆ U i := tsupport_mul_subset_left.trans (hU i)
    have hqψ : tsupport q ⊆ tsupport ψ := tsupport_mul_subset_right
    have hqs : tsupport q ⊆ ⋃ j ∈ s, V j := by
      intro z hz
      obtain ⟨j,hj,hzj⟩ := mem_iUnion₂.mp (hcover (hqψ hz))
      rcases Finset.mem_insert.mp hj with h|h
      · subst j
        exfalso
        refine (notMem_tsupport_iff_eventuallyEq.mpr ?_) hz
        filter_upwards [(hV i).eventually_mem hzj] with y hy
        simp [q,hone i y hy]
      · exact mem_iUnion₂.mpr ⟨j,h,hzj⟩
    have hsum : ψ = fun y ↦ p y + q y := by funext y; simp [p,q,sub_mul]
    have hip := integrable_local_test (m := m) (fun z h ↦ ((hr i).1 z h).continuousAt) hp hpu
    have hiq := integrable_local_test (m := m) (fun z h ↦ (hs z h).continuousAt) hq (hqψ.trans hw)
    calc
      u ψ = u p + u q := hsum ▸ hu.1 _ _ hp hq
      _ = functionPairing m F p + functionPairing m F q := by
        rw [(hr i).2 _ hp hpu, ih q hq (hqψ.trans hw) hqs]
      _ = functionPairing m F ψ := by
        simp only [functionPairing, hsum, mul_add]
        exact (integral_add hip hiq).symm

end Grassmannian.Surface
