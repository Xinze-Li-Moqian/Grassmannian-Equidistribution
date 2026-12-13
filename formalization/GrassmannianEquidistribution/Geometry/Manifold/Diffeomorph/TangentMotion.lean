module

public import GrassmannianEquidistribution.Geometry.Manifold.Diffeomorph.MovingJet
public import TauCeti.Geometry.Manifold.Diffeomorph.Extend
public import Mathlib.Geometry.Manifold.ContMDiffMFDeriv

/-!
# Moving a nonzero vector by a diffeomorphism near the identity

The parameter section is continuous at the initial vector in the total space
topology. The family is jointly smooth on the entire parameter space.
-/

@[expose] public noncomputable section

open Metric Set Filter Bundle TauCeti
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M] [T2Space M]

local notation "IE" => 𝓘(ℝ, E)

omit [FiniteDimensional ℝ E] in
theorem tangentMap_chartExtend {x y : M} (v : TangentSpace IE x) (w : TangentSpace IE y)
    {K : Set E} (hK : IsCompact K) (hKt : K ⊆ interior (extChartAt IE x).target)
    (τ : E ≃ₘ^∞⟮IE, IE⟯ E) (hτ : ∀ p ∉ K, τ p = p)
    (hy : y ∈ (extChartAt IE x).source)
    (hval : τ (extChartAt IE x x) = extChartAt IE x y)
    (hder : fderiv ℝ τ (extChartAt IE x x) (mfderiv IE IE (extChartAt IE x) x v) =
      mfderiv IE IE (extChartAt IE x) y w) :
    tangentMap IE IE (τ.chartExtend x hK hKt hτ) ⟨x, v⟩ = ⟨y, w⟩ := by
  let e := extChartAt IE x
  let Φ : M ≃ₘ^∞⟮IE, IE⟯ M := τ.chartExtend x hK hKt hτ
  have hxy : Φ x = y := by
    unfold Φ
    rw [Diffeomorph.coe_chartExtend]
    rw [chartExtend_of_mem (mem_extChartAt_source x), hval, e.left_inv hy]
  have ht : τ (e x) ∈ e.target := by rw [hval]; exact e.map_source hy
  have heq : e ∘ Φ =ᶠ[𝓝 x] τ ∘ e := by
    have hc : ContinuousAt (τ ∘ e) x := τ.continuous.continuousAt.comp (continuousAt_extChartAt x)
    filter_upwards [extChartAt_source_mem_nhds (I := IE) x,
      hc.preimage_mem_nhds ((isOpen_extChartAt_target x).mem_nhds ht)] with t hs ht'
    simp only [Function.comp_apply, Φ, Diffeomorph.coe_chartExtend]
    rw [chartExtend_of_mem hs]
    exact e.right_inv ht'
  subst y
  change TotalSpace.mk' E (Φ x) (mfderiv IE IE Φ x v) = ⟨Φ x, w⟩
  apply TotalSpace.mk_inj.mpr
  apply (isInvertible_mfderiv_extChartAt hy).injective
  have he := heq.mfderiv_eq (I := IE) (I' := IE)
  rw [mfderiv_comp x (mdifferentiableAt_extChartAt (by simpa using hy))
        (Φ.mdifferentiable (by simp) x),
      mfderiv_comp x (τ.mdifferentiable (by simp) _)
        (mdifferentiableAt_extChartAt (ChartedSpace.mem_chart_source x)),
      mfderiv_eq_fderiv] at he
  exact (congrArg (fun A ↦ A v) he).trans hder

theorem exists_smooth_tangent_motion (z : TangentBundle IE M) (hz : z.snd ≠ 0) :
    ∃ Φ : E × E → M ≃ₘ^∞⟮IE, IE⟯ M,
      ContMDiff (𝓘(ℝ, E × E).prod IE) IE ∞ (fun q : (E × E) × M ↦ Φ q.1 q.2) ∧
      (∀ y, Φ 0 y = y) ∧ ∃ d : TangentBundle IE M → E × E,
        Tendsto d (𝓝 z) (𝓝 0) ∧ ∀ᶠ u in 𝓝 z, tangentMap IE IE (Φ (d u)) z = u := by
  let e := extChartAt IE z.proj
  let F : TangentBundle IE M → E × E :=
    fun t ↦ tangentBundleModelSpaceHomeomorph IE (tangentMap IE IE e t)
  have hc : ContinuousAt F z := by
    exact (tangentBundleModelSpaceHomeomorph IE).continuous.continuousAt.comp
      ((contMDiffAt_extChartAt (I := IE) (x := z.proj) (n := ∞)).continuousAt_tangentMap
        (x₀ := z) (by simp))
  let d := fun t ↦ F t - F z
  have hd : Tendsto d (𝓝 z) (𝓝 0) := by
    simpa only [sub_self] using hc.tendsto.sub (tendsto_const_nhds (x := F z))
  have hw : (F z).2 ≠ 0 := by
    change mfderiv IE IE (extChartAt IE z.proj) z.proj z.snd ≠ 0
    rw [mfderiv_extChartAt_self]
    exact hz
  obtain ⟨r, hr, hKt⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (isOpen_interior.mem_nhds (show e z.proj ∈ interior e.target by
      rw [(isOpen_extChartAt_target z.proj).interior_eq]
      exact mem_extChartAt_target z.proj))
  have hK := isCompact_closedBall (e z.proj) r
  obtain ⟨τ, hs, hτK, hτ0, hτ⟩ := exists_smooth_motion_of_vector (e z.proj) _ hw hr
  let Φ : E × E → M ≃ₘ^∞⟮IE, IE⟯ M := fun p ↦ (τ p).chartExtend z.proj hK hKt (hτK p)
  refine ⟨Φ, ?_, ?_, d, hd, ?_⟩
  · have hs' := contMDiff_iff_contDiff.2 hs
    rw [modelWithCornersSelf_prod, ← chartedSpaceSelf_prod] at hs'
    exact Diffeomorph.contMDiff_chartExtend hs' hτK
  · intro y
    simp [Φ, show ⇑(τ 0) = id from funext hτ0, chartExtend_id]
  · have hp : Continuous (fun u : TangentBundle IE M ↦ u.proj) :=
      FiberBundle.continuous_proj E (TangentSpace IE)
    filter_upwards [hd.eventually hτ, hp.continuousAt.preimage_mem_nhds
      (extChartAt_source_mem_nhds (I := IE) z.proj)] with u hu hy
    apply tangentMap_chartExtend z.snd u.snd hK hKt _ (hτK _) hy
    · exact hu.1.trans (add_sub_cancel (F z).1 (F u).1)
    · exact hu.2.trans (add_sub_cancel (F z).2 (F u).2)

end GrassmannianEquidistribution

