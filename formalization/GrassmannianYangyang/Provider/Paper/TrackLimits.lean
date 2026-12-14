module

public import GrassmannianYangyang.Frozen.Paper.DiskGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exact tracking by exhaustion of chords

One ultrafilter selects all pointwise limits. Unit speed then gives convergence
at moving times, including those chosen by either matching inequality.
-/

public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianYangyang.Provider

private abbrev U := Ultrafilter.of (atTop : Filter ℕ)

private theorem compactLimit {X : Type*} [TopologicalSpace X] {K : Set X}
    (hK : IsCompact K) (f : ℕ → X) (hf : ∀ᶠ n in U.toFilter, f n ∈ K) :
    ∃ x ∈ K, Tendsto f U.toFilter (𝓝 x) :=
  hK.ultrafilter_le_nhds' (U.map f) hf

private theorem projectTime {J : Set ℝ} (hJ : IsClosed J) (R : ℝ)
    (P : ℕ → ℝ → Prop)
    (h : ∀ᶠ n in U.toFilter, ∃ t ∈ J, |t| ≤ R ∧ P n t) :
    ∃ t ∈ J, ∃ u : ℕ → ℝ, Tendsto u U.toFilter (𝓝 t) ∧
      ∀ᶠ n in U.toFilter, P n (u n) := by
  classical
  let u (n : ℕ) := if hn : ∃ t ∈ J, |t| ≤ R ∧ P n t then hn.choose else 0
  have hu : ∀ᶠ n in U.toFilter, u n ∈ Icc (-R) R ∩ J ∧ P n (u n) := by
    filter_upwards [h] with n hn
    simp only [u, dite_eq_left hn]
    exact ⟨⟨abs_le.mp hn.choose_spec.2.1, hn.choose_spec.1⟩, hn.choose_spec.2.2⟩
  obtain ⟨t, ht, hlim⟩ := compactLimit (isCompact_Icc.inter_right hJ) u (hu.mono fun _ e ↦ e.1)
  exact ⟨t, ht.2, u, hlim, hu.mono fun _ e ↦ e.2⟩

section Metric
variable {X : Type*} [MetricSpace X] {c : ℝ → X} {K D : ℝ}

private def Speed (g : ℝ → X) := ∀ s t : ℝ, dist (g s) (g t) = |t - s|

private def Quasi (c : ℝ → X) (K : ℝ) :=
  ∀ s t : ℝ, |t - s| / K ≤ dist (c s) (c t) ∧ dist (c s) (c t) ≤ K * |t - s|

private def Matches (c g : ℝ → X) (D : ℝ) (A B : Set ℝ) :=
  ∀ s ∈ A, ∃ t ∈ B, dist (c s) (g t) ≤ D

private def Chord (c : ℝ → X) (D a b : ℝ) :=
  ∃ g : ℝ → X, Speed g ∧ g 0 = c a ∧ g (dist (c a) (c b)) = c b ∧
    Matches c g D (Icc a b) (Icc 0 (dist (c a) (c b))) ∧
    Matches g c D (Icc 0 (dist (c a) (c b))) (Icc a b)

private theorem moving {g : ℕ → ℝ → X} {l : ℝ → X}
    (hg : ∀ n, Speed (g n)) (hl : ∀ t, Tendsto (fun n ↦ g n t) U.toFilter (𝓝 (l t)))
    {u : ℕ → ℝ} {t : ℝ} (hu : Tendsto u U.toFilter (𝓝 t)) :
    Tendsto (fun n ↦ g n (u n)) U.toFilter (𝓝 (l t)) := by

  apply tendsto_iff_dist_tendsto_zero.mpr
  have h := (hu.sub_const t).abs.add (tendsto_iff_dist_tendsto_zero.mp (hl t))
  simp only [sub_self, abs_zero, zero_add] at h
  refine squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ ?_) h
  simpa only [hg n (u n) t, abs_sub_comm] using dist_triangle (g n (u n)) (g n t) (l t)

