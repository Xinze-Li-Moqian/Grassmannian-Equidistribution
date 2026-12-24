module

public import Grassmannian.Paper.Closing.FermiChart
import Mathlib.Geometry.Manifold.BumpFunction

/-! Smooth functions supported in a normal tube on a singly visited arc. -/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IBm" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "P" => ℝ × ℝ
local notation "IP" => 𝓘(ℝ, P)
local notation "Tests" => C^∞⟮IBm, M; IR, ℝ⟯

omit [TopologicalSpace M] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
/-- Finitely many crossing pairs leave an interior point visited just once
in the closed traversal interval. -/
theorem exists_singly_visited_time (γ : ℝ → M) {T : ℝ} (hT : 0 < T)
    (hperiod : Function.Periodic γ T)
    (hcross : {p : P | p.1 ∈ Ico 0 T ∧ p.2 ∈ Ico 0 T ∧ p.1 ≠ p.2 ∧
      γ p.1 = γ p.2}.Finite) :
    ∃ t₀ ∈ Ioo 0 T, ∀ t ∈ Icc 0 T, γ t = γ t₀ → t = t₀ := by
  let K := Prod.fst '' {p : P | p.1 ∈ Ico 0 T ∧ p.2 ∈ Ico 0 T ∧ p.1 ≠ p.2 ∧ γ p.1 = γ p.2}
  have hK : K.Finite := hcross.image Prod.fst
  obtain ⟨t₀, ht₀, hnot⟩ := not_subset.mp
    (fun hh : Ioo 0 T ⊆ K ↦ (Set.Ioo_infinite hT) (hK.subset hh))
  have hhalf (t : ℝ) (ht : t ∈ Ico 0 T) (he : γ t = γ t₀) : t = t₀ := by
    by_contra h
    exact hnot ⟨(t₀, t), ⟨⟨ht₀.1.le, ht₀.2⟩, ht, Ne.symm h, he.symm⟩, rfl⟩
  refine ⟨t₀, ht₀, fun t ht he ↦ ?_⟩
  rcases lt_or_eq_of_le ht.2 with hlt | heq
  · exact hhalf t ⟨ht.1, hlt⟩ he
  · have hzero : γ 0 = γ t₀ := (by simpa only [zero_add] using (hperiod 0).symm : γ 0 = γ T).trans
      (heq ▸ he)
    exact (ht₀.1.ne' (hhalf 0 ⟨le_rfl, hT⟩ hzero).symm).elim

set_option backward.isDefEq.respectTransparency false in
/-- A forcing profile in a sufficiently short interval of a singly visited arc
is the normal derivative of a smooth bump that vanishes along the whole traversal. -/
theorem exists_normalBump (γ : ℝ → M) (N : ∀ t, TangentSpace IBm (γ t))
    {T t₀ : ℝ} (ht₀ : t₀ ∈ Ioo 0 T)
    (huniq : ∀ t ∈ Icc 0 T, γ t = γ t₀ → t = t₀)
    (hγ : Continuous γ)
    (hN : ContMDiff IR (IBm).tangent ∞ (fun r ↦ TotalSpace.mk' B (γ r) (N r)))
    (hframe : Function.Injective
      (fun q : P ↦ q.1 • N t₀ + q.2 • curveVelocity IBm γ t₀)) :
    ∃ a b : ℝ, 0 < a ∧ a < b ∧ b < T ∧
      ∀ ρ : ℝ → ℝ, ContDiff ℝ ∞ ρ → Function.support ρ ⊆ Icc a b →
        ∃ u : Tests, (u : M → ℝ) =ᶠ[𝓝 (γ 0)] 0 ∧
          ∀ t ∈ Icc 0 T, u (γ t) = 0 ∧ mfderiv IBm IR u (γ t) (N t) = ρ t := by
  let F := fun q : P ↦ exponentialVariation IBm γ N q.1 q.2
  have hF : IsLocalDiffeomorphAt IP IBm ∞ F (0, t₀) :=
    isLocalDiffeomorphAt_normalExponential γ N t₀ hN hframe
  let e := hF.localInverse
  have haxis (t : ℝ) : F (0, t) = γ t := by simp [F]
  have htarg : (0, t₀) ∈ e.target := hF.localInverse_mem_target
  have hsrc : γ t₀ ∈ e.source := haxis t₀ ▸ hF.localInverse_mem_source
  have htube : {t : ℝ | (0, t) ∈ e.target} ∩ Ioo 0 T ∈ 𝓝 t₀ :=
    inter_mem ((e.open_target.preimage (continuous_const.prodMk continuous_id)).mem_nhds htarg)
      (isOpen_Ioo.mem_nhds ht₀)
  obtain ⟨r, hr, hrsub⟩ := Metric.mem_nhds_iff.mp htube
  let K := γ '' (Icc 0 T \ Metric.ball t₀ r)
  have hK : IsClosed K :=
    ((isCompact_Icc.diff Metric.isOpen_ball).image hγ).isClosed
  have hnotK : γ t₀ ∉ K := by
    rintro ⟨t, ht, he⟩
    exact ht.2 ((huniq t ht.1 he).symm ▸ Metric.mem_ball_self hr)
  let W := e.source \ K
  have hW : IsOpen W := e.open_source.sdiff hK
  obtain ⟨χ, -, hχ⟩ := (SmoothBumpFunction.nhds_basis_tsupport (I := IBm) (γ t₀)).mem_iff.mp
    (hW.mem_nhds ⟨hsrc, hnotK⟩)
  have hone : ∀ᶠ t in 𝓝 t₀, χ (γ t) = 1 :=
    hγ.continuousAt.tendsto.eventually χ.eventuallyEq_one
  obtain ⟨δ, hδ, hsmall⟩ := Metric.mem_nhds_iff.mp
    (inter_mem (Metric.ball_mem_nhds t₀ hr) hone)
  let a := t₀ - δ / 2
  let b := t₀ + δ / 2
  have hcell (t : ℝ) (ht : t ∈ Icc a b) : t ∈ Metric.ball t₀ δ := by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by dsimp [a] at ht; linarith [ht.1], by dsimp [b] at ht; linarith [ht.2]⟩
  have hc (t : ℝ) (ht : t ∈ Icc a b) : t ∈ Ioo 0 T ∧ χ (γ t) = 1 := by
    have he := hsmall (hcell t ht)
    exact ⟨(hrsub he.1).2, he.2⟩
  refine ⟨a, b, (hc a ⟨le_rfl, by dsimp [a, b]; linarith⟩).1.1,
    by dsimp [a, b]; linarith, (hc b ⟨by dsimp [a, b]; linarith, le_rfl⟩).1.2, ?_⟩
  intro ρ hρ hs
  let u := fun x : M ↦ χ x * ((e x).1 * ρ (e x).2)
  have hu_eq (x : M) (hx : x ∉ tsupport (χ : M → ℝ)) : u x = 0 := by
    have hχx : χ x = 0 := by
      by_contra hn
      exact hx (subset_tsupport _ hn)
    simp [u, hχx]
  have hu_support : tsupport u ⊆ tsupport (χ : M → ℝ) :=
    closure_mono (Function.support_mul_subset_left _ _)
  have hu : ContMDiff IBm IR ∞ u := by
    apply contMDiff_of_tsupport
    intro x hx
    have hx' := (hχ (hu_support hx)).1
    have he := hF.contMDiffOn_localInverse.contMDiffAt (e.open_source.mem_nhds hx')
    exact χ.contMDiffAt.mul ((contDiff_fst.contMDiff.contMDiffAt.comp x he).mul
      ((hρ.comp contDiff_snd).contMDiff.contMDiffAt.comp x he))
  have hlo (t : ℝ) (ht : t ∈ Icc 0 T) (hχt : γ t ∈ tsupport (χ : M → ℝ)) :
      (0, t) ∈ e.target :=
    (hrsub (by
      by_contra hh
      exact (hχ hχt).2 ⟨t, ⟨ht, hh⟩, rfl⟩)).1
  have hzero (t : ℝ) (hχt : γ t ∉ tsupport (χ : M → ℝ)) :
      u =ᶠ[𝓝 (γ t)] 0 := by
    filter_upwards [(isClosed_tsupport (χ : M → ℝ)).isOpen_compl.mem_nhds hχt] with x hx
    exact hu_eq x hx
  refine ⟨⟨u, hu⟩, hzero 0 ?_, ?_⟩
  · intro h
    exact (lt_irrefl (0 : ℝ)) (hrsub (by
      by_contra hh
      exact (hχ h).2 ⟨0, ⟨⟨le_rfl, ht₀.1.le.trans ht₀.2.le⟩, hh⟩, rfl⟩)).2.1
  intro t ht
  change u (γ t) = 0 ∧ mfderiv IBm IR u (γ t) (N t) = ρ t
  have hmul : χ (γ t) * ρ t = ρ t := by
    by_cases h : ρ t = 0
    · simp [h]
    · have h' := (hc t (hs h)).2
      rw [h', one_mul]
  by_cases hχt : γ t ∈ tsupport (χ : M → ℝ)
  · have ht' := hlo t ht hχt
    have he : e (γ t) = (0, t) := by rw [← haxis t]; exact hF.localInverse_left_inv ht'
    refine ⟨by simp [u, he], ?_⟩
    have hnear : ∀ᶠ n in 𝓝 (0 : ℝ),
        (n, t) ∈ e.target :=
      (continuous_id.prodMk continuous_const).continuousAt.preimage_mem_nhds
        (e.open_target.mem_nhds ht')
    have hchart : ContMDiffAt IR IBm ∞ (fun n ↦ F (n, t)) 0 :=
      (contMDiffAt_exponentialVariation_zero γ N (hN.contMDiffAt (x := t))).comp 0
        ((contDiff_id.prodMk contDiff_const).contMDiff.contMDiffAt)
    have hχd := (contMDiffAt_iff_contDiffAt.mp
      (χ.contMDiffAt.comp_of_eq hchart (haxis t))).differentiableAt (by simp)
    have hcalc : HasDerivAt (fun n ↦ χ (F (n, t)) * (n * ρ t)) (ρ t) 0 := by
      have hd := hχd.hasDerivAt.mul ((hasDerivAt_id 0).mul_const (ρ t))
      simp only [Function.comp_apply, id_eq, zero_mul, mul_zero, zero_add, one_mul, haxis, hmul] at hd
      exact hd
    have heq : (fun n ↦ χ (F (n, t)) * (n * ρ t)) =ᶠ[𝓝 (0 : ℝ)]
        fun n ↦ u (exponentialVariation IBm γ N n t) := by
      filter_upwards [hnear] with n hn
      change _ = u (F (n, t))
      simp only [u, show e (F (n, t)) = (n, t) from hF.localInverse_left_inv hn]
    exact (hasDerivAt_comp_exponentialVariation_zero γ N
      (hu.mdifferentiable (by simp) (γ t))).unique
        (hcalc.congr_of_eventuallyEq heq.symm)
  · have hd : mfderiv IBm IR u (γ t) = mfderiv IBm IR (fun _ : M ↦ (0 : ℝ)) (γ t) :=
      (hzero t hχt).mfderiv_eq
    have hχ' := hu_eq (γ t) hχt
    have hρ' : ρ t = 0 := by
      by_contra h
      exact hχt (subset_tsupport (χ : M → ℝ)
        (fun hh ↦ one_ne_zero ((hc t (hs h)).2.symm.trans hh)))
    refine ⟨hχ', ?_⟩
    calc
      (mfderiv IBm IR u (γ t)) (N t) =
          (mfderiv IBm IR (fun _ : M ↦ (0 : ℝ)) (γ t)) (N t) :=
        congrArg (fun L : B →L[ℝ] ℝ ↦ L (N t)) hd
      _ = 0 := by
        have he : mfderiv IBm IR (fun _ : M ↦ (0 : ℝ)) (γ t) = 0 := mfderiv_const
        exact congrArg (fun L : B →L[ℝ] ℝ ↦ L (N t)) he
      _ = ρ t := hρ'.symm

end Grassmannian
