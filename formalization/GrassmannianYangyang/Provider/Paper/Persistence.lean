module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Frozen.Paper.PersistentCrossing
import GrassmannianYangyang.Frozen.Paper.NormalIndexPersistence
import GrassmannianYangyang.Library.Dynamics.SymplecticFlowBox
import GrassmannianEquidistribution.Topology.Diagonal
import GrassmannianEquidistribution.Analysis.Calculus.SeparatedBumps
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MetricDependence
import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.RadialFamily
import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.RadialTransfer
import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Multipliers
import GrassmannianEquidistribution.Dynamics.StableManifold.EmbeddedFlow
import GrassmannianEquidistribution.Dynamics.StableManifold.Periodic
import GrassmannianEquidistribution.Dynamics.StableManifold.Variation
import GrassmannianEquidistribution.Dynamics.Flow.TransverseFrame
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation
import TauCeti.Geometry.Manifold.ContMDiff.Sqrt
import TauCeti.Geometry.Manifold.Flow.Parametric
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Topology
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Christoffel.Family
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.ChartSectionTopology
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Interpolation
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.FixedLocus
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Regularity
import TauCeti.Geometry.Manifold.VectorBundle.Section.CompletelyMetrizable
import TauCeti.Geometry.Manifold.VectorBundle.Section.FrameCover
import TauCeti.Geometry.Manifold.VectorBundle.Pullback

/-! # Interpolation in the chart C² topology

Separate the test times by disjoint cutoffs, and choose the subsequence in
the complete topology of C² sections over the parameter and the base.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter TopologicalSpace ContMDiffSection
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang.Provider