private theorem passMatches [ProperSpace X] (hK : 0 < K) (hc : Quasi c K)
    {J : Set ℝ} (hJ : IsClosed J) (g : ℕ → ℝ → X) (hg : ∀ n, Speed (g n))
    (h0 : ∀ n, dist (c 0) (g n 0) ≤ D)
    (hf : ∀ s ∈ J, ∀ᶠ n in U.toFilter, ∃ t ∈ J, dist (c s) (g n t) ≤ D)
    (hr : ∀ t ∈ J, ∀ᶠ n in U.toFilter, ∃ s ∈ J, dist (g n t) (c s) ≤ D) :
    ∃ l : ℝ → X, Speed l ∧ Matches c l D J J ∧ Matches l c D J J ∧
      ((∀ n, g n 0 = c 0) → l 0 = c 0) := by
  have hlim (t : ℝ) : ∃ x : X, Tendsto (fun n ↦ g n t) U.toFilter (𝓝 x) := by
    obtain ⟨x, _, hx⟩ := compactLimit (isCompact_closedBall (c 0) (D + |t|))
      (fun n ↦ g n t) (Eventually.of_forall fun n ↦ by
        rw [Metric.mem_closedBall, dist_comm]
        apply (dist_triangle _ (g n 0) _).trans
        simpa only [hg n 0 t, sub_zero] using add_le_add_left (h0 n) |t|)
    exact ⟨x, hx⟩
  choose l hl using hlim
  refine ⟨l, ?_, ?_, ?_, ?_⟩
  · intro s t
    exact tendsto_nhds_unique ((hl s).dist (hl t))
      (tendsto_const_nhds.congr' (Eventually.of_forall fun n ↦ (hg n s t).symm))
  · intro s hs
    obtain ⟨t, ht, u, hu, hd⟩ := projectTime hJ (2 * D + K * |s|)
      (fun n t ↦ dist (c s) (g n t) ≤ D) (by
        filter_upwards [hf s hs] with n hn
        obtain ⟨t, ht, hd⟩ := hn
        refine ⟨t, ht, ?_, hd⟩
        have h := dist_triangle (g n 0) (c 0) (g n t)
        rw [hg n, sub_zero, dist_comm (g n 0)] at h
        have hcs := (hc 0 s).2
        rw [sub_zero] at hcs
        linarith [h0 n, dist_triangle (c 0) (c s) (g n t)])
    exact ⟨t, ht, le_of_tendsto (tendsto_const_nhds.dist (moving hg hl hu)) hd⟩
  · intro t ht
    obtain ⟨s, hs, u, hu, hd⟩ := projectTime hJ ((2 * D + |t|) * K)
      (fun n s ↦ dist (g n t) (c s) ≤ D) (by
        filter_upwards [hr t ht] with n hn
        obtain ⟨s, hs, hd⟩ := hn
        refine ⟨s, hs, (div_le_iff₀ hK).mp ?_, hd⟩
        have h := dist_triangle (g n 0) (g n t) (c s)
        rw [hg n, sub_zero] at h
        have hcs := (hc 0 s).1
        rw [sub_zero] at hcs
        linarith [h0 n, dist_triangle (c 0) (g n 0) (c s)])
    have hcu : Tendsto (fun n ↦ c (u n)) U.toFilter (𝓝 (c s)) := by
      apply tendsto_iff_dist_tendsto_zero.mpr
      have hb := (tendsto_const_nhds (x := K)).mul (hu.sub_const s).abs
      simp only [sub_self, abs_zero, mul_zero] at hb
      exact squeeze_zero (fun _ ↦ dist_nonneg)
        (fun n ↦ (dist_comm _ _).le.trans (hc s (u n)).2) hb
    exact ⟨s, hs, le_of_tendsto ((hl t).dist hcu) hd⟩
  · intro h
    exact tendsto_nhds_unique (hl 0) (tendsto_const_nhds.congr'
      (Eventually.of_forall fun n ↦ (h n).symm))

private theorem large (r : ℝ) : ∀ᶠ (n : ℕ) in U.toFilter, r ≤ (n : ℝ) :=
  (tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop r)).filter_mono
    (Ultrafilter.of_le _)

private theorem half [ProperSpace X] (hK : 0 < K) (hD : 0 ≤ D) (hc : Quasi c K)
    (ch : ∀ b, 0 ≤ b → Chord c D 0 b) :
    ∃ l : ℝ → X, Speed l ∧ Matches c l D (Ici 0) (Ici 0) ∧
      Matches l c D (Ici 0) (Ici 0) ∧ l 0 = c 0 := by
  choose g hg h0 _ hf hr using fun n : ℕ ↦ ch n (Nat.cast_nonneg n)
  have f (s : ℝ) (hs : s ∈ Ici 0) :
      ∀ᶠ n in U.toFilter, ∃ t ∈ Ici (0 : ℝ), dist (c s) (g n t) ≤ D := by
    filter_upwards [large s] with n hn
    obtain ⟨t, ht, hd⟩ := hf n s ⟨hs, hn⟩
    exact ⟨t, ht.1, hd⟩
  have r (t : ℝ) (ht : t ∈ Ici 0) :
      ∀ᶠ n in U.toFilter, ∃ s ∈ Ici (0 : ℝ), dist (g n t) (c s) ≤ D := by
    filter_upwards [large (t * K)] with n hn
    have h := (hc 0 n).1
    rw [sub_zero, abs_of_nonneg (Nat.cast_nonneg _)] at h
    obtain ⟨s, hs, hd⟩ := hr n t ⟨ht, ((le_div_iff₀ hK).mpr hn).trans h⟩
    exact ⟨s, hs.1, hd⟩
  obtain ⟨l, hl, a, b, e⟩ := passMatches hK hc isClosed_Ici g hg
    (fun n ↦ by rw [h0 n, dist_self]; exact hD) f r
  exact ⟨l, hl, a, b, e h0⟩

