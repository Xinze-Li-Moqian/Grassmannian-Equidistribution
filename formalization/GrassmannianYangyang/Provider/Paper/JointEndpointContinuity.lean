module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.DiskGeometry
import GrassmannianYangyang.Frozen.Paper.UniformHyperbolicTracking
import GrassmannianYangyang.Library.Measures.RadialFlow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.MetricSpace.Sequences
import TauCeti.AlgebraicTopology.UniversalCover.Covering
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Topology

/-!
# Joint endpoint continuity (`GE-S4-end`)

Provider for `GrassmannianYangyang.jointEndpointContinuity`: lifts the jointly continuous
radial geodesic flow along the universal covering via `IsCoveringMap.liftHomotopy`, proves
first countability of the smooth metric space via `chartCkTopology_eq_induced`, and proves
sequential continuity of ordered ideal endpoints using `GE-S4-track` and `GE-S4-diskGeometry`.
-/

@[expose] public noncomputable section

open Bundle Classical ContinuousMap Filter Module Set TauCeti Topology TopologicalSpace
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology unitInterval
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

section LiftingAndTopology

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

omit [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] in
private theorem liftRealPathFamily {A X Y : Type*} [TopologicalSpace A]
    [TopologicalSpace X] [TopologicalSpace Y]
    (p : C(Y, X)) (hp : IsCoveringMap p) (F : C(ℝ × A, X)) (f : C(A, Y))
    (h₀ : ∀ a : A, F (0, a) = p (f a)) :
    ∃ L : C(ℝ × A, Y), (∀ a : A, L (0, a) = f a) ∧
      ∀ (t : ℝ) (a : A), p (L (t, a)) = F (t, a) := by
  let H : C(I × (ℝ × A), X) :=
    ⟨fun q ↦ F ((q.1 : ℝ) * q.2.1, q.2.2), by fun_prop⟩
  let f₀ : C(ℝ × A, Y) := f.comp .snd
  have hH : ∀ q : ℝ × A, H (0, q) = p (f₀ q) := fun q ↦ by
    simpa [H, f₀] using h₀ q.2
  let lift := hp.liftHomotopy H f₀ hH
  let L : C(ℝ × A, Y) :=
    lift.comp ((ContinuousMap.const (ℝ × A) (1 : I)).prodMk (ContinuousMap.id _))
  have hproj (s : I) (t : ℝ) (a : A) : p (lift (s, t, a)) = F ((s : ℝ) * t, a) :=
    congr_fun (hp.liftHomotopy_lifts H f₀ hH) (s, t, a)
  refine ⟨L, ?_, ?_⟩
  · intro a
    have hcomp : p ∘ (fun _ : I ↦ f a) = p ∘ (fun s : I ↦ lift (s, 0, a)) := by
      funext s
      simpa [h₀] using (hproj s 0 a).symm
    have ha : (fun _ : I ↦ f a) = fun s : I ↦ lift (s, 0, a) :=
      hp.eq_of_comp_eq continuous_const (by fun_prop) hcomp 0
        (hp.liftHomotopy_zero H f₀ hH (0, a)).symm
    exact (congr_fun ha 1).symm
  · intro t a
    simpa [L, lift] using hproj 1 t a

