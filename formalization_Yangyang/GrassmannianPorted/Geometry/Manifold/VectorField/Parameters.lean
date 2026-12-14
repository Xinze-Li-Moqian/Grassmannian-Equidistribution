-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/VectorField/Parameters.lean (last changed 7f9e95840c, sha256 785a6e4870ff5e5210970b13a34b7a7944cd44a819871b29b6f230fc73e33435).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
public import Mathlib.Geometry.Manifold.IntegralCurve.Basic
public import Mathlib.Dynamics.Flow
import Mathlib.Geometry.Manifold.BumpFunction
import TauCeti.Geometry.Manifold.MFDeriv.Curve
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace

/-!
# Continuous dependence on a topological family of complete vector fields

Freeze a parameter and transport a scalar cutoff backwards along its flow.
The material derivative of this transported cutoff is small for all nearby
parameters, uniformly on bounded time intervals. This uses no norm on the
space of parameters and no common compact domain for the perturbed orbits.
-/

@[expose] public noncomputable section

open Bundle Set Filter TauCeti Function
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  {P : Type*} [TopologicalSpace P]

local notation "Jt" => ModelWithCorners.prod 𝓘(ℝ) I

theorem continuous_material_derivative
    {v : P → (x : M) → TangentSpace I x}
    (hv : Continuous (fun q : P × M ↦ TotalSpace.mk' E q.2 (v q.1 q.2)))
    {f : ℝ × M → ℝ} (hf : ContMDiff Jt 𝓘(ℝ) ∞ f) :
    Continuous (fun q : P × ℝ × M ↦
      mfderiv Jt 𝓘(ℝ) f q.2 (1, v q.1 q.2.2) : P × ℝ × M → ℝ) := by
  have hc : Continuous (fun q : P × ℝ × M ↦
      (⟨q.2, (1, v q.1 q.2.2)⟩ : TangentBundle Jt (ℝ × M))) := by
    have ht : Continuous (fun q : P × ℝ × M ↦
        (TotalSpace.mk' ℝ q.2.1 (1 : ℝ) : TangentBundle 𝓘(ℝ) ℝ)) :=
      (tangentBundleModelSpaceHomeomorph 𝓘(ℝ)).symm.continuous.comp
        ((continuous_fst.comp continuous_snd).prodMk continuous_const)
    exact (contMDiff_equivTangentBundleProd_symm (I := 𝓘(ℝ)) (M := ℝ) (I' := I) (M' := M)
      (n := ∞)).continuous.comp
      (ht.prodMk (hv.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))))
  exact continuous_snd.comp ((tangentBundleModelSpaceHomeomorph 𝓘(ℝ)).continuous.comp
    ((hf.continuous_tangentMap (by simp)).comp hc))

omit [IsManifold I ∞ M] in
theorem hasDerivAt_along_orbit {v : (x : M) → TangentSpace I x} {γ : ℝ → M}
    (hγ : IsMIntegralCurve γ v)
    {f : ℝ × M → ℝ} (hf : ContMDiff Jt 𝓘(ℝ) ∞ f) (t : ℝ) :
    HasDerivAt (fun s ↦ f (s, γ s))
      (mfderiv Jt 𝓘(ℝ) f (t, γ t) (1, v (γ t)) : ℝ) t := by
  have hp : HasMFDerivAt 𝓘(ℝ) Jt (fun s ↦ (s, γ s)) t
      ((1 : ℝ →L[ℝ] ℝ).smulRight ((1, v (γ t)) : TangentSpace Jt (t, γ t))) := by
    apply ((hasMFDerivAt_id (I := 𝓘(ℝ)) t).prodMk (hγ t)).congr_mfderiv
    apply ContinuousLinearMap.ext
    intro r
    let s : ℝ := r
    change (s, s • v (γ t)) = (s * 1, s • v (γ t))
    rw [mul_one]
  have h := TauCeti.Manifold.hasDerivAt_comp_curve
    ((hf _).mdifferentiableAt (by simp)) hp
  exact h.congr_deriv (mvfderiv_apply_eq_mfderiv_apply (I := Jt) f _ _)

theorem eventually_small_transport_derivative
    {v : P → (x : M) → TangentSpace I x} {φ : P → Flow ℝ M}
  (hv : Continuous (fun q : P × M ↦ TotalSpace.mk' E q.2 (v q.1 q.2)))
  (ho : ∀ p x, IsMIntegralCurve (fun t ↦ φ p t x) (v p))
  (hs : ∀ p, ContMDiff Jt I ∞ (fun q : ℝ × M ↦ φ p q.1 q.2))
    (p₀ : P) {b : M → ℝ} (hb : ContMDiff I 𝓘(ℝ) ∞ b) (hk : HasCompactSupport b)
    {A : Set ℝ} (hA : IsCompact A) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ p in 𝓝 p₀, ∀ x : M, ∀ t ∈ A,
      ‖deriv (fun r ↦ b (φ p₀ (-r) (φ p r x))) t‖ ≤ ε := by
  let f := fun q : ℝ × M ↦ b (φ p₀ (-q.1) q.2)
  have hn : ContMDiff Jt 𝓘(ℝ) ∞ (fun q : ℝ × M ↦ -q.1) :=
    (contMDiff_iff_contDiff.mpr contDiff_neg).comp contMDiff_fst
  have hf : ContMDiff Jt 𝓘(ℝ) ∞ f :=
    hb.comp ((hs p₀).comp (hn.prodMk contMDiff_snd))
  let D : P × ℝ × M → ℝ := fun q : P × ℝ × M ↦ (mfderiv Jt 𝓘(ℝ) f q.2 (1, v q.1 q.2.2) : ℝ)
  have hD : Continuous D := continuous_material_derivative hv hf
  have he (p x t) : HasDerivAt (fun r ↦ f (r, φ p r x)) (D (p,t,φ p t x)) t :=
    hasDerivAt_along_orbit (ho p x) hf t
  have hz (t y) : D (p₀,t,y) = 0 := by
    have h := he p₀ (φ p₀ (-t) y) t
    have h1 : (fun r ↦ f (r, φ p₀ r (φ p₀ (-t) y))) = fun _ ↦ b (φ p₀ (-t) y) := by
      funext r
      change b (φ p₀ (-r) (φ p₀ r _)) = _
      rw [← (φ p₀).map_add, neg_add_cancel, Flow.map_zero_apply]
    rw [h1, ← (φ p₀).map_add, add_neg_cancel, Flow.map_zero_apply] at h
    exact h.unique (hasDerivAt_const _ _)
  let K := (fun q : ℝ × M ↦ (q.1, φ p₀ q.1 q.2)) '' (A ×ˢ tsupport b)
  have hK : IsCompact K := (hA.prod (show IsCompact (tsupport b) from hk)).image
    (continuous_fst.prodMk (show Continuous (fun q : ℝ × M ↦ φ p₀ q.1 q.2) from (φ p₀).cont'))
  have hsmall : ∀ᶠ p in 𝓝 p₀, ∀ q ∈ K, ‖D (p,q)‖ < ε := by
    refine hK.eventually_forall_of_forall_eventually fun q _ ↦ ?_
    exact (hD.norm.continuousAt (x := (p₀,q))).eventually
      (gt_mem_nhds (show ‖D (p₀,q)‖ < ε by rw [hz q.1 q.2, norm_zero]; exact hε))
  filter_upwards [hsmall] with p hp x t ht
  by_cases hy : φ p₀ (-t) (φ p t x) ∈ tsupport b
  · change ‖deriv (fun r ↦ f (r, φ p r x)) t‖ ≤ ε
    rw [(he p x t).deriv]
    apply le_of_lt
    exact hp (t, φ p t x) ⟨(t, φ p₀ (-t) (φ p t x)), ⟨ht, hy⟩, by
      simp only [← (φ p₀).map_add, add_neg_cancel, Flow.map_zero_apply]⟩
  · have hc : Continuous (fun r ↦ φ p₀ (-r) (φ p r x)) :=
      (φ p₀).continuous continuous_id.neg ((φ p).continuous continuous_id continuous_const)
    have heq : (fun r ↦ b (φ p₀ (-r) (φ p r x))) =ᶠ[𝓝 t] fun _ ↦ (0 : ℝ) := by
      filter_upwards [hc.continuousAt.preimage_mem_nhds ((isClosed_tsupport b).isOpen_compl.mem_nhds
        hy)] with r hr
      exact image_eq_zero_of_notMem_tsupport hr
    rw [heq.deriv_eq, deriv_const', norm_zero]
    exact hε.le

variable [FiniteDimensional ℝ E] [T2Space M]

set_option maxHeartbeats 800000 in
/-- Continuous dependence of complete flows on an arbitrary topological parameter. -/
theorem continuous_flow_parameters
    {v : P → (x : M) → TangentSpace I x} {φ : P → Flow ℝ M}
  (hv : Continuous (fun q : P × M ↦ TotalSpace.mk' E q.2 (v q.1 q.2)))
  (ho : ∀ p x, IsMIntegralCurve (fun t ↦ φ p t x) (v p))
  (hs : ∀ p, ContMDiff Jt I ∞ (fun q : ℝ × M ↦ φ p q.1 q.2)) :
    Continuous (fun q : P × ℝ × M ↦ φ q.1 q.2.1 q.2.2) := by
  refine continuous_iff_continuousAt.mpr ?_
  rintro ⟨p₀, t₀, x₀⟩
  let w := fun q : P × ℝ × M ↦ φ p₀ (-q.2.1) (φ q.1 q.2.1 q.2.2)
  have hlim : Tendsto w (𝓝 (p₀, t₀, x₀)) (𝓝 x₀) := by
    rw [tendsto_def]
    intro U hU
    obtain ⟨b, _, hb⟩ := (SmoothBumpFunction.nhds_basis_tsupport (I := I) x₀).mem_iff.mp hU
    let R := |t₀| + 1
    have hr : 0 < R := by unfold R; positivity
    let A := Icc (-R) R
    have hA : A ∈ 𝓝 t₀ := Icc_mem_nhds
      (by unfold R; linarith [neg_abs_le t₀]) (by unfold R; linarith [le_abs_self t₀])
    have hz : (0 : ℝ) ∈ A := ⟨by linarith, hr.le⟩
    let ε := (4 * R)⁻¹
    have he : 0 < ε := by unfold ε; positivity
    have hd := eventually_small_transport_derivative hv ho hs p₀ b.contMDiff
      b.hasCompactSupport (A := A) isCompact_Icc he
    have hx : ∀ᶠ x in 𝓝 x₀, b x = 1 := b.eventuallyEq_one
    have hmem : (𝓝 p₀ ×ˢ (𝓝 t₀ ×ˢ 𝓝 x₀)) = 𝓝 (p₀, t₀, x₀) := by
      rw [nhds_prod_eq, nhds_prod_eq]
    rw [← hmem]
    filter_upwards [prod_mem_prod hd (prod_mem_prod hA hx)] with q hq
    rcases q with ⟨p, t, x⟩
    obtain ⟨hp, ht, hx'⟩ := hq
    let f := fun r ↦ b (φ p₀ (-r) (φ p r x))
    have hs' : ContMDiff 𝓘(ℝ) I ∞ (fun r : ℝ ↦ φ p r x) :=
      (hs p).comp (contMDiff_id.prodMk contMDiff_const)
    have hf : ContDiff ℝ ∞ f := contMDiff_iff_contDiff.mp <| b.contMDiff.comp
      ((hs p₀).comp ((contMDiff_iff_contDiff.mpr contDiff_neg).prodMk hs'))
    have hbound := (convex_Icc (-R) R).norm_image_sub_le_of_norm_deriv_le
      (fun r _ ↦ hf.differentiable (by simp) r) (hp x) hz ht
    have hf0 : f 0 = 1 := by
      change b x = 1 at hx'
      simpa [f] using hx'
    rw [hf0, sub_zero, Real.norm_eq_abs, Real.norm_eq_abs] at hbound
    have hsmall : |f t - 1| ≤ 1 / 4 := by
      refine hbound.trans ((mul_le_mul_of_nonneg_left (abs_le.mpr ht) he.le).trans ?_)
      unfold ε
      apply le_of_eq
      field_simp
    apply hb
    apply subset_tsupport
    show f t ≠ 0
    linarith [(abs_le.mp hsmall).1]
  have hh : Tendsto (fun q : P × ℝ × M ↦ φ p₀ q.2.1 (w q))
      (𝓝 (p₀, t₀, x₀)) (𝓝 (φ p₀ t₀ x₀)) :=
    (φ p₀).cont'.continuousAt.tendsto.comp
      ((continuous_fst.comp continuous_snd).continuousAt.tendsto.prodMk_nhds hlim)
  simpa only [ContinuousAt, w, ← (φ p₀).map_add, add_neg_cancel, Flow.map_zero_apply] using hh

end GrassmannianEquidistribution

