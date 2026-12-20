module

public import Grassmannian.Analysis.Fourier.Tests.Functional
public import TauCeti.Analysis.Distribution.ComplexPairing
import Mathlib.Analysis.Calculus.ContDiff.Bounds
import Mathlib.Analysis.InnerProductSpace.ProdL2
import TauCeti.Analysis.Distribution.Order
import TauCeti.Analysis.Distribution.TestFunction.FinalTopology
import TauCeti.Analysis.Distribution.TestFunction.PartitionOfUnity
import TauCeti.Analysis.Calculus.ContDiff.Cutoff

/-!
# Chart distributions for smooth angular frames

Adapted from the chart part of Lemma_4_1/FlowInvariance. The change of coordinates
is used only to bound each fixed derivative on compact subsets. An angular frame
of class C-infinity therefore suffices throughout.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace Module Metric TestFunction Distribution
open scoped ContDiff Manifold Topology Distributions RealInnerProductSpace

namespace Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

/-- Open coordinate domain of a smooth angular chart. -/
def AngularFrame.smoothDomain {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)} (c : AngularFrame o ∞)
    (e : (B × ℝ) ≃L[ℝ] E) : Opens E := ⟨c.target e, c.open_target e⟩

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [T2Space M] (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

/-- Indicator extension of a chart test function `φ : 𝓓(c.smoothDomain L, ℂ)` is a `SmoothTest o`. -/
theorem smoothTest_indicator_chart (c : AngularFrame o ∞) (φ : 𝓓(c.smoothDomain L, ℂ)) :
    SmoothTest o (c.source.indicator (φ ∘ c.chart L)) := by
  intro z
  by_cases hz : z ∈ c.source
  · apply SmoothAtDirection.of_chart (c := c) hz
    have hev : (c.source.indicator (φ ∘ c.chart L)) ∘ (c.chart L).symm =ᶠ[
        𝓝 (c.chart L z)] φ := by
      filter_upwards [(c.open_target L).mem_nhds (c.read_mem L hz)] with w hw
      have hmem : (c.chart L).symm w ∈ c.source := (c.chart L).map_target hw
      simp only [Function.comp_apply, indicator_of_mem hmem,
        (c.chart L).right_inv hw]
    exact φ.contDiff.contDiffAt.congr_of_eventuallyEq hev
  · have hK_cpt : IsCompact ((c.chart L).symm '' tsupport φ) :=
      φ.hasCompactSupport.isCompact.image_of_continuousOn
        ((c.chart L).symm.continuousOn.mono φ.tsupport_subset)
    have hz_not : z ∉ (c.chart L).symm '' tsupport φ := by
      rintro ⟨w, hw, rfl⟩
      exact hz ((c.chart L).map_target (φ.tsupport_subset hw))
    have hev : c.source.indicator (φ ∘ c.chart L) =ᶠ[𝓝 z] fun _ ↦ (0 : ℂ) := by
      filter_upwards [hK_cpt.isClosed.isOpen_compl.mem_nhds hz_not] with y hy
      by_cases hyc : y ∈ c.source
      · rw [indicator_of_mem hyc, Function.comp_apply]
        apply image_eq_zero_of_notMem_tsupport
        intro hmem
        exact hy ⟨c.chart L y, hmem, (c.chart L).left_inv hyc⟩
      · exact indicator_of_notMem hyc _
    exact (smoothTest_const 0 z).congr hev

omit [T2Space M] in
/-- Local chart-overlap uniform decay for a null sequence in `𝓓^{⊤}_{K}(E, ℝ)` pushed into
another chart `d`. -/
private theorem testNull_indicator_local_overlap (c : AngularFrame o ∞)
    {K : Compacts E} (hK : (K : Set E) ⊆ c.smoothDomain L)
    {φ : ℕ → 𝓓^{⊤}_{K}(E, ℝ)}
    (hsem : ∀ j : ℕ, Tendsto (fun n ↦ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n))
      atTop (𝓝 0))
    (d : AngularFrame o ∞) {y : E} (hy : y ∈ d.target L) (k : ℕ) {ε : ℝ} (hε : 0 < ε)
    (hy_mem : (d.chart L).symm y ∈ (c.chart L).symm '' (K : Set E)) :
    ∃ W : Set E, IsOpen W ∧ y ∈ W ∧ ∀ᶠ n in atTop, ∀ w ∈ W,
      ‖iteratedFDeriv ℝ k
        ((c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) ∘ (d.chart L).symm) w‖ < ε := by
  have hnorm_le (j n : ℕ) (w : E) :
      ‖iteratedFDeriv ℝ j (φ n : E → ℝ) w‖ ≤ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n) :=
    ContDiffMapSupportedIn.norm_iteratedFDeriv_apply_le_seminorm ℝ (le_top : (j : ℕ∞) ≤ ⊤)
  rcases hy_mem with ⟨x, hxK, hxy⟩
  have hy_ov : y ∈ ((d.chart L).symm.trans (c.chart L)).source := by
    refine ⟨hy, ?_⟩
    change (d.chart L).symm y ∈ c.source
    rw [← hxy]
    exact (c.chart L).map_target (hK hxK)
  let τ := (d.chart L).symm.trans (c.chart L)
  have hτ_on : ContDiffOn ℝ ∞ τ τ.source :=
    fun w hw ↦ (d.change_regular L c hw).contDiffWithinAt
  obtain ⟨β, Wβ, hWβ_open, hyWβ, hβ1, hβ_supp⟩ :=
    TestFunction.exists_eqOn_one_tsupport_subset (Ω := (⊤ : Opens E)) (n := ⊤) (𝕜 := ℝ)
      (τ.open_source.mem_nhds hy_ov) (mem_univ y)
  let τg : E → E := fun w ↦ β w • τ w
  have hτg_cd : ContDiff ℝ ∞ τg :=
    contDiffOn_univ.mp <| TauCeti.contDiffOn_smul_of_tsupport_subset β.contDiff.contDiffOn
      (hτ_on.mono Set.inter_subset_right) τ.open_source hβ_supp
  obtain ⟨r4, hr4, hball4⟩ := Metric.mem_nhds_iff.mp
    (inter_mem (hWβ_open.mem_nhds hyWβ) (τ.open_source.mem_nhds hy_ov))
  let r5 := r4 / 2
  have hr5 : 0 < r5 := half_pos hr4
  have hcb5 : closedBall y r5 ⊆ Wβ ∩ τ.source :=
    (closedBall_subset_ball (half_lt_self hr4)).trans hball4
  have hD_ex : ∃ D : ℝ, 1 ≤ D ∧ ∀ j : ℕ, 1 ≤ j → j ≤ k → ∀ w ∈ closedBall y r5,
      ‖iteratedFDeriv ℝ j τg w‖ ≤ D ^ j := by
    have hbdd (j : ℕ) : ∃ M : ℝ, ∀ w ∈ closedBall y r5, ‖iteratedFDeriv ℝ j τg w‖ ≤ M :=
      (isCompact_closedBall y r5).exists_bound_of_continuousOn
        ((hτg_cd.continuous_iteratedFDeriv (hm := by simp)).continuousOn)
    choose M hM using hbdd
    let D := max 1 ((Finset.range (k + 1)).sup' ⟨0, by simp⟩ fun j ↦ max 0 (M j))
    refine ⟨D, le_max_left _ _, fun j hj1 hjk w hw ↦ ?_⟩
    have hMj : M j ≤ D :=
      ((le_max_right 0 (M j)).trans
        (Finset.le_sup' (f := fun j ↦ max 0 (M j)) (Finset.mem_range.mpr (by omega)))).trans
        (le_max_right _ _)
    exact (hM j w hw).trans (hMj.trans (le_self_pow₀ (le_max_left _ _) (by omega)))
  obtain ⟨D, hD1, hD⟩ := hD_ex
  refine ⟨ball y r5, isOpen_ball, mem_ball_self hr5, ?_⟩
  have hC_pos : 0 < (k.factorial : ℝ) * D ^ k := by positivity
  have hall : ∀ᶠ n in atTop, ∀ j ∈ Finset.range (k + 1),
      ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n) < ε / ((k.factorial : ℝ) * D ^ k) :=
    (Finset.eventually_all (Finset.range (k + 1))).mpr fun j _ ↦
      (hsem j).eventually (gt_mem_nhds (div_pos hε hC_pos))
  filter_upwards [hall] with n hn w hw
  have hw_cb : w ∈ closedBall y r5 := ball_subset_closedBall hw
  have hev_fn :
      ((c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) ∘ (d.chart L).symm) =ᶠ[𝓝 w]
        ((fun u : E ↦ (φ n u : ℂ)) ∘ τg) := by
    filter_upwards [isOpen_ball.mem_nhds hw] with u hu
    have hu' : u ∈ Wβ ∩ τ.source := hcb5 (ball_subset_closedBall hu)
    have hβu : β u = 1 := hβ1 hu'.1
    have hmem_c : (d.chart L).symm u ∈ c.source := hu'.2.2
    simp only [Function.comp_apply, indicator_of_mem hmem_c, τg, hβu, one_smul]
    rfl
  rw [(hev_fn.iteratedFDeriv ℝ k).self_of_nhds]
  have hne : (Finset.range (k + 1)).Nonempty := ⟨0, Finset.mem_range.mpr (Nat.succ_pos k)⟩
  let C_n := (Finset.range (k + 1)).sup' hne
    fun j ↦ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n)
  have hCn_lt : C_n < ε / ((k.factorial : ℝ) * D ^ k) :=
    (Finset.sup'_lt_iff hne).mpr fun j hj ↦ hn j hj
  have hcomp_bd := norm_iteratedFDeriv_comp_le
    (g := fun u : E ↦ (φ n u : ℂ)) (f := τg) (n := k) (N := ∞)
    (Complex.ofRealCLM.contDiff.comp (φ n).contDiff) hτg_cd (by simp) w (C := C_n) (D := D)
    (fun j hj ↦ by
      have heq_ofReal : iteratedFDeriv ℝ j (fun u : E ↦ (φ n u : ℂ)) (τg w) =
          Complex.ofRealCLM.compContinuousMultilinearMap
            (iteratedFDeriv ℝ j (φ n : E → ℝ) (τg w)) := by
        change iteratedFDeriv ℝ j (Complex.ofRealCLM ∘ (φ n : E → ℝ)) (τg w) = _
        exact Complex.ofRealCLM.iteratedFDeriv_comp_left ((φ n).contDiff.contDiffAt) (by simp)
      rw [heq_ofReal]
      refine (ContinuousLinearMap.norm_compContinuousMultilinearMap_le _ _).trans ?_
      have h1 : ‖Complex.ofRealCLM‖ ≤ 1 :=
        ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun r ↦ by simp
      calc ‖Complex.ofRealCLM‖ * ‖iteratedFDeriv ℝ j (φ n : E → ℝ) (τg w)‖
          ≤ 1 * ‖iteratedFDeriv ℝ j (φ n : E → ℝ) (τg w)‖ := by gcongr
        _ = ‖iteratedFDeriv ℝ j (φ n : E → ℝ) (τg w)‖ := one_mul _
        _ ≤ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n) := hnorm_le j n (τg w)
        _ ≤ C_n := Finset.le_sup'
              (f := fun j ↦ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n))
              (Finset.mem_range.mpr (by omega)))
    (fun j hj1 hjk ↦ hD j hj1 hjk w hw_cb)
  calc ‖iteratedFDeriv ℝ k ((fun u : E ↦ (φ n u : ℂ)) ∘ τg) w‖
      ≤ (k.factorial : ℝ) * C_n * D ^ k := hcomp_bd
    _ = C_n * ((k.factorial : ℝ) * D ^ k) := by ring
    _ < (ε / ((k.factorial : ℝ) * D ^ k)) * ((k.factorial : ℝ) * D ^ k) :=
        mul_lt_mul_of_pos_right hCn_lt hC_pos
    _ = ε := div_mul_cancel₀ ε hC_pos.ne'

