module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.OrientationCover.Cover
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
import Grassmannian.External.WhitneyApproximation
import Grassmannian.Geometry.Manifold.FiniteOrder
import Grassmannian.Geometry.Riemannian.AnalyticDensity
import Mathlib.Topology.MetricSpace.ShrinkingLemma
import Mathlib.LinearAlgebra.Multilinear.Basis
import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.Comp

/-! # Analytic coefficients and positive metrics on a fixed embedded model

Use a net indexed by finite families of translated chart balls and a tolerance.
Every individual chart test is eventually controlled in its own coordinates.
-/

@[expose] public noncomputable section

open Filter TopologicalSpace Module Set Metric ContMDiffMap
open scoped ContDiff Manifold Topology TauCeti.ManifoldWeakWhitney

namespace Grassmannian.Surfaces

universe u v

section Coefficients

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ω M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]

local notation "IB" => 𝓘(ℝ,B)
local notation "H" => fun n : ℕ ↦ EuclideanSpace ℝ (Fin n)

private def shifted (x : M) (c : B) :=
  (chartAt B x).trans (Homeomorph.subRight c).toOpenPartialHomeomorph

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private theorem shifted_mem (x : M) (c : B) :
    shifted x c ∈ IsManifold.maximalAtlas IB ω M := by
  apply OpenPartialHomeomorph.mem_maximalAtlas_of_contMDiffOn
  · exact (contMDiffOn_chart.sub contMDiffOn_const).mono fun _ h ↦ h.1
  · exact contMDiffOn_chart_symm.comp (contMDiffOn_id.add contMDiffOn_const) fun _ h ↦ h.2

private abbrev Center (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M] :=
  Σ x : M, (extChartAt 𝓘(ℝ,B) x).target

private def localChart (a : Center B M) := shifted a.1 a.2.val

omit [FiniteDimensional ℝ B] [IsManifold IB ω M] [CompactSpace M]
  [T2Space M] [SecondCountableTopology M] in
private theorem radius_exists (a : Center B M) :
    ∃ r : ℝ, 0 < r ∧ closedBall 0 r ⊆ (localChart a).target := by
  apply nhds_basis_closedBall.mem_iff.mp
  apply (localChart a).open_target.mem_nhds
  refine ⟨mem_univ _, ?_⟩
  change (0 : B) + a.2.val ∈ (chartAt B a.1).target
  rw [zero_add]
  exact a.2.property.2

omit [FiniteDimensional ℝ B] [IsManifold IB ω M] [T2Space M] [SecondCountableTopology M] in
private theorem cover_exists (ρ : Center B M → ℝ) (hp : ∀ a, 0 < ρ a) :
    ∃ s : Finset (Center B M), ∀ p : M, ∃ a ∈ s,
      p ∈ (localChart a).source ∧ ‖localChart a p‖ < ρ a := by
  let U (a : Center B M) := (localChart a).source ∩ (localChart a) ⁻¹' ball 0 (ρ a)
  have ho : ∀ a, IsOpen (U a) := fun a ↦
    (localChart a).isOpen_inter_preimage isOpen_ball
  have hc : univ ⊆ ⋃ a, U a := by
    intro p _
    let a : Center B M := ⟨p, extChartAt IB p p, mem_extChartAt_target p⟩
    refine mem_iUnion.mpr ⟨a, ⟨mem_chart_source B p, mem_univ _⟩, ?_⟩
    change chartAt B p p - chartAt B p p ∈ ball (0 : B) (ρ a)
    rw [sub_self]
    exact mem_ball_self (hp a)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U ho hc
  refine ⟨s, fun p ↦ ?_⟩
  obtain ⟨a, ha, h, h'⟩ := mem_iUnion₂.mp (hs (mem_univ p))
  exact ⟨a, ha, h, by simpa [mem_ball] using show localChart a p ∈ ball 0 (ρ a) from h'⟩

