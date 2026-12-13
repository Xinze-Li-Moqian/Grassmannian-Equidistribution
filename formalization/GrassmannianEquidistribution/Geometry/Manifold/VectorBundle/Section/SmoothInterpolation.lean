module

public import GrassmannianEquidistribution.Topology.Diagonal
public import TauCeti.Geometry.Manifold.VectorBundle.Section.CompletelyMetrizable
public import TauCeti.Geometry.Manifold.VectorBundle.Section.FrameCover
import TauCeti.Geometry.Manifold.VectorBundle.Pullback

/-! # Smooth interpolation of a rapidly selected sequence of sections

Choose the diagonal in the complete topology on sections over ℝ × M.
Thus no uniform derivative bound needs to be imposed on the time cutoffs.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter TopologicalSpace ContMDiffSection
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M]
  [SecondCountableTopology M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  {V : M → Type*} [∀ x, AddCommGroup (V x)] [∀ x, Module ℝ (V x)]
  [∀ x, TopologicalSpace (V x)] [∀ x, T2Space (V x)] [TopologicalSpace (TotalSpace F V)]
  [FiberBundle F V] [VectorBundle ℝ F V] [ContMDiffVectorBundle ∞ F V 𝓘(ℝ,E)]
  {ι : Type*} (e : ι → Trivialization F (π F V)) [∀ i, MemTrivializationAtlas (e i)]
  (U : ι → Opens M) (hU : ∀ i, (U i : Set M) ⊆ (e i).baseSet)

local notation "IE" => 𝓘(ℝ,E)
local notation "IJ" => ModelWithCorners.prod 𝓘(ℝ) IE

set_option maxHeartbeats 1200000 in
theorem smooth_interpolation (hc : ∀ x, ∃ i, x ∈ U i)
    (s : ℕ → Cₛ^∞⟮IE; F,V⟯) (hs : let _ := frameTopology (I := IE) (n := ∞) e U hU
      Tendsto s atTop (𝓝 0))
    (β : ℕ → ℝ → ℝ) (hb : ∀ i, ContDiff ℝ ∞ (β i)) :
    ∃ (k : ℕ → ℕ) (v : ∀ (_ : ℝ) (x : M), V x), Tendsto k atTop atTop ∧
      ContMDiff IJ ((IE).prod 𝓘(ℝ,F)) ∞
        (fun q : ℝ × M ↦ TotalSpace.mk' F q.2 (v q.1 q.2)) ∧
      ∀ t i, (∀ j, j ≠ i → β j t = 0) → ∀ x, v t x = β i t • s (k i) x := by
  let p : C^∞⟮IJ,ℝ × M; IE,M⟯ := ⟨Prod.snd,contMDiff_snd⟩
  let a := ContinuousMap.ofClass p
  let e' := fun i ↦ (e i).pullback a
  let U' := fun i ↦ Opens.comap a (U i)
  have hU' : ∀ i, (U' i : Set (ℝ × M)) ⊆ (e' i).baseSet := fun i _ hx ↦ hU i hx
  have hc' : ∀ q, ∃ i, q ∈ U' i := fun q ↦ hc q.2
  let _ := frameTopology (I := IE) (n := ∞) e U hU
  let _ := frameTopology (I := IJ) (n := ∞) e' U' hU'
  let X := Cₛ^∞⟮IJ; F,a *ᵖ V⟯
  have := isTopologicalAddGroup_frameTopology (I := IJ) (n := ∞) e' U' hU'
  have := isCompletelyMetrizableSpace_frameTopology (I := IJ) (n := ∞) e' U' hU' hc'
  let b (i : ℕ) : C^∞⟮IJ,ℝ × M; ℝ⟯ :=
    ⟨fun q ↦ β i q.1,(contMDiff_iff_contDiff.mpr (hb i)).comp contMDiff_fst⟩
  let f (i n : ℕ) (y : X) : X := y + b i • (s n).pullback p
  have ht (i : ℕ) (y : X) : Tendsto (fun n ↦ f i n y) atTop (𝓝 y) := by
    have h1 := (continuous_pullback_frameTopology e U hU p).continuousAt.tendsto.comp hs
    have h2 := (continuous_smul_function_frameTopology e' U' hU' (b i)).continuousAt.tendsto.comp h1
    simpa only [Function.comp_def,pullback_zero,smul_zero,add_zero] using
      (tendsto_const_nhds (x := y)).add h2
  obtain ⟨k,u,z,hk,h0,hu,hz⟩ := convergent_diagonal_steps 0 f ht
  refine ⟨k,fun t x ↦ z (t,x),hk,?_,?_⟩
  · exact (Bundle.Pullback.contMDiff_iff a p.contMDiff).mp z.contMDiff |>.2
  intro t i hi x
  have he (n : ℕ) : @id (V x) (u n (t,x)) = if i < n then β i t • s (k i) x else 0 := by
    induction n with
    | zero => rw [h0,ite_eq_right (Nat.not_lt_zero _)]; rfl
    | succ n ih =>
      rw [hu]
      dsimp only [f]
      erw [ContMDiffSection.coe_add, Pi.add_apply, ContMDiffSection.smul_apply,
        ContMDiffSection.pullback_apply]
      change @id (V x) (u n (t,x)) + β n t • s (k n) x = _
      rw [ih]
      rcases lt_trichotomy i n with h|rfl|h
      · simp [h,h.trans n.lt_succ_self,hi n h.ne']
      · simp
      · simp [h.not_gt,show ¬ i < n + 1 from Nat.not_lt.mpr h,hi n h.ne]
  have hh := ((ContMDiffSection.continuous_eval_const e' U' hU' hc' (t,x)).tendsto z).comp hz
  have ht : Tendsto (fun n ↦ @id (V x) (u n (t,x))) atTop (𝓝 (@id (V x) (z (t,x)))) := hh
  apply tendsto_nhds_unique ht
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i] with n hn
  exact ((he n).trans (ite_eq_left hn)).symm

end GrassmannianEquidistribution