private theorem reverseChord (b : ℝ) (h : Chord c D (-b) 0) :
    Chord (fun t ↦ c (-t)) D 0 b := by
  obtain ⟨g, hg, ha, hb, hf, hr⟩ := h
  let L := dist (c (-b)) (c 0)
  refine ⟨fun t ↦ g (L - t), ?_, ?_, ?_, ?_, ?_⟩
  · intro s t
    rw [hg, show L - t - (L - s) = -(t - s) by ring, abs_neg]
  · simpa only [sub_zero, neg_zero] using hb
  · simp only [neg_zero, dist_comm (c 0), L, sub_self, ha]
  · intro s hs
    obtain ⟨t, ht, hd⟩ := hf (-s) ⟨neg_le_neg hs.2, neg_nonpos.mpr hs.1⟩
    refine ⟨L - t, ?_, by simpa only [sub_sub_cancel] using hd⟩
    simp only [neg_zero, dist_comm (c 0)]
    exact ⟨sub_nonneg.mpr ht.2, sub_le_self _ ht.1⟩
  · intro t ht
    simp only [neg_zero, dist_comm (c 0)] at ht
    obtain ⟨s, hs, hd⟩ := hr (L - t) ⟨sub_nonneg.mpr ht.2, sub_le_self _ ht.1⟩
    exact ⟨-s, ⟨neg_nonneg.mpr hs.2, neg_le.mp hs.1⟩, by simpa only [neg_neg] using hd⟩

private theorem whole [ProperSpace X] (hK : 0 < K) (hc : Quasi c K)
    (ch : ∀ b, 0 ≤ b → Chord c D (-b) b) :
    ∃ l : ℝ → X, Speed l ∧ Matches c l D univ univ ∧ Matches l c D univ univ := by
  choose g hg ha hb hf hr using fun n : ℕ ↦ ch n (Nat.cast_nonneg n)
  choose k hk hd using fun n ↦ hf n 0 ⟨neg_nonpos.mpr (Nat.cast_nonneg _), Nat.cast_nonneg _⟩
  let G (n : ℕ) (t : ℝ) := g n (k n + t)
  have hG (n : ℕ) : Speed (G n) := by
    intro s t
    simp only [G, hg n _ _, add_sub_add_left_eq_sub]
  have f (s : ℝ) (_ : s ∈ (univ : Set ℝ)) :
      ∀ᶠ n in U.toFilter, ∃ t ∈ (univ : Set ℝ), dist (c s) (G n t) ≤ D := by
    filter_upwards [large |s|] with n hn
    obtain ⟨t, _, h⟩ := hf n s (abs_le.mp hn)
    exact ⟨t - k n, trivial, by simpa only [G, add_sub_cancel] using h⟩
  have r (t : ℝ) (_ : t ∈ (univ : Set ℝ)) :
      ∀ᶠ n in U.toFilter, ∃ s ∈ (univ : Set ℝ), dist (G n t) (c s) ≤ D := by
    filter_upwards [large ((D + |t|) * K)] with n hn
    have hn' := (le_div_iff₀ hK).mpr hn
    have h₁ := dist_triangle (c 0) (g n (k n)) (g n 0)
    rw [hg n, zero_sub, abs_neg, abs_of_nonneg (hk n).1, ha n] at h₁
    have h₂ := dist_triangle (c 0) (g n (k n)) (g n (dist (c (-n)) (c n)))
    rw [hg n, abs_of_nonneg (sub_nonneg.mpr (hk n).2), hb n] at h₂
    have p := (hc 0 (-n)).1
    have q := (hc 0 n).1
    rw [sub_zero, abs_neg, abs_of_nonneg (Nat.cast_nonneg _)] at p
    rw [sub_zero, abs_of_nonneg (Nat.cast_nonneg _)] at q
    obtain ⟨s, _, h⟩ := hr n (k n + t)
      ⟨by linarith [hd n, neg_le_abs t], by linarith [hd n, le_abs_self t]⟩
    exact ⟨s, trivial, h⟩
  obtain ⟨l, hl, a, b, _⟩ := passMatches hK hc isClosed_univ G hG
    (fun n ↦ by simpa only [G, add_zero] using hd n) f r
  exact ⟨l, hl, a, b⟩

