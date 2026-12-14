module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler

import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Exponential.VariableBase
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional

/-! # A local lower bound for the angular crossing integral -/

public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

section

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

open Real Classical
open scoped ENNReal
variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "p" => baseProjection g
local notation "Φ" => geodesicFlow g

open Bundle TauCeti TauCeti.Manifold
open scoped RealInnerProductSpace
local notation "I" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle I M

open GrassmannianEquidistribution (UnitTangent)
open FiberBundle
local notation "RB" => RiemannianBundle (fun x : M ↦ TangentSpace I x)
local notation "R²" => ℝ × ℝ

private def travel (x y : M) :=
  sInf {t : ℝ | 0 ≤ t ∧ ∃ z : S, p z = x ∧ p (Φ t z) = y}

private def cosine (z w : S) : ℝ :=
  if h : z.val.proj = w.val.proj then g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0

omit [Fact (finrank ℝ B = 2)] in
private theorem radial (z : S) (t : ℝ) :
    letI : RB := ⟨g.toRiemannianMetric⟩
    p (Φ t z) = riemannianExp I M z.val.proj (t • z.val.snd) := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  rw [riemannianExp_smul]
  exact congrArg (fun q : TM ↦ q.proj)
    (GrassmannianEquidistribution.UnitTangent.velocity_lift («I» := I) z t)

private theorem travel_le (q : TM) :
    letI : RB := ⟨g.toRiemannianMetric⟩
    travel g q.proj (riemannianExp I M q.proj q.snd) ≤ ‖q.snd‖ := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  rcases q with ⟨x,v⟩
  have hv : ∃ u : TangentSpace I x, ‖u‖ = 1 ∧ ‖v‖ • u = v := by
    by_cases h : v = 0
    · have hd : finrank ℝ (TangentSpace I x) = 2 := Fact.out («p» := finrank ℝ B = 2)
      let _ := Module.nontrivial_of_finrank_pos (by omega : 0 < finrank ℝ (TangentSpace I x))
      obtain ⟨a,ha⟩ := exists_ne (0 : TangentSpace I x)
      have hu : ‖‖a‖⁻¹ • a‖ = 1 := norm_smul_inv_norm (𝕜 := ℝ) ha
      exact ⟨_, hu, by simp [h]⟩
    exact ⟨_, norm_smul_inv_norm h, smul_inv_smul₀ (norm_ne_zero_iff.mpr h) v⟩
  obtain ⟨u,hu,he⟩ := hv
  refine csInf_le ⟨0, fun _ ht ↦ ht.1⟩ ⟨norm_nonneg _, ⟨⟨x,u⟩,hu⟩, rfl, ?_⟩
  rw [radial]
  exact congrArg (riemannianExp I M x) he

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
private theorem log_exists (x : M) :
    letI : RB := ⟨g.toRiemannianMetric⟩
    ∃ L : M × M → TM, L (x,x) = zeroSection B (TangentSpace I) x ∧
      MDifferentiableAt ((I).prod I) (I).tangent L (x,x) ∧
      ∀ᶠ q in 𝓝 (x,x), ((L q).proj, riemannianExp I M (L q).proj (L q).snd) = q := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  have h := isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection («I» := I) x
  have he : ((zeroSection B (TangentSpace I) x).proj, riemannianExp I M x 0) = (x,x) :=
    Prod.ext rfl (by simp)
  refine ⟨h.localInverse, ?_, ?_, ?_⟩
  · rw [← he]
    exact h.localInverse_left_inv h.localInverse_mem_target
  · rw [← he]
    exact h.contMDiffAt_localInverse.mdifferentiableAt (by simp)
  · rw [← he]
    filter_upwards [h.localInverse_open_source.mem_nhds h.localInverse_mem_source]
      with q hq using h.localInverse_right_inv hq

private theorem travel_zero (x : M) :
    Tendsto (fun q : M × M ↦ travel g q.1 q.2) (𝓝 (x,x)) (𝓝 0) := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  obtain ⟨L,hL,hd,he⟩ := log_exists g x
  have hn : Continuous (fun q : TM ↦ ‖q.snd‖) :=
    Continuous.norm_bundle (b := fun q : TM ↦ q.proj) (v := fun q ↦ q.snd) continuous_id
  have ht := (hn.tendsto _).comp hd.continuousAt
  rw [hL] at ht
  change Tendsto _ _ (𝓝 ‖(0 : TangentSpace I x)‖) at ht
  rw [norm_zero] at ht
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    (by exact ht : Tendsto (fun q ↦ ‖(L q).snd‖) _ (𝓝 0))
    (.of_forall fun q ↦ Real.sInf_nonneg fun _ h ↦ h.1) ?_
  filter_upwards [he] with q hq
  exact (congrArg (fun r : M × M ↦ travel g r.1 r.2) hq).symm.le.trans (travel_le g _)