/-- For a sequence `φ_n → 0` in `𝓓^{⊤}_{K}(E, ℝ)` with `K ⊆ c.target L`, their indicator
extensions to `SM` satisfy `TestNull o`. -/
theorem testNull_indicator_of_tendsto (c : AngularFrame o ∞)
    {K : Compacts E} (hK : (K : Set E) ⊆ c.smoothDomain L)
    {φ : ℕ → 𝓓^{⊤}_{K}(E, ℝ)} (hφ : Tendsto φ atTop (𝓝 0)) :
    TestNull o (fun n ↦ c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) := by
  have hsem (j : ℕ) : Tendsto (fun n ↦ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n))
      atTop (𝓝 0) := by
    have hws := ContDiffMapSupportedIn.withSeminorms ℝ E ℝ ⊤ K
    have hcont := (hws.continuous_seminorm j).tendsto 0
    simpa only [Function.comp_def, map_zero] using hcont.comp hφ
  refine ⟨fun n ↦ ?_, ?_, ?_⟩
  · dsimp only
    have heq : c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ)) =
        c.source.indicator ((TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM
          (TestFunction.ofSupportedIn hK (φ n))) ∘ c.chart L) := by
      ext z; by_cases hz : z ∈ c.source <;> simp [hz]
    rw [heq]
    exact smoothTest_indicator_chart o c _
  · rw [Metric.tendstoUniformly_iff]
    intro ε hε
    filter_upwards [(hsem 0).eventually (gt_mem_nhds hε)] with n hn z
    rw [Pi.zero_apply, dist_zero_left]
    by_cases hz : z ∈ c.source
    · rw [indicator_of_mem hz, Complex.norm_real]
      have h0 : ‖φ n (c.chart L z)‖ ≤ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K 0 (φ n) := by
        simpa [norm_iteratedFDeriv_zero] using
          (ContDiffMapSupportedIn.norm_iteratedFDeriv_apply_le_seminorm ℝ (le_top : (0 : ℕ∞) ≤ ⊤)
            (f := φ n) (x := c.chart L z))
      exact h0.trans_lt hn
    · rw [indicator_of_notMem hz, norm_zero]; exact hε
  · intro d K' hK' hK'_sub k
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    let KS : Set SM := (c.chart L).symm '' (K : Set E)
    have hKS_cpt : IsCompact KS :=
      K.isCompact.image_of_continuousOn ((c.chart L).symm.continuousOn.mono hK)
    have hloc : ∀ y : K', ∃ W : Set E, IsOpen W ∧ (y : E) ∈ W ∧
        ∀ᶠ n in atTop, ∀ w ∈ W,
          ‖iteratedFDeriv ℝ k
            ((c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) ∘ (d.chart L).symm) w‖ < ε := by
      rintro ⟨y, hy⟩
      by_cases hy_mem : (d.chart L).symm y ∈ KS
      · exact testNull_indicator_local_overlap o c hK hsem d (hK'_sub hy) k hε hy_mem
      · have hopen_pre : IsOpen ((d.chart L).target ∩ (d.chart L).symm ⁻¹' KSᶜ) :=
          (d.chart L).symm.continuousOn.isOpen_inter_preimage (d.open_target L)
            hKS_cpt.isClosed.isOpen_compl
        refine ⟨(d.chart L).target ∩ (d.chart L).symm ⁻¹' KSᶜ, hopen_pre, ⟨hK'_sub hy, hy_mem⟩,
          Eventually.of_forall fun n w hw ↦ ?_⟩
        have hev0 : ((c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) ∘
            (d.chart L).symm) =ᶠ[𝓝 w] 0 := by
          filter_upwards [hopen_pre.mem_nhds hw] with u hu
          change c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ)) ((d.chart L).symm u) = 0
          by_cases hmem : (d.chart L).symm u ∈ c.source
          · rw [indicator_of_mem hmem]
            have hnotK : c.chart L ((d.chart L).symm u) ∉ (K : Set E) := fun hmemK ↦
              hu.2 ⟨c.chart L ((d.chart L).symm u), hmemK, (c.chart L).left_inv hmem⟩
            have h0 : φ n (c.chart L ((d.chart L).symm u)) = 0 :=
              image_eq_zero_of_notMem_tsupport fun h ↦ hnotK ((φ n).tsupport_subset h)
            simp [h0]
          · exact indicator_of_notMem hmem _
        rw [(hev0.iteratedFDeriv ℝ k).self_of_nhds]
        simpa using hε
    choose W' hW'_open hyW' hW'_ev using hloc
    obtain ⟨s, hs_cov⟩ := hK'.elim_finite_subcover (fun y : K' ↦ W' y)
      (fun y ↦ hW'_open y) (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyW' ⟨y, hy⟩⟩)
    filter_upwards [(Finset.eventually_all s).mpr fun (y : K') (_ : y ∈ s) ↦ hW'_ev y]
      with n hn w hw
    obtain ⟨y, hy_s, hw_Wy⟩ := mem_iUnion₂.mp (hs_cov hw)
    simpa [Pi.zero_apply, dist_zero_left] using hn y hy_s w hw_Wy

/-- Chart distribution `v_c : 𝓓'(c.smoothDomain L, ℂ)` induced by `u` on `c : AngularFrame o ∞`. -/
def chartDist (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u) (c : AngularFrame o ∞) :
    𝓓'(c.smoothDomain L, ℂ) := by
  let lin : 𝓓(c.smoothDomain L, ℝ) →ₗ[ℝ] ℂ :=
    { toFun := fun φ ↦ u (c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ)))
      map_add' := fun φ ψ ↦ by
        have h1 : SmoothTest o (c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))) := by
          convert smoothTest_indicator_chart o c
            (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ) using 1
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        have h2 : SmoothTest o (c.source.indicator (fun z ↦ (ψ (c.chart L z) : ℂ))) := by
          convert smoothTest_indicator_chart o c
            (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM ψ) using 1
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        have hsum : c.source.indicator (fun z ↦ (((φ + ψ) (c.chart L z) : ℝ) : ℂ)) =
            fun z ↦ c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ)) z +
              c.source.indicator (fun z ↦ (ψ (c.chart L z) : ℂ)) z := by
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        rw [hsum, hdist.1 _ _ h1 h2]
      map_smul' := fun r φ ↦ by
        have h1 : SmoothTest o (c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))) := by
          convert smoothTest_indicator_chart o c
            (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ) using 1
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        have hsmul : c.source.indicator (fun z ↦ (((r • φ) (c.chart L z) : ℝ) : ℂ)) =
            fun z ↦ (r : ℂ) * c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ)) z := by
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        rw [hsmul, hdist.2.1 (r : ℂ) _ h1]
        rfl }
  have hcont : Continuous lin := by
    rw [TestFunction.continuous_iff_continuous_comp]
    intro K hK
    have : FirstCountableTopology 𝓓^{⊤}_{K}(E, ℝ) :=
      (ContDiffMapSupportedIn.withSeminorms ℝ E ℝ ⊤ K).firstCountableTopology
    let g : 𝓓^{⊤}_{K}(E, ℝ) →ₗ[ℝ] ℂ := lin.comp (TestFunction.ofSupportedInCLM ℝ hK).toLinearMap
    refine continuous_of_continuousAt_zero g ?_
    rw [ContinuousAt, map_zero, tendsto_iff_seq_tendsto]
    intro φ hφ
    have hnull := testNull_indicator_of_tendsto o c hK hφ
    have hfn : (g ∘ φ) = fun n ↦ u (c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) := rfl
    exact hfn.symm ▸ hdist.2.2 _ hnull
  exact ⟨lin, hcont⟩