end Metric

private abbrev Disk := ↥(Metric.ball (0 : ℂ) 1)
private abbrev Boundary := ↥(Metric.sphere (0 : ℂ) 1)
private abbrev Ray := ↥(Ici (0 : ℝ))

private def d (z w : Disk) :=
  2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))

private theorem tri (x y z : Disk) : d x z ≤ d x y + d y z := by
  obtain ⟨μ, _, _, hd⟩ := diskGeometry.1
  simpa only [hd, d] using @dist_triangle Disk μ.toPseudoMetricSpace x y z

private theorem sym (x y : Disk) : d x y = d y x := by
  obtain ⟨μ, _, _, hd⟩ := diskGeometry.1
  simpa only [hd, d] using @dist_comm Disk μ.toPseudoMetricSpace x y

private theorem deficit (x : Disk) : 0 < 1 - ‖x.val‖ ^ 2 := by
  have hx : ‖x.val‖ < 1 := by simpa only [Metric.mem_ball, dist_zero_right] using x.property
  nlinarith [norm_nonneg x.val]

private theorem closeBound (x y : Disk) {D : ℝ} (h : d x y ≤ D) :
    dist x.val y.val ≤ Real.sinh (D / 2) * Real.sqrt (1 - ‖y.val‖ ^ 2) := by
  unfold d at h
  rw [dist_eq_norm]
  have h₁ := Real.sinh_le_sinh.mpr (show Real.arsinh
    (‖x.val - y.val‖ / Real.sqrt ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))) ≤ D / 2 by
      linarith)
  rw [Real.sinh_arsinh] at h₁
  have hp := Real.sqrt_pos.mpr (mul_pos (deficit x) (deficit y))
  refine ((div_le_iff₀ hp).mp h₁).trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt ?_)
    ((div_nonneg (norm_nonneg _) hp.le).trans h₁))
  exact mul_le_of_le_one_left (deficit y).le (sub_le_self _ (sq_nonneg _))

private theorem transfer {α : Type*} {F : Filter α} {x y : α → Disk} {D : ℝ}
    {b : Boundary} (h : ∀ᶠ n in F, d (x n) (y n) ≤ D)
    (hy : Tendsto (fun n ↦ (y n).val) F (𝓝 b.val)) :
    Tendsto (fun n ↦ (x n).val) F (𝓝 b.val) := by
  have hb : ‖b.val‖ = 1 := by simp
  have ht := ((tendsto_const_nhds (x := Real.sinh (D / 2))).mul
    ((tendsto_const_nhds (x := (1 : ℝ))).sub (hy.norm.pow 2)).sqrt).add
      (tendsto_iff_dist_tendsto_zero.mp hy)
  simp only [hb, one_pow, sub_self, Real.sqrt_zero, mul_zero, zero_add] at ht
  apply tendsto_iff_dist_tendsto_zero.mpr
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht
    (Eventually.of_forall fun _ ↦ dist_nonneg) ?_
  filter_upwards [h] with n hn
  exact (dist_triangle _ (y n).val _).trans (add_le_add_left (closeBound _ _ hn) _)

private def UnitLine (l : ℝ → Disk) := ∀ s t : ℝ, d (l s) (l t) = |t - s|

private def EndAt (l : ℝ → Disk) (b : Boundary) :=
  Tendsto (fun t ↦ (l t).val) atTop (𝓝 b.val)

private def Near (c l : ℝ → Disk) (D : ℝ) (J : Set ℝ) :=
  ∀ s ∈ J, ∃ t ∈ J, d (c s) (l t) ≤ D

private def Bounds (c : ℝ → Disk) (K : ℝ) :=
  ∀ s t : ℝ, |t - s| / K ≤ d (c s) (c t) ∧ d (c s) (c t) ≤ K * |t - s|

private def rev (l : ℝ → Disk) (t : ℝ) := l (-t)

private theorem UnitLine.reverse {l : ℝ → Disk} (h : UnitLine l) : UnitLine (rev l) := by
  intro s t
  simp only [rev, h _ _, neg_sub_neg, abs_sub_comm]

private theorem speedCont {X : Type*} [MetricSpace X] {l : ℝ → X}
    (h : Speed l) : Continuous l := by
  have hi : Isometry l := Isometry.of_dist_eq fun s t ↦ by
    rw [h, Real.dist_eq, abs_sub_comm]
  exact hi.continuous

private theorem UnitLine.cont {l : ℝ → Disk} (h : UnitLine l) : Continuous l := by
  obtain ⟨μ, he, _, hd⟩ := diskGeometry.1
  have hh := @speedCont Disk μ l (fun s t ↦ by simpa only [hd, d] using h s t)
  rw [he] at hh
  exact hh