private theorem basis_inducing {n d : ℕ} :
    Topology.IsInducing (fun L : B [×d]→L[ℝ] H n ↦ fun v : Fin d → Fin (finrank ℝ B) ↦
      L (fun j ↦ stdOrthonormalBasis ℝ B (v j))) := by
  let T : (B [×d]→L[ℝ] H n) →ₗ[ℝ] ((Fin d → Fin (finrank ℝ B)) → H n) :=
    { toFun := fun L v ↦ L (fun j ↦ stdOrthonormalBasis ℝ B (v j))
      map_add' := by intros; rfl
      map_smul' := by intros; rfl }
  suffices hT : Function.Injective T by
    let := FiniteDimensional.of_injective T hT
    exact
      (LinearMap.isClosedEmbedding_of_injective (f := T)
        (LinearMap.ker_eq_bot.mpr hT)).isEmbedding.isInducing
  intro L K h
  have e : L.toMultilinearMap = K.toMultilinearMap :=
    Basis.ext_multilinear (fun _ ↦ (stdOrthonormalBasis ℝ B).toBasis) (fun v ↦ congrFun h v)
  exact ContinuousMultilinearMap.ext fun v ↦ DFunLike.congr_fun e v

omit [FiniteDimensional ℝ B] in
private theorem translate_difference {n d : ℕ} (f g : B → H n) (z c : B) (b : H n)
    (v : Fin d → B) :
    iteratedFDeriv ℝ d (fun y ↦ g (y + c) - b) (z - c) v -
      iteratedFDeriv ℝ d (fun y ↦ f (y + c) - b) (z - c) v =
      iteratedFDeriv ℝ d g z v - iteratedFDeriv ℝ d f z v := by
  cases d with
  | zero => simp [iteratedFDeriv_zero_apply]
  | succ d =>
    rw [iteratedFDeriv_sub_const (Nat.succ_pos d), iteratedFDeriv_sub_const (Nat.succ_pos d),
      iteratedFDeriv_comp_add_right, iteratedFDeriv_comp_add_right, sub_add_cancel]

private theorem approximate_tests {a n : ℕ} (ι : M → H a)
    (hι : Topology.IsEmbedding ι ∧ ContMDiff IB 𝓘(ℝ,H a) ω ι ∧
    ∀ x : M, Function.Injective (mfderiv IB 𝓘(ℝ,H a) ι x))
    (r : ℕ) (f : C^r⟮IB,M; 𝓘(ℝ,H n),H n⟯)
    (ρ : Center B M → ℝ)
    (hp : ∀ t, 0 < ρ t ∧ closedBall 0 (ρ t) ⊆ (localChart t).target)
    (s : Finset (Center B M)) (ε : ℝ) (hε : 0 < ε) :
    ∃ g : C^r⟮IB,M; 𝓘(ℝ,H n),H n⟯, ContMDiff IB 𝓘(ℝ,H n) ω g ∧
      ∀ t : Center B M, t ∈ s → ∀ z ∈ ball t.2.val (ρ t), ∀ d : ℕ, d ≤ r →
        ∀ v : Fin d → Fin (finrank ℝ B),
        let w := fun j ↦ stdOrthonormalBasis ℝ B (v j)
        ‖iteratedFDeriv ℝ d (g ∘ (chartAt B t.1).symm) z w -
          iteratedFDeriv ℝ d (f ∘ (chartAt B t.1).symm) z w‖ < ε := by
  classical
  obtain ⟨u, hu⟩ := cover_exists ρ fun t ↦ (hp t).1
  let e := (Fintype.equivFin ↥(u ∪ s : Finset (Center B M))).symm
  obtain ⟨J, c, l, L, hl, hL, hc⟩ :=
    exists_locallyFinite_iUnion_eq_ball_radius_lt (fun _ : H n ↦ zero_lt_one)
  let D (j : J) := (Homeomorph.subRight (c j)).toOpenPartialHomeomorph
  have hD : ∀ j, 0 < l j ∧ D j ∈ IsManifold.maximalAtlas 𝓘(ℝ,H n) ω (H n) ∧
      closedBall 0 (l j) ⊆ (D j).target := by
    intro j
    refine ⟨(hl j).1, ?_, subset_univ _⟩
    apply OpenPartialHomeomorph.mem_maximalAtlas_of_contMDiffOn
    · exact contMDiffOn_id.sub contMDiffOn_const
    · exact contMDiffOn_id.add contMDiffOn_const
  have hid : ∀ x : H n, Function.Injective (mfderiv 𝓘(ℝ,H n) 𝓘(ℝ,H n) id x) := by
    intro x
    rw [mfderiv_id]
    exact Function.injective_id
  obtain ⟨g, hg, h⟩ := externalWhitneyApproximation (n := n) rfl ι (id : H n → H n)
    hι ⟨Topology.IsEmbedding.id, contMDiff_id, hid⟩
    (fun i ↦ localChart (e i).val) (fun i ↦ ρ (e i).val)
    (fun i ↦ ⟨(hp _).1, shifted_mem _ _, (hp _).2⟩)
    (fun p ↦ by
      obtain ⟨t, ht, ht'⟩ := hu p
      refine ⟨e.symm ⟨t, Finset.mem_union_left _ ht⟩, ?_⟩
      simpa only [Equiv.apply_symm_apply] using ht')
    (fun _ _ ↦ Set.toFinite _) D l hD
    (fun p ↦ by
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ p : p ∈ ⋃ i, ball (c i) (l i))
      exact ⟨j, mem_univ _, by change ‖p - c j‖ < l j; simpa [mem_ball, dist_eq_norm] using hj⟩)
    (fun K hK ↦ by
      apply (hL.finite_nonempty_inter_compact hK).subset
      rintro j ⟨p, hpk, _, hpl⟩
      exact ⟨p, mem_ball.mpr (by rw [dist_eq_norm]; exact hpl.trans (hl j).2.1), hpk⟩)
    r f f.contMDiff (ContinuousMap.const _ ε) (fun _ ↦ hε)
  refine ⟨⟨g, hg.of_le (by simp)⟩, hg, ?_⟩
  intro t ht z hz d hd v
  have ht' := h (e.symm ⟨t, Finset.mem_union_right _ ht⟩)
  rw [Equiv.apply_symm_apply] at ht'
  obtain ⟨j, _, hj⟩ := ht' (z - t.2.val) (by simpa [mem_ball, dist_eq_norm] using hz)
  exact lt_of_eq_of_lt (congrArg norm (translate_difference (d := d)
    (f ∘ (chartAt B t.1).symm) (g ∘ (chartAt B t.1).symm) z t.2.val (c j)
    (fun i ↦ stdOrthonormalBasis ℝ B (v i))).symm) (hj d hd v)

private theorem compact_convergence {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {l : Filter I} {g : I → C(X,Y)} {f : C(X,Y)}
    (h : ∀ x, Tendsto (fun p : I × X ↦ g p.1 p.2) (l ×ˢ 𝓝 x) (𝓝 (f x))) :
    Tendsto g l (𝓝 f) := by
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU hf
  apply hK.induction_on (p := fun s ↦ ∀ᶠ i in l, MapsTo (g i) s U)
  · exact Eventually.of_forall fun _ ↦ mapsTo_empty _ _
  · intro s t hst ht
    exact ht.mono fun _ hi ↦ hi.mono_left hst
  · intro s t hs ht
    exact (hs.and ht).mono fun _ hi ↦ hi.1.union hi.2
  · intro x hx
    obtain ⟨a, ha, b, hb, hab⟩ := eventually_prod_iff.mp
      ((h x).eventually (hU.eventually_mem (hf hx)))
    exact ⟨{y | b y}, mem_nhdsWithin_of_mem_nhds hb,
      ha.mono fun _ hi _ hy ↦ hab hi hy⟩

private theorem euclidean_approximation {a n : ℕ} (ι : M → H a)
    (hι : Topology.IsEmbedding ι ∧ ContMDiff IB 𝓘(ℝ,H a) ω ι ∧
    ∀ x : M, Function.Injective (mfderiv IB 𝓘(ℝ,H a) ι x))
    (r : ℕ) (f : C^r⟮IB,M; 𝓘(ℝ,H n),H n⟯)
    (W : Set C^r⟮IB,M; 𝓘(ℝ,H n),H n⟯) (ho : IsOpen W) (hf : f ∈ W) :
    ∃ g ∈ W, ContMDiff IB 𝓘(ℝ,H n) ω (g : C^r⟮IB,M; 𝓘(ℝ,H n),H n⟯) := by
  classical
  choose ρ hp using (radius_exists (B := B) (M := M))
  let I := Finset (Center B M) × Set.Ioi (0 : ℝ)
  let l : Filter I := atTop ×ˢ atBot
  choose g hg h using fun i : I ↦ approximate_tests ι hι r f ρ hp i.1 i.2.val i.2.property
  suffices Tendsto g l (𝓝 f) by
    obtain ⟨i, hi⟩ := (this.eventually (ho.eventually_mem hf)).exists
    exact ⟨g i, hi, hg i⟩
  apply tendsto_manifoldWeakWhitney_iff_chartIteratedFDeriv.mpr
  intro x d hd
  apply compact_convergence
  intro z
  let t : Center B M := ⟨x,z⟩
  apply (basis_inducing (B := B) (d := d) (n := n)).tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro v
  let w := fun j ↦ stdOrthonormalBasis ℝ B (v j)
  have ht : Tendsto (fun p : I × (extChartAt IB x).target ↦
      chartIteratedFDeriv f x d hd p.2 w) (l ×ˢ 𝓝 z)
      (𝓝 (chartIteratedFDeriv f x d hd z w)) :=
    ((continuous_eval_const w).tendsto _).comp
      (((chartIteratedFDeriv f x d hd).continuous.tendsto z).comp tendsto_snd)
  apply ht.congr_dist
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨δ, hδ, hδε⟩ := exists_between hε
  have hi : ∀ᶠ i in l, t ∈ i.1 ∧ i.2.val < ε := by
    filter_upwards [tendsto_fst.eventually (eventually_ge_atTop ({t} : Finset (Center B M))),
      tendsto_snd.eventually (eventually_le_atBot (⟨δ,hδ⟩ : Set.Ioi (0 : ℝ)))] with i hi hi'
    exact ⟨hi (Finset.mem_singleton_self t), lt_of_le_of_lt hi' hδε⟩
  have hz : ∀ᶠ y : (extChartAt IB x).target in 𝓝 z, y.val ∈ ball z.val (ρ t) :=
    (continuous_subtypeVal.tendsto z).eventually (ball_mem_nhds _ (hp t).1)
  filter_upwards [tendsto_fst.eventually hi, tendsto_snd.eventually hz] with p hi' hz'
  simp only [Function.comp_apply, dist_zero_right, Real.norm_eq_abs, abs_of_nonneg dist_nonneg]
  rw [dist_comm, dist_eq_norm, chartIteratedFDeriv_self_target_apply,
    chartIteratedFDeriv_self_target_apply, iteratedFDerivWithin_of_isOpen d
      (isOpen_extChartAt_target x) p.2.property,
    iteratedFDerivWithin_of_isOpen d (isOpen_extChartAt_target x) p.2.property]
  exact (h p.1 t hi'.1 p.2.val hz' d (by exact_mod_cast hd) v).trans hi'.2

private theorem coefficient_density {a : ℕ} (ι : M → H a)
    (hι : Topology.IsEmbedding ι ∧ ContMDiff IB 𝓘(ℝ,H a) ω ι ∧
    ∀ x : M, Function.Injective (mfderiv IB 𝓘(ℝ,H a) ι x))
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] :
    Dense {f : C^∞⟮IB,M; 𝓘(ℝ,E),E⟯ | ContMDiff IB 𝓘(ℝ,E) ω f} := by
  apply Grassmannian.dense_analytic_of_finite_order
  intro r f W ho hf
  let N := H (finrank ℝ E)
  let e : E ≃L[ℝ] N := ContinuousLinearEquiv.ofFinrankEq (by simp [N])
  have he : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,N) ω e := contMDiff_iff_contDiff.mpr e.contDiff
  have hi : ContMDiff 𝓘(ℝ,N) 𝓘(ℝ,E) ω e.symm := contMDiff_iff_contDiff.mpr e.symm.contDiff
  let u : C^r⟮IB,M; 𝓘(ℝ,N),N⟯ := ⟨e ∘ f, (he.of_le (by simp)).comp f.contMDiff⟩
  let b : C^r⟮𝓘(ℝ,N),N; 𝓘(ℝ,E),E⟯ := ⟨e.symm, hi.of_le (by simp)⟩
  have hu : b.comp u = f := by
    ext x
    exact e.symm_apply_apply (f x)
  obtain ⟨g, hg, ha⟩ := euclidean_approximation ι hι r u _
    (ho.preimage (continuous_postcomp_manifoldWeakWhitney b))
    (show b.comp u ∈ W by rwa [hu])
  exact ⟨b.comp g, hg, hi.comp ha⟩

