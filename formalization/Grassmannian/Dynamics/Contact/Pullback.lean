module

public import Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox
public import Grassmannian.Analysis.Calculus.FlatJet
import Grassmannian.Geometry.GeodesicFlow.MetricDependence
import Grassmannian.Geometry.Surface.JointAction
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Christoffel.Basic
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic

/-!
# Flat 3-jet calculus and canonical contact form bridges for `GE-S3-selectJets`

Internal helper module providing `FlatJetThree` composition/inversion via `iteratedFDeriv_comp`,
flow invariance of the canonical contact 1-form on the unit tangent bundle, and pullback formulas
for the contact 1-form and contact area 2-form.
-/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold Topology RealInnerProductSpace
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Dynamics

universe u v

section FlatJetThreeCalculus

open Grassmannian

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- `FlatJetThree h` is equivalent to vanishing of `iteratedFDeriv ℝ i h 0` for `i ≤ 3`. -/
theorem iteratedFDeriv_eq_zero_iff_flatJetThree {h : E → F} :
    (∀ i : ℕ, i ≤ 3 → iteratedFDeriv ℝ i h 0 = 0) ↔ FlatJetThree h := by
  let _ : NormedAddCommGroup (E →L[ℝ] F) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] F) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] F) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] F) := ContinuousLinearMap.toNormedSpace
  have h0 : iteratedFDeriv ℝ 0 h 0 = 0 ↔ h 0 = 0 := by
    constructor
    · intro H; simpa [iteratedFDeriv_zero_apply] using congrArg (fun L ↦ L 0) H
    · intro H; ext v; simp [iteratedFDeriv_zero_apply, H]
  have h1 : iteratedFDeriv ℝ 1 h 0 = 0 ↔ fderiv ℝ h 0 = 0 := by
    constructor
    · intro H; ext v; simpa [iteratedFDeriv_one_apply] using congrArg (fun L ↦ L ![v]) H
    · intro H; ext v; simp [iteratedFDeriv_one_apply, H]
  have h2 : iteratedFDeriv ℝ 2 h 0 = 0 ↔ fderiv ℝ (fderiv ℝ h) 0 = 0 := by
    constructor
    · intro H; ext u v
      simpa [iteratedFDeriv_two_apply] using congrArg (fun L ↦ L ![u, v]) H
    · intro H; ext v; simp [iteratedFDeriv_two_apply, H]
  have h3 : iteratedFDeriv ℝ 3 h 0 = 0 ↔ fderiv ℝ (fderiv ℝ (fderiv ℝ h)) 0 = 0 := by
    let e₁ : (E [×1]→L[ℝ] F) ≃L[ℝ] (E →L[ℝ] F) := continuousMultilinearCurryFin1 ℝ E F
    let e₂ : (E [×2]→L[ℝ] F) ≃L[ℝ] (E →L[ℝ] E →L[ℝ] F) :=
      (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin 2 ↦ E) F).toContinuousLinearEquiv.trans
        (ContinuousLinearEquiv.arrowCongr (ContinuousLinearEquiv.refl ℝ E) e₁)
    have he₂_eq : iteratedFDeriv ℝ 2 h = e₂.symm ∘ fderiv ℝ (fderiv ℝ h) := by
      funext y
      apply e₂.injective
      change e₂ (iteratedFDeriv ℝ 2 h y) = fderiv ℝ (fderiv ℝ h) y
      ext a b
      simp [e₂, e₁, iteratedFDeriv_two_apply]
    have hfd_eq : fderiv ℝ (iteratedFDeriv ℝ 2 h) 0 =
        e₂.symm.toContinuousLinearMap.comp (fderiv ℝ (fderiv ℝ (fderiv ℝ h)) 0) := by
      rw [he₂_eq, e₂.symm.comp_fderiv]
    rw [iteratedFDeriv_succ_eq_comp_left (n := 2), Function.comp_apply,
      LinearIsometryEquiv.map_eq_zero_iff, hfd_eq]
    constructor
    · intro H
      ext u v w
      have hu := congrArg (fun L ↦ L u) H
      have h0' : fderiv ℝ (fderiv ℝ (fderiv ℝ h)) 0 u = 0 := e₂.symm.injective (by simpa using hu)
      simp [h0']
    · intro H; rw [H, ContinuousLinearMap.comp_zero]
  constructor
  · intro H; exact ⟨h0.mp (H 0 (by omega)), h1.mp (H 1 (by omega)),
      h2.mp (H 2 (by omega)), h3.mp (H 3 (by omega))⟩
  · rintro ⟨a0, a1, a2, a3⟩ i hi
    interval_cases i
    · exact h0.mpr a0
    · exact h1.mpr a1
    · exact h2.mpr a2
    · exact h3.mpr a3

/-- `FlatJetThree (f - g)` is equivalent to equality of iterated derivatives through order `3`. -/
theorem flatJetThree_sub_iff {f g : E → F}
    (hf : ContDiffAt ℝ 3 f 0) (hg : ContDiffAt ℝ 3 g 0) :
    FlatJetThree (f - g) ↔ ∀ i : ℕ, i ≤ 3 → iteratedFDeriv ℝ i f 0 = iteratedFDeriv ℝ i g 0 := by
  rw [← iteratedFDeriv_eq_zero_iff_flatJetThree]
  refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
  rw [iteratedFDeriv_sub_apply (hf.of_le (by exact_mod_cast hi)) (hg.of_le (by exact_mod_cast hi)),
    sub_eq_zero]

/-- Composition preserves `FlatJetThree` equality at `0` for `C^3` maps fixing `0`. -/
theorem flatJetThree_comp {f₁ f₂ : F → G} {g₁ g₂ : E → F}
    (hf₁ : ContDiffAt ℝ 3 f₁ 0) (hf₂ : ContDiffAt ℝ 3 f₂ 0)
    (hg₁ : ContDiffAt ℝ 3 g₁ 0) (hg₂ : ContDiffAt ℝ 3 g₂ 0)
    (hg₁0 : g₁ 0 = 0) (hg₂0 : g₂ 0 = 0)
    (hf : FlatJetThree (f₁ - f₂)) (hg : FlatJetThree (g₁ - g₂)) :
    FlatJetThree (f₁ ∘ g₁ - f₂ ∘ g₂) := by
  have hfeq := (flatJetThree_sub_iff hf₁ hf₂).mp hf
  have hgeq := (flatJetThree_sub_iff hg₁ hg₂).mp hg
  rw [flatJetThree_sub_iff ((hg₁0.symm ▸ hf₁).comp 0 hg₁) ((hg₂0.symm ▸ hf₂).comp 0 hg₂)]
  intro i hi
  have hi' : (i : WithTop ℕ∞) ≤ 3 := by exact_mod_cast hi
  rw [iteratedFDeriv_comp (hg₁0.symm ▸ hf₁) hg₁ hi',
    iteratedFDeriv_comp (hg₂0.symm ▸ hf₂) hg₂ hi', hg₁0, hg₂0]
  unfold FormalMultilinearSeries.taylorComp
  refine Finset.sum_congr rfl fun c _ ↦ ?_
  ext v
  simp only [FormalMultilinearSeries.compAlongOrderedFinpartition_apply, ftaylorSeries]
  rw [hfeq c.length (c.length_le.trans hi)]
  congr 1
  funext m
  simp only [OrderedFinpartition.applyOrderedFinpartition_apply]
  rw [hgeq (c.partSize m) ((c.partSize_le m).trans hi)]

/-- Local inverses of `C^3` maps with matching 3-jets at `0` have matching 3-jets at `0`. -/
theorem flatJetThree_inv {h₁ h₂ : E → F} {g₁ g₂ : F → E}
    (hh₁ : ContDiffAt ℝ 3 h₁ 0) (hh₂ : ContDiffAt ℝ 3 h₂ 0)
    (hg₁ : ContDiffAt ℝ 3 g₁ 0) (hg₂ : ContDiffAt ℝ 3 g₂ 0)
    (hh₁0 : h₁ 0 = 0) (hh₂0 : h₂ 0 = 0) (_hg₁0 : g₁ 0 = 0) (hg₂0 : g₂ 0 = 0)
    (hinv₁ : g₁ ∘ h₁ =ᶠ[𝓝 0] id) (hinv₂ : h₂ ∘ g₂ =ᶠ[𝓝 0] id)
    (hh : FlatJetThree (h₁ - h₂)) :
    FlatJetThree (g₁ - g₂) := by
  have hg₂t : Tendsto g₂ (𝓝 0) (𝓝 0) := by simpa [hg₂0] using hg₂.continuousAt.tendsto
  have hstep1 : FlatJetThree (h₁ ∘ g₂ - h₂ ∘ g₂) :=
    flatJetThree_comp hh₁ hh₂ hg₂ hg₂ hg₂0 hg₂0 hh
      ((flatJetThree_sub_iff hg₂ hg₂).mpr fun _ _ ↦ rfl)
  have hh₁g₂ : ContDiffAt ℝ 3 (h₁ ∘ g₂) 0 := (hg₂0.symm ▸ hh₁).comp 0 hg₂
  have hh₂g₂ : ContDiffAt ℝ 3 (h₂ ∘ g₂) 0 := (hg₂0.symm ▸ hh₂).comp 0 hg₂
  have hh₁g₂0 : (h₁ ∘ g₂) 0 = 0 := by simp [hg₂0, hh₁0]
  have hh₂g₂0 : (h₂ ∘ g₂) 0 = 0 := by simp [hg₂0, hh₂0]
  have hstep2 : FlatJetThree (g₁ ∘ (h₁ ∘ g₂) - g₁ ∘ (h₂ ∘ g₂)) :=
    flatJetThree_comp hg₁ hg₁ hh₁g₂ hh₂g₂ hh₁g₂0 hh₂g₂0
      ((flatJetThree_sub_iff hg₁ hg₁).mpr fun _ _ ↦ rfl) hstep1
  rw [flatJetThree_sub_iff hg₁ hg₂]
  have hstep2' := (flatJetThree_sub_iff ((hh₁g₂0.symm ▸ hg₁).comp 0 hh₁g₂)
    ((hh₂g₂0.symm ▸ hg₁).comp 0 hh₂g₂)).mp hstep2
  intro i hi
  have hev1 : g₁ =ᶠ[𝓝 0] g₁ ∘ (h₂ ∘ g₂) := by
    filter_upwards [hinv₂] with y hy
    change g₁ y = g₁ (h₂ (g₂ y))
    rw [show h₂ (g₂ y) = y from hy]
  have hev2 : g₂ =ᶠ[𝓝 0] g₁ ∘ (h₁ ∘ g₂) := by
    filter_upwards [hg₂t.eventually hinv₁] with y hy
    change g₂ y = g₁ (h₁ (g₂ y))
    exact hy.symm
  have h1 : iteratedFDeriv ℝ i g₁ 0 = iteratedFDeriv ℝ i (g₁ ∘ (h₂ ∘ g₂)) 0 :=
    (hev1.iteratedFDeriv ℝ i).self_of_nhds
  have h2 : iteratedFDeriv ℝ i g₂ 0 = iteratedFDeriv ℝ i (g₁ ∘ (h₁ ∘ g₂)) 0 :=
    (hev2.iteratedFDeriv ℝ i).self_of_nhds
  rw [h1, h2, hstep2' i hi]

end FlatJetThreeCalculus

/-! ### Step 3b: Contact 1-form flow invariance and 2-form pullback -/

section ContactFormBridge

open Grassmannian

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "P" => ℝ × ℝ

/-- The Liouville contact 1-form `λ` pulled back along a map `φ : P → g.Sphere`. -/
def contactOneForm (g : SmoothMetric B M) (φ : P → g.Sphere) (u w : P) : ℝ :=
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  inner ℝ (φ u).val.snd (mfderiv 𝓘(ℝ, P) IB (fun x ↦ (φ x).val.proj) u w)

/-- The contact area density `∂_x (sB) - ∂_y (sA)` of `dλ` pulled back along `φ : P → g.Sphere`. -/
def contactArea (g : SmoothMetric B M) (φ : P → g.Sphere) (u : P) : ℝ :=
  deriv (fun x ↦ contactOneForm g φ (x, u.2) (0, 1)) u.1 -
    deriv (fun y ↦ contactOneForm g φ (u.1, y) (1, 0)) u.2

private theorem contactOneForm_flow_chart_ode (g : SmoothMetric B M) (φ : ℝ → g.Sphere)
    (t₀ : ℝ)
    (hH_mem : ∀ᶠ w : ℝ × ℝ in 𝓝 (t₀, 0),
      (g.flow w.1 (φ w.2)).val.proj ∈ (chartAt B (g.flow t₀ (φ 0)).val.proj).source)
    (hQ : ContDiffAt ℝ 2
      (fun w : ℝ × ℝ ↦ (extChartAt (IB).tangent (⟨(g.flow t₀ (φ 0)).val.proj, 0⟩ : TM)
        (g.flow w.1 (φ w.2)).val).1) (t₀, 0))
    (hV : ContDiffAt ℝ 2
      (fun w : ℝ × ℝ ↦ (extChartAt (IB).tangent (⟨(g.flow t₀ (φ 0)).val.proj, 0⟩ : TM)
        (g.flow w.1 (φ w.2)).val).2) (t₀, 0)) :
    let p₀ : M := (g.flow t₀ (φ 0)).val.proj
    let a₀ : TM := ⟨p₀, 0⟩
    let G := chartComponents g p₀
    let Q : ℝ × ℝ → B := fun w ↦ (extChartAt (IB).tangent a₀ (g.flow w.1 (φ w.2)).val).1
    let V : ℝ × ℝ → B := fun w ↦ (extChartAt (IB).tangent a₀ (g.flow w.1 (φ w.2)).val).2
    ∀ᶠ w : ℝ × ℝ in 𝓝 (t₀, 0),
      G (Q w) (V w) (V w) = 1 ∧
      fderiv ℝ Q w (1, 0) = V w ∧
      fderiv ℝ V w (1, 0) = -christoffelSecondKind G (Q w) (V w) (V w) := by
  let p₀ : M := (g.flow t₀ (φ 0)).val.proj
  let a₀ : TM := ⟨p₀, 0⟩
  let G := chartComponents g p₀
  let Q : ℝ × ℝ → B := fun w ↦ (extChartAt (IB).tangent a₀ (g.flow w.1 (φ w.2)).val).1
  let V : ℝ × ℝ → B := fun w ↦ (extChartAt (IB).tangent a₀ (g.flow w.1 (φ w.2)).val).2
  filter_upwards [hH_mem, hH_mem.eventually_nhds, hQ.eventually (by simp),
    hV.eventually (by simp)] with w hw hw_nhds hQw hVw
  have hq_eq : Q w = chartAt B p₀ (g.flow w.1 (φ w.2)).val.proj := rfl
  obtain ⟨hul, hlift⟩ := unitLine_of_flow g (φ w.2)
  have hmem_t : ∀ᶠ r in 𝓝 w.1, (g.flow r (φ w.2)).val.proj ∈ (chartAt B p₀).source :=
    (continuousAt_id.prodMk continuousAt_const).tendsto.eventually hw_nhds
  have hderiv_q : deriv (fun r ↦ Q (r, w.2)) w.1 = V w := by
    have h1 : (fun r ↦ Q (r, w.2)) = (chartAt B p₀ ∘ fun r ↦ g.base (g.flow r (φ w.2))) := rfl
    rw [h1, deriv_chartAt_eq_trivializationAt_snd ((hul.1 w.1).mdifferentiableAt (by simp)) hw,
      hlift w.1]
    rfl
  have hfq : fderiv ℝ Q w (1, 0) = V w := by
    have hlin : HasDerivAt (fun r : ℝ ↦ (r, w.2)) (1, 0) w.1 :=
      (hasDerivAt_id w.1).prodMk (hasDerivAt_const w.1 w.2)
    have hcomp := (hQw.differentiableAt (by norm_num)).hasFDerivAt.comp_hasDerivAt w.1 hlin
    exact hcomp.deriv.symm.trans hderiv_q
  have hunit : G (Q w) (V w) (V w) = 1 := by
    have h1 := (hul.2 w.1 p₀ hw).1
    rwa [show (chartAt B p₀ ∘ fun r ↦ g.base (g.flow r (φ w.2))) w.1 = Q w from rfl,
      show deriv (chartAt B p₀ ∘ fun r ↦ g.base (g.flow r (φ w.2))) w.1 = V w from hderiv_q] at h1
  have hode : fderiv ℝ V w (1, 0) = -christoffelSecondKind G (Q w) (V w) (V w) := by
    have hV_ev : (fun r ↦ V (r, w.2)) =ᶠ[𝓝 w.1]
        deriv (chartAt B p₀ ∘ fun r ↦ g.base (g.flow r (φ w.2))) := by
      filter_upwards [hmem_t] with r hr
      rw [deriv_chartAt_eq_trivializationAt_snd ((hul.1 r).mdifferentiableAt (by simp)) hr,
        hlift r]
      rfl
    obtain ⟨_, A, hA_chr, hA_ode⟩ := hul.2 w.1 p₀ hw
    have hA_eq := eq_christoffelSecondKind_of_isChristoffel g p₀ hA_chr
      ((chartAt B p₀).map_source hw) (V w) (V w)
    have hlin : HasDerivAt (fun r : ℝ ↦ (r, w.2)) (1, 0) w.1 :=
      (hasDerivAt_id w.1).prodMk (hasDerivAt_const w.1 w.2)
    have hdv : fderiv ℝ V w (1, 0) = deriv (fun r ↦ V (r, w.2)) w.1 :=
      ((hVw.differentiableAt (by norm_num)).hasFDerivAt.comp_hasDerivAt w.1 hlin).deriv.symm
    rw [hdv, hV_ev.deriv_eq]
    rw [show (chartAt B p₀ ∘ fun r ↦ g.base (g.flow r (φ w.2))) w.1 = Q w from rfl,
      show deriv (chartAt B p₀ ∘ fun r ↦ g.base (g.flow r (φ w.2))) w.1 = V w from
        hderiv_q] at hA_ode
    rw [← hq_eq] at hA_eq; rw [hA_eq] at hA_ode
    exact eq_neg_of_add_eq_zero_left hA_ode
  exact ⟨hunit, hfq, hode⟩

omit [CompactSpace M] [T2Space M] in
private theorem contactOneForm_flow_deriv_zero (g : SmoothMetric B M) (p₀ : M) (t₀ : ℝ)
    {Q V : ℝ × ℝ → B} (hQ : ContDiffAt ℝ 2 Q (t₀, 0)) (hV : ContDiffAt ℝ 2 V (t₀, 0))
    (hq₀_mem : Q (t₀, 0) ∈ (chartAt B p₀).target)
    (hQV_eq : ∀ᶠ w : ℝ × ℝ in 𝓝 (t₀, 0),
      chartComponents g p₀ (Q w) (V w) (V w) = 1 ∧
      fderiv ℝ Q w (1, 0) = V w ∧
      fderiv ℝ V w (1, 0) = -christoffelSecondKind (chartComponents g p₀) (Q w) (V w) (V w)) :
    HasDerivAt (fun r ↦ chartComponents g p₀ (Q (r, 0)) (V (r, 0)) (fderiv ℝ Q (r, 0) (0, 1)))
      0 t₀ := by
  let _ : NormedAddCommGroup (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let G := chartComponents g p₀
  let q₀ := Q (t₀, 0); let v₀ := V (t₀, 0); let w₀ := fderiv ℝ Q (t₀, 0) (0, 1)
  have hmem : q₀ ∈ (extChartAt IB p₀).target := by
    rw [extChartAt_target]; exact ⟨hq₀_mem, mem_range_self _⟩
  have hG_diff : DifferentiableAt ℝ G q₀ :=
    ((g.toNondegenerateMetric.contDiffOn_chartMetric p₀).contDiffAt
      ((isOpen_extChartAt_target (I := IB) p₀).mem_nhds hmem)).differentiableAt (by simp)
  have hlin_t : HasDerivAt (fun r : ℝ ↦ (r, (0 : ℝ))) (1, 0) t₀ :=
    (hasDerivAt_id t₀).prodMk (hasDerivAt_const t₀ 0)
  have hQ_t : HasDerivAt (fun r ↦ Q (r, 0)) v₀ t₀ := by
    have h := (hQ.differentiableAt (by norm_num)).hasFDerivAt.comp_hasDerivAt t₀ hlin_t
    rwa [hQV_eq.self_of_nhds.2.1] at h
  have hV_t : HasDerivAt (fun r ↦ V (r, 0)) (-christoffelSecondKind G q₀ v₀ v₀) t₀ := by
    have h := (hV.differentiableAt (by norm_num)).hasFDerivAt.comp_hasDerivAt t₀ hlin_t
    rwa [hQV_eq.self_of_nhds.2.2] at h
  have hW_t : HasDerivAt (fun r ↦ fderiv ℝ Q (r, 0) (0, 1))
      (fderiv ℝ (fderiv ℝ Q) (t₀, 0) (1, 0) (0, 1)) t₀ := by
    have hfd := (hQ.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
    exact ((ContinuousLinearMap.apply ℝ B (0, 1)).hasFDerivAt.comp (t₀, 0)
      hfd.hasFDerivAt).comp_hasDerivAt t₀ hlin_t
  have hprod_t : HasDerivAt (fun r ↦ G (Q (r, 0)) (V (r, 0)) (fderiv ℝ Q (r, 0) (0, 1)))
      (fderiv ℝ G q₀ v₀ v₀ w₀ + G q₀ (-christoffelSecondKind G q₀ v₀ v₀) w₀ +
        G q₀ v₀ (fderiv ℝ (fderiv ℝ Q) (t₀, 0) (1, 0) (0, 1))) t₀ := by
    simpa [add_assoc] using
      ((hG_diff.hasFDerivAt.comp_hasDerivAt t₀ hQ_t).clm_apply hV_t).clm_apply hW_t
  have hschwarz : fderiv ℝ (fderiv ℝ Q) (t₀, 0) (1, 0) (0, 1) = fderiv ℝ V (t₀, 0) (0, 1) := by
    rw [(hQ.isSymmSndFDerivAt (by norm_num)).eq (1, 0) (0, 1)]
    have hV_eq_dQ : V =ᶠ[𝓝 (t₀, 0)] fun w ↦ fderiv ℝ Q w (1, 0) :=
      hQV_eq.mono fun w hw ↦ hw.2.1.symm
    have hfd := (hQ.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
    have h1 := (ContinuousLinearMap.apply ℝ B (1, 0)).hasFDerivAt.comp (t₀, 0) hfd.hasFDerivAt
    have h2 := (hV.differentiableAt (by norm_num)).hasFDerivAt.congr_of_eventuallyEq hV_eq_dQ.symm
    exact congrArg (fun L : (ℝ × ℝ) →L[ℝ] B ↦ L (0, 1)) (h1.unique h2)
  have hunit_s : fderiv ℝ G q₀ w₀ v₀ v₀ + G q₀ (fderiv ℝ V (t₀, 0) (0, 1)) v₀ +
      G q₀ v₀ (fderiv ℝ V (t₀, 0) (0, 1)) = 0 := by
    have hlin : HasDerivAt (fun s : ℝ ↦ (t₀, s)) (0, 1) (0 : ℝ) :=
      (hasDerivAt_const (0 : ℝ) t₀).prodMk (hasDerivAt_id (0 : ℝ))
    have hQs := (hQ.differentiableAt (by norm_num)).hasFDerivAt.comp_hasDerivAt 0 hlin
    have hVs := (hV.differentiableAt (by norm_num)).hasFDerivAt.comp_hasDerivAt 0 hlin
    have htot := ((hG_diff.hasFDerivAt.comp_hasDerivAt 0 hQs).clm_apply hVs).clm_apply hVs
    have hconst1 :
        (fun s ↦ G (Q (t₀, s)) (V (t₀, s)) (V (t₀, s))) =ᶠ[𝓝 (0 : ℝ)] fun _ ↦ (1 : ℝ) := by
      have hs0 : Tendsto (fun s : ℝ ↦ (t₀, s)) (𝓝 0) (𝓝 (t₀, 0)) :=
        tendsto_const_nhds.prodMk_nhds continuousAt_id.tendsto
      exact (hs0.eventually hQV_eq).mono fun s hs ↦ hs.1
    have hzero := ((hasDerivAt_const (0 : ℝ) (1 : ℝ)).congr_of_eventuallyEq hconst1).unique htot
    simpa [q₀, v₀, w₀, add_assoc] using hzero.symm
  have hsymm_G : ∀ u₁ u₂ : B, G q₀ u₁ u₂ = G q₀ u₂ u₁ := fun u₁ u₂ ↦
    (g.toNondegenerateMetric.isSymm_chartMetric (x₀ := p₀) hmem).eq u₁ u₂
  have hkoszul : 2 * G q₀ (christoffelSecondKind G q₀ v₀ v₀) w₀ =
      fderiv ℝ G q₀ v₀ v₀ w₀ + fderiv ℝ G q₀ v₀ v₀ w₀ - fderiv ℝ G q₀ w₀ v₀ v₀ :=
    christoffelSecondKind_isChristoffel g p₀ q₀ hq₀_mem v₀ v₀ w₀
  have hzero_val : fderiv ℝ G q₀ v₀ v₀ w₀ + G q₀ (-christoffelSecondKind G q₀ v₀ v₀) w₀ +
      G q₀ v₀ (fderiv ℝ (fderiv ℝ Q) (t₀, 0) (1, 0) (0, 1)) = 0 := by
    rw [map_neg, show (-G q₀ (christoffelSecondKind G q₀ v₀ v₀)) w₀ =
      -(G q₀ (christoffelSecondKind G q₀ v₀ v₀) w₀) from rfl, hschwarz]
    have hsym1 := hsymm_G (fderiv ℝ V (t₀, 0) (0, 1)) v₀
    linarith
  rwa [hzero_val] at hprod_t

/-- Invariance of the contact 1-form `λ` along any `C^2` curve of unit tangent vectors under the
geodesic flow. -/
theorem contactOneForm_flow_invariant (g : SmoothMetric B M) (φ : ℝ → g.Sphere)
    (hφ : ContMDiffAt 𝓘(ℝ) (IB).tangent 2 (fun s ↦ (φ s).val) 0) (t : ℝ) :
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    inner ℝ (g.flow t (φ 0)).val.snd
      (mfderiv 𝓘(ℝ) IB (fun s ↦ (g.flow t (φ s)).val.proj) 0 1) =
    inner ℝ (φ 0).val.snd (mfderiv 𝓘(ℝ) IB (fun s ↦ (φ s).val.proj) 0 1) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let lam : ℝ → ℝ := fun r ↦
    inner ℝ (g.flow r (φ 0)).val.snd (mfderiv 𝓘(ℝ) IB (fun s ↦ (g.flow r (φ s)).val.proj) 0 1)
  suffices hconst : ∀ r : ℝ, HasDerivAt lam 0 r by
    have heq : lam t = lam 0 := is_const_of_deriv_eq_zero (fun r ↦ (hconst r).differentiableAt)
      (fun r ↦ (hconst r).deriv) t 0
    have h0 : (fun s ↦ (g.flow).toFun 0 (φ s)) = φ := funext fun s ↦ (g.flow).map_zero' (φ s)
    change inner ℝ (g.flow t (φ 0)).val.snd
        (mfderiv 𝓘(ℝ) IB (fun s ↦ (g.flow t (φ s)).val.proj) 0 1) =
      inner ℝ ((fun s ↦ (g.flow).toFun 0 (φ s)) 0).val.snd
        (mfderiv 𝓘(ℝ) IB (fun s ↦ ((fun s ↦ (g.flow).toFun 0 (φ s)) s).val.proj) 0 1) at heq
    rw [h0] at heq; exact heq
  intro t₀
  let p₀ : M := (g.flow t₀ (φ 0)).val.proj
  let a₀ : TM := ⟨p₀, 0⟩
  let H : ℝ × ℝ → TM := fun w ↦ (g.flow w.1 (φ w.2)).val
  have hH : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) (IB).tangent 2 H (t₀, 0) := by
    have hfl : ContMDiffAt (𝓘(ℝ).prod (IB).tangent) (IB).tangent 2
        (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) (t₀, (φ 0).val) :=
      (UnitTangent.smooth_sprayFlow (I := IB) (M := M) (t₀, (φ 0).val)).of_le (by norm_num)
    have h1 : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ) 2 Prod.fst (t₀, (0 : ℝ)) :=
      contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst
    have h2 : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ) 2 Prod.snd (t₀, (0 : ℝ)) :=
      contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd
    have harg : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ).prod (IB).tangent) 2
        (fun w : ℝ × ℝ ↦ (w.1, (φ w.2).val)) (t₀, 0) :=
      h1.prodMk (ContMDiffAt.comp (g := fun s ↦ (φ s).val) (f := Prod.snd) (t₀, (0 : ℝ)) hφ h2)
    change ContMDiffAt 𝓘(ℝ, ℝ × ℝ) (IB).tangent 2
      (fun w : ℝ × ℝ ↦ UnitTangent.sprayFlow IB M w.1 (φ w.2).val) (t₀, 0)
    exact hfl.comp (t₀, (0 : ℝ)) harg
  have hp₀_mem : (H (t₀, 0)).proj ∈ (chartAt B p₀).source := mem_chart_source B p₀
  have hH_mem : ∀ᶠ w : ℝ × ℝ in 𝓝 (t₀, 0), (H w).proj ∈ (chartAt B p₀).source :=
    ((FiberBundle.continuous_proj B (TangentSpace IB)).continuousAt.comp
      hH.continuousAt).preimage_mem_nhds ((chartAt B p₀).open_source.mem_nhds hp₀_mem)
  let QV : ℝ × ℝ → B × B := fun w ↦ extChartAt (IB).tangent a₀ (H w)
  have hQV : ContDiffAt ℝ 2 QV (t₀, 0) := by
    have hch : ContMDiffAt (IB).tangent 𝓘(ℝ, B × B) 2 (extChartAt (IB).tangent a₀) (H (t₀, 0)) :=
      contMDiffAt_extChartAt' (I := (IB).tangent) (x := a₀) (n := 2)
        ((TangentBundle.mem_chart_source_iff _ a₀).2 hp₀_mem)
    exact contMDiffAt_iff_contDiffAt.mp (hch.comp (t₀, (0 : ℝ)) hH)
  let Q : ℝ × ℝ → B := fun w ↦ (QV w).1
  let V : ℝ × ℝ → B := fun w ↦ (QV w).2
  have hQ : ContDiffAt ℝ 2 Q (t₀, 0) := contDiffAt_fst.comp _ hQV
  have hV : ContDiffAt ℝ 2 V (t₀, 0) := contDiffAt_snd.comp _ hQV
  have hQV_eq := contactOneForm_flow_chart_ode g φ t₀ hH_mem hQ hV
  have hlam_ev : lam =ᶠ[𝓝 t₀]
      fun r ↦ chartComponents g p₀ (Q (r, 0)) (V (r, 0)) (fderiv ℝ Q (r, 0) (0, 1)) := by
    have ht0 : Tendsto (fun r : ℝ ↦ (r, (0 : ℝ))) (𝓝 t₀) (𝓝 (t₀, 0)) :=
      continuousAt_id.tendsto.prodMk_nhds tendsto_const_nhds
    have hH_nhds : ∀ᶠ w in 𝓝 (t₀, (0 : ℝ)), ContMDiffAt 𝓘(ℝ, ℝ × ℝ) (IB).tangent 2 H w :=
      (contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp hH
    filter_upwards [ht0.eventually hH_mem, ht0.eventually (hQ.eventually (by simp)),
      ht0.eventually hH_nhds] with r hr hQr hHr
    have hcm := g.toNondegenerateMetric.chartMetric_extChartAt_apply (x₀ := p₀)
      (show (H (r, 0)).proj ∈ (extChartAt IB p₀).source by rw [extChartAt_source]; exact hr)
    have hbase : (H (r, 0)).proj ∈ (trivializationAt B (TangentSpace IB) p₀).baseSet := by
      rw [TangentBundle.trivializationAt_baseSet]; exact hr
    have hsymm_v : (trivializationAt B (TangentSpace IB) p₀).symm (H (r, 0)).proj (V (r, 0)) =
        (H (r, 0)).snd := (trivializationAt B (TangentSpace IB) p₀).symm_apply_apply_mk hbase _
    have hcs_md : MDifferentiableAt 𝓘(ℝ) IB (fun s ↦ (H (r, s)).proj) 0 :=
      ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp 0
        ((hHr.mdifferentiableAt (by norm_num)).comp 0
          ((contDiffAt_const.prodMk contDiffAt_id).differentiableAt
            (n := 1) one_ne_zero).mdifferentiableAt)
    have hderiv_s : fderiv ℝ Q (r, 0) (0, 1) =
        (trivializationAt B (TangentSpace IB) p₀
          (liftedCurve (B := B) (fun s ↦ (H (r, s)).proj) 0)).2 := by
      have hlin : HasDerivAt (fun s : ℝ ↦ (r, s)) (0, 1) (0 : ℝ) :=
        (hasDerivAt_const (0 : ℝ) r).prodMk (hasDerivAt_id (0 : ℝ))
      have h1 : fderiv ℝ Q (r, 0) (0, 1) = deriv (chartAt B p₀ ∘ fun s ↦ (H (r, s)).proj) 0 :=
        ((hQr.differentiableAt (by norm_num)).hasFDerivAt.comp_hasDerivAt 0 hlin).deriv.symm
      rw [h1]; exact deriv_chartAt_eq_trivializationAt_snd hcs_md hr
    have hsymm_w : (trivializationAt B (TangentSpace IB) p₀).symm (H (r, 0)).proj
        (fderiv ℝ Q (r, 0) (0, 1)) = mfderiv 𝓘(ℝ) IB (fun s ↦ (H (r, s)).proj) 0 1 := by
      rw [hderiv_s]; exact (trivializationAt B (TangentSpace IB) p₀).symm_apply_apply_mk hbase _
    change inner ℝ (H (r, 0)).snd (mfderiv 𝓘(ℝ) IB (fun s ↦ (H (r, s)).proj) 0 1) =
      g.toNondegenerateMetric.chartMetric p₀ (extChartAt IB p₀ (H (r, 0)).proj)
        (V (r, 0)) (fderiv ℝ Q (r, 0) (0, 1))
    rw [hcm, hsymm_v, hsymm_w, g.toNondegenerateMetric_apply]; rfl
  exact (contactOneForm_flow_deriv_zero g p₀ t₀ hQ hV ((chartAt B p₀).map_source hp₀_mem)
    hQV_eq).congr_of_eventuallyEq hlam_ev

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
/-- Local chart expression for `contactOneForm` along a `C^2` map `φ : P → g.Sphere`. -/
theorem contactOneForm_chart_eq (g : SmoothMetric B M) (φ : P → g.Sphere) (u₀ : P)
    (hφ : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun u ↦ (φ u).val) u₀) (w : P) :
    let p₀ : M := (φ u₀).val.proj
    let a₀ : TM := ⟨p₀, 0⟩
    let Q : P → B := fun u ↦ (extChartAt (IB).tangent a₀ (φ u).val).1
    let V : P → B := fun u ↦ (extChartAt (IB).tangent a₀ (φ u).val).2
    (fun u ↦ contactOneForm g φ u w) =ᶠ[𝓝 u₀]
      fun u ↦ chartComponents g p₀ (Q u) (V u) (fderiv ℝ Q u w) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let p₀ : M := (φ u₀).val.proj
  let a₀ : TM := ⟨p₀, 0⟩
  let QV : P → B × B := fun u ↦ extChartAt (IB).tangent a₀ (φ u).val
  let Q : P → B := fun u ↦ (QV u).1
  let V : P → B := fun u ↦ (QV u).2
  have hp₀_mem : (φ u₀).val.proj ∈ (chartAt B p₀).source := mem_chart_source B p₀
  have hmem : ∀ᶠ u in 𝓝 u₀, (φ u).val.proj ∈ (chartAt B p₀).source :=
    ((FiberBundle.continuous_proj B (TangentSpace IB)).continuousAt.comp
      hφ.continuousAt).preimage_mem_nhds ((chartAt B p₀).open_source.mem_nhds hp₀_mem)
  have hQV : ContDiffAt ℝ 2 QV u₀ := by
    have hch : ContMDiffAt (IB).tangent 𝓘(ℝ, B × B) 2 (extChartAt (IB).tangent a₀) (φ u₀).val :=
      contMDiffAt_extChartAt' (I := (IB).tangent) (x := a₀) (n := 2)
        ((TangentBundle.mem_chart_source_iff _ a₀).2 hp₀_mem)
    exact contMDiffAt_iff_contDiffAt.mp (hch.comp u₀ hφ)
  have hQ : ContDiffAt ℝ 2 Q u₀ := contDiffAt_fst.comp u₀ hQV
  have hφ_nhds : ∀ᶠ u in 𝓝 u₀, ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun x ↦ (φ x).val) u :=
    (contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp hφ
  filter_upwards [hmem, hQ.eventually (by simp), hφ_nhds] with u hu hQu hφu
  have hcm := g.toNondegenerateMetric.chartMetric_extChartAt_apply (x₀ := p₀)
    (show (φ u).val.proj ∈ (extChartAt IB p₀).source by rw [extChartAt_source]; exact hu)
  have hbase : (φ u).val.proj ∈ (trivializationAt B (TangentSpace IB) p₀).baseSet := by
    rw [TangentBundle.trivializationAt_baseSet]; exact hu
  have hsymm_v :
      (trivializationAt B (TangentSpace IB) p₀).symm (φ u).val.proj (V u) = (φ u).val.snd :=
    (trivializationAt B (TangentSpace IB) p₀).symm_apply_apply_mk hbase _
  have hmd_proj : MDifferentiableAt 𝓘(ℝ, P) IB (fun x ↦ (φ x).val.proj) u :=
    ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp u
      (hφu.mdifferentiableAt (by norm_num))
  have hsymm_w : (trivializationAt B (TangentSpace IB) p₀).symm (φ u).val.proj (fderiv ℝ Q u w) =
      mfderiv 𝓘(ℝ, P) IB (fun x ↦ (φ x).val.proj) u w := by
    have hlin : HasDerivAt (fun s : ℝ ↦ u + s • w) w (0 : ℝ) := by
      have h1 : HasDerivAt (fun s : ℝ ↦ u.1 + s * w.1) w.1 (0 : ℝ) := by
        simpa using ((hasDerivAt_id (0 : ℝ)).mul_const w.1).const_add u.1
      have h2 : HasDerivAt (fun s : ℝ ↦ u.2 + s * w.2) w.2 (0 : ℝ) := by
        simpa using ((hasDerivAt_id (0 : ℝ)).mul_const w.2).const_add u.2
      exact h1.prodMk h2
    have h0 : u + (0 : ℝ) • w = u := by simp
    have hcomp :=
      (h0.symm ▸ (hQu.differentiableAt (by norm_num)).hasFDerivAt).comp_hasDerivAt 0 hlin
    have h1 : fderiv ℝ Q u w = deriv (chartAt B p₀ ∘ fun s : ℝ ↦ (φ (u + s • w)).val.proj) 0 := by
      have hd := hcomp.deriv.symm
      rw [h0] at hd
      exact hd
    have hmd_s : MDifferentiableAt 𝓘(ℝ) IB (fun s : ℝ ↦ (φ (u + s • w)).val.proj) 0 := by
      have harg : MDifferentiableAt 𝓘(ℝ) 𝓘(ℝ, P) (fun s : ℝ ↦ u + s • w) 0 :=
        hlin.differentiableAt.mdifferentiableAt
      exact MDifferentiableAt.comp (g := fun x ↦ (φ x).val.proj)
        (f := fun s : ℝ ↦ u + s • w) (0 : ℝ)
        (by simpa [h0] using hmd_proj) harg
    rw [h1, deriv_chartAt_eq_trivializationAt_snd hmd_s (by simpa using hu)]
    have hcomp_mf : mfderiv 𝓘(ℝ) IB (fun s : ℝ ↦ (φ (u + s • w)).val.proj) 0 1 =
        tangentSpaceCast IB (φ u).val.proj (φ (u + (0 : ℝ) • w)).val.proj
          (mfderiv 𝓘(ℝ, P) IB (fun x ↦ (φ x).val.proj) u w) := by
      have harg : MDifferentiableAt 𝓘(ℝ) 𝓘(ℝ, P) (fun s : ℝ ↦ u + s • w) 0 :=
        hlin.differentiableAt.mdifferentiableAt
      have hmc := mfderiv_comp (I := 𝓘(ℝ)) (I' := 𝓘(ℝ, P)) (I'' := IB)
        (f := fun s : ℝ ↦ u + s • w) (g := fun x ↦ (φ x).val.proj) (0 : ℝ)
        (by simpa [h0] using hmd_proj) harg
      have hmf_lin : mfderiv 𝓘(ℝ) 𝓘(ℝ, P) (fun s : ℝ ↦ u + s • w) 0 1 = w := by
        rw [mfderiv_eq_fderiv, hlin.hasFDerivAt.fderiv]
        change (1 : ℝ) • w = w
        simp
      have hmc_apply := congrArg (fun L : TangentSpace 𝓘(ℝ) (0 : ℝ) →L[ℝ]
        TangentSpace IB (φ (u + (0 : ℝ) • w)).val.proj ↦ L 1) hmc
      change mfderiv 𝓘(ℝ) IB (fun s : ℝ ↦ (φ (u + s • w)).val.proj) 0 1 =
        (mfderiv 𝓘(ℝ, P) IB (fun x ↦ (φ x).val.proj) (u + (0 : ℝ) • w))
          (mfderiv 𝓘(ℝ) 𝓘(ℝ, P) (fun s : ℝ ↦ u + s • w) 0 1) at hmc_apply
      rw [hmf_lin] at hmc_apply
      rw [hmc_apply]
      generalize u + (0 : ℝ) • w = u' at h0 ⊢
      subst h0
      simp [tangentSpaceCast_self]
    dsimp only [liftedCurve]
    rw [hcomp_mf]
    generalize u + (0 : ℝ) • w = u' at h0 ⊢
    subst h0
    simp only [tangentSpaceCast_self]
    exact (trivializationAt B (TangentSpace IB) p₀).symm_apply_apply_mk hbase _
  change inner ℝ (φ u).val.snd (mfderiv 𝓘(ℝ, P) IB (fun x ↦ (φ x).val.proj) u w) =
    g.toNondegenerateMetric.chartMetric p₀ (extChartAt IB p₀ (φ u).val.proj) (V u) (fderiv ℝ Q u w)
  rw [hcm, hsymm_v, hsymm_w, g.toNondegenerateMetric_apply]
  rfl

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
/-- `contactOneForm` is `C^1` (hence differentiable) along a `C^2` map `φ : P → g.Sphere`. -/
theorem contDiffAt_contactOneForm (g : SmoothMetric B M) (φ : P → g.Sphere) (u₀ : P)
    (hφ : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun u ↦ (φ u).val) u₀) (w : P) :
    ContDiffAt ℝ 1 (fun u ↦ contactOneForm g φ u w) u₀ := by
  let _ : NormedAddCommGroup (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let p₀ : M := (φ u₀).val.proj
  let a₀ : TM := ⟨p₀, 0⟩
  let QV : P → B × B := fun u ↦ extChartAt (IB).tangent a₀ (φ u).val
  let Q : P → B := fun u ↦ (QV u).1
  let V : P → B := fun u ↦ (QV u).2
  have hp₀_mem : (φ u₀).val.proj ∈ (chartAt B p₀).source := mem_chart_source B p₀
  have hQV : ContDiffAt ℝ 2 QV u₀ := by
    have hch : ContMDiffAt (IB).tangent 𝓘(ℝ, B × B) 2 (extChartAt (IB).tangent a₀) (φ u₀).val :=
      contMDiffAt_extChartAt' (I := (IB).tangent) (x := a₀) (n := 2)
        ((TangentBundle.mem_chart_source_iff _ a₀).2 hp₀_mem)
    exact contMDiffAt_iff_contDiffAt.mp (hch.comp u₀ hφ)
  have hQ : ContDiffAt ℝ 2 Q u₀ := contDiffAt_fst.comp u₀ hQV
  have hV : ContDiffAt ℝ 2 V u₀ := contDiffAt_snd.comp u₀ hQV
  have hG : ContDiffAt ℝ 1 (chartComponents g p₀) (Q u₀) := by
    have hmem : Q u₀ ∈ (extChartAt IB p₀).target := by
      rw [extChartAt_target]
      exact ⟨(chartAt B p₀).map_source hp₀_mem, mem_range_self _⟩
    exact ((g.toNondegenerateMetric.contDiffOn_chartMetric p₀).contDiffAt
      ((isOpen_extChartAt_target (I := IB) p₀).mem_nhds hmem)).of_le (by simp)
  have hGQ : ContDiffAt ℝ 1 (fun u ↦ chartComponents g p₀ (Q u)) u₀ :=
    hG.comp u₀ (hQ.of_le (by norm_num))
  have hGQV : ContDiffAt ℝ 1 (fun u ↦ chartComponents g p₀ (Q u) (V u)) u₀ :=
    hGQ.clm_apply (hV.of_le (by norm_num))
  have hdQ : ContDiffAt ℝ 1 (fun u ↦ fderiv ℝ Q u w) u₀ :=
    (ContinuousLinearMap.apply ℝ B w).contDiff.contDiffAt.comp u₀
      (hQ.fderiv_right (m := 1) (by norm_num))
  exact (hGQV.clm_apply hdQ).congr_of_eventuallyEq (contactOneForm_chart_eq g φ u₀ hφ w)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
/-- `contactArea` is `C^∞` along a `C^∞` map `φ : P → g.Sphere`. -/
theorem contDiffAt_contactArea (g : SmoothMetric B M) (φ : P → g.Sphere) (u₀ : P)
    (hφ : ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun u ↦ (φ u).val) u₀) :
    ContDiffAt ℝ ∞ (contactArea g φ) u₀ := by
  let _ : NormedAddCommGroup (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let p₀ : M := (φ u₀).val.proj
  let a₀ : TM := ⟨p₀, 0⟩
  let QV : P → B × B := fun u ↦ extChartAt (IB).tangent a₀ (φ u).val
  let Q : P → B := fun u ↦ (QV u).1
  let V : P → B := fun u ↦ (QV u).2
  have hp₀_mem : (φ u₀).val.proj ∈ (chartAt B p₀).source := mem_chart_source B p₀
  have hQV : ContDiffAt ℝ ∞ QV u₀ := by
    have hch : ContMDiffAt (IB).tangent 𝓘(ℝ, B × B) ∞ (extChartAt (IB).tangent a₀) (φ u₀).val :=
      contMDiffAt_extChartAt' (I := (IB).tangent) (x := a₀) (n := ∞)
        ((TangentBundle.mem_chart_source_iff _ a₀).2 hp₀_mem)
    exact contMDiffAt_iff_contDiffAt.mp (hch.comp u₀ hφ)
  have hQ : ContDiffAt ℝ ∞ Q u₀ := contDiffAt_fst.comp u₀ hQV
  have hV : ContDiffAt ℝ ∞ V u₀ := contDiffAt_snd.comp u₀ hQV
  have hG : ContDiffAt ℝ ∞ (chartComponents g p₀) (Q u₀) := by
    have hmem : Q u₀ ∈ (extChartAt IB p₀).target := by
      rw [extChartAt_target]
      exact ⟨(chartAt B p₀).map_source hp₀_mem, mem_range_self _⟩
    exact (g.toNondegenerateMetric.contDiffOn_chartMetric p₀).contDiffAt
      ((isOpen_extChartAt_target (I := IB) p₀).mem_nhds hmem)
  have hform : ∀ w : P, ContDiffAt ℝ ∞ (fun u ↦ contactOneForm g φ u w) u₀ := fun w ↦ by
    have hGQ : ContDiffAt ℝ ∞ (fun u ↦ chartComponents g p₀ (Q u)) u₀ := hG.comp u₀ hQ
    have hGQV : ContDiffAt ℝ ∞ (fun u ↦ chartComponents g p₀ (Q u) (V u)) u₀ := hGQ.clm_apply hV
    have hdQ : ContDiffAt ℝ ∞ (fun u ↦ fderiv ℝ Q u w) u₀ :=
      (ContinuousLinearMap.apply ℝ B w).contDiff.contDiffAt.comp u₀
        (hQ.fderiv_right (m := ∞) (by simp))
    exact (hGQV.clm_apply hdQ).congr_of_eventuallyEq
      (contactOneForm_chart_eq g φ u₀ (hφ.of_le (by norm_num)) w)
  have hA := hform (1, 0)
  have hB := hform (0, 1)
  have hdx : (fun u : P ↦ deriv (fun x ↦ contactOneForm g φ (x, u.2) (0, 1)) u.1) =ᶠ[𝓝 u₀]
      fun u ↦ fderiv ℝ (fun v ↦ contactOneForm g φ v (0, 1)) u (1, 0) := by
    filter_upwards [(hB.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)).eventually (by simp)] with u hu
    have hlin : HasDerivAt (fun x : ℝ ↦ (x, u.2)) (1, 0) u.1 :=
      (hasDerivAt_id u.1).prodMk (hasDerivAt_const u.1 u.2)
    exact ((hu.differentiableAt one_ne_zero).hasFDerivAt.comp_hasDerivAt u.1 hlin).deriv
  have hdy : (fun u : P ↦ deriv (fun y ↦ contactOneForm g φ (u.1, y) (1, 0)) u.2) =ᶠ[𝓝 u₀]
      fun u ↦ fderiv ℝ (fun v ↦ contactOneForm g φ v (1, 0)) u (0, 1) := by
    filter_upwards [(hA.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)).eventually (by simp)] with u hu
    have hlin : HasDerivAt (fun y : ℝ ↦ (u.1, y)) (0, 1) u.2 :=
      (hasDerivAt_const u.2 u.1).prodMk (hasDerivAt_id u.2)
    exact ((hu.differentiableAt one_ne_zero).hasFDerivAt.comp_hasDerivAt u.2 hlin).deriv
  have h1 : ContDiffAt ℝ ∞ (fun u ↦ fderiv ℝ (fun v ↦ contactOneForm g φ v (0, 1)) u (1, 0)) u₀ :=
    (ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P)).contDiff.contDiffAt.comp u₀
      (hB.fderiv_right (m := ∞) (by simp))
  have h2 : ContDiffAt ℝ ∞ (fun u ↦ fderiv ℝ (fun v ↦ contactOneForm g φ v (1, 0)) u (0, 1)) u₀ :=
    (ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P)).contDiff.contDiffAt.comp u₀
      (hA.fderiv_right (m := ∞) (by simp))
  exact (h1.sub h2).congr_of_eventuallyEq (hdx.sub hdy)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem contactOneForm_pullback_mfderiv_split (g : SmoothMetric B M) {F : ℝ × TM → M}
    {a : ℝ → ℝ} {b : ℝ → g.Sphere} {da : ℝ}
    (hF_md : MDifferentiableAt (𝓘(ℝ).prod (IB).tangent) IB F (a 0, (b 0).val))
    (ha_deriv : HasDerivAt a da 0)
    (hb_md : MDifferentiableAt 𝓘(ℝ) (IB).tangent (fun s ↦ (b s).val) 0) :
    mfderiv 𝓘(ℝ) IB (fun s ↦ F (a s, (b s).val)) 0 1 =
      da • mfderiv 𝓘(ℝ) IB (fun t ↦ F (t, (b 0).val)) (a 0) 1 +
        mfderiv 𝓘(ℝ) IB (fun s ↦ F (a 0, (b s).val)) 0 1 := by
  have ha_md : MDifferentiableAt 𝓘(ℝ) 𝓘(ℝ) a 0 := ha_deriv.differentiableAt.mdifferentiableAt
  have hmc1 := mfderiv_comp (I := 𝓘(ℝ)) (I' := 𝓘(ℝ).prod (IB).tangent) (I'' := IB)
    (f := fun s ↦ (a s, (b s).val)) (g := F) (0 : ℝ) hF_md (ha_md.prodMk hb_md)
  have hmc2 := mfderiv_comp (I := 𝓘(ℝ)) (I' := 𝓘(ℝ).prod (IB).tangent) (I'' := IB)
    (f := fun t ↦ (t, (b 0).val)) (g := F) (a 0) hF_md
    (mdifferentiableAt_id.prodMk mdifferentiableAt_const)
  have hmc3 := mfderiv_comp (I := 𝓘(ℝ)) (I' := 𝓘(ℝ).prod (IB).tangent) (I'' := IB)
    (f := fun s ↦ (a 0, (b s).val)) (g := F) (0 : ℝ) hF_md
    (mdifferentiableAt_const.prodMk hb_md)
  let v_b : TangentSpace (IB).tangent (b 0).val :=
    mfderiv 𝓘(ℝ) (IB).tangent (fun s ↦ (b s).val) 0 1
  let e1 : TangentSpace (𝓘(ℝ).prod (IB).tangent) (a 0, (b 0).val) :=
    ((1 : ℝ), (0 : TangentSpace (IB).tangent (b 0).val))
  let e2 : TangentSpace (𝓘(ℝ).prod (IB).tangent) (a 0, (b 0).val) := ((0 : ℝ), v_b)
  have hp1 : mfderiv 𝓘(ℝ) (𝓘(ℝ).prod (IB).tangent) (fun s ↦ (a s, (b s).val)) 0 1 =
      da • e1 + e2 := by
    rw [mfderiv_prodMk ha_md hb_md]
    have ha1 : mfderiv 𝓘(ℝ) 𝓘(ℝ) a 0 1 = da := by
      rw [mfderiv_eq_fderiv, ha_deriv.hasFDerivAt.fderiv]; change (1 : ℝ) • da = da; simp
    change (mfderiv 𝓘(ℝ) 𝓘(ℝ) a 0 1, v_b) = (da * 1 + 0, da • 0 + v_b)
    rw [ha1]; simp; rfl
  have hp2 : mfderiv 𝓘(ℝ) (𝓘(ℝ).prod (IB).tangent) (fun t ↦ (t, (b 0).val)) (a 0) 1 = e1 := by
    have h := mfderiv_prodMk (I := 𝓘(ℝ)) (I' := 𝓘(ℝ)) (I'' := (IB).tangent)
      (f := fun t : ℝ ↦ t) (g := fun _ : ℝ ↦ (b 0).val) (x := a 0)
      mdifferentiableAt_id mdifferentiableAt_const
    rw [h]
    change (mfderiv 𝓘(ℝ) 𝓘(ℝ) id (a 0) 1,
      mfderiv 𝓘(ℝ) (IB).tangent (fun _ ↦ (b 0).val) (a 0) 1) = e1
    simp [e1, mfderiv_id, mfderiv_const]; rfl
  have hp3 : mfderiv 𝓘(ℝ) (𝓘(ℝ).prod (IB).tangent) (fun s ↦ (a 0, (b s).val)) 0 1 = e2 := by
    rw [mfderiv_prodMk mdifferentiableAt_const hb_md]
    change (mfderiv 𝓘(ℝ) 𝓘(ℝ) (fun _ ↦ a 0) 0 1, v_b) = e2
    simp [e2, mfderiv_const]; rfl
  have h1 := congrArg (fun L : TangentSpace 𝓘(ℝ) (0 : ℝ) →L[ℝ]
    TangentSpace IB (F (a 0, (b 0).val)) ↦ L 1) hmc1
  have h2 := congrArg (fun L : TangentSpace 𝓘(ℝ) (a 0) →L[ℝ]
    TangentSpace IB (F (a 0, (b 0).val)) ↦ L 1) hmc2
  have h3 := congrArg (fun L : TangentSpace 𝓘(ℝ) (0 : ℝ) →L[ℝ]
    TangentSpace IB (F (a 0, (b 0).val)) ↦ L 1) hmc3
  change mfderiv 𝓘(ℝ) IB (fun s ↦ F (a s, (b s).val)) 0 1 = _ at h1
  change mfderiv 𝓘(ℝ) IB (fun t ↦ F (t, (b 0).val)) (a 0) 1 = _ at h2
  change mfderiv 𝓘(ℝ) IB (fun s ↦ F (a 0, (b s).val)) 0 1 = _ at h3
  rw [h1, ContinuousLinearMap.comp_apply, hp1, map_add, map_smul, h2, h3,
    ContinuousLinearMap.comp_apply, ContinuousLinearMap.comp_apply, hp2, hp3]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem contactOneForm_pullback_inner (g : SmoothMetric B M) (φ : P → g.Sphere)
    (T : P → P) (u₀ w : P)
    (hφ : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun u ↦ (φ u).val) (T u₀))
    (hT : ContDiffAt ℝ 2 T u₀)
    {γ : ℝ → P} (hγ0 : γ 0 = u₀) (hγ_deriv : HasDerivAt γ w 0) :
    mfderiv 𝓘(ℝ) IB (fun s ↦ (φ (T (γ s))).val.proj) 0 1 =
      tangentSpaceCast IB (φ (T u₀)).val.proj (φ (T (γ 0))).val.proj
        (mfderiv 𝓘(ℝ, P) IB (fun u ↦ (φ u).val.proj) (T u₀) (fderiv ℝ T u₀ w)) := by
  have hφ_proj : MDifferentiableAt 𝓘(ℝ, P) IB (fun u ↦ (φ u).val.proj) (T u₀) :=
    ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp (T u₀)
      (hφ.mdifferentiableAt (by norm_num))
  have hTγ_deriv : HasDerivAt (fun s ↦ T (γ s)) (fderiv ℝ T u₀ w) 0 := by
    have h := (hγ0.symm ▸ (hT.differentiableAt (by norm_num)).hasFDerivAt).comp_hasDerivAt 0
      hγ_deriv
    rwa [hγ0] at h
  have hmc := mfderiv_comp (I := 𝓘(ℝ)) (I' := 𝓘(ℝ, P)) (I'' := IB)
    (f := fun s ↦ T (γ s)) (g := fun u ↦ (φ u).val.proj) (0 : ℝ) (by simpa [hγ0] using hφ_proj)
    hTγ_deriv.differentiableAt.mdifferentiableAt
  have hmf_Tγ : mfderiv 𝓘(ℝ) 𝓘(ℝ, P) (fun s ↦ T (γ s)) 0 1 = fderiv ℝ T u₀ w := by
    rw [mfderiv_eq_fderiv, hTγ_deriv.hasFDerivAt.fderiv]
    change (1 : ℝ) • fderiv ℝ T u₀ w = fderiv ℝ T u₀ w; simp
  have h1 := congrArg (fun L : TangentSpace 𝓘(ℝ) (0 : ℝ) →L[ℝ]
    TangentSpace IB (φ (T (γ 0))).val.proj ↦ L 1) hmc
  change mfderiv 𝓘(ℝ) IB (fun s ↦ (φ (T (γ s))).val.proj) 0 1 =
    (mfderiv 𝓘(ℝ, P) IB (fun u ↦ (φ u).val.proj) (T (γ 0)))
      (mfderiv 𝓘(ℝ) 𝓘(ℝ, P) (fun s ↦ T (γ s)) 0 1) at h1
  rw [hmf_Tγ] at h1; rw [h1]
  change (mfderiv 𝓘(ℝ, P) IB (fun u ↦ (φ u).val.proj) (T (γ 0))) (fderiv ℝ T u₀ w) =
    tangentSpaceCast IB (φ (T u₀)).val.proj (φ (T (γ 0))).val.proj
      ((mfderiv 𝓘(ℝ, P) IB (fun u ↦ (φ u).val.proj) (T u₀)) (fderiv ℝ T u₀ w))
  generalize γ 0 = u' at hγ0 ⊢; subst hγ0; simp [tangentSpaceCast_self]

/-- Pullback of the contact 1-form along a flow-reparameterized section
`ψ(u) = g.flow (τ u) (φ (T u))`: `ψ^* λ = dτ + T^* (φ^* λ)`. -/
theorem contactOneForm_pullback (g : SmoothMetric B M) (φ ψ : P → g.Sphere)
    (T : P → P) (τ : P → ℝ) (u₀ : P)
    (hφ : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun u ↦ (φ u).val) (T u₀))
    (hT : ContDiffAt ℝ 2 T u₀) (hτ : ContDiffAt ℝ 2 τ u₀)
    (hψ : ∀ᶠ u in 𝓝 u₀, ψ u = g.flow (τ u) (φ (T u))) (w : P) :
    contactOneForm g ψ u₀ w = fderiv ℝ τ u₀ w + contactOneForm g φ (T u₀) (fderiv ℝ T u₀ w) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let γ : ℝ → P := fun s ↦ u₀ + s • w
  have hγ0 : γ 0 = u₀ := by simp [γ]
  have hγ_deriv : HasDerivAt γ w (0 : ℝ) := by
    have h1 : HasDerivAt (fun s : ℝ ↦ u₀.1 + s * w.1) w.1 (0 : ℝ) := by
      simpa using ((hasDerivAt_id (0 : ℝ)).mul_const w.1).const_add u₀.1
    have h2 : HasDerivAt (fun s : ℝ ↦ u₀.2 + s * w.2) w.2 (0 : ℝ) := by
      simpa using ((hasDerivAt_id (0 : ℝ)).mul_const w.2).const_add u₀.2
    exact h1.prodMk h2
  have hγ_cd : ContDiffAt ℝ 2 γ 0 := contDiffAt_const.add (contDiffAt_id.smul contDiffAt_const)
  let a : ℝ → ℝ := fun s ↦ τ (γ s)
  let b : ℝ → g.Sphere := fun s ↦ φ (T (γ s))
  have ha_deriv : HasDerivAt a (fderiv ℝ τ u₀ w) 0 := by
    have h := (hγ0.symm ▸ (hτ.differentiableAt (by norm_num)).hasFDerivAt).comp_hasDerivAt 0
      hγ_deriv
    rwa [hγ0] at h
  have hb_cd : ContMDiffAt 𝓘(ℝ) (IB).tangent 2 (fun s ↦ (b s).val) 0 := by
    have hTγ : ContMDiffAt 𝓘(ℝ) 𝓘(ℝ, P) 2 (fun s ↦ T (γ s)) 0 :=
      contMDiffAt_iff_contDiffAt.mpr ((hγ0.symm ▸ hT).comp 0 hγ_cd)
    have hφ' : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun u ↦ (φ u).val) (T (γ 0)) := by rwa [hγ0]
    exact ContMDiffAt.comp (g := fun u ↦ (φ u).val) (f := fun s ↦ T (γ s)) (0 : ℝ) hφ' hTγ
  let F : ℝ × TM → M := fun q ↦ (UnitTangent.sprayFlow IB M q.1 q.2).proj
  have hF_md : MDifferentiableAt (𝓘(ℝ).prod (IB).tangent) IB F (a 0, (b 0).val) :=
    ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp _
      ((UnitTangent.smooth_sprayFlow (I := IB) (M := M) (a 0, (b 0).val)).mdifferentiableAt
        (by simp))
  have hψ0 : ψ u₀ = g.flow (a 0) (b 0) := by simpa [a, b, hγ0] using hψ.self_of_nhds
  have hψ_ev : (fun s ↦ (ψ (γ s)).val.proj) =ᶠ[𝓝 (0 : ℝ)] fun s ↦ F (a s, (b s).val) := by
    have h0 : Tendsto γ (𝓝 0) (𝓝 u₀) := by simpa [hγ0] using hγ_deriv.continuousAt.tendsto
    filter_upwards [h0.eventually hψ] with s hs; simp only [F, hs, a, b]; rfl
  have hψ_md : MDifferentiableAt 𝓘(ℝ, P) IB (fun u ↦ (ψ u).val.proj) u₀ := by
    have hFl : ContMDiffAt (𝓘(ℝ).prod (IB).tangent) (IB).tangent 2
        (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) (τ u₀, (φ (T u₀)).val) :=
      (UnitTangent.smooth_sprayFlow (I := IB) (M := M) _).of_le (by norm_num)
    have harg : ContMDiffAt 𝓘(ℝ, P) (𝓘(ℝ).prod (IB).tangent) 2
        (fun u ↦ (τ u, (φ (T u)).val)) u₀ :=
      (contMDiffAt_iff_contDiffAt.mpr hτ).prodMk (hφ.comp u₀ (contMDiffAt_iff_contDiffAt.mpr hT))
    have hψ_c2 : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun u ↦ (ψ u).val) u₀ :=
      (hFl.comp u₀ harg).congr_of_eventuallyEq (hψ.mono fun u hu ↦ by simp [hu]; rfl)
    exact ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp u₀
      (hψ_c2.mdifferentiableAt (by norm_num))
  have hmf_lhs : mfderiv 𝓘(ℝ, P) IB (fun u ↦ (ψ u).val.proj) u₀ w =
      tangentSpaceCast IB (F (a 0, (b 0).val)) (ψ u₀).val.proj
        (mfderiv 𝓘(ℝ) IB (fun s ↦ F (a s, (b s).val)) 0 1) := by
    have hmc := mfderiv_comp (I := 𝓘(ℝ)) (I' := 𝓘(ℝ, P)) (I'' := IB)
      (f := γ) (g := fun u ↦ (ψ u).val.proj) (0 : ℝ) (by simpa [hγ0] using hψ_md)
      hγ_deriv.differentiableAt.mdifferentiableAt
    have hmf_γ : mfderiv 𝓘(ℝ) 𝓘(ℝ, P) γ 0 1 = w := by
      rw [mfderiv_eq_fderiv, hγ_deriv.hasFDerivAt.fderiv]; change (1 : ℝ) • w = w; simp
    have h1 := congrArg (fun L : TangentSpace 𝓘(ℝ) (0 : ℝ) →L[ℝ]
      TangentSpace IB (ψ (γ 0)).val.proj ↦ L 1) hmc
    have h2 := congrArg (fun L : TangentSpace 𝓘(ℝ) (0 : ℝ) →L[ℝ]
      TangentSpace IB (ψ (γ 0)).val.proj ↦ L 1) hψ_ev.mfderiv_eq
    have h12 : (mfderiv 𝓘(ℝ, P) IB (fun u ↦ (ψ u).val.proj) (γ 0)) ((mfderiv 𝓘(ℝ) 𝓘(ℝ, P) γ 0) 1) =
        tangentSpaceCast IB (F (a 0, (b 0).val)) (ψ (γ 0)).val.proj
          (mfderiv 𝓘(ℝ) IB (fun s ↦ F (a s, (b s).val)) 0 1) := h1.symm.trans h2
    rw [hmf_γ] at h12
    generalize γ 0 = u' at hγ0 h12; subst hγ0; exact h12
  have hsplit := contactOneForm_pullback_mfderiv_split g hF_md ha_deriv
    (hb_cd.mdifferentiableAt (by norm_num))
  have hflow_vel :
      mfderiv 𝓘(ℝ) IB (fun t ↦ F (t, (b 0).val)) (a 0) 1 = (g.flow (a 0) (b 0)).val.snd :=
    congrArg TotalSpace.snd ((unitLine_of_flow g (b 0)).2 (a 0))
  have hinv := contactOneForm_flow_invariant g b hb_cd (a 0)
  have hb_mf := contactOneForm_pullback_inner g φ T u₀ w hφ hT hγ0 hγ_deriv
  have hunit : inner ℝ (g.flow (a 0) (b 0)).val.snd (g.flow (a 0) (b 0)).val.snd = (1 : ℝ) := by
    rw [real_inner_self_eq_norm_sq, (g.flow (a 0) (b 0)).2, one_pow]
  change inner ℝ (ψ u₀).val.snd (mfderiv 𝓘(ℝ, P) IB (fun u ↦ (ψ u).val.proj) u₀ w) = _
  rw [hmf_lhs, hsplit]
  have hcast : inner ℝ (ψ u₀).val.snd
      (tangentSpaceCast IB (F (a 0, (b 0).val)) (ψ u₀).val.proj
        (fderiv ℝ τ u₀ w • mfderiv 𝓘(ℝ) IB (fun t ↦ F (t, (b 0).val)) (a 0) 1 +
          mfderiv 𝓘(ℝ) IB (fun s ↦ F (a 0, (b s).val)) 0 1)) =
      inner ℝ (g.flow (a 0) (b 0)).val.snd
        (fderiv ℝ τ u₀ w • (g.flow (a 0) (b 0)).val.snd +
          mfderiv 𝓘(ℝ) IB (fun s ↦ (g.flow (a 0) (b s)).val.proj) 0 1) := by
    generalize ψ u₀ = q at hψ0 ⊢; subst hψ0; rw [hflow_vel]
    exact congrArg (inner ℝ (g.flow (a 0) (b 0)).val.snd) (tangentSpaceCast_self _)
  rw [hcast, inner_add_right, inner_smul_right, hunit, mul_one, hinv, hb_mf]
  change fderiv ℝ τ u₀ w + inner ℝ (φ (T (γ 0))).val.snd
      (tangentSpaceCast IB (φ (T u₀)).val.proj (φ (T (γ 0))).val.proj
        (mfderiv 𝓘(ℝ, P) IB (fun u ↦ (φ u).val.proj) (T u₀) (fderiv ℝ T u₀ w))) =
    fderiv ℝ τ u₀ w + inner ℝ (φ (T u₀)).val.snd
      (mfderiv 𝓘(ℝ, P) IB (fun u ↦ (φ u).val.proj) (T u₀) (fderiv ℝ T u₀ w))
  generalize γ 0 = u' at hγ0 ⊢; subst hγ0; simp [tangentSpaceCast_self]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem contactArea_pullback_partial (g : SmoothMetric B M) (φ ψ : P → g.Sphere)
    (T : P → P) (τ : P → ℝ) (u₀ dir w : P) (γ : ℝ → P) (t₀ : ℝ)
    (hγ0 : γ t₀ = u₀) (hγ_d : HasDerivAt γ dir t₀)
    (hT : ContDiffAt ℝ 2 T u₀) (hτ : ContDiffAt ℝ 2 τ u₀)
    (hsA_diff : DifferentiableAt ℝ (fun v ↦ contactOneForm g φ v (1, 0)) (T u₀))
    (hsB_diff : DifferentiableAt ℝ (fun v ↦ contactOneForm g φ v (0, 1)) (T u₀))
    (hpull : (fun u ↦ contactOneForm g ψ u w) =ᶠ[𝓝 u₀]
      fun u ↦ fderiv ℝ τ u w + contactOneForm g φ (T u) (fderiv ℝ T u w)) :
    let sA : P → ℝ := fun v ↦ contactOneForm g φ v (1, 0)
    let sB : P → ℝ := fun v ↦ contactOneForm g φ v (0, 1)
    HasDerivAt (fun t ↦ contactOneForm g ψ (γ t) w)
      (fderiv ℝ (fderiv ℝ τ) u₀ dir w +
        ((fderiv ℝ (fderiv ℝ T) u₀ dir w).1 * sA (T u₀) +
          (fderiv ℝ T u₀ w).1 * fderiv ℝ sA (T u₀) (fderiv ℝ T u₀ dir)) +
        ((fderiv ℝ (fderiv ℝ T) u₀ dir w).2 * sB (T u₀) +
          (fderiv ℝ T u₀ w).2 * fderiv ℝ sB (T u₀) (fderiv ℝ T u₀ dir))) t₀ := by
  let sA : P → ℝ := fun v ↦ contactOneForm g φ v (1, 0)
  let sB : P → ℝ := fun v ↦ contactOneForm g φ v (0, 1)
  have hlin_form : ∀ v v' : P, contactOneForm g φ v v' = v'.1 * sA v + v'.2 * sB v := by
    intro v v'
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let L : P →L[ℝ] TangentSpace IB (φ v).val.proj :=
      mfderiv 𝓘(ℝ, P) IB (fun x ↦ (φ x).val.proj) v
    have hv' : v' = v'.1 • ((1, 0) : P) + v'.2 • ((0, 1) : P) := by ext <;> simp
    change inner ℝ (φ v).val.snd (L v') = _
    conv_lhs => rw [hv']
    rw [map_add, map_smul, map_smul, inner_add_right, inner_smul_right, inner_smul_right]; rfl
  have hev : (fun t ↦ contactOneForm g ψ (γ t) w) =ᶠ[𝓝 t₀]
      fun t ↦ fderiv ℝ τ (γ t) w + (fderiv ℝ T (γ t) w).1 * sA (T (γ t)) +
        (fderiv ℝ T (γ t) w).2 * sB (T (γ t)) := by
    have ht : Tendsto γ (𝓝 t₀) (𝓝 u₀) := by simpa [hγ0] using hγ_d.continuousAt.tendsto
    filter_upwards [ht.eventually hpull] with t ht'; rw [ht', hlin_form]; ring
  have hτ_fd : DifferentiableAt ℝ (fderiv ℝ τ) u₀ :=
    (hτ.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have hT_fd : DifferentiableAt ℝ (fderiv ℝ T) u₀ :=
    (hT.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have hdτ := (hγ0.symm ▸ ((ContinuousLinearMap.apply ℝ ℝ w).hasFDerivAt.comp u₀
    hτ_fd.hasFDerivAt)).comp_hasDerivAt t₀ hγ_d
  have hdT := (hγ0.symm ▸ ((ContinuousLinearMap.apply ℝ P w).hasFDerivAt.comp u₀
    hT_fd.hasFDerivAt)).comp_hasDerivAt t₀ hγ_d
  have hdT0 := (hγ0.symm ▸ (hT.differentiableAt (by norm_num)).hasFDerivAt).comp_hasDerivAt t₀ hγ_d
  have hdsA := (hγ0.symm ▸ hsA_diff.hasFDerivAt).comp_hasDerivAt t₀ hdT0
  have hdsB := (hγ0.symm ▸ hsB_diff.hasFDerivAt).comp_hasDerivAt t₀ hdT0
  have h1 := ((ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt t₀ hdT).mul hdsA
  have h2 := ((ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt t₀ hdT).mul hdsB
  simpa [hγ0] using ((hdτ.add h1).add h2).congr_of_eventuallyEq hev

/-- Pullback of the contact area density along `ψ(u) = g.flow (τ u) (φ (T u))`:
`contactArea g ψ u₀ = det(D T(u₀)) * contactArea g φ (T u₀)`. -/
theorem contactArea_pullback (g : SmoothMetric B M) (φ ψ : P → g.Sphere)
    (T : P → P) (τ : P → ℝ) (u₀ : P)
    (hφ : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun u ↦ (φ u).val) (T u₀))
    (hT : ContDiffAt ℝ 2 T u₀) (hτ : ContDiffAt ℝ 2 τ u₀)
    (hψ : ∀ᶠ u in 𝓝 u₀, ψ u = g.flow (τ u) (φ (T u))) :
    contactArea g ψ u₀ = LinearMap.det (fderiv ℝ T u₀).toLinearMap * contactArea g φ (T u₀) := by
  rcases u₀ with ⟨x₀, y₀⟩
  have hφ_nhds : ∀ᶠ v in 𝓝 (T (x₀, y₀)), ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun x ↦ (φ x).val) v :=
    (contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp hφ
  have hpull_ev : ∀ w : P, (fun u ↦ contactOneForm g ψ u w) =ᶠ[𝓝 (x₀, y₀)]
      fun u ↦ fderiv ℝ τ u w + contactOneForm g φ (T u) (fderiv ℝ T u w) := fun w ↦ by
    filter_upwards [hT.continuousAt.tendsto.eventually hφ_nhds, hT.eventually (by simp),
      hτ.eventually (by simp), hψ.eventually_nhds] with u hφu hTu hτu hψu
    exact contactOneForm_pullback g φ ψ T τ u hφu hTu hτu hψu w
  let sA : P → ℝ := fun v ↦ contactOneForm g φ v (1, 0)
  let sB : P → ℝ := fun v ↦ contactOneForm g φ v (0, 1)
  have hsA_diff : DifferentiableAt ℝ sA (T (x₀, y₀)) :=
    (contDiffAt_contactOneForm g φ (T (x₀, y₀)) hφ (1, 0)).differentiableAt one_ne_zero
  have hsB_diff : DifferentiableAt ℝ sB (T (x₀, y₀)) :=
    (contDiffAt_contactOneForm g φ (T (x₀, y₀)) hφ (0, 1)).differentiableAt one_ne_zero
  have hlin_x : HasDerivAt (fun x : ℝ ↦ (x, y₀)) (1, 0) x₀ :=
    (hasDerivAt_id x₀).prodMk (hasDerivAt_const x₀ y₀)
  have hlin_y : HasDerivAt (fun y : ℝ ↦ (x₀, y)) (0, 1) y₀ :=
    (hasDerivAt_const y₀ x₀).prodMk (hasDerivAt_id y₀)
  have hd_x_term := contactArea_pullback_partial g φ ψ T τ (x₀, y₀) (1, 0) (0, 1)
    (fun x ↦ (x, y₀)) x₀ rfl hlin_x hT hτ hsA_diff hsB_diff (hpull_ev (0, 1))
  have hd_y_term := contactArea_pullback_partial g φ ψ T τ (x₀, y₀) (0, 1) (1, 0)
    (fun y ↦ (x₀, y)) y₀ rfl hlin_y hT hτ hsA_diff hsB_diff (hpull_ev (1, 0))
  have hsym_τ : fderiv ℝ (fderiv ℝ τ) (x₀, y₀) (1, 0) (0, 1) =
      fderiv ℝ (fderiv ℝ τ) (x₀, y₀) (0, 1) (1, 0) :=
    (hτ.isSymmSndFDerivAt (by norm_num)).eq (1, 0) (0, 1)
  have hsym_T : fderiv ℝ (fderiv ℝ T) (x₀, y₀) (1, 0) (0, 1) =
      fderiv ℝ (fderiv ℝ T) (x₀, y₀) (0, 1) (1, 0) :=
    (hT.isSymmSndFDerivAt (by norm_num)).eq (1, 0) (0, 1)
  have hca_φ : contactArea g φ (T (x₀, y₀)) =
      fderiv ℝ sB (T (x₀, y₀)) (1, 0) - fderiv ℝ sA (T (x₀, y₀)) (0, 1) := by
    obtain ⟨tx₀, ty₀, hT0⟩ : ∃ tx₀ ty₀, T (x₀, y₀) = (tx₀, ty₀) :=
      ⟨(T (x₀, y₀)).1, (T (x₀, y₀)).2, rfl⟩
    rw [hT0] at hsA_diff hsB_diff ⊢
    have hx_lin : HasDerivAt (fun x : ℝ ↦ (x, ty₀)) (1, 0) tx₀ :=
      (hasDerivAt_id tx₀).prodMk (hasDerivAt_const tx₀ ty₀)
    have hy_lin : HasDerivAt (fun y : ℝ ↦ (tx₀, y)) (0, 1) ty₀ :=
      (hasDerivAt_const ty₀ tx₀).prodMk (hasDerivAt_id ty₀)
    have hx := hsB_diff.hasFDerivAt.comp_hasDerivAt tx₀ hx_lin
    have hy := hsA_diff.hasFDerivAt.comp_hasDerivAt ty₀ hy_lin
    simp only [contactArea, sA, sB]
    rw [show (fun x ↦ contactOneForm g φ (x, ty₀) (0, 1)) = sB ∘ (fun x ↦ (x, ty₀)) from rfl,
      show (fun y ↦ contactOneForm g φ (tx₀, y) (1, 0)) = sA ∘ (fun y ↦ (tx₀, y)) from rfl,
      hx.deriv, hy.deriv]
  have hexp : ∀ (L : P →L[ℝ] ℝ) (v : P), L v = v.1 * L (1, 0) + v.2 * L (0, 1) := fun L v ↦ by
    have hv : v = v.1 • ((1 : ℝ), (0 : ℝ)) + v.2 • ((0 : ℝ), (1 : ℝ)) := by ext <;> simp
    rw [hv, map_add, map_smul, map_smul]; simp
  have hdet : LinearMap.det (fderiv ℝ T (x₀, y₀)).toLinearMap =
      (fderiv ℝ T (x₀, y₀) (1, 0)).1 * (fderiv ℝ T (x₀, y₀) (0, 1)).2 -
        (fderiv ℝ T (x₀, y₀) (0, 1)).1 * (fderiv ℝ T (x₀, y₀) (1, 0)).2 := by
    rw [← LinearMap.det_toMatrix (Basis.finTwoProd ℝ), Matrix.det_fin_two]
    simp [LinearMap.toMatrix_apply, Basis.finTwoProd]
  change deriv (fun x ↦ contactOneForm g ψ (x, y₀) (0, 1)) x₀ -
      deriv (fun y ↦ contactOneForm g ψ (x₀, y) (1, 0)) y₀ = _
  rw [hd_x_term.deriv, hd_y_term.deriv, hsym_τ, hsym_T, hca_φ, hdet,
    hexp (fderiv ℝ sA (T (x₀, y₀))) (fderiv ℝ T (x₀, y₀) (1, 0)),
    hexp (fderiv ℝ sB (T (x₀, y₀))) (fderiv ℝ T (x₀, y₀) (1, 0)),
    hexp (fderiv ℝ sA (T (x₀, y₀))) (fderiv ℝ T (x₀, y₀) (0, 1)),
    hexp (fderiv ℝ sB (T (x₀, y₀))) (fderiv ℝ T (x₀, y₀) (0, 1))]
  ring

end ContactFormBridge

end Grassmannian.Surfaces.Dynamics