private def restrictLine (l : ℝ → Disk) (hl : UnitLine l) : C(Ray, Disk) :=
  ⟨fun t ↦ l t.val, hl.cont.comp continuous_subtypeVal⟩

private theorem endExists {l : ℝ → Disk} (hl : UnitLine l) : ∃ b, EndAt l b := by
  obtain ⟨model, _, hm, _, hr⟩ := diskGeometry.2.2
  obtain ⟨u, hu, _⟩ := (hr (l 0) (restrictLine l hl) rfl (fun s t ↦ hl _ _)).1
  refine ⟨⟨_, (hm (l 0) u).2.2.2.1⟩, ?_⟩
  apply (hm (l 0) u).2.2.2.2.2.congr'
  filter_upwards [eventually_ge_atTop (0 : ℝ)] with t ht
  exact congrArg Subtype.val (hu ⟨t, ht⟩).symm

private theorem rayUnique {l g : ℝ → Disk} (hl : UnitLine l) (hg : UnitLine g)
    (h0 : l 0 = g 0) {b : Boundary} (ha : EndAt l b) (hb : EndAt g b)
    (t : ℝ) (ht : 0 ≤ t) : l t = g t := by
  obtain ⟨_, _, _, _, hr⟩ := diskGeometry.2.2
  have a := (hr (g 0) (restrictLine l hl) h0 (fun _ _ ↦ hl _ _)).2 b
    (tendsto_comp_val_Ici_atTop.mpr ha) ⟨t, ht⟩
  have e := (hr (g 0) (restrictLine g hg) rfl (fun _ _ ↦ hg _ _)).2 b
    (tendsto_comp_val_Ici_atTop.mpr hb) ⟨t, ht⟩
  exact Subtype.ext (a.trans e.symm)

section Ends

private theorem Bounds.reverse {c : ℝ → Disk} {K : ℝ} (hc : Bounds c K) : Bounds (rev c) K := by
  intro s t
  simpa only [rev, neg_sub_neg, abs_sub_comm] using hc (-s) (-t)

private theorem atInfinity {c l : ℝ → Disk} {K D : ℝ}
    (hK : 0 < K) (hc : Bounds c K) (hl : UnitLine l)
    {u : ℕ → ℝ} (h : ∀ n : ℕ, d (c n) (l (u n)) ≤ D) :
    Tendsto u U.toFilter atTop ∨ Tendsto u U.toFilter atBot := by
  have hlarge (r : ℝ) : ∀ᶠ n in U.toFilter, r ≤ |u n| := by
    filter_upwards [large ((r + d (c 0) (l 0) + D) * K)] with n hn
    have h₁ := (hc 0 n).1
    rw [sub_zero, abs_of_nonneg (Nat.cast_nonneg _)] at h₁
    have h₂ := tri (l 0) (l (u n)) (c n)
    rw [hl, sub_zero, sym (l (u n))] at h₂
    linarith [h n, tri (c 0) (l 0) (c n), (le_div_iff₀ hK).mpr hn]
  rcases Ultrafilter.eventually_or.mp
      (show ∀ᶠ n in U.toFilter, 0 ≤ u n ∨ u n ≤ 0 from
        Eventually.of_forall fun n ↦ le_total _ _) with hp | hn
  · left
    apply tendsto_atTop.2
    intro r
    filter_upwards [hlarge r, hp] with n h₁ h₂
    rwa [abs_of_nonneg h₂] at h₁
  · right
    apply tendsto_atBot.2
    intro r
    filter_upwards [hlarge (-r), hn] with n h₁ h₂
    rwa [abs_of_nonpos h₂, neg_le_neg_iff] at h₁

private theorem identify {c l : ℝ → Disk} {K D : ℝ} {a b : Boundary}
    (hK : 0 < K) (hc : Bounds c K) (hl : UnitLine l)
    (hf : Near c l D univ) (ha : EndAt (rev l) a) (hb : EndAt l b)
    {z : Boundary} (hz : EndAt c z) : z = a ∨ z = b := by
  choose u _ hu using fun n : ℕ ↦ hf n trivial
  have ht : Tendsto (fun n : ℕ ↦ (c n).val) U.toFilter (𝓝 z.val) :=
    hz.comp (tendsto_atTop.2 large)
  rcases atInfinity hK hc hl hu with hp | hn
  · right
    exact Subtype.ext (tendsto_nhds_unique ht (transfer (x := fun n ↦ c (n : ℕ))
      (y := fun n ↦ l (u n)) (Eventually.of_forall hu) (hb.comp hp)))
  · left
    have hneg : Tendsto (fun n ↦ (l (u n)).val) U.toFilter (𝓝 a.val) := by
      simpa only [Function.comp_def, rev, neg_neg] using
        ha.comp (tendsto_neg_atBot_atTop.comp hn)
    exact Subtype.ext (tendsto_nhds_unique ht (transfer (x := fun n ↦ c (n : ℕ))
      (y := fun n ↦ l (u n)) (Eventually.of_forall hu) hneg))