omit [T2Space M] in
private theorem firstCountableMetrics : FirstCountableTopology (SmoothMetric B M) := by
  have hcover : (univ : Set M) ⊆ ⋃ x : M, (chartAt B x).source := fun x _ ↦
    mem_iUnion.mpr ⟨x, mem_chart_source B x⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : M ↦ (chartAt B x).source)
    (fun x ↦ (chartAt B x).open_source) hcover
  have hS : ∀ y : M, ∃ x ∈ (↑s : Set M), y ∈ (chartAt B x).source := fun y ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hs (mem_univ y))
    obtain ⟨his, hy⟩ := mem_iUnion.mp hi
    exact ⟨i, Finset.mem_coe.mpr his, hy⟩
  let _ : NormedAddCommGroup (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let Target (x : (↑s : Set M)) (m : {m : ℕ // (m : ℕ∞) ≤ ⊤}) :=
    C((extChartAt 𝓘(ℝ, B) (x : M)).target, B [×m.val]→L[ℝ] (B →L[ℝ] B →L[ℝ] ℝ))
  let _ (m : ℕ) : NormedAddCommGroup (B [×m]→L[ℝ] (B →L[ℝ] B →L[ℝ] ℝ)) :=
    ContinuousMultilinearMap.normedAddCommGroup
  let chartUniform (x : (↑s : Set M)) (m : {m : ℕ // (m : ℕ∞) ≤ ⊤}) :
      UniformSpace (Target x m) := ContinuousMap.compactConvergenceUniformSpace
  let chartTopology (x : (↑s : Set M)) (m : {m : ℕ // (m : ℕ∞) ≤ ⊤}) :
      TopologicalSpace (Target x m) := ContinuousMap.compactOpen
  let _ : ∀ x m, TopologicalSpace (Target x m) := chartTopology
  let _ : ∀ x m, FirstCountableTopology (Target x m) := fun x m ↦ by
    let _ := chartUniform x m
    exact UniformSpace.firstCountableTopology _
  let gMap (g : SmoothMetric B M) (x : (↑s : Set M)) (m : {m : ℕ // (m : ℕ∞) ≤ ⊤}) :
      Target x m := g.chartMetricDerivative (x : M) m
  have hind : IsInducing gMap :=
    ⟨ContMDiffRiemannianMetric.chartCkTopology_eq_induced ⊤ hS⟩
  exact hind.firstCountableTopology

private theorem continuousBaseFlow (r : SmoothMetric B M) :
    Continuous (fun p : SmoothMetric B M × ℝ × UnitSphere r ↦
      baseProjection p.1 (geodesicFlow p.1 p.2.1 (radial r p.1 p.2.2))) :=
  Library.Measures.continuous_geodesic_from_reference r ⊤ le_top

end LiftingAndTopology

section DiskStability

private abbrev JDisk : Set ℂ := Metric.ball (0 : ℂ) 1
private abbrev JCircle : Set ℂ := Metric.sphere (0 : ℂ) 1
private abbrev JRay : Set ℝ := Ici (0 : ℝ)

private abbrev jDist (x y : JDisk) : ℝ :=
  2 * Real.arsinh (‖x.val - y.val‖ / Real.sqrt ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2)))

private abbrev jBack (a : JDisk) (z : ℂ) : ℂ :=
  (z + a.val) / (1 + star a.val * z)

private theorem jDeficit (x : JDisk) : 0 < 1 - ‖x.val‖ ^ 2 := by
  have hx : ‖x.val‖ < 1 := by simpa only [Metric.mem_ball, dist_zero_right] using x.property
  nlinarith [norm_nonneg x.val]

private theorem continuousJDist : Continuous (fun p : JDisk × JDisk ↦ jDist p.1 p.2) := by
  unfold jDist
  have ha := continuous_subtypeVal.comp
    (continuous_fst : Continuous (Prod.fst : JDisk × JDisk → JDisk))
  have hb := continuous_subtypeVal.comp
    (continuous_snd : Continuous (Prod.snd : JDisk × JDisk → JDisk))
  exact continuous_const.mul (((ha.sub hb).norm.div
    (Real.continuous_sqrt.comp (((continuous_const.sub (ha.norm.pow 2)).mul
      (continuous_const.sub (hb.norm.pow 2))))))
      (fun p ↦ (Real.sqrt_pos.2 (mul_pos (jDeficit p.1) (jDeficit p.2))).ne')).arsinh

private theorem continuousJBack : Continuous (fun p : JDisk × JCircle ↦ jBack p.1 p.2.val) := by
  unfold jBack
  have ha := continuous_subtypeVal.comp
    (continuous_fst : Continuous (Prod.fst : JDisk × JCircle → JDisk))
  have hu := continuous_subtypeVal.comp
    (continuous_snd : Continuous (Prod.snd : JDisk × JCircle → JCircle))
  refine (hu.add ha).div (continuous_const.add ((continuous_star.comp ha).mul hu)) fun p ↦ ?_
  have ha_lt : ‖p.1.val‖ < 1 := by simpa only [Metric.mem_ball, dist_zero_right] using p.1.property
  have hu_eq : ‖p.2.val‖ = 1 := by simp
  intro h0
  have h1 : star p.1.val * p.2.val = -1 := eq_neg_of_add_eq_zero_right h0
  have hn := congrArg norm h1
  rw [norm_mul, norm_star, hu_eq, mul_one, norm_neg, norm_one] at hn
  linarith

private theorem separation_bound (x y : JDisk) {D : ℝ} (h : jDist x y ≤ D) :
    dist x.val y.val ≤ Real.sinh (D / 2) * Real.sqrt (1 - ‖y.val‖ ^ 2) := by
  unfold jDist at h
  rw [dist_eq_norm]
  have hs := Real.sinh_le_sinh.mpr (show Real.arsinh
    (‖x.val - y.val‖ / Real.sqrt ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))) ≤ D / 2 by linarith)
  rw [Real.sinh_arsinh] at hs
  have hp := Real.sqrt_pos.mpr (mul_pos (jDeficit x) (jDeficit y))
  refine ((div_le_iff₀ hp).mp hs).trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt ?_)
    ((div_nonneg (norm_nonneg _) hp.le).trans hs))
  exact mul_le_of_le_one_left (jDeficit y).le (sub_le_self _ (sq_nonneg _))

private theorem ideal_limit_of_bounded_distance {α : Type*} {F : Filter α} {x y : α → JDisk}
    {D : ℝ} {b : JCircle} (h : ∀ᶠ n in F, jDist (x n) (y n) ≤ D)
    (hy : Tendsto (fun n ↦ (y n).val) F (𝓝 b.val)) :
    Tendsto (fun n ↦ (x n).val) F (𝓝 b.val) := by
  have hb : ‖b.val‖ = 1 := by simp
  have hbound := ((tendsto_const_nhds (x := Real.sinh (D / 2))).mul
    ((tendsto_const_nhds (x := (1 : ℝ))).sub (hy.norm.pow 2)).sqrt).add
      (tendsto_iff_dist_tendsto_zero.mp hy)
  simp only [hb, one_pow, sub_self, Real.sqrt_zero, mul_zero, zero_add] at hbound
  apply tendsto_iff_dist_tendsto_zero.mpr
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hbound
    (Eventually.of_forall fun _ ↦ dist_nonneg) ?_
  filter_upwards [h] with n hn
  exact (dist_triangle _ (y n).val _).trans (add_le_add_left (separation_bound _ _ hn) _)

private theorem matched_limit (line : C(JDisk × JCircle × ℝ, JDisk))
    {x : ℕ → JDisk} {xLimit : JDisk} {a : ℕ → JDisk} {aLimit : JDisk}
    {u : ℕ → JCircle} {uLimit : JCircle} {D T : ℝ}
    (hx : Tendsto x atTop (𝓝 xLimit)) (ha : Tendsto a atTop (𝓝 aLimit))
    (hu : Tendsto u atTop (𝓝 uLimit))
    (h : ∀ n, ∃ t ∈ Icc (0 : ℝ) T, jDist (x n) (line (a n, u n, t)) ≤ D) :
    ∃ t : JRay, jDist xLimit (line (aLimit, uLimit, t.val)) ≤ D := by
  choose t ht hd using h
  obtain ⟨s, hs, φ, hφ, hconv⟩ := isCompact_Icc.tendsto_subseq ht
  have hTop := hφ.tendsto_atTop
  have hline : Tendsto (fun n ↦ line (a (φ n), u (φ n), t (φ n))) atTop
      (𝓝 (line (aLimit, uLimit, s))) :=
    line.continuous.continuousAt.tendsto.comp
      ((ha.comp hTop).prodMk_nhds ((hu.comp hTop).prodMk_nhds hconv))
  refine ⟨⟨s, hs.1⟩, le_of_tendsto (continuousJDist.continuousAt.tendsto.comp
    ((hx.comp hTop).prodMk_nhds hline)) (Eventually.of_forall fun n ↦ hd (φ n))⟩

private theorem matched_path_end
    (line : C(JDisk × JCircle × ℝ, JDisk)) {c : ℝ → JDisk} {u b : JCircle} {ε K D : ℝ}
    (hK : 0 < K) (hε : ε = 1 ∨ ε = -1)
    (hlower : ∀ s : ℝ, |s| / K ≤ jDist (c s) (c 0))
    (htriangle : ∀ x y z : JDisk, jDist x z ≤ jDist x y + jDist y z)
    (hline : ∀ t : JRay, jDist (line (c 0, u, t.val)) (c 0) = t.val)
    (hend : Tendsto (fun t : ℝ ↦ (line (c 0, u, t)).val) atTop (𝓝 b.val))
    (hmatch : ∀ s : JRay, ∃ t : JRay, jDist (c (ε * s.val)) (line (c 0, u, t.val)) ≤ D) :
    Tendsto (fun s : JRay ↦ (c (ε * s.val)).val) atTop (𝓝 b.val) := by
  choose t ht using hmatch
  have htTop : Tendsto t atTop atTop := by
    refine tendsto_atTop.2 fun r ↦ ?_
    have hval : Tendsto (fun s : JRay ↦ s.val) atTop atTop := le_of_eq (map_val_Ici_atTop (0 : ℝ))
    filter_upwards [hval.eventually_ge_atTop (K * (D + r.val))] with s hs
    have hs' : |ε * s.val| = s.val := by
      rcases hε with rfl | rfl
      · simp only [one_mul, abs_of_nonneg (show 0 ≤ s.val from s.property)]
      · simp only [neg_one_mul, abs_neg, abs_of_nonneg (show 0 ≤ s.val from s.property)]
    have hl := hlower (ε * s.val)
    rw [hs'] at hl
    have htr := htriangle (c (ε * s.val)) (line (c 0, u, (t s).val)) (c 0)
    rw [hline (t s)] at htr
    have hle : D + r.val ≤ s.val / K := (le_div_iff₀ hK).2 (by linarith)
    change r.val ≤ (t s).val
    linarith [ht s]
  apply ideal_limit_of_bounded_distance (Eventually.of_forall ht)
  exact ((tendsto_comp_val_Ici_atTop (a := (0 : ℝ))).mpr hend).comp htTop

private theorem tendsto_circle_of_subseq {f : ℕ → JCircle} {b₀ : JCircle}
    (hsub : ∀ (φ : ℕ → ℕ) (b : JCircle), StrictMono φ →
      Tendsto (f ∘ φ) atTop (𝓝 b) → b = b₀) :
    Tendsto f atTop (𝓝 b₀) := by
  by_contra hnot
  rw [Metric.tendsto_atTop] at hnot
  push Not at hnot
  obtain ⟨ε, hε, hfreq⟩ := hnot
  have hex : ∀ k : ℕ, ∃ n ≥ k, ε ≤ dist (f n) b₀ := hfreq
  let φ : ℕ → ℕ := Nat.rec (hex 0).choose fun _ prev ↦ (hex (prev + 1)).choose
  have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
    Nat.lt_of_succ_le (hex (φ k + 1)).choose_spec.1
  have hφ_dist : ∀ k : ℕ, ε ≤ dist (f (φ k)) b₀ := fun k ↦ by
    cases k with
    | zero => exact (hex 0).choose_spec.2
    | succ k => exact (hex (φ k + 1)).choose_spec.2
  have hcomp : IsCompact (univ : Set JCircle) := by
    rw [← isCompact_iff_isCompact_univ]; exact isCompact_sphere (0 : ℂ) 1
  obtain ⟨b, _, ψ, hψ_mono, hψ_conv⟩ := hcomp.tendsto_subseq (fun k ↦ mem_univ (f (φ k)))
  have hbeq : b = b₀ := hsub (φ ∘ ψ) b (hφ_mono.comp hψ_mono) hψ_conv
  subst hbeq
  have hzero : Tendsto (fun k ↦ dist (f (φ (ψ k))) b) atTop (𝓝 0) :=
    tendsto_iff_dist_tendsto_zero.mp hψ_conv
  have hle : ε ≤ 0 := ge_of_tendsto hzero (Eventually.of_forall fun k ↦ hφ_dist (ψ k))
  linarith

private theorem endpoint_subseq_eq
    (line : C(JDisk × JCircle × ℝ, JDisk))
    (hline0 : ∀ (a : JDisk) (u : JCircle), line (a, u, 0) = a ∧
      (∀ s t : ℝ, jDist (line (a, u, s)) (line (a, u, t)) = |t - s|) ∧
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atTop (𝓝 (jBack a u.val)))
    (hray : ∀ (a : JDisk) (c : C(JRay, JDisk)), c ⟨0, le_rfl⟩ = a →
      (∀ s t : JRay, jDist (c s) (c t) = |t.val - s.val|) →
      ∃ u : JCircle, ∀ t : JRay, c t = line (a, u, t.val))
    (htri : ∀ x y z : JDisk, jDist x z ≤ jDist x y + jDist y z)
    (hsymm : ∀ x y : JDisk, jDist x y = jDist y x)
    {cSeq : ℕ → C(ℝ, JDisk)} {c₀ : C(ℝ, JDisk)}
    (hc_conv : ∀ t : ℝ, Tendsto (fun n ↦ cSeq n t) atTop (𝓝 (c₀ t)))
    {scale D ε : ℝ} (hscale : 1 ≤ scale) (hε : ε = 1 ∨ ε = -1)
    (hc0_lower : ∀ s : ℝ, |s| / scale ≤ jDist (c₀ s) (c₀ 0))
    (hupper : ∀ (n : ℕ) (s : ℝ), jDist (cSeq n s) (cSeq n 0) ≤ scale * |s|)
    {bSeq : ℕ → JCircle} {b₀ bLim : JCircle}
    (hb_conv : Tendsto bSeq atTop (𝓝 bLim))
    (hc0_end : Tendsto (fun s : JRay ↦ (c₀ (ε * s.val)).val) atTop (𝓝 b₀.val))
    (htrack : ∀ n : ℕ, ∃ l : C(JRay, JDisk), l ⟨0, le_rfl⟩ = cSeq n 0 ∧
      (∀ s t : JRay, jDist (l s) (l t) = |t.val - s.val|) ∧
      Tendsto (fun t : JRay ↦ (l t).val) atTop (𝓝 (bSeq n).val) ∧
      ∀ s : JRay, ∃ t : JRay, jDist (cSeq n (ε * s.val)) (l t) ≤ D) :
    bLim = b₀ := by
  choose l hl0 hldist hlend hlmatch using htrack
  have hu_ex : ∀ n : ℕ, ∃ u : JCircle, ∀ t : JRay, l n t = line (cSeq n 0, u, t.val) := fun n ↦
    hray (cSeq n 0) (l n) (hl0 n) (hldist n)
  choose u hu using hu_ex
  have hback_eq : ∀ n : ℕ, jBack (cSeq n 0) (u n).val = (bSeq n).val := fun n ↦ by
    have h1 : Tendsto (fun t : JRay ↦ (l n t).val) atTop (𝓝 (jBack (cSeq n 0) (u n).val)) := by
      have h := (tendsto_comp_val_Ici_atTop (a := (0 : ℝ))).mpr (hline0 (cSeq n 0) (u n)).2.2
      exact h.congr fun t ↦ congrArg Subtype.val (hu n t).symm
    exact tendsto_nhds_unique h1 (hlend n)
  have hcomp : IsCompact (univ : Set JCircle) := by
    rw [← isCompact_iff_isCompact_univ]; exact isCompact_sphere (0 : ℂ) 1
  obtain ⟨uLim, _, ψ, hψ_mono, hψ_conv⟩ := hcomp.tendsto_subseq (fun n ↦ mem_univ (u n))
  have hψTop := hψ_mono.tendsto_atTop
  have hback_lim : jBack (c₀ 0) uLim.val = bLim.val := by
    have h1 : Tendsto (fun n ↦ jBack (cSeq (ψ n) 0) (u (ψ n)).val) atTop
        (𝓝 (jBack (c₀ 0) uLim.val)) :=
      continuousJBack.continuousAt.tendsto.comp (((hc_conv 0).comp hψTop).prodMk_nhds hψ_conv)
    have h2 : Tendsto (fun n ↦ jBack (cSeq (ψ n) 0) (u (ψ n)).val) atTop (𝓝 bLim.val) := by
      have hb' := (continuous_subtypeVal.continuousAt.tendsto.comp hb_conv).comp hψTop
      exact hb'.congr fun n ↦ (hback_eq (ψ n)).symm
    exact tendsto_nhds_unique h1 h2
  have hmatch_lim : ∀ s : JRay, ∃ t : JRay, jDist (c₀ (ε * s.val)) (line (c₀ 0, uLim, t.val)) ≤ D :=
    fun s ↦ matched_limit line ((hc_conv (ε * s.val)).comp hψTop) ((hc_conv 0).comp hψTop) hψ_conv
      (T := D + scale * s.val) fun n ↦ by
        obtain ⟨t, ht⟩ := hlmatch (ψ n) s
        rw [hu (ψ n) t] at ht
        have ht_le : t.val ≤ D + scale * s.val := by
          have hd0 : jDist (line (cSeq (ψ n) 0, u (ψ n), t.val)) (cSeq (ψ n) 0) = t.val := by
            calc jDist (line (cSeq (ψ n) 0, u (ψ n), t.val)) (cSeq (ψ n) 0)
                = jDist (line (cSeq (ψ n) 0, u (ψ n), t.val))
                    (line (cSeq (ψ n) 0, u (ψ n), 0)) := by
                  rw [(hline0 (cSeq (ψ n) 0) (u (ψ n))).1]
              _ = |0 - t.val| := (hline0 (cSeq (ψ n) 0) (u (ψ n))).2.1 t.val 0
              _ = t.val := by rw [zero_sub, abs_neg, abs_of_nonneg t.property]
          have h1 := htri (line (cSeq (ψ n) 0, u (ψ n), t.val)) (cSeq (ψ n) (ε * s.val))
            (cSeq (ψ n) 0)
          rw [hd0, hsymm (line _)] at h1
          have h2 := hupper (ψ n) (ε * s.val)
          have hεs : |ε * s.val| = s.val := by
            rcases hε with rfl | rfl
            · simp [abs_of_nonneg (show 0 ≤ s.val from s.property)]
            · simp [abs_of_nonneg (show 0 ≤ s.val from s.property)]
          rw [hεs] at h2; linarith
        exact ⟨t.val, ⟨t.property, ht_le⟩, ht⟩
  have hc0_bLim : Tendsto (fun s : JRay ↦ (c₀ (ε * s.val)).val) atTop (𝓝 bLim.val) :=
    matched_path_end line (by linarith) hε hc0_lower htri
      (fun t ↦ by
        calc jDist (line (c₀ 0, uLim, t.val)) (c₀ 0)
            = jDist (line (c₀ 0, uLim, t.val)) (line (c₀ 0, uLim, 0)) := by
              rw [(hline0 (c₀ 0) uLim).1]
          _ = |0 - t.val| := (hline0 (c₀ 0) uLim).2.1 t.val 0
          _ = t.val := by rw [zero_sub, abs_neg, abs_of_nonneg t.property])
      (by rw [← hback_lim]; exact (hline0 (c₀ 0) uLim).2.2) hmatch_lim
  exact Subtype.ext (tendsto_nhds_unique hc0_bLim hc0_end)

end DiskStability

section MainTheorem

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

private theorem endpointSeqContinuous
    (x₀ : M) (h₀ r : SmoothMetric B M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h₀.universalCover x₀).toRiemannianMetric⟩
    ∀ (e : UniversalCover x₀ ≃ₜ JDisk),
      (∀ x y : UniversalCover x₀,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (jDist (e x) (e y))) →
      let initial : Type (max u v) :=
        {z : SmoothMetric B M × (JDisk × UnitSphere r) //
          NoConjugatePoints z.1 ∧ UniversalCover.proj (e.symm z.2.1) = baseProjection r z.2.2}
      let orderedEnds : Type := {ab : JCircle × JCircle // ab.1 ≠ ab.2}
      ∀ (L : C(ℝ × initial, JDisk)),
        (∀ (t : ℝ) (z : initial), UniversalCover.proj (e.symm (L (t, z))) =
          baseProjection z.val.1 (geodesicFlow z.val.1 t (radial r z.val.1 z.val.2.2))) →
        ∀ (endFun : initial → orderedEnds),
          (∀ z : initial, Tendsto (fun t ↦ (L (t, z)).val) atBot (𝓝 (endFun z).val.1.val)) →
          (∀ z : initial, Tendsto (fun t ↦ (L (t, z)).val) atTop (𝓝 (endFun z).val.2.val)) →
          Continuous endFun := by
  dsimp only
  intro e he L hLproj endFun hEndBot hEndTop
  let initial : Type (max u v) :=
    {z : SmoothMetric B M × (JDisk × UnitSphere r) //
      NoConjugatePoints z.1 ∧ UniversalCover.proj (e.symm z.2.1) = baseProjection r z.2.2}
  let cOf : initial → C(ℝ, JDisk) := fun z ↦
    ⟨fun t ↦ L (t, z), L.continuous.comp (continuous_id.prodMk continuous_const)⟩
  obtain ⟨⟨μ, _, _, hμd⟩, _, line, _, hline0, _, hray⟩ := GrassmannianYangyang.diskGeometry
  have hμd' : ∀ x y : JDisk, μ.toDist.dist x y = jDist x y := hμd
  have htri : ∀ x y z : JDisk, jDist x z ≤ jDist x y + jDist y z := fun x y z ↦ by
    rw [← hμd', ← hμd', ← hμd']; exact @dist_triangle JDisk μ.toPseudoMetricSpace x y z
  have hsymm : ∀ x y : JDisk, jDist x y = jDist y x := fun x y ↦ by
    rw [← hμd', ← hμd']; exact @dist_comm JDisk μ.toPseudoMetricSpace x y
  have _ : FirstCountableTopology (SmoothMetric B M) := firstCountableMetrics
  have _ : FirstCountableTopology (SmoothMetric B M × (JDisk × UnitSphere r)) := inferInstance
  have _ : FirstCountableTopology initial :=
    (Topology.IsInducing.mk (f := (Subtype.val : initial → _)) rfl).firstCountableTopology
  refine SeqContinuous.continuous fun zSeq z₀ hzSeq ↦ ?_
  have hgSeq : Tendsto (fun n ↦ (zSeq n).val.1) atTop (𝓝 z₀.val.1) :=
    (continuous_fst.comp continuous_subtypeVal).continuousAt.tendsto.comp hzSeq
  obtain ⟨scale, δ, hscale, _, _, htr⟩ := GrassmannianYangyang.uniformHyperbolicTracking x₀ h₀
    z₀.val.1 (fun n ↦ (zSeq n).val.1) z₀.property.1 (fun n ↦ (zSeq n).property.1) hgSeq e he
  have h0 := htr z₀.val.1 (mem_insert _ _) (radial r z₀.val.1 z₀.val.2.2) (cOf z₀)
    (fun t ↦ hLproj t z₀)
  have hconv_t : ∀ t : ℝ, Tendsto (fun n ↦ cOf (zSeq n) t) atTop (𝓝 (cOf z₀ t)) := fun t ↦
    L.continuous.continuousAt.tendsto.comp (tendsto_const_nhds.prodMk_nhds hzSeq)
  have hdir : ∀ ε : ℝ, ε = 1 ∨ ε = -1 →
      Tendsto (fun n ↦ if ε = 1 then (endFun (zSeq n)).val.2 else (endFun (zSeq n)).val.1)
        atTop (𝓝 (if ε = 1 then (endFun z₀).val.2 else (endFun z₀).val.1)) := fun ε hε ↦ by
    refine tendsto_circle_of_subseq fun φ bLim hφ hφb ↦ ?_
    have hφTop := hφ.tendsto_atTop
    have hc0_end : Tendsto (fun s : JRay ↦ (cOf z₀ (ε * s.val)).val) atTop
        (𝓝 (if ε = 1 then (endFun z₀).val.2 else (endFun z₀).val.1).val) := by
      rcases hε with rfl | rfl
      · simp only [one_mul, ↓reduceIte]
        exact (tendsto_comp_val_Ici_atTop (a := (0 : ℝ))).mpr (hEndTop z₀)
      · simp only [neg_one_mul, show (-1 : ℝ) ≠ 1 by norm_num, ↓reduceIte]
        exact (hEndBot z₀).comp (tendsto_neg_atTop_atBot.comp (le_of_eq (map_val_Ici_atTop 0)))
    exact endpoint_subseq_eq line
      (fun a u ↦ ⟨(hline0 a u).1, (hline0 a u).2.1, (hline0 a u).2.2.2.2.2⟩)
      (fun a c hc0 hcd ↦ let ⟨u, hu, _⟩ := (hray a c hc0 hcd).1; ⟨u, hu⟩)
      htri hsymm (fun t ↦ (hconv_t t).comp hφTop) hscale hε
      (fun s ↦ by simpa [sub_zero, abs_neg] using (h0.1 s 0).1)
      (fun n s ↦ by
        have hn := htr (zSeq (φ n)).val.1 (mem_insert_of_mem _ ⟨φ n, rfl⟩)
          (radial r (zSeq (φ n)).val.1 (zSeq (φ n)).val.2.2) (cOf (zSeq (φ n)))
          (fun t ↦ hLproj t (zSeq (φ n)))
        simpa [sub_zero, abs_neg] using (hn.1 s 0).2)
      hφb hc0_end fun n ↦ by
        have hn := htr (zSeq (φ n)).val.1 (mem_insert_of_mem _ ⟨φ n, rfl⟩)
          (radial r (zSeq (φ n)).val.1 (zSeq (φ n)).val.2.2) (cOf (zSeq (φ n)))
          (fun t ↦ hLproj t (zSeq (φ n)))
        obtain ⟨a, b, _, hbot, htop, _, hrayn⟩ := hn.2
        have ha_eq : a.val = (endFun (zSeq (φ n))).val.1.val :=
          tendsto_nhds_unique hbot (hEndBot (zSeq (φ n)))
        have hb_eq : b.val = (endFun (zSeq (φ n))).val.2.val :=
          tendsto_nhds_unique htop (hEndTop (zSeq (φ n)))
        obtain ⟨l, hl0, hld, hle, hlm, _⟩ := hrayn ε hε
        refine ⟨l, hl0, hld, ?_, hlm⟩
        have hte : (if ε = 1 then b.val else a.val) =
            (if ε = 1 then (endFun (zSeq (φ n))).val.2 else (endFun (zSeq (φ n))).val.1).val := by
          rcases hε with rfl | rfl
          · simp [hb_eq]
          · simp [ha_eq, show (-1 : ℝ) ≠ 1 by norm_num]
        dsimp only [Function.comp_apply]; rw [← hte]; exact hle
  have h1 : Tendsto (fun n ↦ (endFun (zSeq n)).val.1) atTop (𝓝 (endFun z₀).val.1) := by
    simpa [show (-1 : ℝ) ≠ 1 by norm_num] using hdir (-1) (Or.inr rfl)
  have h2 : Tendsto (fun n ↦ (endFun (zSeq n)).val.2) atTop (𝓝 (endFun z₀).val.2) := by
    simpa using hdir 1 (Or.inl rfl)
  exact tendsto_subtype_rng.mpr (h1.prodMk_nhds h2)

/-- Ordered ideal endpoints are jointly continuous in the no-conjugate-points metric
and the initial lifted unit vector, with the latter identified radially (`GE-S4-end`). -/
theorem jointEndpointContinuity
    (x₀ : M) (h₀ r : SmoothMetric B M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h₀.universalCover x₀).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    ∀ e : UniversalCover x₀ ≃ₜ disk,
      (∀ x y : UniversalCover x₀,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      let p : disk → M := fun z ↦ UniversalCover.proj (e.symm z)
      let initial : Type (max u v) :=
        {z : SmoothMetric B M × (disk × UnitSphere r) //
          NoConjugatePoints z.1 ∧ p z.2.1 = baseProjection r z.2.2}
      let orderedEnds : Type := {ab : circle × circle // ab.1 ≠ ab.2}
      ∃ endpoint : C(initial, orderedEnds), ∀ z : initial,
        ∃ c : C(ℝ, disk), c 0 = z.val.2.1 ∧
          (∀ t : ℝ, p (c t) =
            baseProjection z.val.1 (geodesicFlow z.val.1 t (radial r z.val.1 z.val.2.2))) ∧
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 (endpoint z).val.1.val) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 (endpoint z).val.2.val) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h₀.universalCover x₀).toRiemannianMetric⟩
  intro disk circle e he p initial orderedEnds
  have hcov : IsCoveringMap (UniversalCover.proj (x₀ := x₀)) := UniversalCover.isCoveringMap x₀
  obtain ⟨L, hL0, hLproj⟩ : ∃ L : C(ℝ × initial, disk),
      (∀ z : initial, L (0, z) = z.val.2.1) ∧
      ∀ (t : ℝ) (z : initial), p (L (t, z)) =
        baseProjection z.val.1 (geodesicFlow z.val.1 t (radial r z.val.1 z.val.2.2)) := by
    have h1 : Continuous (fun q : ℝ × initial ↦ q.2.val.1) :=
      continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)
    have h2 : Continuous (fun q : ℝ × initial ↦ q.2.val.2.2) :=
      continuous_snd.comp (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))
    let F : C(ℝ × initial, M) :=
      ⟨fun q ↦ baseProjection q.2.val.1
          (geodesicFlow q.2.val.1 q.1 (radial r q.2.val.1 q.2.val.2.2)),
        Continuous.comp
          (g := fun p : SmoothMetric B M × ℝ × UnitSphere r ↦
            baseProjection p.1 (geodesicFlow p.1 p.2.1 (radial r p.1 p.2.2)))
          (f := fun q : ℝ × initial ↦ (q.2.val.1, q.1, q.2.val.2.2))
          (continuousBaseFlow r) (h1.prodMk (continuous_fst.prodMk h2))⟩
    let f₀ : C(initial, UniversalCover x₀) :=
      ⟨fun z ↦ e.symm z.val.2.1, e.symm.continuous.comp
        (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal))⟩
    obtain ⟨Lcov, hLcov0, hLcovProj⟩ := liftRealPathFamily
      ⟨UniversalCover.proj (x₀ := x₀), hcov.continuous⟩ hcov F f₀ fun z ↦ by
        change baseProjection z.val.1 (geodesicFlow z.val.1 0 (radial r z.val.1 z.val.2.2)) =
          UniversalCover.proj (e.symm z.val.2.1)
        rw [Flow.map_zero_apply]
        exact (GrassmannianEquidistribution.SmoothMetric.radial_base r z.val.1 z.val.2.2).trans
          z.property.2.symm
    refine ⟨e.toContinuousMap.comp Lcov, fun z ↦ ?_, fun t z ↦ ?_⟩
    · change e (Lcov (0, z)) = z.val.2.1; rw [hLcov0 z]; exact e.apply_symm_apply _
    · change UniversalCover.proj (e.symm (e (Lcov (t, z)))) = _
      rw [e.symm_apply_apply]; exact hLcovProj t z
  let cOf : initial → C(ℝ, disk) := fun z ↦
    ⟨fun t ↦ L (t, z), L.continuous.comp (continuous_id.prodMk continuous_const)⟩
  have hEndEx : ∀ z : initial, ∃ ab : orderedEnds,
      Tendsto (fun t ↦ (cOf z t).val) atBot (𝓝 ab.val.1.val) ∧
      Tendsto (fun t ↦ (cOf z t).val) atTop (𝓝 ab.val.2.val) := fun z ↦ by
    obtain ⟨_, _, _, _, _, htr⟩ := GrassmannianYangyang.uniformHyperbolicTracking x₀ h₀
      z.val.1 (fun _ ↦ z.val.1) z.property.1 (fun _ ↦ z.property.1) tendsto_const_nhds e he
    obtain ⟨_, a, b, hab, hbot, htop, _, _⟩ :=
      htr z.val.1 (mem_insert _ _) (radial r z.val.1 z.val.2.2) (cOf z) (fun t ↦ hLproj t z)
    exact ⟨⟨(a, b), hab⟩, hbot, htop⟩
  choose endFun hEndBot hEndTop using hEndEx
  have hEndCont : Continuous endFun :=
    endpointSeqContinuous x₀ h₀ r e he L hLproj endFun hEndBot hEndTop
  exact ⟨⟨endFun, hEndCont⟩, fun z ↦ ⟨cOf z, hL0 z, fun t ↦ hLproj t z, hEndBot z, hEndTop z⟩⟩

end MainTheorem

end GrassmannianYangyang.Provider