end Coefficients

open scoped TauCeti.MetricCInfty Grassmannian.SmoothMetric
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)
open TauCeti ContMDiffRiemannianMetric
open scoped Grassmannian.OrientationLift

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Smooth-topology density, used both before and after the dynamical selection. -/
theorem analyticMetricDensity
    [IsManifold IB ω M] (n : ℕ) (ι : M → EuclideanSpace ℝ (Fin n))
    (hι : Topology.IsEmbedding ι ∧ ContMDiff IB 𝓘(ℝ,EuclideanSpace ℝ (Fin n)) ω ι ∧
      ∀ x : M, Function.Injective (mfderiv IB 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ι x))
    : Dense {k : G | k.IsAnalytic} :=
  Grassmannian.dense_analytic_metrics hι.2.1 hι.2.2 (coefficient_density ι hι)

/-- GE-S3-approx. Analytic approximation on the fixed analytic model. -/
theorem analyticApproximation
    [IsManifold IB ω M] (n : ℕ) (ι : M → EuclideanSpace ℝ (Fin n))
    (hι : Topology.IsEmbedding ι ∧ ContMDiff IB 𝓘(ℝ,EuclideanSpace ℝ (Fin n)) ω ι ∧
      ∀ x : M, Function.Injective (mfderiv IB 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ι x))
    (r : ℕ) (_hr : 2 ≤ r)
    (U : Set G) (hu : U ∈ @nhds (SmoothMetric B M) (chartCkTopology r) g) :
    ∃ k : G, k ∈ U ∧ k.IsAnalytic ∧ (orientationCover k).2.2.1.IsAnalytic := by
  have hd := analyticMetricDensity n ι hι
  have hU : U ∈ 𝓝 g :=
    _root_.nhds_mono (antitone_chartCkTopology (show (r : ℕ∞) ≤ ⊤ from le_top)) hu
  obtain ⟨k, hk, ha⟩ := mem_closure_iff_nhds.mp (hd g) U hU
  exact ⟨k, hk, ha, Grassmannian.SmoothMetric.IsAnalytic.lift ha⟩

end Grassmannian.Surfaces
