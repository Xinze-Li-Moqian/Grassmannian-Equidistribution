module

public import Grassmannian.Analysis.Microlocal.OneSided

/-!
# Reflection of the one-sided estimate

Complex conjugation interchanges opposite angular modes. On local
distributions its effect on the wave front set is reflection in frequency.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace Module TestFunction Distribution
open scoped Distributions RealInnerProductSpace ContDiff Manifold Topology ComplexConjugate

namespace Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {u : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "V" => L (0,1)
local notation "S" => UnitTangent 𝓘(ℝ, B) M

theorem TestNull.conjugate {ψ : ℕ → S → ℂ} (h : TestNull o ψ) :
    TestNull o (fun n z ↦ conj (ψ n z)) := by
  refine ⟨fun n ↦ (h.1 n).conj,?_, fun c K hc hs k ↦ ?_⟩
  · rw [Metric.tendstoUniformly_iff]
    intro ε he
    filter_upwards [Metric.tendstoUniformly_iff.mp h.2.1 ε he] with n hn z
    simpa using hn z
  · rw [Metric.tendstoUniformlyOn_iff]
    intro ε he
    filter_upwards [Metric.tendstoUniformlyOn_iff.mp (h.2.2 c K hc hs k) ε he] with n hn z hz
    have ha := Complex.conjLIE.norm_iteratedFDeriv_comp_left (ψ n ∘ (c.chart L).symm) z k
    simp only [Pi.zero_apply, dist_zero_left] at hn ⊢
    exact ha.trans_lt (hn z hz)

theorem IsDistribution.conjugate (hu : IsDistribution o u) :
    IsDistribution o (fun f ↦ conj (u (fun z ↦ conj (f z)))) := by
  refine ⟨fun f g hf hg ↦ ?_, fun a f hf ↦ ?_, fun ψ hψ ↦ ?_⟩
  · simp only [map_add, hu.1 (fun z ↦ conj (f z)) (fun z ↦ conj (g z)) hf.conj hg.conj]
  · simp only [map_mul, hu.2.1 (conj a) (fun z ↦ conj (f z)) hf.conj,starRingEnd_self_apply]
  · have ht := (Complex.continuous_conj.tendsto 0).comp (hu.2.2 _ hψ.conjugate)
    simpa only [Function.comp_def,map_zero] using ht

variable [CompactSpace M] [T2Space M]

/-- The corresponding half-cone for a distribution supported in modes k ≤ 0. -/
theorem IsDistribution.nonpositive_waveFront (hu : IsDistribution o u)
    (hp : ∀ k : ℤ, 0 < k → HasMode o u k (fun _ ↦ 0))
    (c : AngularFrame o ∞) {z ξ : E} (hw : (z,ξ) ∈ (chartDist o u hu c).waveFrontSet) :
    ⟪ξ,V⟫ ≤ 0 := by
  let w := fun f : S → ℂ ↦ conj (u (fun z ↦ conj (f z)))
  have hneg (k : ℤ) (hk : k < 0) : HasMode o w k (fun _ ↦ 0) := by
    intro f hf
    unfold w
    rw [← dualMode_conj,hp (-k) (neg_pos.mpr hk) (fun z ↦ conj (f z)) hf.conj,map_zero]
  have he : chartDist o w hu.conjugate c =
      mapCLM Complex.conjCLE.toContinuousLinearMap (chartDist o u hu c) := by
    ext ψ
    rw [chartDist_apply, mapCLM_apply, chartDist_apply]
    change conj (u _) = conj (u _)
    congr 2
    funext y
    by_cases hy : y ∈ c.source <;> simp [hy]
  have hh : (z,-ξ) ∈ (chartDist o w hu.conjugate c).waveFrontSet := by
    rw [he,waveFrontSet_conj]
    simpa using hw
  simpa using hu.conjugate.nonnegative_waveFront hneg c hh

end Grassmannian.Surface