private theorem pathEnd {c l : ℝ → Disk} {K D : ℝ} {b : Boundary}
    (hK : 0 < K) (hc : Bounds c K) (hl : UnitLine l)
    (h0 : l 0 = c 0) (hf : Near c l D (Ici 0)) (hb : EndAt l b) : EndAt c b := by
  choose u hu hd using fun s : Ray ↦ hf s.val s.property
  have ht : Tendsto u atTop atTop := by
    apply tendsto_atTop.2
    intro r
    have hv : Tendsto (fun s : Ray ↦ s.val) atTop atTop := tendsto_Ici_atTop.mp tendsto_id
    filter_upwards [hv.eventually (eventually_ge_atTop ((r + D) * K))] with s hs
    have h₁ := (hc 0 s.val).1
    rw [sub_zero, abs_of_nonneg s.property] at h₁
    have h₂ := tri (l 0) (l (u s)) (c s.val)
    rw [hl, sub_zero, abs_of_nonneg (hu s), h0, sym (l (u s))] at h₂
    linarith [hd s, (le_div_iff₀ hK).mpr hs]
  exact (tendsto_comp_val_Ici_atTop (a := (0 : ℝ))).mp
    (transfer (x := fun s : Ray ↦ c s.val) (y := fun s ↦ l (u s))
      (Eventually.of_forall hd) (hb.comp ht))