omit [Fact (finrank ℝ B = 2)] [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem cosine_cont :
    ContinuousOn (fun q : S × S ↦ cosine g q.1 q.2) {q | p q.1 = p q.2} := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  rw [continuousOn_iff_continuous_domRestrict]
  let X := {q : S × S // p q.1 = p q.2}
  let b (q : X) := q.val.1.val.proj
  let v (q : X) : TangentSpace I (b q) :=
    (show q.val.2.val.proj = b q from q.property.symm) ▸ q.val.2.val.snd
  have he (q : X) : (⟨b q, v q⟩ : TM) = q.val.2.val := by
    rcases q with ⟨⟨⟨⟨x,u⟩,hu⟩,⟨⟨y,w⟩,hw⟩⟩,h⟩
    change x = y at h
    subst y
    rfl
  have h1 : Continuous (fun q : X ↦ q.val.1.val) := by fun_prop
  have h2 : Continuous (fun q : X ↦ (⟨b q, v q⟩ : TM)) := by
    simp_rw [he]
    fun_prop
  have hc := Continuous.inner_bundle (b := b) (v := fun q ↦ q.val.1.val.snd) (w := v) h1 h2
  refine hc.congr fun q ↦ ?_
  change _ = cosine g q.val.1 q.val.2
  rw [cosine, dite_eq_left (show q.val.1.val.proj = q.val.2.val.proj from q.property)]
  rfl

omit [CompactSpace M] [T2Space M] [FiniteDimensional ℝ B] in
private theorem level_two (z u v w : S) (hu : p u = p z) (hv : p v = p z) (hw : p w = p z)
    (h1 : cosine g u z = cosine g v z) (h2 : cosine g w z = cosine g v z)
    (hne : w ≠ v) : u = v ∨ u = w := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  rcases z with ⟨⟨x,z⟩,hz⟩
  rcases u with ⟨⟨a,u⟩,ha⟩
  rcases v with ⟨⟨b,v⟩,hb⟩
  rcases w with ⟨⟨c,w⟩,hc⟩
  change a = x at hu
  change b = x at hv
  change c = x at hw
  subst a b c
  have hn : w - v ≠ 0 := sub_ne_zero.mpr fun h ↦ hne (by subst w; rfl)
  simp only [cosine] at h1 h2
  change ⟪u,z⟫ = ⟪v,z⟫ at h1
  change ⟪w,z⟫ = ⟪v,z⟫ at h2
  have hzero : z ≠ 0 := norm_ne_zero_iff.mp (by exact hz.trans_ne one_ne_zero)
  have : Fact (finrank ℝ (TangentSpace I x) = 2) := ⟨Fact.out («p» := finrank ℝ B = 2)⟩
  obtain ⟨t,ht⟩ := Submodule.mem_span_singleton.mp
    (Submodule.mem_span_singleton_of_inner_eq_zero_of_inner_eq_zero hzero hn
      (show ⟪z,u-v⟫ = 0 by rw [real_inner_comm, inner_sub_left, h1, sub_self])
      (show ⟪z,w-v⟫ = 0 by rw [real_inner_comm, inner_sub_left, h2, sub_self]))
  have eq : t * (t - 1) * ‖w-v‖ ^ 2 = 0 := by
    have h : ‖t • (w-v) + v‖ ^ 2 = 1 := by rw [ht, sub_add_cancel, ha, one_pow]
    have k : ‖(w-v) + v‖ ^ 2 = 1 := by rw [sub_add_cancel, hc, one_pow]
    rw [norm_add_sq_real, real_inner_smul_left, norm_smul, mul_pow, Real.norm_eq_abs,
      sq_abs, hb] at h
    rw [norm_add_sq_real, hb] at k
    linear_combination h - t * k
  rcases mul_eq_zero.mp ((mul_eq_zero.mp eq).resolve_right (pow_ne_zero 2
    (norm_ne_zero_iff.mpr hn))) with h|h
  · have := sub_eq_zero.mp (by simpa [h] using ht.symm : u - v = 0)
    subst u
    exact Or.inl rfl
  · have := sub_left_inj.mp (by simpa [sub_eq_zero.mp h] using ht : w-v = u-v)
    subst w
    exact Or.inr rfl

private theorem choose_eventually {α β : Type*} [Nonempty β] {l : Filter α}
    {P : α → β → Prop} (h : ∀ᶠ i in l, ∃ b, P i b) :
    ∃ f : α → β, ∀ᶠ i in l, P i (f i) := by
  choose! f hf using (fun i (hi : ∃ b, P i b) ↦ hi)
  exact ⟨f,h.mono hf⟩

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [FiniteDimensional ℝ B] in
private theorem cosine_limit {α : Type*} {l : Filter α} [l.NeBot] {u v : α → S} {a b : S}
    (hu : Tendsto u l (𝓝 a)) (hv : Tendsto v l (𝓝 b))
    (he : ∀ᶠ i in l, p (u i) = p (v i)) :
    p a = p b ∧ Tendsto (fun i ↦ cosine g (u i) (v i)) l (𝓝 (cosine g a b)) := by
  have hab := tendsto_nhds_unique_of_eventuallyEq ((p).continuous.continuousAt.tendsto.comp hu)
    ((p).continuous.continuousAt.tendsto.comp hv) he
  exact ⟨hab, (cosine_cont g (a,b) hab).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨hu.prodMk_nhds hv,he⟩)⟩

-- A putative different endpoint limit gives a third point on a two-point level
-- set by the intermediate value theorem for a separating continuous function.
private theorem path_limit {α : Type*} (l : Ultrafilter α) (V : α → ℝ → S)
    (Z W : α → S) (d : α → ℝ) (a : S) (hw : Tendsto W l (𝓝 a))
    (hd : Tendsto d l (𝓝 0))
    (hv : ∀ᶠ i in l.toFilter, 0 ≤ d i ∧ Continuous (V i) ∧ V i 0 = W i ∧
      ∀ t ∈ Icc 0 (d i), p (V i t) = p (Φ t (Z i)) ∧
        cosine g (V i t) (Φ t (Z i)) = cosine g (W i) (Z i)) :
    Tendsto (fun i ↦ V i (d i)) l (𝓝 a) := by
  let _ := g.sphere_compact
  let z := (l.map Z).lim
  have hz : Tendsto Z l (𝓝 z) := (l.map Z).le_nhds_lim
  have ha := cosine_limit g hw hz (by
    filter_upwards [hv] with i hi
    simpa [hi.2.2.1] using (hi.2.2.2 0 (left_mem_Icc.mpr hi.1)).1)
  have key (t : α → ℝ) (ht : ∀ᶠ i in l.toFilter, t i ∈ Icc 0 (d i)) :
      ∃ u, Tendsto (fun i ↦ V i (t i)) l (𝓝 u) ∧ p u = p z ∧
        cosine g u z = cosine g a z := by
    let f i := V i (t i)
    have hf : Tendsto f l (𝓝 (l.map f).lim) := (l.map f).le_nhds_lim
    have ht0 := tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hd
      (ht.mono fun _ h ↦ h.1) (ht.mono fun _ h ↦ h.2)
    have hφ : Tendsto (fun i ↦ Φ (t i) (Z i)) l (𝓝 z) := by
      simpa [Function.comp_def] using
        ((Φ).continuous continuous_fst continuous_snd).continuousAt.tendsto.comp
          (ht0.prodMk_nhds hz)
    have hh := (hv.and ht).mono fun i h ↦ h.1.2.2.2 (t i) h.2
    have hu := cosine_limit g hf hφ (hh.mono fun _ h ↦ h.1)
    exact ⟨_, hf, hu.1, tendsto_nhds_unique_of_eventuallyEq hu.2 ha.2
      (hh.mono fun _ h ↦ h.2)⟩
  obtain ⟨w,hw',hwb,hwc⟩ := key d (hv.mono fun _ h ↦ right_mem_Icc.mpr h.1)
  suffices w = a by rwa [← this]
  by_contra hne
  obtain ⟨f,hfa,hfw,-⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := a)) (isClosed_singleton (x := w))
    (by simpa using Ne.symm hne)
  have fa : f a = 0 := hfa (mem_singleton _)
  have fw : f w = 1 := hfw (mem_singleton _)
  obtain ⟨t,ht⟩ := choose_eventually (show ∀ᶠ i in l.toFilter,
      ∃ t ∈ Icc 0 (d i), f (V i t) = 1/2 by
    filter_upwards [hv, ((f.continuous.tendsto _).comp hw).eventually
      (gt_mem_nhds (by rw [fa]; norm_num : f a < 1/2)),
      ((f.continuous.tendsto _).comp hw').eventually
      (lt_mem_nhds (by rw [fw]; norm_num : 1/2 < f w))] with i hi h0 h1
    exact intermediate_value_Icc hi.1 (f.continuous.comp hi.2.1).continuousOn
      ⟨by simpa [hi.2.2.1] using h0.le, h1.le⟩)
  obtain ⟨u,hu,hb,hc⟩ := key t (ht.mono fun _ h ↦ h.1)
  have eq : f u = 1/2 := tendsto_nhds_unique_of_eventuallyEq
    ((f.continuous.tendsto _).comp hu) tendsto_const_nhds (ht.mono fun _ h ↦ h.2)
  rcases level_two g z u a w hb ha.1 hwb hc hwc hne with rfl|rfl <;> linarith

private def carries (T : M → S → S) (w : S) (x : M) :=
  (p w = x → T x w = w) ∧ (p w ≠ x →
    ∃ (z : S) (v : ℝ → S), p z = p w ∧ p (Φ (travel g (p w) x) z) = x ∧
      v 0 = w ∧ v (travel g (p w) x) = T x w ∧ Continuous v ∧
      ∀ t : ℝ, p (v t) = p (Φ t z) ∧ cosine g (v t) (Φ t z) = cosine g w z)

private theorem transport_limit {α : Type*} {l : Filter α} (T : M → S → S)
    {r : ℝ} (hr : 0 < r) (hT : ∀ w x, travel g (p w) x < r → carries g T w x)
    {U W : α → S} {u w : S} (hu : Tendsto U l (𝓝 u)) (hw : Tendsto W l (𝓝 w))
    (he : p u = p w) :
    Tendsto (fun i ↦ cosine g (U i) (T (p (U i)) (W i))) l (𝓝 (cosine g u w)) := by
  let _ : Nonempty S := ⟨u⟩
  let X i := p (U i)
  let d i := travel g (p (W i)) (X i)
  have hx : Tendsto X l (𝓝 (p w)) := he ▸ (p).continuous.continuousAt.tendsto.comp hu
  have hd : Tendsto d l (𝓝 0) := (travel_zero g _).comp
    (((p).continuous.continuousAt.tendsto.comp hw).prodMk_nhds hx)
  have hc := (hd.eventually (gt_mem_nhds hr)).mono fun i h ↦ hT (W i) (X i) h
  refine (tendsto_iff_ultrafilter _ _ _).mpr fun L hL ↦ ?_
  rcases Ultrafilter.eventually_or.mp (.of_forall (fun i ↦ Classical.em (p (W i) = X i)) :
      ∀ᶠ i in L.toFilter, p (W i) = X i ∨ p (W i) ≠ X i) with h|h
  · refine ((cosine_limit g (hu.mono_left hL) (hw.mono_left hL)
      (h.mono fun _ e ↦ e.symm)).2).congr' ?_
    filter_upwards [hc.filter_mono hL,h] with i hi hi'
    exact congrArg (cosine g (U i)) (hi.1 hi').symm
  have hh : ∀ᶠ i in L.toFilter, ∃ q : S × (ℝ → S),
      p (Φ (d i) q.1) = X i ∧ q.2 0 = W i ∧ q.2 (d i) = T (X i) (W i) ∧
      Continuous q.2 ∧ ∀ t : ℝ, p (q.2 t) = p (Φ t q.1) ∧
        cosine g (q.2 t) (Φ t q.1) = cosine g (W i) q.1 := by
    filter_upwards [hc.filter_mono hL,h] with i hi hi'
    obtain ⟨z,v,-,hv⟩ := hi.2 hi'
    exact ⟨(z,v),hv⟩
  obtain ⟨q,hq⟩ := choose_eventually hh
  have ht := path_limit g L (fun i ↦ (q i).2) (fun i ↦ (q i).1) W d w
    (hw.mono_left hL) (hd.mono_left hL) (by
      filter_upwards [hq] with i hi
      exact ⟨Real.sInf_nonneg fun _ h ↦ h.1,hi.2.2.2.1,hi.2.1,fun t _ ↦ hi.2.2.2.2 t⟩)
  refine (cosine_limit g (hu.mono_left hL) (ht.congr' (hq.mono fun _ h ↦ h.2.2.1)) ?_).2
  filter_upwards [hq] with i hi
  exact (hi.2.2.1 ▸ ((hi.2.2.2.2 (d i)).1.trans hi.1) : p (T (X i) (W i)) = X i).symm

private def shear (c j : ℝ) : R² →ₗ[ℝ] R² :=
  Matrix.toLin (Basis.finTwoProd ℝ) (Basis.finTwoProd ℝ) !![-1, c; 0, j]

private theorem shear_apply (c j : ℝ) (k : R²) :
    shear c j k = (-k.1 + c*k.2, j*k.2) := by
  simp [shear, Matrix.toLin_finTwoProd_apply]

private theorem shear_det (c j : ℝ) : (shear c j).det = -j := by
  simp [shear, LinearMap.det_toLin, Matrix.det_fin_two]

local notation "J₂" => 𝓘(ℝ, R²)

-- Rescale the displacement inside the tangent bundle. Convergence of its norm
-- then follows from continuity of the metric, even though the base varies.
omit [CompactSpace M] [Fact (finrank ℝ B = 2)] [T2Space M] [FiniteDimensional ℝ B] in
private theorem scaled_norm {α : Type*} {l : Filter α} {k : α → R²} {c : α → ℝ}
    {v : R²} (hk : Tendsto k l (𝓝 0)) (hv : Tendsto (fun i ↦ c i • k i) l (𝓝 v))
    (F : R² → TM) (x : M) (u : TangentSpace I x)
    (h0 : F 0 = zeroSection B (TangentSpace I) x)
    (hd : MDifferentiableAt J₂ (I).tangent F 0)
    (he : (mfderiv J₂ (I).tangent F 0 v : B × B).2 =
      (trivializationAt B (TangentSpace I) x (⟨x,u⟩ : TM)).2) :
    letI : RB := ⟨g.toRiemannianMetric⟩
    Tendsto (fun i ↦ ‖c i‖ * ‖(F (k i)).snd‖) l (𝓝 ‖u‖) := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let e := trivializationAt B (TangentSpace I) x
  let Q (i : α) : TM := ⟨(F (k i)).proj, c i • (F (k i)).snd⟩
  have hb : Tendsto (fun i ↦ (F (k i)).proj) l (𝓝 x) := by
    have h := (continuous_proj B (TangentSpace I)).continuousAt.tendsto.comp
      (hd.continuousAt.tendsto.comp hk)
    rw [h0] at h
    exact h
  have hlim := hd.hasMFDerivAt.2.lim hk (by simp) hv
  have hs := hlim.snd_nhds
  change Tendsto (fun i ↦ c i • ((trivializationAt B (TangentSpace I) (F 0).proj (F (0 + k i))).2 -
    (trivializationAt B (TangentSpace I) (F 0).proj (F 0)).2)) l
    (𝓝 (mfderiv J₂ (I).tangent F 0 v : B × B).2) at hs
  rw [he,h0] at hs
  have hz : (e (zeroSection B (TangentSpace I) x)).2 = 0 := by
    rw [e.zeroSection ℝ (mem_baseSet_trivializationAt B (TangentSpace I) x)]
  change Tendsto (fun i ↦ c i • ((e (F (0 + k i))).2 - (e (zeroSection B
    (TangentSpace I) x)).2)) l _ at hs
  simp only [hz,sub_zero,zero_add] at hs
  have hq : Tendsto Q l (𝓝 (⟨x,u⟩ : TM)) := by
    refine (e.tendsto_nhds_iff (z := (⟨x,u⟩ : TM))
      (e.mem_source.mpr (mem_baseSet_trivializationAt B (TangentSpace I) x))).mpr ⟨hb,hs.congr' ?_⟩
    filter_upwards [hb.eventually (e.open_baseSet.mem_nhds
      (mem_baseSet_trivializationAt B (TangentSpace I) x))] with i hi
    exact (e.linear ℝ hi).map_smul (c i) (F (k i)).snd |>.symm
  have hn : Continuous (fun q : TM ↦ ‖q.snd‖) :=
    Continuous.norm_bundle (b := fun q : TM ↦ q.proj) (v := fun q ↦ q.snd) continuous_id
  exact ((hn.tendsto _).comp hq).congr' (.of_forall fun i ↦ norm_smul _ _)

omit [CompactSpace M] [Fact (finrank ℝ B = 2)] in
private theorem radial_deriv (x : M) (u : TangentSpace I x) (f : R² →L[ℝ] ℝ) :
    letI : RB := ⟨g.toRiemannianMetric⟩
    let γ (k : R²) := riemannianExp I M x (f k • u)
    MDifferentiableAt J₂ I γ 0 ∧ ∀ v : R², mfderiv J₂ I γ 0 v = f v • u := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  have hd := (contMDiffAt_riemannianExp_smul_zero («I» := I) x u).mdifferentiableAt (by simp)
  have hf : MDifferentiableAt J₂ 𝓘(ℝ) f 0 := f.differentiableAt.mdifferentiableAt
  refine ⟨hd.comp_of_eq _ hf (map_zero f), fun v ↦ ?_⟩
  refine (mfderiv_comp_apply_of_eq _ hd hf (map_zero f) v).trans ?_
  rw [mfderiv_eq_fderiv, f.hasFDerivAt.fderiv]
  change mfderiv 𝓘(ℝ) I (fun t : ℝ ↦ riemannianExp I M x (t • u)) 0 (f v) = _
  rw [mfderiv_apply_eq_smul_curveVelocity, curveVelocity_riemannianExp_smul_zero]
  rfl

omit [CompactSpace M] [Fact (finrank ℝ B = 2)] in
private theorem log_deriv (x : M) (u w : TangentSpace I x) :
    letI : RB := ⟨g.toRiemannianMetric⟩
    let γ (k : R²) := (riemannianExp I M x (k.1 • u), riemannianExp I M x (k.2 • w))
    ∃ F : R² → TM, F 0 = zeroSection B (TangentSpace I) x ∧
      MDifferentiableAt J₂ (I).tangent F 0 ∧
      (∀ᶠ k in 𝓝 0, ((F k).proj, riemannianExp I M (F k).proj (F k).snd) = γ k) ∧
      ∀ v : R², (mfderiv J₂ (I).tangent F 0 v : B × B).2 =
        (trivializationAt B (TangentSpace I) x (⟨x,v.2 • w - v.1 • u⟩ : TM)).2 := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  let γ (k : R²) := (riemannianExp I M x (k.1 • u), riemannianExp I M x (k.2 • w))
  let ψ (q : TM) := (q.proj, riemannianExp I M q.proj q.snd)
  have h0 : γ 0 = (x,x) := by simp [γ]
  obtain ⟨L,hL,hd,he⟩ := log_exists g x
  obtain ⟨h₁,d₁⟩ := radial_deriv g x u (ContinuousLinearMap.fst ℝ ℝ ℝ)
  obtain ⟨h₂,d₂⟩ := radial_deriv g x w (ContinuousLinearMap.snd ℝ ℝ ℝ)
  have hγ : MDifferentiableAt J₂ ((I).prod I) γ 0 := h₁.prodMk h₂
  let F := L ∘ γ
  have hf : F 0 = zeroSection B (TangentSpace I) x := (congrArg L h0).trans hL
  have hF := hd.comp_of_eq _ hγ h0
  have eq : ψ ∘ F =ᶠ[𝓝 0] γ := (show Tendsto γ (𝓝 0) (𝓝 (x,x)) by
    rw [← h0]; exact hγ.continuousAt).eventually he
  refine ⟨F,hf,hF,eq,fun v ↦ ?_⟩
  have hψ := isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection («I» := I) x
  have hchain := mfderiv_comp_apply_of_eq _ (hψ.mdifferentiableAt (by simp)) hF hf v
  have hval : mfderiv J₂ ((I).prod I) γ 0 v = (v.1 • u, v.2 • w) := by
    refine (congrArg (fun A ↦ A v) (mfderiv_prodMk h₁ h₂)).trans ?_
    exact Prod.ext (d₁ v) (d₂ v)
  have hh : mfderiv J₂ ((I).prod I) (ψ ∘ F) 0 v = (v.1 • u, v.2 • w) := by
    rw [eq.mfderiv_eq]
    exact hval
  have hv := mfderiv_prodMk_proj_riemannianExp_zeroSection_apply («I» := I) x
    (v.1 • u) (v.2 • w - v.1 • u)
  rw [add_sub_cancel] at hv
  have hdv := (hψ.isInvertible_mfderiv (by simp)).injective
    (hchain.symm.trans (hh.trans hv.symm))
  rw [TauCeti.Bundle.zeroSectionTangentEquiv_symm_apply] at hdv
  exact (congrArg Prod.snd hdv).trans (Trivialization.continuousLinearMapAt_apply_of_mem ℝ _
    (mem_baseSet_trivializationAt B (TangentSpace I) x) _)

local notation "C₂" => Complex.equivRealProdCLM.symm

private theorem norm_shear {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (u w : E) (hu : ‖u‖ = 1) (hw : ‖w‖ = 1) (k : R²)
    (j : ℝ) (hj : j^2 = 1 - ⟪u,w⟫^2) :
    ‖k.2 • w - k.1 • u‖ = ‖C₂ (shear ⟪u,w⟫ j k)‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [norm_sub_sq_real, real_inner_smul_left, real_inner_smul_right, real_inner_comm u w,
    norm_smul, norm_smul, hw, hu, mul_one, mul_one, Real.norm_eq_abs, Real.norm_eq_abs,
    sq_abs, sq_abs, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply, shear_apply]
  simp only [Complex.equivRealProdCLM_symm_apply, Complex.add_re, Complex.add_im,
    Complex.ofReal_re, Complex.ofReal_im, Complex.mul_re, Complex.mul_im, Complex.I_re,
    Complex.I_im]
  linear_combination - k.2^2 * hj

private theorem support_limit (a b : S) (he : p a = p b)
    (j : ℝ) (hj : j^2 = 1 - cosine g a b ^ 2)
    {α : Type*} {l : Filter α} {ε : α → ℝ} (hε : ∀ᶠ i in l, 0 < ε i)
    {k : α → R²} {v : R²} (hk : Tendsto k l (𝓝 0))
    (hv : Tendsto (fun i ↦ (ε i)⁻¹ • k i) l (𝓝 v))
    (hlt : ‖C₂ (shear (cosine g a b) j v)‖ < 1) :
    ∀ᶠ i in l, travel g (p (Φ (k i).1 a)) (p (Φ (k i).2 b)) < ε i := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  rcases a with ⟨⟨x,u⟩,hu⟩
  rcases b with ⟨⟨y,w⟩,hw⟩
  change x = y at he
  subst y
  simp only [cosine] at hj hlt
  change j^2 = 1 - ⟪u,w⟫^2 at hj
  have hsmall := (norm_shear u w hu hw v j hj).trans_lt hlt
  obtain ⟨F,h0,hd,hF,hvF⟩ := log_deriv g x u w
  have ht := scaled_norm g hk hv F x _ h0 hd (hvF v)
  filter_upwards [hε,ht.eventually (gt_mem_nhds hsmall),hk.eventually hF] with i hi hi' he'
  rw [Real.norm_eq_abs, abs_inv, abs_of_pos hi, inv_mul_lt_iff₀ hi, mul_one] at hi'
  rw [radial,radial]
  exact (congrArg (fun r : M × M ↦ travel g r.1 r.2) he').symm.le.trans_lt
    ((travel_le g _).trans_lt hi')

private def ellipse (A : R² →ₗ[ℝ] R²) (h : R²) (r : ℝ) :=
  {q : R² | ‖C₂ (A (q-h))‖ < r}

private theorem ellipse_volume (A : R² →ₗ[ℝ] R²) (h : R²) (j r : ℝ)
    (hj : 0 < j) (hd : A.det = -j) (hr : 0 < r) :
    MeasurableSet (ellipse A h r) ∧ volume (ellipse A h r) = ENNReal.ofReal (π*r^2/j) := by
  have : (volume : Measure (ℝ × ℝ)).IsAddHaarMeasure := by
    rw [Measure.volume_eq_prod]
    infer_instance
  let D := C₂ ⁻¹' Metric.ball 0 r
  have hm : MeasurableSet D := (C₂).continuous.measurable measurableSet_ball
  have he : ellipse A h r = (fun q ↦ q - h) ⁻¹' (A ⁻¹' D) := by
    ext q
    simp [ellipse,D,Metric.mem_ball]
  have hv : volume D = volume (Metric.ball (0 : ℂ) r) :=
    MeasurePreserving.measure_preimage
      (Complex.volume_preserving_equiv_real_prod.symm Complex.measurableEquivRealProd)
      measurableSet_ball.nullMeasurableSet
  have hA := A.continuous_of_finiteDimensional.measurable hm
  rw [he]
  refine ⟨(measurePreserving_sub_right (volume : Measure (ℝ × ℝ)) h).measurable hA, ?_⟩
  rw [(measurePreserving_sub_right (volume : Measure (ℝ × ℝ)) h).measure_preimage
      hA.nullMeasurableSet,
    Measure.addHaar_preimage_linearMap volume
      (by rw [hd]; exact neg_ne_zero.mpr hj.ne' : A.det ≠ 0),
    hd, abs_inv, abs_neg, abs_of_pos hj, hv, Complex.volume_ball, ENNReal.coe_nnreal_eq,
    NNReal.coe_real_pi, ← ENNReal.ofReal_pow hr.le, ← ENNReal.ofReal_mul (sq_nonneg _),
    ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  ring

-- Pass from convergent rescaled increments to a uniform estimate on an ellipse.
private theorem ellipse_eventually (A : R² →ₗ[ℝ] R²) (hd : A.det ≠ 0) (r : ℝ) (hr : r < 1)
    (P : ℝ → R² → Prop)
    (hP : ∀ (l : Ultrafilter ℝ), l.toFilter ≤ 𝓝[>] 0 →
      ∀ (k : ℝ → R²) (v : R²), Tendsto k l (𝓝 0) →
      Tendsto (fun t ↦ t⁻¹ • k t) l (𝓝 v) → ‖C₂ (A v)‖ < 1 →
      ∀ᶠ t in l.toFilter, P t (k t)) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ k : R², ‖C₂ (A k)‖ < t*r → P t k := by
  let e := (A.equivOfDetNeZero hd).toContinuousLinearEquiv.trans C₂
  refine mem_iff_ultrafilter.mpr fun l hl ↦ ?_
  by_contra hbad
  have bad : ∀ᶠ t in l.toFilter, ∃ k, ‖e k‖ < t*r ∧ ¬ P t k := by
    apply Ultrafilter.frequently_iff_eventually.mp
    exact (not_eventually.mp hbad).mono fun t ht ↦ by
      change ¬ ∀ k, ‖e k‖ < t*r → P t k at ht
      push Not at ht
      exact ht
  obtain ⟨k,hk⟩ := choose_eventually bad
  let f (t : ℝ) := t⁻¹ • k t
  have ht : Tendsto (fun t ↦ t) l (𝓝[>] (0 : ℝ)) := hl
  have hp : ∀ᶠ t in l.toFilter, 0 < t := ht.eventually self_mem_nhdsWithin
  obtain ⟨z,hz,hf⟩ := (isCompact_closedBall (0 : ℂ) r).ultrafilter_le_nhds
    (l.map (e ∘ f)) (by
      apply le_principal_iff.mpr
      change ∀ᶠ t in l.toFilter, e (f t) ∈ Metric.closedBall 0 r
      filter_upwards [hk,hp] with t h ht
      rw [Metric.mem_closedBall,dist_zero_right,show f t = t⁻¹ • k t from rfl, map_smul,
        norm_smul,Real.norm_eq_abs,abs_inv,abs_of_pos ht,inv_mul_le_iff₀ ht]
      exact h.1.le)
  have hfv : Tendsto f l (𝓝 (e.symm z)) := by
    have h : Tendsto (fun t ↦ e (f t)) l (𝓝 z) := hf
    exact ((e.symm.continuous.tendsto z).comp h).congr' (.of_forall fun _ ↦ e.symm_apply_apply _)
  have hk0 : Tendsto k l (𝓝 0) := by
    have h := (ht.mono_right nhdsWithin_le_nhds).smul hfv
    rw [zero_smul] at h
    exact h.congr' (hp.mono fun t h ↦ smul_inv_smul₀ h.ne' _)
  have hs : ‖e (e.symm z)‖ < 1 := by
    rw [e.apply_symm_apply]
    rw [Metric.mem_closedBall,dist_zero_right] at hz
    exact hz.trans_lt hr
  obtain ⟨_,h,h'⟩ := (hk.and (hP l hl k _ hk0 hfv hs)).exists
  exact h.2 h'

private theorem integrate_ellipse {s t j r : ℝ} (hj : 0 < j) (ht : 0 < t) (hr : 0 < r)
    (A : R² →ₗ[ℝ] R²) (h : R²) (hd : A.det = -j)
    (f : R² → ℝ≥0∞)
    (hb : ∀ k : R², ‖C₂ (A k)‖ < t*r → h+k ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
      ENNReal.ofReal (r*j/(π*t^2)) ≤ f (h+k)) :
    ENNReal.ofReal (r^3) ≤ ∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s, f (a,b) := by
  let E := ellipse A h (t*r)
  let d := ENNReal.ofReal (r*j/(π*t^2))
  let μ := (volume : Measure ℝ).restrict (Ioo 0 s)
  obtain ⟨hm,hv⟩ := ellipse_volume A h j (t*r) hj hd (by positivity)
  have he (q : R²) (hq : q ∈ E) : q ∈ Ioo 0 s ×ˢ Ioo 0 s ∧ d ≤ f q := by
    simpa only [add_sub_cancel] using hb (q-h) hq
  have hsub : E ⊆ Ioo 0 s ×ˢ Ioo 0 s := fun q hq ↦ (he q hq).1
  have hm' : μ.prod μ E = volume E := by
    unfold μ
    rw [Measure.prod_restrict,
      Measure.restrict_apply hm, inter_eq_self_of_subset_left hsub]
    rfl
  calc
    _ = d * μ.prod μ E := by
      unfold d
      rw [hm']
      unfold E
      rw [hv,← ENNReal.ofReal_mul (by positivity : 0 ≤ r*j/(π*t^2))]
      congr 1
      field_simp
    _ = ∫⁻ q, E.indicator (fun _ ↦ d) q ∂μ.prod μ := (lintegral_indicator_const hm d).symm
    _ ≤ _ := by
      rw [lintegral_prod _ (measurable_const.indicator hm).aemeasurable]
      refine lintegral_mono fun a ↦ lintegral_mono fun b ↦ ?_
      by_cases hq : (a,b) ∈ E
      · rw [indicator_of_mem hq]
        exact (he _ hq).2
      rw [indicator_of_notMem hq]
      exact zero_le

private def weight (T : M → S → S) (t : ℝ) (a b : S) :=
  ENNReal.ofReal ((if travel g (p a) (p b) < t then 1/(π*t^2) else 0) *
    √(1 - cosine g a (T (p a) b) ^ 2))

-- Use the same factor r < 1 for the disk radius and the sine minorant.
-- The area contributes r² and the sine contributes the remaining factor r.
private theorem at_crossing (T : M → S → S) {ρ : ℝ} (hρ : 0 < ρ)
    (hT : ∀ w x, travel g (p w) x < ρ → carries g T w x)
    (s : ℝ) (z w : S) (h : R²) (hm : h ∈ Ioo 0 s ×ˢ Ioo 0 s)
    (he : p (Φ h.1 z) = p (Φ h.2 w))
    (hj : 0 < √(1 - cosine g (Φ h.1 z) (Φ h.2 w) ^ 2))
    (r : ℝ) (hr : 0 < r) (hr' : r < 1) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), ENNReal.ofReal (r^3) ≤
      ∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s, weight g T t (Φ a z) (Φ b w) := by
  let a := Φ h.1 z
  let b := Φ h.2 w
  let j := √(1 - cosine g a b ^ 2)
  let A := shear (cosine g a b) j
  have hd : A.det = -j := shear_det _ _
  have hsq : j^2 = 1 - cosine g a b ^ 2 := Real.sq_sqrt (Real.sqrt_pos.mp hj).le
  let f (t : ℝ) (q : R²) := weight g T t (Φ q.1 z) (Φ q.2 w)
  have hmin : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ k : R², ‖C₂ (A k)‖ < t*r →
      h+k ∈ Ioo 0 s ×ˢ Ioo 0 s ∧ ENNReal.ofReal (r*j/(π*t^2)) ≤ f t (h+k) := by
    refine ellipse_eventually A (by rw [hd]; exact neg_ne_zero.mpr hj.ne') r hr' _ ?_
    intro l hl k v hk hv hlt
    have hp : ∀ᶠ t in l.toFilter, 0 < t := hl self_mem_nhdsWithin
    have hs := support_limit g a b he j hsq hp hk hv hlt
    have hh : Tendsto (fun t ↦ h + k t) l (𝓝 h) := by simpa using tendsto_const_nhds.add hk
    have hu : Tendsto (fun t ↦ Φ (k t).1 a) l (𝓝 a) := by
      simpa [Function.comp_def] using
        ((Φ).continuous continuous_fst continuous_snd).continuousAt.tendsto.comp
          (hk.fst_nhds.prodMk_nhds (tendsto_const_nhds (x := a)))
    have hw : Tendsto (fun t ↦ Φ (k t).2 b) l (𝓝 b) := by
      simpa [Function.comp_def] using
        ((Φ).continuous continuous_fst continuous_snd).continuousAt.tendsto.comp
          (hk.snd_nhds.prodMk_nhds (tendsto_const_nhds (x := b)))
    have hc := transport_limit g T hρ hT hu hw he
    have ht := ((tendsto_const_nhds (x := (1 : ℝ))).sub (hc.pow 2)).sqrt
    have hb : r*j < j := mul_lt_of_lt_one_left hj hr'
    filter_upwards [hh.eventually ((isOpen_Ioo.prod isOpen_Ioo).mem_nhds hm),
      hs, ht.eventually (lt_mem_nhds hb), hp] with t hmem hdist hsin ht'
    refine ⟨hmem, ENNReal.ofReal_le_ofReal ?_⟩
    simp only [Prod.fst_add,Prod.snd_add,add_comm h.1,add_comm h.2,Flow.map_add]
    rw [ite_eq_left hdist, one_div, inv_mul_eq_div]
    exact div_le_div_of_nonneg_right hsin.le (by positivity)
  filter_upwards [hmin, self_mem_nhdsWithin] with t hmin' ht
  exact integrate_ellipse hj ht hr A h hd (f t) hmin'

end

open Real Classical
open scoped ENNReal

/-- The normalized ball integrals dominate the interior crossing indicator in the limit. -/
theorem crossingJacobian
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (_χ : surfaceEuler B M < 0) (_hg : NoConjugatePoints g)
    (s : ℝ) (T : M → UnitSphere g → UnitSphere g) (z w : UnitSphere g) :
    let dot (z w : UnitSphere g) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : UnitSphere g) := √(1 - dot z w ^ 2)
    let Short (s : ℝ) := 0 < s ∧ ∃ r : ℝ, r > 3 * s ∧
      ∀ z w : UnitSphere g, baseProjection g z = baseProjection g w →
      ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r →
        baseProjection g (geodesicFlow g a z) = baseProjection g (geodesicFlow g b w) →
          z = w ∧ a = b
    let hits (s : ℝ) (z w : UnitSphere g) := {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
      baseProjection g (geodesicFlow g t.1 z) = baseProjection g (geodesicFlow g t.2 w) ∧
        0 < sine (geodesicFlow g t.1 z) (geodesicFlow g t.2 w)}
    let d (x y : M) := sInf {t : ℝ | 0 ≤ t ∧ ∃ z : UnitSphere g,
      baseProjection g z = x ∧ baseProjection g (geodesicFlow g t z) = y}
    let Transport (T : M → UnitSphere g → UnitSphere g) :=
      Measurable (Function.uncurry T) ∧ ∃ r : ℝ, r > (0 : ℝ) ∧
        ∀ w : UnitSphere g, ∀ x : M, d (baseProjection g w) x < r →
        (baseProjection g w = x → T x w = w) ∧ (baseProjection g w ≠ x →
          ∃ (z : UnitSphere g) (v : ℝ → UnitSphere g), baseProjection g z = baseProjection g w ∧
            baseProjection g (geodesicFlow g (d (baseProjection g w) x) z) = x ∧
            v 0 = w ∧ v (d (baseProjection g w) x) = T x w ∧ Continuous v ∧
            ∀ t : ℝ, baseProjection g (v t) = baseProjection g (geodesicFlow g t z) ∧
              dot (v t) (geodesicFlow g t z) = dot w z)

    let ball (ε : ℝ) (x y : M) := if d x y < ε then 1 / (π * ε ^ 2) else 0
    let kernel (T : M → UnitSphere g → UnitSphere g) (ε : ℝ) (z w : UnitSphere g) :=
      ball ε (baseProjection g z) (baseProjection g w) * sine z (T (baseProjection g z) w)
    Short s → Transport T →
      (if (hits s z w).Nonempty then 1 else 0 : ℝ≥0∞) ≤
        liminf (fun ε ↦ ∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s,
          ENNReal.ofReal (kernel T ε (geodesicFlow g a z) (geodesicFlow g b w))) (𝓝[>] 0) := by
  intro dot sine Short hits d Transport ball kernel _ hT
  split
  · rename_i hc
    obtain ⟨h,hm,he,hj⟩ := hc
    obtain ⟨_,ρ,hρ,hT'⟩ := hT
    refine (le_liminf_iff' ..).mpr fun y hy ↦ ?_
    have ht : Tendsto (fun r : ℝ ↦ ENNReal.ofReal (r^3)) (𝓝[<] 1) (𝓝 1) := by
      simpa using ENNReal.tendsto_ofReal
        ((tendsto_id.mono_left (nhdsWithin_le_nhds : 𝓝[<] (1 : ℝ) ≤ 𝓝 1)).pow 3)
    obtain ⟨r,hyr,hr,hr'⟩ := ((ht.eventually (lt_mem_nhds hy)).and
      (((lt_mem_nhds zero_lt_one : ∀ᶠ r : ℝ in 𝓝 1, 0 < r).filter_mono
        nhdsWithin_le_nhds).and self_mem_nhdsWithin)).exists
    exact (at_crossing g T hρ hT' s z w h hm he hj r hr hr').mono
      fun _ hbound ↦ hyr.le.trans hbound
  · exact zero_le

end GrassmannianYangyang.Provider