section CoordinateSections

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M]
  [SecondCountableTopology M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  {V : M → Type*} [∀ x, AddCommGroup (V x)] [∀ x, Module ℝ (V x)]
  [∀ x, TopologicalSpace (V x)] [∀ x, T2Space (V x)] [TopologicalSpace (TotalSpace F V)]
  [FiberBundle F V] [VectorBundle ℝ F V] [ContMDiffVectorBundle 2 F V 𝓘(ℝ,E)]
  {ι : Type*} (e : ι → Trivialization F (π F V)) [∀ i, MemTrivializationAtlas (e i)]
  (U : ι → Opens M) (hU : ∀ i, (U i : Set M) ⊆ (e i).baseSet)

local notation "IE" => 𝓘(ℝ,E)
local notation "IJ" => ModelWithCorners.prod 𝓘(ℝ) IE

private theorem interpolateSections (hc : ∀ x, ∃ i, x ∈ U i)
    (s : ℕ → Cₛ^2⟮IE; F,V⟯) (hs : let _ := frameTopology (I := IE) (n := 2) e U hU
      Tendsto s atTop (𝓝 0))
    (β : ℕ → ℝ → ℝ) (hb : ∀ i, ContDiff ℝ 2 (β i)) :
    ∃ (k : ℕ → ℕ) (v : ∀ (_ : ℝ) (x : M), V x), Tendsto k atTop atTop ∧
      ContMDiff IJ ((IE).prod 𝓘(ℝ,F)) 2
        (fun q : ℝ × M ↦ TotalSpace.mk' F q.2 (v q.1 q.2)) ∧
      ∀ t i, (∀ j, j ≠ i → β j t = 0) → ∀ x, v t x = β i t • s (k i) x := by
  let p : C^2⟮IJ, ℝ × M; IE, M⟯ := ⟨Prod.snd, contMDiff_snd⟩
  let a := ContinuousMap.ofClass p
  let e' := fun i ↦ (e i).pullback a
  let U' := fun i ↦ Opens.comap a (U i)
  have hU' : ∀ i, (U' i : Set (ℝ × M)) ⊆ (e' i).baseSet := fun i _ hx ↦ hU i hx
  have hc' : ∀ q, ∃ i, q ∈ U' i := fun q ↦ hc q.2
  let _ := frameTopology (I := IE) (n := 2) e U hU
  let _ := frameTopology (I := IJ) (n := 2) e' U' hU'
  let X := Cₛ^2⟮IJ; F,a *ᵖ V⟯
  have := isTopologicalAddGroup_frameTopology (I := IJ) (n := 2) e' U' hU'
  have := isCompletelyMetrizableSpace_frameTopology (I := IJ) (n := 2) e' U' hU' hc'
  let b (i : ℕ) : C^2⟮IJ,ℝ × M; ℝ⟯ :=
    ⟨fun q ↦ β i q.1,(contMDiff_iff_contDiff.mpr (hb i)).comp contMDiff_fst⟩
  let f (i n : ℕ) (y : X) : X := y + b i • (s n).pullback p
  have ht (i : ℕ) (y : X) : Tendsto (fun n ↦ f i n y) atTop (𝓝 y) := by
    have h1 := (continuous_pullback_frameTopology e U hU p).continuousAt.tendsto.comp hs
    have h2 := (continuous_smul_function_frameTopology e' U' hU' (b i)).continuousAt.tendsto.comp h1
    simpa only [Function.comp_def,pullback_zero,smul_zero,add_zero] using
      (tendsto_const_nhds (x := y)).add h2
  obtain ⟨k,u,z,hk,h0,hu,hz⟩ := GrassmannianEquidistribution.convergent_diagonal_steps 0 f ht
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

end CoordinateSections

section Metrics

open ContMDiffRiemannianMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [SecondCountableTopology M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M
local notation "Sym" => symmetricBilinearMaps ℝ B ℝ
local notation "SymAt" => fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace IB x) ℝ

private theorem sum_scaled_difference {A : Type*} [AddCommGroup A] [Module ℝ A]
    (t : ℝ) (y z : A) : (1 - t) • y + t • z = y + t • (z - y) := by
  rw [sub_smul, one_smul, smul_sub]
  abel

private theorem tendsto_difference_zero {A : Type*} [AddGroup A] [TopologicalSpace A]
    [IsTopologicalAddGroup A] {u : ℕ → A} {a : A} (hu : Tendsto u atTop (𝓝 a)) :
    Tendsto (fun i ↦ u i - a) atTop (𝓝 0) := by
  simpa only [sub_self] using hu.sub (tendsto_const_nhds (x := a))

private theorem interpolateMetrics {g : G} {h : ℕ → G}
    (hh : Tendsto h atTop (@nhds G (chartCkTopology 2) g)) :
    ∃ (k : ℕ → ℕ) (t : ℕ → ℝ) (H : ℝ → G),
      Tendsto k atTop atTop ∧ Tendsto t atTop (𝓝 0) ∧ H 0 = g ∧
      (∀ i : ℕ, H (t i) = h (k i)) ∧
      ContMDiff (𝓘(ℝ).prod IB) ((IB).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) 2
        (fun q : ℝ × M ↦ TotalSpace.mk' (B →L[ℝ] B →L[ℝ] ℝ)
          (E := fun x ↦ TangentSpace IB x →L[ℝ] TangentSpace IB x →L[ℝ] ℝ)
          q.2 ((H q.1).inner q.2)) := by
  classical
  obtain ⟨t, β, ht, hβ, hb, h0, h1, hu⟩ :=
    GrassmannianEquidistribution.separated_time_cutoffs
  let : NormedAddCommGroup (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let : NormedAddCommGroup Sym := inferInstance
  let : NormedSpace ℝ Sym := inferInstance
  let : CompleteSpace Sym := inferInstance
  let e := trivializationAt Sym SymAt
  let U := fun x ↦ (⟨_, (e x).open_baseSet⟩ : Opens M)
  have hU : ∀ i, (U i : Set M) ⊆ (e i).baseSet := fun _ ↦ subset_rfl
  have hcover : ∀ x, ∃ i, x ∈ U i := fun x ↦
    ⟨x, FiberBundle.mem_baseSet_trivializationAt _ _ _⟩
  let : TopologicalSpace (Cₛ^2⟮IB; Sym, SymAt⟯) :=
    ContMDiffSection.frameTopology e U hU
  have : IsTopologicalAddGroup (Cₛ^2⟮IB; Sym, SymAt⟯) :=
    ContMDiffSection.isTopologicalAddGroup_frameTopology (I := IB) (n := 2) e U hU
  let S : G → Cₛ^2⟮IB; Sym, SymAt⟯ := fun l ↦ (l.ofLE (m := 2) (by simp)).toSymmetricSection
  have hS : Tendsto S (@nhds G (chartCkTopology 2) g) (𝓝 (S g)) := by
    let : TopologicalSpace G := chartCkTopology 2
    apply Continuous.tendsto
    rw [continuous_iff_le_induced]
    change chartCkTopology 2 ≤ TopologicalSpace.induced S _
    rw [chartCkTopology_eq_induced_ofLE (I := IB) 2 e U hU hcover,
      frameTopology_eq_induced_toSymmetricSection, induced_compose]
    rfl
  let d := fun i ↦ S (h i) - S g
  have hd : Tendsto d atTop (𝓝 0) := tendsto_difference_zero (hS.comp hh)
  obtain ⟨k, v, hk, hv, he⟩ :=
    interpolateSections e U hU hcover d hd β (fun i ↦ (hβ i).of_le (by simp))
  have hs (r : ℝ) : ∃ i, ∀ j, j ≠ i → β j r = 0 := by
    by_cases hn : ∃ i, β i r ≠ 0
    · obtain ⟨i, hi⟩ := hn
      exact ⟨i, fun j hj ↦ by_contra fun hne ↦ hj (hu r j i hne hi)⟩
    · push Not at hn
      exact ⟨0, fun j _ ↦ hn j⟩
  choose a ha using hs
  let H := fun r ↦ g.convexCombination (h (k (a r))) ⟨β (a r) r, hb _ _⟩
  refine ⟨k, t, H, hk, ht, ?_, ?_, ?_⟩
  · have hzero : (⟨β (a 0) 0, hb _ _⟩ : unitInterval) = 0 := Subtype.ext (h0 _)
    unfold H
    rw [hzero, convexCombination_zero]
  · intro i
    have hi : a (t i) = i := by
      by_contra hn
      exact one_ne_zero ((h1 i).symm.trans (ha (t i) i (Ne.symm hn)))
    have hone : (⟨β (a (t i)) (t i), hb _ _⟩ : unitInterval) = 1 := Subtype.ext (by
      change β (a (t i)) (t i) = 1
      rw [hi, h1])
    unfold H
    rw [hone, convexCombination_one, hi]
  · have hg : ContMDiff (𝓘(ℝ).prod IB) ((IB).prod 𝓘(ℝ, Sym)) 2
        (fun q : ℝ × M ↦ TotalSpace.mk' Sym (E := SymAt) q.2 (S g q.2)) :=
      (S g).contMDiff.comp
        (contMDiff_snd (I := 𝓘(ℝ)) (J := IB) (M := ℝ) (N := M))
    have hH : ContMDiff (𝓘(ℝ).prod IB) ((IB).prod 𝓘(ℝ, Sym)) 2
        (fun q : ℝ × M ↦ TotalSpace.mk' Sym (E := SymAt) q.2 ((H q.1).toSymmetricSection q.2)) := by
      convert hg.add_sectionAlong hv using 1
      funext ⟨r, x⟩
      change TotalSpace.mk' Sym (E := SymAt) x ((H r).toSymmetricSection x) =
        TotalSpace.mk' Sym (E := SymAt) x (S g x + v r x)
      rw [he r (a r) (ha r)]
      dsimp only [H, d]
      rw [toSymmetricSection_convexCombination]
      erw [sum_scaled_difference (β (a r) r) g.toSymmetricSection (h (k (a r))).toSymmetricSection]
      simp only [ContMDiffSection.coe_add, ContMDiffSection.coe_sub, ContMDiffSection.coe_smul,
        Pi.add_apply, Pi.sub_apply, Pi.smul_apply, S, toSymmetricSection_ofLE_apply]
    simpa only [coe_toSymmetricSection_apply] using
      Manifold.contMDiff_symmetricBilinearMaps_iff.mp hH

private theorem chartC2FirstCountable [CompactSpace M] :
    let : TopologicalSpace G := chartCkTopology 2
    FirstCountableTopology G := by
  let e := trivializationAt Sym SymAt
  let U := fun x ↦ (⟨_, (e x).open_baseSet⟩ : Opens M)
  have hU : ∀ i, (U i : Set M) ⊆ (e i).baseSet := fun _ ↦ subset_rfl
  have hc : ∀ x, ∃ i, x ∈ U i := fun x ↦
    ⟨x, FiberBundle.mem_baseSet_trivializationAt _ _ _⟩
  let G₂ := ContMDiffRiemannianMetric IB 2 B (fun x : M ↦ TangentSpace IB x)
  let : TopologicalSpace G₂ := frameTopology IB 2 e U hU
  have : IsCompletelyMetrizableSpace G₂ := isCompletelyMetrizableSpace_frameTopology e U hU hc
  change @FirstCountableTopology G (chartC2Topology (I := IB) (M := M))
  rw [chartC2Topology_eq_frameCkTopology e U hU hc]
  let : TopologicalSpace G := frameCkTopology IB e U hU 2
  exact (isEmbedding_ofLE_frameCkTopology e U hU 2).firstCountableTopology

omit [SecondCountableTopology M] in
private theorem c2OrientationCover :
    let : TopologicalSpace G := chartCkTopology 2
    let : TopologicalSpace
        (SmoothMetric B (TauCeti.Manifold.OrientationCover IB M)) := chartCkTopology 2
    Continuous (fun g : G ↦ (orientationCover g).2.2.1) :=
  continuous_pullback_chartCk 2
    (show ContMDiff IB IB (∞ + 1) (GrassmannianEquidistribution.OrientationLift.projection B M) from
      TauCeti.Manifold.OrientationCover.contMDiff_proj)
    (fun x ↦ (GrassmannianEquidistribution.OrientationLift.invertible B M x).injective)

end Metrics

section MetricSpray

open GrassmannianEquidistribution TauCeti.Manifold

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M
local notation "TM" => TangentBundle IB M
local notation "TimeBase" => ModelWithCorners.prod 𝓘(ℝ, ℝ) IB
local notation "TimeTangent" => ModelWithCorners.prod 𝓘(ℝ, ℝ) (ModelWithCorners.tangent IB)
local notation "Bilin" => B →L[ℝ] B →L[ℝ] ℝ
local notation "MetricAt" => fun x : M ↦ TangentSpace IB x →L[ℝ] TangentSpace IB x →L[ℝ] ℝ

variable {h : ℝ → GrassmannianYangyang.SmoothMetric B M}

omit [FiniteDimensional ℝ B] in
private theorem c2ChartMetric
    (hh : ContMDiff TimeBase ((IB).prod 𝓘(ℝ, Bilin)) 2
      (fun q : ℝ × M ↦ TotalSpace.mk' Bilin (E := MetricAt) q.2 ((h q.1).inner q.2)))
    (x : M) {q : ℝ × B} (hq : q.2 ∈ (extChartAt IB x).target) :
    ContMDiffAt TimeBase 𝓘(ℝ, Bilin) 2
      (fun v : ℝ × B ↦ (h v.1).toNondegenerateMetric.chartMetric x v.2) q := by
  let : NormedAddCommGroup Bilin := ContinuousLinearMap.toNormedAddCommGroup
  let : NormedSpace ℝ Bilin := ContinuousLinearMap.toNormedSpace
  let : ∀ x : M, ContinuousAdd (TangentSpace IB x →L[ℝ] ℝ) := fun _ ↦
    (inferInstance : ContinuousAdd (B →L[ℝ] ℝ))
  let : ∀ x : M, ContinuousSMul ℝ (TangentSpace IB x →L[ℝ] ℝ) := fun _ ↦
    (inferInstance : ContinuousSMul ℝ (B →L[ℝ] ℝ))
  have ht : (extChartAt IB x).target ∈ 𝓝 q.2 := isOpen_extChartAt_target x |>.mem_nhds hq
  have hs := (contMDiffWithinAt_extChartAt_symm_target (n := 2) x hq).contMDiffAt ht
  let z := (q.1, (extChartAt IB x).symm q.2)
  have hz : z.2 ∈ (trivializationAt B (TangentSpace IB) x).baseSet := by
    simpa [z] using (extChartAt IB x).map_target hq
  have hc := ((trivializationAt Bilin MetricAt x).contMDiffAt_iff (n := 2)
      (f := fun v : ℝ × M ↦ TotalSpace.mk' Bilin (E := MetricAt) v.2 ((h v.1).inner v.2))
      (x₀ := z)
      (by simpa using hz)).1 (hh z)
  have hcoordinates : ContMDiffAt TimeBase 𝓘(ℝ, Bilin) 2
      (fun v : ℝ × M ↦ (h v.1).toNondegenerateMetric.inCoordinates x v.2) z := by
    have hpair (v : ℝ × M) :
        (h v.1).toNondegenerateMetric.toContMDiffSection v.2 = (h v.1).inner v.2 := by
      ext u w
      exact (h v.1).toNondegenerateMetric_apply v.2 u w
    simpa only [hom_trivializationAt_apply,
      ContMDiffNondegenerateMetric.inCoordinates_eq_tangentBilinFormInCoordinates,
      tangentBilinFormInCoordinates_def, hpair]
      using hc.2
  simpa only [ContMDiffNondegenerateMetric.chartMetric_def, Function.comp_def] using
    hcoordinates.comp q (contMDiffAt_fst.prodMk (hs.comp q contMDiffAt_snd))

private theorem c1Spray
    (hh : ContMDiff TimeBase ((IB).prod 𝓘(ℝ, Bilin)) 2
      (fun q : ℝ × M ↦ TotalSpace.mk' Bilin (E := MetricAt) q.2 ((h q.1).inner q.2))) :
    ContMDiff TimeTangent (IB).tangent.tangent 1
      (fun p : ℝ × TM ↦ (⟨p.2, metricSpray (h p.1) p.2⟩ : TangentBundle (IB).tangent TM)) := by
  rintro ⟨r, a⟩
  rw [contMDiffAt_totalSpace_iff]
  refine ⟨contMDiffAt_snd, ?_⟩
  have hz : ContMDiffAt TimeTangent (IB).tangent 1 (fun p : ℝ × TM ↦ p.2) (r, a) :=
    contMDiffAt_snd
  obtain ⟨hp, hv⟩ := contMDiffAt_totalSpace_iff.mp hz
  have hx : ContMDiffAt TimeTangent TimeBase 1
      (fun p : ℝ × TM ↦ (p.1, extChartAt IB a.proj p.2.proj)) (r, a) :=
    contMDiffAt_fst.prodMk ((contMDiffAt_extChartAt (x := a.proj)).comp_of_eq hp rfl)
  have hi : extChartAt IB a.proj a.proj ∈ (extChartAt IB a.proj).target :=
    mem_extChartAt_target a.proj
  let c := fun t ↦ (h t).toNondegenerateMetric.chartMetric a.proj
  have hc : ContMDiffAt TimeBase 𝓘(ℝ, B →L[ℝ] B →L[ℝ] B) 1
      (fun q : ℝ × B ↦ christoffelSecondKind (c q.1) q.2)
      (r, extChartAt IB a.proj a.proj) :=
    ContMDiffAt.christoffelSecondKind_family_of_nondegenerate (g := c)
      (c2ChartMetric hh a.proj hi) (by decide)
      ((h r).toNondegenerateMetric.nondegenerate_chartMetric hi)
  have hacceleration := (((hc.comp_of_eq hx rfl).clm_apply hv).clm_apply hv).neg
  apply (hv.prodMk_space hacceleration).congr_of_eventuallyEq
  filter_upwards [hp.continuousAt.preimage_mem_nhds (chart_source_mem_nhds B a.proj)] with p hp'
  exact metricSpray_coordinates (h p.1) a p.2 hp'

variable [CompactSpace M] [T2Space M]

private theorem c1MetricFlow
    (hh : ContMDiff TimeBase ((IB).prod 𝓘(ℝ, Bilin)) 2
      (fun q : ℝ × M ↦ TotalSpace.mk' Bilin (E := MetricAt) q.2 ((h q.1).inner q.2))) :
    ContMDiff (ModelWithCorners.prod 𝓘(ℝ, ℝ) TimeTangent) (IB).tangent 1
      (fun p : ℝ × ℝ × TM ↦ metricSprayFlow (h p.1) p.2.1 p.2.2) := by
  let V := fun s ↦ metricSpray (h s)
  have complete (s : ℝ) : IsCompleteVectorField (V s) := by
    let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(h s).toRiemannianMetric⟩
    exact UnitTangent.complete_spray
  have he (s : ℝ) : flowOf (V s) = metricSprayFlow (h s) := by
    let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(h s).toRiemannianMetric⟩
    exact flowOf_eq_globalFlow contMDiff_one_geodesicSpray UnitTangent.complete_spray
  simp_rw [← he]
  rintro ⟨s, t, z⟩
  exact contMDiffAt_flowOf_param (v := V) (n := 1) le_rfl (c1Spray hh)
    ((complete s).mem_flowDomain t z)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem c1Normalization
    (hh : ContMDiff TimeBase ((IB).prod 𝓘(ℝ, Bilin)) 2
      (fun q : ℝ × M ↦ TotalSpace.mk' Bilin (E := MetricAt) q.2 ((h q.1).inner q.2)))
    {E H Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
    {J : ModelWithCorners ℝ E H} [TopologicalSpace Y] [ChartedSpace H Y]
    {s : Y → ℝ} {f : Y → TM} {y : Y}
    (hs : ContMDiffAt J 𝓘(ℝ, ℝ) 1 s y)
    (hf : ContMDiffAt J (IB).tangent 1 f y) (hn : (f y).snd ≠ 0) :
    ContMDiffAt J (IB).tangent 1 (fun v ↦ (h (s v)).normalizeVector (f v)) y := by
  have hb := (contMDiffAt_totalSpace_iff.mp hf).1
  have hcoeff := ((hh (s y, (f y).proj)).of_le one_le_two).comp_of_eq (hs.prodMk hb) rfl
  have hc : ContMDiffAt J 𝓘(ℝ, ℝ) 1
      (fun v ↦ (h (s v)).inner (f v).proj (f v).snd (f v).snd) y := by
    apply contMDiffWithinAt_univ.mp
    exact hcoeff.contMDiffWithinAt.clm_bundle_apply₂_trivial
      hf.contMDiffWithinAt hf.contMDiffWithinAt
  have hp := (h (s y)).pos _ _ hn
  exact ((hc.sqrt hp.ne').inv₀ (Real.sqrt_pos.mpr hp).ne').smul_totalSpace hf

private def c1RadialEmbedding (r : G)
    (hh : ContMDiff TimeBase ((IB).prod 𝓘(ℝ, Bilin)) 2
      (fun q : ℝ × M ↦ TotalSpace.mk' Bilin (E := MetricAt) q.2 ((h q.1).inner q.2))) :
    EmbeddedFlow (IB).tangent (fun z : r.Sphere ↦ (z.val : TM))
      (fun s : ℝ ↦ r.radialFlow (h s)) where
  embedding := Topology.IsEmbedding.subtypeVal
  act := r.ambientMotion h
  eq := r.ambientMotion_apply
  smooth s t z := by
    let move := fun p : ℝ × ℝ × TM ↦
      metricSprayFlow (h p.1) p.2.1 ((h p.1).normalizeVector p.2.2)
    have hm : ContMDiffAt (𝓘(ℝ).prod (𝓘(ℝ).prod (IB).tangent)) (IB).tangent 1
        move (s, t, z.val) :=
      (c1MetricFlow hh).contMDiffAt.comp (s, t, z.val)
        (contMDiffAt_fst.prodMk (contMDiffAt_snd.fst.prodMk
          (c1Normalization hh contMDiffAt_fst contMDiffAt_snd.snd (r.unit_ne_zero z))))
    have hn : (move (s, t, z.val)).snd ≠ 0 :=
      (h s).unit_ne_zero ((h s).flow t (r.radial (h s) z))
    have hr : ContMDiff TimeBase ((IB).prod 𝓘(ℝ, Bilin)) 2
        (fun q : ℝ × M ↦ TotalSpace.mk' Bilin (E := MetricAt) q.2 (r.inner q.2)) :=
      (isSmoothMetricFamilyOn_univ.mp (isSmoothMetricFamilyOn_const r univ)).of_le (by simp)
    exact c1Normalization (h := fun _ ↦ r) hr (contMDiffAt_const (c := (0 : ℝ))) hm hn

end MetricSpray

section Continuation

open GrassmannianEquidistribution GrassmannianEquidistribution.EmbeddedFlow
open GrassmannianEquidistribution.SmoothMetric TauCeti.Manifold

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (Module.finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => GrassmannianYangyang.SmoothMetric B M
local notation "TM" => TangentBundle IB M
local notation "Plane" => ℝ × ℝ

private theorem c1Section (r : G) {h : ℝ → G} (h0 : h 0 = r)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (p : UnitSphere r)
    (F : EmbeddedFlow (IB).tangent (fun z : UnitSphere r ↦ (z.val : TM))
      (fun s : ℝ ↦ r.radialFlow (h s))) :
    ∃ D : SectionFamily F, D.slice 0 0 = p := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨r.toRiemannianMetric⟩
  let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  obtain ⟨a, ha, _⟩ := Surface.AngularFrame.exists_centered_of_order (n := ∞) o p
  have hx := a.read_mem e ha
  have hdim : Module.finrank ℝ (B × ℝ) = 3 := by
    rw [Module.finrank_prod, (Fact.out : Module.finrank ℝ B = 2), Module.finrank_self]
  obtain ⟨L, hL⟩ := transverse_frame hdim (a.frame_equations_of_le e le_rfl hx).frame_span
  refine F.section_of_chart (a.chart e) ha (a.read e) (fun _ ↦ rfl)
    ((a.analytic_read e ha).of_le (by simp)) ?_ L ?_
  · apply ((a.analytic_decode e hx).of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).congr_of_eventuallyEq
    filter_upwards [(a.chart e).open_target.mem_nhds hx] with w hw
    exact a.chart_symm_val e hw
  · rw [h0, radialFlow_self, hL]
    have hv := a.hasDerivAt_orbit_of_le e le_rfl (z := p) (t := 0)
      (by rw [Flow.map_zero_apply]; exact ha)
    rwa [Flow.map_zero_apply] at hv

private theorem continueMarkedFamily (r : G) {h : ℝ → G} (h0 : h 0 = r)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (a : MarkedOrbit r)
    (ha : r.HyperbolicReturn a.point a.period) (hh : r.HasTransverseHomoclinic a.point)
    (F : EmbeddedFlow (IB).tangent (fun z : UnitSphere r ↦ (z.val : TM))
      (fun s : ℝ ↦ r.radialFlow (h s))) :
    ∃ (x : ℝ → UnitSphere r) (T : ℝ → ℝ),
      Tendsto (fun s ↦ (x s, T s)) (𝓝 0) (𝓝 (a.point, a.period)) ∧
      ∀ᶠ s in 𝓝 0, 0 < T s ∧
        geodesicFlow (h s) (T s) (radial r (h s) (x s)) = radial r (h s) (x s) ∧
        (h s).HyperbolicReturn (radial r (h s) (x s)) (T s) ∧
        (h s).HasTransverseHomoclinic (radial r (h s) (x s)) := by
  let φ := fun s : ℝ ↦ r.radialFlow (h s)
  let j := fun z : UnitSphere r ↦ (z.val : TM)
  have hbase : φ 0 = r.flow := by simpa only [φ, h0] using r.radialFlow_self
  have hclose : φ 0 a.period a.point = a.point := by rw [hbase]; exact a.apply_period
  have hsad : ∃ e : FlowCoordinates (φ 0) a.point Plane,
      e.Regular (IB).tangent j ∧ DiagonalSaddle (e.poincare a.period) := by
    rw [hbase]
    exact r.hyperbolic_saddle (Library.Dynamics.symplecticReturn_of_external B M) a ha
  have hspec (e : FlowCoordinates (φ 0) a.point Plane)
      (he : e.Regular (IB).tangent j) (hd : DifferentiableAt ℝ (e.poincare a.period) 0)
      (z : ℂ) (hz : Planar.Multiplier (fderiv ℝ (e.poincare a.period) 0).toLinearMap z) :
      ‖z‖ ≠ 1 := by
    revert e
    rw [hbase]
    exact fun e he hd hz ↦ ha z ⟨e, ⟨he, hd⟩, hz⟩
  obtain ⟨D, hD⟩ := c1Section r h0 o a.point F
  obtain ⟨e, he, hed⟩ := hsad
  obtain ⟨A, hA, hAd⟩ := D.diagonalize hD hclose he hed
  obtain ⟨C, T, hC, hT, hP, hCd⟩ := SectionFamily.periodic_continuation
    a.period_pos (by rwa [hA]) hAd
  have hcenter := hC.trans hA
  have hinit (z : ℂ)
      (hz : Planar.Multiplier (fderiv ℝ (C.returns T 0) 0).toLinearMap z) : ‖z‖ ≠ 1 := by
    have hu' : ∀ d : FlowCoordinates (φ 0) (C.slice 0 0) Plane,
        d.Regular (IB).tangent j → DifferentiableAt ℝ (d.poincare (T 0)) 0 →
        Planar.Multiplier (fderiv ℝ (d.poincare (T 0)) 0).toLinearMap z → ‖z‖ ≠ 1 := by
      rw [hcenter, hT]
      exact fun d hreg hdiff hmult ↦ hspec d hreg hdiff z hmult
    obtain ⟨d, hd, hds, hdr⟩ := C.fiber.self_of_nhds
    specialize hu' d hd
    rw [C.poincare_eq hds hdr T] at hu'
    exact hu' hP.return_diff hz
  obtain ⟨q, hq, hs, hu, htrans⟩ := hh
  change TransverseBranches (IB).tangent j r.flow a.point a.point q at htrans
  rw [← hbase, ← hcenter] at hq hs hu htrans
  obtain ⟨y, _, _, hy⟩ := _root_.GrassmannianYangyang.persistentCrossing
    hP hCd hq hs hu htrans
  have hx : Tendsto (fun s ↦ C.slice s 0) (𝓝 0) (𝓝 a.point) :=
    hcenter ▸ C.center_tendsto
  refine ⟨fun s ↦ C.slice s 0, T, hx.prodMk_nhds (hT ▸ hP.smooth.continuousAt.tendsto), ?_⟩
  filter_upwards [hy, hP.hyperbolic hinit, hP.derivative, hP.closes, hP.eventually_pos, C.fiber]
    with s hc hhyp hd hf hp hsec
  obtain ⟨d, hreg, hds, hdr⟩ := hsec
  refine ⟨hp, ?_, r.radial_hyperbolic (h s) hf ⟨d, hreg, ?_⟩, ?_⟩
  · rw [← r.radial_forward, hf]
  · rw [C.poincare_eq hds hdr T]
    exact ⟨hd.1, hhyp⟩
  · exact r.radial_homoclinic (h s) hc.1 hc.2.1 hc.2.2.1 hc.2.2.2

end Continuation

section Persistence

open ContMDiffRiemannianMetric TauCeti
open scoped GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (Module.finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem orientedPersistence (g : G) (b : ℝ → ℝ) (hs : ContDiff ℝ ∞ b)
    (hc : HasCompactSupport b) (ho : Orientable IB M) (a : MarkedOrbit g)
    (hmark : g.HyperbolicReturn a.point a.period ∧ normalIndex g a.point b < 0 ∧
      g.HasTransverseHomoclinic a.point)
    (V : Set (UnitSphere g × ℝ)) (hV : V ∈ 𝓝 (a.point, a.period)) :
    ∀ᶠ h in @nhds G (chartCkTopology 2) g, ∃ c : MarkedOrbit h,
      h.HyperbolicReturn c.point c.period ∧ normalIndex h c.point b < 0 ∧
      h.HasTransverseHomoclinic c.point ∧ (radial h g c.point, c.period) ∈ V := by
  classical
  let : TopologicalSpace G := chartCkTopology 2
  let P : Set G := {h | ∃ c : MarkedOrbit h,
    h.HyperbolicReturn c.point c.period ∧ normalIndex h c.point b < 0 ∧
    h.HasTransverseHomoclinic c.point ∧ (radial h g c.point, c.period) ∈ V}
  change P ∈ 𝓝 g
  by_contra hP
  have hcl : g ∈ closure Pᶜ := by
    rw [closure_compl]
    exact fun hg ↦ hP (mem_interior_iff_mem_nhds.mp hg)
  have := chartC2FirstCountable (B := B) (M := M)
  obtain ⟨u, hu, hgu⟩ := mem_closure_iff_seq_limit.mp hcl
  obtain ⟨k, t, H, hk, ht, hH0, hH, hC2⟩ := interpolateMetrics hgu
  obtain ⟨o⟩ : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
    rw [← Fact.out (p := Module.finrank ℝ B = 2)]
    exact ho.nonempty_orientation
  obtain ⟨x, T, hxt, hcontinued⟩ :=
    continueMarkedFamily g hH0 o a hmark.1 hmark.2.2 (c1RadialEmbedding g hC2)
  have hmet : Tendsto (fun i ↦ H (t i)) atTop (𝓝 g) := by
    simp_rw [hH]
    exact hgu.comp hk
  have hphase : Tendsto (fun i ↦ x (t i)) atTop (𝓝 a.point) :=
    (hxt.comp ht).fst_nhds
  have hindex := (_root_.GrassmannianYangyang.normalIndexPersistence g).1 a.point b hs hc hmark.2.1
  have hneg := (hmet.prodMk_nhds hphase).eventually hindex
  have hnear := (hxt.comp ht).eventually hV
  obtain ⟨i, hi, hni, hVi⟩ := ((ht.eventually hcontinued).and (hneg.and hnear)).exists
  obtain ⟨hpos, hret, hhyp, hcross⟩ := hi
  let c : MarkedOrbit (H (t i)) :=
    ⟨radial g (H (t i)) (x (t i)), T (t i), hpos, hret, (H (t i)).exists_flow_ne _⟩
  have hpoint : radial (H (t i)) g c.point = x (t i) :=
    (radial g (H (t i))).symm_apply_apply (x (t i))
  have hgood : H (t i) ∈ P := ⟨c, hhyp, hni, hcross, by rwa [hpoint]⟩
  have hbad : u (k i) ∉ P := hu (k i)
  exact hbad (hH i ▸ hgood)

/-- The designated mark persists under chart-C² changes with its original test. -/
theorem persistence (g : G) (b : ℝ → ℝ) (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) :
    (Orientable IB M → ∀ a : MarkedOrbit g, (g.HyperbolicReturn a.point a.period ∧
        normalIndex g a.point b < 0 ∧ g.HasTransverseHomoclinic a.point) →
      ∀ V : Set (UnitSphere g × ℝ), V ∈ 𝓝 (a.point, a.period) →
        ∀ᶠ h in @nhds G (chartCkTopology 2) g, ∃ c : MarkedOrbit h,
          h.HyperbolicReturn c.point c.period ∧ normalIndex h c.point b < 0 ∧
          h.HasTransverseHomoclinic c.point ∧ (radial h g c.point, c.period) ∈ V) ∧
    (¬ Orientable IB M → ∀ a : MarkedOrbit ((orientationCover g).2.2.1),
      (((orientationCover g).2.2.1).HyperbolicReturn a.point a.period ∧
        normalIndex ((orientationCover g).2.2.1) a.point b < 0 ∧
        ((orientationCover g).2.2.1).HasTransverseHomoclinic a.point) →
      ∀ V : Set (UnitSphere ((orientationCover g).2.2.1) × ℝ), V ∈ 𝓝 (a.point, a.period) →
        ∀ᶠ h in @nhds G (chartCkTopology 2) g, ∃ c : MarkedOrbit ((orientationCover h).2.2.1),
          ((orientationCover h).2.2.1).HyperbolicReturn c.point c.period ∧
          normalIndex ((orientationCover h).2.2.1) c.point b < 0 ∧
          ((orientationCover h).2.2.1).HasTransverseHomoclinic c.point ∧
          (radial ((orientationCover h).2.2.1) ((orientationCover g).2.2.1) c.point,
            c.period) ∈ V) := by
  refine ⟨orientedPersistence g b hs hc, ?_⟩
  intro hno a ha V hV
  let Mc := TauCeti.Manifold.OrientationCover IB M
  let : ConnectedSpace Mc := GrassmannianEquidistribution.OrientationLift.connected hno
  let : SecondCountableTopology Mc :=
    GrassmannianEquidistribution.OrientationLift.secondCountable B M
  let : MeasurableSpace Mc := borel Mc
  let : BorelSpace Mc := ⟨rfl⟩
  have ho : Orientable IB Mc := inferInstance
  let : TopologicalSpace G := chartCkTopology 2
  let : TopologicalSpace (SmoothMetric B Mc) := chartCkTopology 2
  exact ((c2OrientationCover (B := B) (M := M)).continuousAt (x := g)).eventually
    (orientedPersistence ((orientationCover g).2.2.1) b hs hc ho a ha V hV)

end Persistence

end GrassmannianYangyang.Provider