private theorem distinct {c l g : ℝ → Disk} {K D : ℝ} {a b : Boundary}
    (hK : 0 < K) (hD : 0 ≤ D) (hc : Bounds c K)
    (hl : UnitLine l) (hg : UnitLine g) (h0 : l 0 = c 0) (h₀ : g 0 = c 0)
    (hf : Near l c D (Ici 0)) (hr : Near g (rev c) D (Ici 0))
    (ha : EndAt g a) (hb : EndAt l b) : a ≠ b := by
  rintro rfl
  let t := D + K * (2 * D * K) + 1
  have ht : 0 ≤ t := by unfold t; positivity
  obtain ⟨s, hs, h₁⟩ := hf t ht
  obtain ⟨r, hr', h₂⟩ := hr t ht
  change 0 ≤ s at hs
  change 0 ≤ r at hr'
  change d (g t) (c (-r)) ≤ D at h₂
  rw [rayUnique hg hl (h₀.trans h0.symm) ha hb t ht] at h₂
  have h₃ := tri (c (-r)) (l t) (c s)
  rw [sym (c (-r)) (l t)] at h₃
  have h₄ := (hc (-r) s).1
  rw [sub_neg_eq_add, abs_of_nonneg (add_nonneg hs hr')] at h₄
  have h₅ : s + r ≤ 2 * D * K := (div_le_iff₀ hK).mp (by linarith)
  have h₆ := tri (l 0) (c s) (l t)
  rw [hl, sub_zero, abs_of_nonneg ht, h0, sym (c s)] at h₆
  have h₇ := (hc 0 s).2
  rw [sub_zero, abs_of_nonneg hs] at h₇
  unfold t at *
  linarith [mul_le_mul_of_nonneg_left (show s ≤ 2 * D * K by linarith) hK.le]

end Ends

private def FiniteMatches (c : ℝ → Disk) (D : ℝ) :=
  ∀ a b : ℝ, a ≤ b → ∃ g : ℝ → Disk, UnitLine g ∧
    g 0 = c a ∧ g (d (c a) (c b)) = c b ∧
    (∀ s ∈ Icc a b, ∃ t ∈ Icc 0 (d (c a) (c b)), d (c s) (g t) ≤ D) ∧
    (∀ t ∈ Icc 0 (d (c a) (c b)), ∃ s ∈ Icc a b, d (g t) (c s) ≤ D)

private def Based (c : ℝ → Disk) (D : ℝ) :=
  ∃ l : ℝ → Disk, UnitLine l ∧ Near c l D (Ici 0) ∧ Near l c D (Ici 0) ∧ l 0 = c 0

private theorem exhaust {c : ℝ → Disk} {K D : ℝ} (hK : 0 < K) (hD : 0 ≤ D)
    (hc : Bounds c K) (ch : FiniteMatches c D) :
    Based c D ∧ Based (rev c) D ∧
      ∃ l, UnitLine l ∧ Near c l D univ ∧ Near l c D univ := by
  obtain ⟨μ, _, hp, hd⟩ := diskGeometry.1
  change ∀ x y, μ.toDist.dist x y = d x y at hd
  have hq : @Quasi Disk μ c K := by simpa only [Quasi, hd, Bounds] using hc
  have hqr : @Quasi Disk μ (rev c) K := by simpa only [Quasi, hd, Bounds] using hc.reverse
  have hch : ∀ a b, a ≤ b → @Chord Disk μ c D a b := by
    simpa only [Chord, Speed, Matches, hd, FiniteMatches, UnitLine] using ch
  refine ⟨?_, ?_, ?_⟩
  · simpa only [Based, UnitLine, Near, Speed, Matches, hd] using
      @half Disk μ c K D hp hK hD hq (hch 0)
  · simpa only [Based, UnitLine, Near, Speed, Matches, hd] using
      @half Disk μ (rev c) K D hp hK hD hqr
        (fun b hb ↦ @reverseChord Disk μ c D b (hch _ _ (neg_nonpos.mpr hb)))
  · simpa only [UnitLine, Near, Speed, Matches, hd] using
      @whole Disk μ c K D hp hK hq
        (fun b hb ↦ hch _ _ ((neg_nonpos.mpr hb).trans hb))

private theorem ordered {c : ℝ → Disk} {K D : ℝ} {a b : Boundary}
    (hK : 0 < K) (hc : Bounds c K) (hne : a ≠ b) (ha : EndAt (rev c) a)
    (hb : EndAt c b) {l : ℝ → Disk} (hl : UnitLine l)
    (hf : Near c l D univ) (hr : Near l c D univ) :
    ∃ g, UnitLine g ∧ EndAt (rev g) a ∧ EndAt g b ∧ Near c g D univ ∧ Near g c D univ := by
  obtain ⟨x, hx⟩ := endExists hl.reverse
  obtain ⟨y, hy⟩ := endExists hl
  have hf' : Near (rev c) l D univ := fun s _ ↦ hf (-s) trivial
  rcases identify hK hc.reverse hl hf' hx hy ha with rfl | rfl <;>
    rcases identify hK hc hl hf hx hy hb with he | he
  · exact (hne he.symm).elim
  · exact ⟨l, hl, hx, he.symm ▸ hy, hf, hr⟩
  · refine ⟨rev l, hl.reverse, ?_, he.symm ▸ hx, ?_, fun t _ ↦ hr (-t) trivial⟩
    · simpa only [EndAt, rev, neg_neg] using hy
    · intro s _
      obtain ⟨t, _, ht⟩ := hf s trivial
      exact ⟨-t, trivial, by simpa only [rev, neg_neg] using ht⟩
  · exact (hne he.symm).elim

private theorem past {c : ℝ → Disk} {a : Boundary} (h : EndAt (rev c) a) :
    Tendsto (fun t ↦ (c t).val) atBot (𝓝 a.val) := by
  simpa only [Function.comp_def, rev, neg_neg] using h.comp tendsto_neg_atBot_atTop

private theorem basedRay {c l : ℝ → Disk} {D : ℝ} {b : Boundary}
    (hl : UnitLine l) (h0 : l 0 = c 0) (hb : EndAt l b)
    (hf : Near c l D (Ici 0)) (hr : Near l c D (Ici 0)) :
    ∃ g : C(Ray, Disk), g ⟨0, le_rfl⟩ = c 0 ∧
      (∀ s t : Ray, d (g s) (g t) = |t.val - s.val|) ∧
      Tendsto (fun t : Ray ↦ (g t).val) atTop (𝓝 b.val) ∧
      (∀ s : Ray, ∃ t : Ray, d (c s.val) (g t) ≤ D) ∧
      (∀ t : Ray, ∃ s : Ray, d (g t) (c s.val) ≤ D) := by
  refine ⟨restrictLine l hl, h0, fun s t ↦ hl _ _, tendsto_comp_val_Ici_atTop.mpr hb, ?_, ?_⟩
  · intro s
    obtain ⟨t, ht, hd⟩ := hf s.val s.property
    exact ⟨⟨t, ht⟩, hd⟩
  · intro t
    obtain ⟨s, hs, hd⟩ := hr t.val t.property
    exact ⟨⟨s, hs⟩, hd⟩

/-- Compact interval matching in the Poincaré disk passes to a full line and
two based rays with the same bound. The two ordered ideal ends are distinct. -/
theorem trackLimits :
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let ray : Set ℝ := Ici 0
    let d : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    let back : disk → ℂ → ℂ := fun a z ↦ (z + a.val) / (1 + (star a.val) * z)
    ∀ (c : C(ℝ, disk)) (scale D : ℝ), 1 ≤ scale → 0 ≤ D →
      (∀ s t : ℝ,
        |t - s| / scale ≤ d (c s) (c t) ∧ d (c s) (c t) ≤ scale * |t - s|) →
      (∀ a b : ℝ, a ≤ b →
        ∃ (u : circle) (line : C(ℝ, disk)),
          (∀ t : ℝ, (line t).val = back (c a) ((Real.tanh (t / 2) : ℂ) * u.val)) ∧
          line 0 = c a ∧ line (d (c a) (c b)) = c b ∧
          (∀ s t : ℝ, d (line s) (line t) = |t - s|) ∧
          (∀ s : ℝ, s ∈ Icc a b →
            ∃ t : ℝ, t ∈ Icc 0 (d (c a) (c b)) ∧ d (c s) (line t) ≤ D) ∧
          (∀ t : ℝ, t ∈ Icc 0 (d (c a) (c b)) →
            ∃ s : ℝ, s ∈ Icc a b ∧ d (line t) (c s) ≤ D)) →
      ∃ a b : circle, a ≠ b ∧
        Tendsto (fun t : ℝ ↦ (c t).val) atBot (𝓝 a.val) ∧
        Tendsto (fun t : ℝ ↦ (c t).val) atTop (𝓝 b.val) ∧
        (∃ line : C(ℝ, disk), (∀ s t : ℝ, d (line s) (line t) = |t - s|) ∧
          Tendsto (fun t : ℝ ↦ (line t).val) atBot (𝓝 a.val) ∧
          Tendsto (fun t : ℝ ↦ (line t).val) atTop (𝓝 b.val) ∧
          (∀ s : ℝ, ∃ t : ℝ, d (c s) (line t) ≤ D) ∧
          (∀ t : ℝ, ∃ s : ℝ, d (line t) (c s) ≤ D)) ∧
        ∀ ε : ℝ, ε = 1 ∨ ε = -1 →
          ∃ l : C(ray, disk), l ⟨0, le_rfl⟩ = c 0 ∧
            (∀ s t : ray, d (l s) (l t) = |t.val - s.val|) ∧
            Tendsto (fun t : ray ↦ (l t).val) atTop (𝓝 (if ε = 1 then b.val else a.val)) ∧
            (∀ s : ray, ∃ t : ray, d (c (ε * s.val)) (l t) ≤ D) ∧
            (∀ t : ray, ∃ s : ray, d (l t) (c (ε * s.val)) ≤ D) :=
  by
  intro disk circle ray dist back c K D hK hD hc hch
  have hpos : 0 < K := lt_of_lt_of_le zero_lt_one hK
  have hbounds : Bounds c K := hc
  have hfin : FiniteMatches c D := by
    intro a b hab
    obtain ⟨_, g, _, h₀, h₁, hg, hf, hr⟩ := hch a b hab
    exact ⟨g, hg, h₀, h₁, hf, hr⟩
  obtain ⟨⟨p, hp, pf, pr, p0⟩, ⟨m, hm, mf, mr, m0⟩, l, hl, lf, lr⟩ :=
    exhaust hpos hD hbounds hfin
  obtain ⟨a, ha⟩ := endExists hm
  obtain ⟨b, hb⟩ := endExists hp
  have ha' := pathEnd hpos hbounds.reverse hm m0 mf ha
  have hb' := pathEnd hpos hbounds hp p0 pf hb
  have mzero : m 0 = c 0 := by simpa only [rev, neg_zero] using m0
  have hne := distinct hpos hD hbounds hp hm p0 mzero pr mr ha hb
  obtain ⟨g, hg, ga, gb, gf, gr⟩ := ordered hpos hbounds hne ha' hb' hl lf lr
  refine ⟨a, b, hne, past ha', hb', ⟨⟨g, hg.cont⟩, hg, past ga, gb, ?_, ?_⟩, ?_⟩
  · intro s
    obtain ⟨t, _, ht⟩ := gf s trivial
    exact ⟨t, ht⟩
  · intro t
    obtain ⟨s, _, hs⟩ := gr t trivial
    exact ⟨s, hs⟩
  · rintro ε (rfl | rfl)
    · simp only [one_mul, ite_true]
      exact basedRay hp p0 hb pf pr
    · have h : (-1 : ℝ) ≠ 1 := by norm_num
      simp only [neg_one_mul, ite_eq_right h]
      have hmray := basedRay hm m0 ha mf mr
      simp only [rev, neg_zero] at hmray
      exact hmray

end GrassmannianYangyang.Provider