/-- Evaluation of `chartDist` on a real test function. -/
@[simp]
theorem chartDist_apply (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u) (c : AngularFrame o ∞)
    (φ : 𝓓(c.smoothDomain L, ℝ)) :
    chartDist o u hdist c φ = u (c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))) := rfl

/-- `chartDist` satisfies the `lawOn` pairing identity on complex test functions. -/
theorem chartDist_lawOn (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u) (c : AngularFrame o ∞)
    (φ : 𝓓(c.smoothDomain L, ℂ)) :
    (chartDist o u hdist c).complexPairing φ = u (c.source.indicator (φ ∘ c.chart L)) := by
  rw [Distribution.complexPairing_apply, chartDist_apply, chartDist_apply]
  simp only [TestFunction.postcompCLM_apply, Function.comp_apply, Complex.reCLM_apply,
    Complex.imCLM_apply]
  have hre : SmoothTest o (c.source.indicator (fun z ↦ ((φ (c.chart L z)).re : ℂ))) := by
    convert smoothTest_indicator_chart o c (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM
      (TestFunction.postcompCLM (𝕜 := ℝ) Complex.reCLM φ)) using 1
    ext z; by_cases hz : z ∈ c.source <;> simp [hz]
  have him : SmoothTest o (c.source.indicator (fun z ↦ ((φ (c.chart L z)).im : ℂ))) := by
    convert smoothTest_indicator_chart o c (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM
      (TestFunction.postcompCLM (𝕜 := ℝ) Complex.imCLM φ)) using 1
    ext z; by_cases hz : z ∈ c.source <;> simp [hz]
  have him' : SmoothTest o
      (fun z ↦ Complex.I * c.source.indicator (fun z ↦ ((φ (c.chart L z)).im : ℂ)) z) :=
    (smoothTest_const Complex.I).mul him
  rw [← hdist.2.1 Complex.I _ him, ← hdist.1 _ _ hre him']
  congr 1
  ext z
  by_cases hz : z ∈ c.source
  · simp [hz, mul_comm Complex.I, Complex.re_add_im]
  · simp [hz]

/-- Any distribution satisfying `lawOn` on `c` equals `chartDist o u hdist c`. -/
theorem chartDist_eq_of_lawOn (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u) (c : AngularFrame o ∞)
    (v : 𝓓'(c.smoothDomain L, ℂ))
    (hlaw : ∀ φ : 𝓓(c.smoothDomain L, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))) :
    v = chartDist o u hdist c := by
  ext φ
  have h1 := hlaw (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ)
  have h2 := chartDist_lawOn o u hdist c (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ)
  rw [Distribution.complexPairing_postcompCLM_ofRealCLM] at h1 h2
  exact h1.trans h2.symm

end Grassmannian.Surface
