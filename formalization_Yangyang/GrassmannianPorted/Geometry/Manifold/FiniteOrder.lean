-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/FiniteOrder.lean (last changed 7f9e95840, sha256 6ba0d53f74b37adc35f7542df3d0648752cb0bdbd33a3c2c743445be65b0745a).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.Topology

/-! # Finite-order approximation in the smooth topology

A fixed open neighborhood of a smooth map only tests finitely many
jets at a time. The order must be chosen after the neighborhood.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace ContMDiffMap
open scoped ContDiff Manifold Topology TauCeti.ManifoldWeakWhitney

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ω M]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "IB" => 𝓘(ℝ,B)
local notation "IE" => 𝓘(ℝ,E)

theorem finite_order_neighborhood {U : Set C^∞⟮IB,M; IE,E⟯}
    (hU : IsOpen U) {f : C^∞⟮IB,M; IE,E⟯} (hf : f ∈ U) :
    ∀ᶠ n : ℕ in atTop, ∃ W : Set C^n⟮IB,M; IE,E⟯, IsOpen W ∧
      (⟨f,f.contMDiff.of_le (by simp)⟩ : C^n⟮IB,M; IE,E⟯) ∈ W ∧
      ∀ g : C^∞⟮IB,M; IE,E⟯, (⟨g,g.contMDiff.of_le (by simp)⟩ : C^n⟮IB,M; IE,E⟯) ∈ W → g ∈ U := by
  let r (n : ℕ) : C^∞⟮IB,M; IE,E⟯ → C^n⟮IB,M; IE,E⟯ :=
    fun u ↦ ⟨u,u.contMDiff.of_le (by simp)⟩
  let l := fun n ↦ comap (r n) (𝓝 (r n f))
  have hm : Antitone l := by
    intro n m h
    have h' : (n : ℕ∞ω) ≤ m := by exact_mod_cast h
    have hc := continuous_mk_of_le_manifoldWeakWhitney (I := IB) (J := IE)
      (M := M) (N := E) h'
    exact tendsto_iff_comap.mp
      ((hc.tendsto (r m f)).comp (tendsto_comap : Tendsto (r m) (l m) _))
  have ht : Tendsto id (⨅ n, l n) (𝓝 f) := by
    apply tendsto_manifoldWeakWhitney_iff.mpr
    intro x y m _ K hK V hV hv
    have hh : chartJetSet x y m K V ∈ 𝓝 (r m f) :=
      (isOpen_chartJetSet (I := IB) (J := IE) x y m (le_refl _) hK hV).mem_nhds
        (by rw [mem_chartJetSet] at hv ⊢; exact hv)
    exact (iInf_le l m) (mem_comap.mpr ⟨_,hh,fun g h ↦ by
      have hu : r m g ∈ chartJetSet x y m K V := h
      rw [mem_chartJetSet] at hu
      exact mem_chartJetSet.mpr hu⟩)
  obtain ⟨m,hm'⟩ := (mem_iInf_of_directed hm.directed_ge U).mp (ht (hU.mem_nhds hf))
  filter_upwards [eventually_ge_atTop m] with n hn
  obtain ⟨W,hW,hsub⟩ := mem_comap.mp (hm hn hm')
  obtain ⟨Y,hy,hY,hf'⟩ := mem_nhds_iff.mp hW
  exact ⟨Y,hY,hf',fun g h ↦ hsub (show r n g ∈ W from hy h)⟩

theorem dense_analytic_of_finite_order
    (h : ∀ (n : ℕ) (f : C^n⟮IB,M; IE,E⟯) (W : Set C^n⟮IB,M; IE,E⟯), IsOpen W → f ∈ W →
      ∃ g ∈ W, ContMDiff IB IE ω (g : C^n⟮IB,M; IE,E⟯)) :
    Dense {f : C^∞⟮IB,M; IE,E⟯ | ContMDiff IB IE ω f} := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨f,hf⟩
  obtain ⟨n,W,hW,hw,hu⟩ := (finite_order_neighborhood hU hf).exists
  obtain ⟨g,hg,ha⟩ := h n _ W hW hw
  exact ⟨⟨g,ha.of_le (by simp)⟩,hu _ hg,ha⟩

end GrassmannianEquidistribution
