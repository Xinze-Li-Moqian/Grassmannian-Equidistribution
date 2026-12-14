module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.GeodesicCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.Probability.Kernel.Basic
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.AngularDifferentiation
import GrassmannianYangyang.Frozen.Paper.CrossingFatou
import GrassmannianYangyang.Frozen.Paper.ShortIdentity
import GrassmannianYangyang.Library.Angular.TangentFrames

/-!
# Intersection bounded by angular energy (`GE-S4-first`)

Provider for `GrassmannianYangyang.angularLowerBound`, constructing `Short s` and a Borel
measurable short parallel-transport map `T` satisfying `Transport T` (with global continuous
witness curves built by grid sign-gluing of local orthonormal frame normals), then combining
`GE-S4-short`, `GE-S4-fatou`, and `GE-S4-diff`.
-/

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module ProbabilityTheory Set TauCeti TauCeti.Manifold
open GrassmannianYangyang.Library.Angular
open scoped ContDiff ENNReal Manifold RealInnerProductSpace TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

section GridNormal

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma grid_normal_signs (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    ∀ (rot : ℤ → UnitSphere g → UnitSphere g) (δ : ℝ) (z : UnitSphere g),
      0 < δ →
      (∀ (k : ℤ) (t : ℝ), t ∈ Icc ((k : ℝ) * δ) (((k : ℝ) + 1) * δ) →
        (rot k (geodesicFlow g t z)).val.proj = (geodesicFlow g t z).val.proj ∧
          lbDot g (geodesicFlow g t z) (rot k (geodesicFlow g t z)) = 0) →
      ∃ (σ : ℤ → ℝ) (hσ : ∀ k : ℤ, σ k = 1 ∨ σ k = -1), σ 0 = 1 ∧
        ∀ k : ℤ,
          scaleUnit g (σ k) (hσ k) (rot k (geodesicFlow g (((k : ℝ) + 1) * δ) z)) =
            scaleUnit g (σ (k + 1)) (hσ (k + 1))
              (rot (k + 1) (geodesicFlow g (((k : ℝ) + 1) * δ) z)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  intro rot δ z hδ hrot_p
  let Φ : ℝ → UnitSphere g → UnitSphere g := geodesicFlow g
  let stepPos : ℕ → ℝ := fun m ↦
    lbDot g (rot (m : ℤ) (Φ (((m : ℝ) + 1) * δ) z))
      (rot ((m + 1 : ℕ) : ℤ) (Φ (((m : ℝ) + 1) * δ) z))
  let stepNeg : ℕ → ℝ := fun m ↦
    lbDot g (rot (-(m : ℤ)) (Φ ((-(m : ℝ)) * δ) z))
      (rot (-((m + 1 : ℕ) : ℤ)) (Φ ((-(m : ℝ)) * δ) z))
  let σPos : ℕ → ℝ := Nat.rec 1 (fun m acc ↦ acc * stepPos m)
  let σNeg : ℕ → ℝ := Nat.rec 1 (fun m acc ↦ acc * stepNeg m)
  let σ : ℤ → ℝ := fun k ↦ match k with | Int.ofNat m => σPos m | Int.negSucc m => σNeg (m + 1)
  have hsp : ∀ m : ℕ, stepPos m = 1 ∨ stepPos m = -1 := fun m ↦ by
    have h1 := hrot_p (m : ℤ) (((m : ℝ) + 1) * δ) ⟨by push_cast; linarith, by push_cast; linarith⟩
    have h2 := hrot_p ((m + 1 : ℕ) : ℤ) (((m : ℝ) + 1) * δ)
      ⟨by push_cast; linarith, by push_cast; linarith⟩
    exact (orth_unit_2d_sign g h1.1.symm h2.1.symm h1.2 h2.2).1
  have hsn : ∀ m : ℕ, stepNeg m = 1 ∨ stepNeg m = -1 := fun m ↦ by
    have h1 := hrot_p (-(m : ℤ)) ((-(m : ℝ)) * δ)
      ⟨by push_cast; linarith, by push_cast; linarith⟩
    have h2 := hrot_p (-((m + 1 : ℕ) : ℤ)) ((-(m : ℝ)) * δ)
      ⟨by push_cast; linarith, by push_cast; linarith⟩
    exact (orth_unit_2d_sign g h1.1.symm h2.1.symm h1.2 h2.2).1
  have hσPos : ∀ m : ℕ, σPos m = 1 ∨ σPos m = -1 := fun m ↦ by
    induction m with
    | zero => exact Or.inl rfl
    | succ m ih => rcases ih with h | h <;> rcases hsp m with s | s <;> simp [σPos, h, s]
  have hσNeg : ∀ m : ℕ, σNeg m = 1 ∨ σNeg m = -1 := fun m ↦ by
    induction m with
    | zero => exact Or.inl rfl
    | succ m ih => rcases ih with h | h <;> rcases hsn m with s | s <;> simp [σNeg, h, s]
  have hσ : ∀ k : ℤ, σ k = 1 ∨ σ k = -1 := fun k ↦ by
    cases k with | ofNat m => exact hσPos m | negSucc m => exact hσNeg (m + 1)
  have hcongr : ∀ {a b : ℝ} (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) (w : UnitSphere g),
      a = b → scaleUnit g a ha w = scaleUnit g b hb w := by
    intro a b ha hb w hab; subst hab; rfl
  refine ⟨σ, hσ, rfl, fun k ↦ ?_⟩
  have h1 := hrot_p k (((k : ℝ) + 1) * δ) ⟨by linarith, le_rfl⟩
  have h2 := hrot_p (k + 1) (((k : ℝ) + 1) * δ)
    ⟨by push_cast; linarith, by push_cast; linarith⟩
  cases k with
  | ofNat m =>
    have hsc := scaleUnit_eq_of_orth_sign g h1.1.symm h2.1.symm h1.2 h2.2 (σPos m) (hσPos m)
    have hσ1 : σ ((Int.ofNat m : ℤ) + 1) = σPos m * stepPos m := by
      change σ (Int.ofNat (m + 1)) = σPos m * stepPos m; rfl
    refine (hcongr _ _ _ rfl).trans (hsc.trans (hcongr _ _ _ ?_))
    rw [hσ1]; congr 1
  | negSucc m =>
    cases m with
    | zero =>
      have hsc := scaleUnit_eq_of_orth_sign g h2.1.symm h1.1.symm h2.2 h1.2 (σNeg 0) (hσNeg 0)
      refine (hcongr _ _ _ ?_).trans (hsc.symm.trans (hcongr _ _ _ rfl))
      show σNeg 0 * stepNeg 0 = _
      congr 1
      have harg : (((Int.negSucc 0 : ℤ) : ℝ) + 1) * δ = (-(0 : ℕ) : ℝ) * δ := by push_cast; ring
      have hk0 : (Int.negSucc 0 + 1 : ℤ) = -((0 : ℕ) : ℤ) := rfl
      have hk1 : (Int.negSucc 0 : ℤ) = -((0 + 1 : ℕ) : ℤ) := rfl
      dsimp only [stepNeg]; rw [harg, hk0, hk1]
    | succ m =>
      have hsc := scaleUnit_eq_of_orth_sign g h2.1.symm h1.1.symm h2.2 h1.2
        (σNeg (m + 1)) (hσNeg (m + 1))
      refine (hcongr _ _ _ ?_).trans (hsc.symm.trans (hcongr _ _ _ rfl))
      show σNeg (m + 1) * stepNeg (m + 1) = _
      congr 1
      have harg : (((Int.negSucc (m + 1) : ℤ) : ℝ) + 1) * δ = (-((m + 1 : ℕ) : ℝ)) * δ := by
        push_cast; ring
      have hk1 : (Int.negSucc (m + 1) + 1 : ℤ) = -((m + 1 : ℕ) : ℤ) := by omega
      have hk2 : (Int.negSucc (m + 1) : ℤ) = -(((m + 1) + 1 : ℕ) : ℤ) := by omega
      dsimp only [stepNeg]; rw [harg, hk1, hk2]

omit [MeasurableSpace M] [BorelSpace M] in
private lemma grid_normal_curve (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    ∀ {n : ℕ} (U V : Fin n → Set M) (u : Fin n → Fin 2 → Π x : M, TangentSpace IB x)
      (r_cov : ℝ) (_ : 0 < r_cov) (_ : ∀ x : M, ∃ i : Fin n, x ∈ V i)
      (hprops : ∀ i : Fin n, IsOpen (U i) ∧ IsOpen (V i) ∧
        IsLocalFrameOn IB B ∞ (u i) (U i) ∧
        (∀ x ∈ U i, Orthonormal ℝ (fun k : Fin 2 ↦ u i k x)) ∧
        ∀ y ∈ V i, Metric.ball y r_cov ⊆ U i)
      (z : UnitSphere g) (i₀ : Fin n) (_ : baseProjection g z ∈ V i₀),
      ∃ N : ℝ → UnitSphere g, Continuous N ∧
        (∀ t : ℝ, (N t).val.proj = (geodesicFlow g t z).val.proj) ∧
        (∀ t : ℝ, lbDot g (geodesicFlow g t z) (N t) = 0) ∧
        N 0 = rotUnit g (U i₀) (u i₀) (hprops i₀).2.2.2.1 z ∧
        ∀ L : ℝ, 0 ≤ L → L < r_cov →
          N L = rotUnit g (U i₀) (u i₀) (hprops i₀).2.2.2.1 (geodesicFlow g L z) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  intro n U V u r_cov hr_cov hcover hprops z i₀ hz₀
  let δ : ℝ := r_cov / 2
  have hδ : 0 < δ := half_pos hr_cov
  let Φ : ℝ → UnitSphere g → UnitSphere g := geodesicFlow g
  have hΦ_cont : Continuous (fun t : ℝ ↦ Φ t z) :=
    (GrassmannianEquidistribution.UnitTangent.flow IB M).continuous continuous_id continuous_const
  let idx : ℤ → Fin n := fun k ↦
    if k = 0 then i₀ else (hcover (baseProjection g (Φ ((k : ℝ) * δ) z))).choose
  have hidx_V : ∀ k : ℤ, baseProjection g (Φ ((k : ℝ) * δ) z) ∈ V (idx k) := fun k ↦ by
    dsimp only [idx]; split_ifs with hk
    · subst hk; simpa [Φ, Flow.map_zero_apply] using hz₀
    · exact (hcover _).choose_spec
  have hidx_U : ∀ (k : ℤ) (t : ℝ), t ∈ Icc ((k : ℝ) * δ) (((k : ℝ) + 1) * δ) →
      (Φ t z).val.proj ∈ U (idx k) := fun k t ht ↦ by
    apply (hprops (idx k)).2.2.2.2 _ (hidx_V k)
    rw [Metric.mem_ball, dist_comm]
    have habs : |(k : ℝ) * δ - t| ≤ δ := by rw [abs_le]; constructor <;> linarith [ht.1, ht.2]
    exact (dist_geodesicFlow_le g z ((k : ℝ) * δ) t).trans_lt (habs.trans_lt (half_lt_self hr_cov))
  let rot : ℤ → UnitSphere g → UnitSphere g :=
    fun k w ↦ rotUnit g (U (idx k)) (u (idx k)) (hprops (idx k)).2.2.2.1 w
  have hrot_p : ∀ (k : ℤ) (t : ℝ), t ∈ Icc ((k : ℝ) * δ) (((k : ℝ) + 1) * δ) →
      (rot k (Φ t z)).val.proj = (Φ t z).val.proj ∧ lbDot g (Φ t z) (rot k (Φ t z)) = 0 :=
    fun k t ht ↦ rotUnit_props g (U (idx k)) (u (idx k)) (hprops (idx k)).2.2.2.1
      (Φ t z) (hidx_U k t ht)
  obtain ⟨σ, hσ, hσ0, hglue⟩ := grid_normal_signs g rot δ z hδ hrot_p
  let N : ℝ → UnitSphere g := fun t ↦
    scaleUnit g (σ ⌊t / δ⌋) (hσ ⌊t / δ⌋) (rot ⌊t / δ⌋ (Φ t z))
  have hN_on : ∀ (k : ℤ) (t : ℝ), t ∈ Icc ((k : ℝ) * δ) (((k : ℝ) + 1) * δ) →
      N t = scaleUnit g (σ k) (hσ k) (rot k (Φ t z)) := fun k t ht ↦ by
    rcases lt_or_eq_of_le ht.2 with hlt | heq
    · have hfl : ⌊t / δ⌋ = k := Int.floor_eq_iff.mpr
        ⟨(le_div_iff₀ hδ).mpr ht.1, (div_lt_iff₀ hδ).mpr hlt⟩
      dsimp only [N]; rw [hfl]
    · subst heq
      have hfl : ⌊(((k : ℝ) + 1) * δ) / δ⌋ = k + 1 := by
        rw [mul_div_cancel_right₀ _ hδ.ne']; exact_mod_cast Int.floor_intCast (k + 1)
      dsimp only [N]; rw [hfl]; exact (hglue k).symm
  have hN_contOn : ∀ k : ℤ, ContinuousOn N (Icc ((k : ℝ) * δ) (((k : ℝ) + 1) * δ)) := fun k ↦
    ContinuousOn.congr (f := fun t ↦ scaleUnit g (σ k) (hσ k) (rot k (Φ t z)))
      (fun t ht ↦ (continuousAt_scaleUnit g (σ k) (hσ k)
        (ContinuousAt.comp (g := rot k) (f := fun s ↦ Φ s z)
          (continuousAt_rotUnit g (U (idx k)) (hprops (idx k)).1 (u (idx k))
            (hprops (idx k)).2.2.1 (hprops (idx k)).2.2.2.1 (hidx_U k t ht))
          hΦ_cont.continuousAt)).continuousWithinAt)
      (hN_on k)
  have hN_cont : Continuous N := by
    rw [continuous_iff_continuousAt]; intro t₀
    let k : ℤ := ⌊t₀ / δ⌋
    have hk_le : (k : ℝ) * δ ≤ t₀ := (le_div_iff₀ hδ).mp (Int.floor_le (t₀ / δ))
    have hk_lt : t₀ < ((k : ℝ) + 1) * δ := (div_lt_iff₀ hδ).mp (Int.lt_floor_add_one (t₀ / δ))
    have hu := (hN_contOn (k - 1)).union_of_isClosed (hN_contOn k) isClosed_Icc isClosed_Icc
    have hunion : Icc (((k - 1 : ℤ) : ℝ) * δ) ((((k - 1 : ℤ) : ℝ) + 1) * δ) ∪
        Icc ((k : ℝ) * δ) (((k : ℝ) + 1) * δ) =
        Icc (((k - 1 : ℤ) : ℝ) * δ) (((k : ℝ) + 1) * δ) := by
      have hmid : (((k - 1 : ℤ) : ℝ) + 1) * δ = (k : ℝ) * δ := by push_cast; ring
      rw [hmid]; exact Icc_union_Icc_eq_Icc (by push_cast; linarith) (by linarith)
    exact (hunion ▸ hu).continuousAt (Icc_mem_nhds (by push_cast; linarith) hk_lt)
  have hN_proj : ∀ t : ℝ, (N t).val.proj = (Φ t z).val.proj := fun t ↦ by
    let k : ℤ := ⌊t / δ⌋
    have ht : t ∈ Icc ((k : ℝ) * δ) (((k : ℝ) + 1) * δ) :=
      ⟨(le_div_iff₀ hδ).mp (Int.floor_le _), ((div_lt_iff₀ hδ).mp (Int.lt_floor_add_one _)).le⟩
    rw [hN_on k t ht, (scaleUnit_props g _ _ _).1, (hrot_p k t ht).1]
  have hN_orth : ∀ t : ℝ, lbDot g (Φ t z) (N t) = 0 := fun t ↦ by
    let k : ℤ := ⌊t / δ⌋
    have ht : t ∈ Icc ((k : ℝ) * δ) (((k : ℝ) + 1) * δ) :=
      ⟨(le_div_iff₀ hδ).mp (Int.floor_le _), ((div_lt_iff₀ hδ).mp (Int.lt_floor_add_one _)).le⟩
    rw [hN_on k t ht, (scaleUnit_props g _ _ _).2, (hrot_p k t ht).2, mul_zero]
  have hN_0 : N 0 = rotUnit g (U i₀) (u i₀) (hprops i₀).2.2.2.1 z := by
    have h0 : (0 : ℝ) ∈ Icc (((0 : ℤ) : ℝ) * δ) ((((0 : ℤ) : ℝ) + 1) * δ) := by simp [hδ.le]
    have hΦ0 : Φ 0 z = z := Flow.map_zero_apply _ z
    rw [hN_on 0 0 h0, hΦ0]; apply Subtype.ext
    simp [scaleUnit, hσ0, rot, idx]
  refine ⟨N, hN_cont, hN_proj, hN_orth, hN_0, fun L hL0 hLr ↦
    normal_agree_on_Icc g (U i₀) (hprops i₀).1 (u i₀) (hprops i₀).2.2.1 (hprops i₀).2.2.2.1
      z N hN_cont hN_proj hN_orth hN_0 L hL0 fun t ht ↦ ?_⟩
  apply (hprops i₀).2.2.2.2 _ hz₀
  rw [Metric.mem_ball, dist_comm]
  have hle := dist_geodesicFlow_le g z 0 t
  rw [Flow.map_zero_apply, zero_sub, abs_neg, abs_of_nonneg ht.1] at hle
  exact hle.trans_lt (ht.2.trans_lt hLr)

end GridNormal

section TransportAndMain

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] in
private lemma exists_zDir_map (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    ∀ r₀ r_cov : ℝ, 0 < r₀ → 0 < r_cov → r_cov ≤ r₀ →
      (∀ q : M, IsNormalDomain IB M q (Metric.ball 0 r₀)) →
      let W : Set (M × UnitSphere g) :=
        {q | 0 < dist (baseProjection g q.2) q.1 ∧ dist (baseProjection g q.2) q.1 < r_cov}
      ∃ zDir : M × UnitSphere g → UnitSphere g,
        (∀ q, q ∉ W → zDir q = q.2) ∧
        ∀ q ∈ W, baseProjection g (zDir q) = baseProjection g q.2 ∧
          baseProjection g (geodesicFlow g (dist (baseProjection g q.2) q.1) (zDir q)) = q.1 ∧
          ContinuousAt zDir q := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  have _ : Nonempty (TangentBundle IB M) := ⟨TotalSpace.mk' B (Classical.arbitrary M) 0⟩
  intro r₀ r_cov hr₀_pos _ hr_cov_le hnorm W
  let Ω : Set (TangentBundle IB M) := {q | ‖q.snd‖ < r₀}
  let E : TangentBundle IB M → M × M := fun q ↦ (q.proj, riemannianExp IB M q.proj q.snd)
  let logMap : M × M → TangentBundle IB M := Function.invFunOn E Ω
  have hW_open : IsOpen W :=
    (isOpen_lt continuous_const (continuous_dist.comp
      (((baseProjection g).continuous.comp continuous_snd).prodMk continuous_fst))).inter
    (isOpen_lt (continuous_dist.comp
      (((baseProjection g).continuous.comp continuous_snd).prodMk continuous_fst)) continuous_const)
  let zDir : M × UnitSphere g → UnitSphere g := fun q ↦
    if hq : q ∈ W then
      let v := logMap (baseProjection g q.2, q.1)
      have hv := continuousAt_inv_exp g r₀ hr₀_pos hnorm (baseProjection g q.2) q.1
        (hq.2.trans_le hr_cov_le)
      ⟨TotalSpace.mk' B v.proj (‖v.snd‖⁻¹ • v.snd), by
        change ‖‖v.snd‖⁻¹ • v.snd‖ = 1
        rw [norm_smul, norm_inv, norm_norm,
          inv_mul_cancel₀ (by rw [hv.2.2.2.1]; exact hq.1.ne')]⟩
    else q.2
  refine ⟨zDir, fun q hq ↦ by dsimp only [zDir]; rw [dite_eq_right hq], fun q hq ↦ ?_⟩
  have hv := continuousAt_inv_exp g r₀ hr₀_pos hnorm (baseProjection g q.2) q.1
    (hq.2.trans_le hr_cov_le)
  refine ⟨by dsimp only [zDir]; rw [dite_eq_left hq]; exact hv.2.1, ?_, ?_⟩
  · change (GrassmannianEquidistribution.UnitTangent.flow IB M
      (dist (baseProjection g q.2) q.1) (zDir q)).val.proj = q.1
    rw [GrassmannianEquidistribution.UnitTangent.velocity_lift]
    change maximalGeodesic IB M (zDir q).val.proj (zDir q).val.snd
      (dist (baseProjection g q.2) q.1) = q.1
    rw [← riemannianExp_smul]
    have hlnorm := hv.2.2.2.1
    have hlexp := hv.2.2.1
    have hls_ne : ‖(logMap (baseProjection g q.2, q.1)).snd‖ ≠ 0 := by
      rw [hlnorm]; exact hq.1.ne'
    have hzval : (zDir q).val = TotalSpace.mk' B (logMap (baseProjection g q.2, q.1)).proj
        (‖(logMap (baseProjection g q.2, q.1)).snd‖⁻¹ •
          (logMap (baseProjection g q.2, q.1)).snd) := by
      dsimp only [zDir]; rw [dite_eq_left hq]
    generalize hzd : zDir q = zd at hzval ⊢
    cases zd with | mk zdv zdp =>
    dsimp only at hzval ⊢; subst hzval
    change riemannianExp IB M (logMap (baseProjection g q.2, q.1)).proj
      (dist (baseProjection g q.2) q.1 •
        (‖(logMap (baseProjection g q.2, q.1)).snd‖⁻¹ •
          (logMap (baseProjection g q.2, q.1)).snd)) = q.1
    rw [← hlnorm, smul_smul, mul_inv_cancel₀ hls_ne, one_smul]
    exact hlexp
  · have hlog_c : ContinuousAt (fun p : M × UnitSphere g ↦
        logMap (baseProjection g p.2, p.1)) q :=
      ContinuousAt.comp (g := logMap)
        (f := fun p : M × UnitSphere g ↦ (baseProjection g p.2, p.1))
        hv.2.2.2.2 (((baseProjection g).continuous.comp continuous_snd).prodMk
          continuous_fst).continuousAt
    have hnorm_c : ContinuousAt (fun p : M × UnitSphere g ↦
        TotalSpace.mk' B (logMap (baseProjection g p.2, p.1)).proj
          (‖(logMap (baseProjection g p.2, p.1)).snd‖⁻¹ •
            (logMap (baseProjection g p.2, p.1)).snd)) q :=
      (continuousAt_normalize_tangent g _ (by rw [hv.2.2.2.1]; exact hq.1.ne')).comp hlog_c
    exact (continuousAt_unitSphere_iff g).mpr (hnorm_c.congr (by
      filter_upwards [hW_open.mem_nhds hq] with p hp
      dsimp only [zDir]; rw [dite_eq_left hp]))

omit [MeasurableSpace M] [BorelSpace M] in
private def frameTransport (g : SmoothMetric B M)
    (r_cov : ℝ) (hr_cov : 0 < r_cov) (U V : Set M)
    (u : Fin 2 → Π x : M, TangentSpace IB x)
    (horth : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
    (hball : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      letI := g.continuous_metric
      letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
      ∀ y ∈ V, Metric.ball y r_cov ⊆ U)
    (zDir : M × UnitSphere g → UnitSphere g)
    (hzDir : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      letI := g.continuous_metric
      letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
      ∀ q : M × UnitSphere g,
        (0 < dist (baseProjection g q.2) q.1 ∧ dist (baseProjection g q.2) q.1 < r_cov) →
        baseProjection g (zDir q) = baseProjection g q.2 ∧
        baseProjection g (geodesicFlow g (dist (baseProjection g q.2) q.1) (zDir q)) = q.1 ∧
        ContinuousAt zDir q)
    (q : M × UnitSphere g) : UnitSphere g :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  if hq : (0 < dist (baseProjection g q.2) q.1 ∧ dist (baseProjection g q.2) q.1 < r_cov) ∧
      baseProjection g q.2 ∈ V then
    let endFlow := geodesicFlow g (dist (baseProjection g q.2) q.1) (zDir q)
    let rotI := rotUnit g U u horth
    have hzu : (zDir q).val.proj ∈ U := hball _ hq.2 (by
      change baseProjection g (zDir q) ∈ Metric.ball (baseProjection g q.2) r_cov
      rw [(hzDir q hq.1).1, Metric.mem_ball, dist_self]; exact hr_cov)
    have hu1U : endFlow.val.proj ∈ U := hball _ hq.2 (by
      rw [Metric.mem_ball, dist_comm]
      change dist (baseProjection g q.2) (baseProjection g endFlow) < r_cov
      rw [(hzDir q hq.1).2.1]; exact hq.1.2)
    have hrp := rotUnit_props g U u horth endFlow hu1U
    have hrz := rotUnit_props g U u horth (zDir q) hzu
    linCombUnit g endFlow (rotI endFlow) hrp.1.symm hrp.2
      (lbDot g q.2 (zDir q)) (lbDot g q.2 (rotI (zDir q)))
      (pair_sq_eq_one g (hzDir q hq.1).1.symm hrz.1.symm hrz.2)
  else q.2

omit [MeasurableSpace M] [BorelSpace M] in
private lemma ti_continuousOn (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    ∀ (r_cov : ℝ) (hr_cov : 0 < r_cov) (U V : Set M) (u : Fin 2 → Π x : M, TangentSpace IB x)
      (_ : IsOpen U) (_ : IsOpen V) (_ : IsLocalFrameOn IB B ∞ u U)
      (horth : ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
      (hball : ∀ y ∈ V, Metric.ball y r_cov ⊆ U)
      (zDir : M × UnitSphere g → UnitSphere g),
      let W : Set (M × UnitSphere g) :=
        {q | 0 < dist (baseProjection g q.2) q.1 ∧ dist (baseProjection g q.2) q.1 < r_cov}
      (∀ q, q ∉ W → zDir q = q.2) →
      (hzDir : ∀ q ∈ W, baseProjection g (zDir q) = baseProjection g q.2 ∧
        baseProjection g (geodesicFlow g (dist (baseProjection g q.2) q.1) (zDir q)) = q.1 ∧
        ContinuousAt zDir q) →
      ContinuousOn (frameTransport g r_cov hr_cov U V u horth hball zDir hzDir)
        (W ∩ {q : M × UnitSphere g | baseProjection g q.2 ∈ V}) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  intro r_cov hr_cov U V u hU hV hframe horth hball zDir W hzOut hzDir q ⟨hqW, hqV⟩
  let endFlow : M × UnitSphere g → UnitSphere g :=
    fun p ↦ geodesicFlow g (dist (baseProjection g p.2) p.1) (zDir p)
  let rotI : UnitSphere g → UnitSphere g := rotUnit g U u horth
  have hW_open : IsOpen W :=
    (isOpen_lt continuous_const (continuous_dist.comp
      (((baseProjection g).continuous.comp continuous_snd).prodMk continuous_fst))).inter
    (isOpen_lt (continuous_dist.comp
      (((baseProjection g).continuous.comp continuous_snd).prodMk continuous_fst)) continuous_const)
  have hO : IsOpen (W ∩ {q : M × UnitSphere g | baseProjection g q.2 ∈ V}) :=
    hW_open.inter (hV.preimage ((baseProjection g).continuous.comp continuous_snd))
  have hz_c : ContinuousAt zDir q := (hzDir q hqW).2.2
  have hL_c : ContinuousAt (fun p : M × UnitSphere g ↦ dist (baseProjection g p.2) p.1) q :=
    (continuous_dist.comp (((baseProjection g).continuous.comp continuous_snd).prodMk
      continuous_fst)).continuousAt
  have hflow_cont : Continuous (fun p : ℝ × UnitSphere g ↦ geodesicFlow g p.1 p.2) :=
    (GrassmannianEquidistribution.UnitTangent.flow IB M).continuous continuous_fst continuous_snd
  have hu1_c : ContinuousAt endFlow q :=
    ContinuousAt.comp (g := fun p : ℝ × UnitSphere g ↦ geodesicFlow g p.1 p.2)
      (f := fun p : M × UnitSphere g ↦ (dist (baseProjection g p.2) p.1, zDir p))
      hflow_cont.continuousAt (hL_c.prodMk hz_c)
  have hzu : (zDir q).val.proj ∈ U := hball _ hqV (by
    change baseProjection g (zDir q) ∈ Metric.ball (baseProjection g q.2) r_cov
    rw [(hzDir q hqW).1, Metric.mem_ball, dist_self]; exact hr_cov)
  have hu1U : (endFlow q).val.proj ∈ U := hball _ hqV (by
    rw [Metric.mem_ball, dist_comm]
    change dist (baseProjection g q.2) (baseProjection g (endFlow q)) < r_cov
    rw [(hzDir q hqW).2.1]; exact hqW.2)
  have hr1_c : ContinuousAt (fun p ↦ rotI (endFlow p)) q :=
    (continuousAt_rotUnit g U hU u hframe horth hu1U).comp hu1_c
  have hrz_c : ContinuousAt (fun p ↦ rotI (zDir p)) q :=
    (continuousAt_rotUnit g U hU u hframe horth hzu).comp hz_c
  have hc1_c : ContinuousAt (fun p : M × UnitSphere g ↦ lbDot g p.2 (zDir p)) q :=
    continuousAt_lbDot g (a₀ := q)
      (fun p ↦ by
        by_cases hp : p ∈ W
        · exact (hzDir p hp).1.symm
        · rw [hzOut p hp])
      continuous_snd.continuousAt hz_c
  have hc2_c : ContinuousAt (fun p : M × UnitSphere g ↦ lbDot g p.2 (rotI (zDir p))) q := by
    have hproj_all : ∀ p ∈ W ∩ {q : M × UnitSphere g | baseProjection g q.2 ∈ V},
        p.2.val.proj = (rotI (zDir p)).val.proj := fun p ⟨hpW, hpV⟩ ↦ by
      have hpu : (zDir p).val.proj ∈ U := hball _ hpV (by
        change baseProjection g (zDir p) ∈ Metric.ball (baseProjection g p.2) r_cov
        rw [(hzDir p hpW).1, Metric.mem_ball, dist_self]; exact hr_cov)
      rw [(rotUnit_props g U u horth (zDir p) hpu).1]; exact (hzDir p hpW).1.symm
    have hinner := ContinuousAt.inner_bundle (x := q)
      (v := fun p : M × UnitSphere g ↦ p.2.val.snd)
      (w := fun p : M × UnitSphere g ↦
        if h : p.2.val.proj = (rotI (zDir p)).val.proj then h.symm ▸ (rotI (zDir p)).val.snd else 0)
      (continuous_subtypeVal.continuousAt.comp continuous_snd.continuousAt)
      ((continuous_subtypeVal.continuousAt.comp hrz_c).congr (by
        filter_upwards [hO.mem_nhds ⟨hqW, hqV⟩] with p hp
        have hpp := hproj_all p hp; simp only [hpp, ↓reduceDIte]
        exact (totalSpace_eq_of_proj hpp).symm))
    exact hinner.congr (by
      filter_upwards [hO.mem_nhds ⟨hqW, hqV⟩] with p hp
      have hpp := hproj_all p hp; unfold lbDot; simp only [hpp, ↓reduceDIte]; rfl)
  have hlc := continuousAt_linear_comb_tangent g (a₀ := q)
    (u₁ := fun p ↦ (endFlow p).val) (u₂ := fun p ↦ (rotI (endFlow p)).val)
    (c₁ := fun p ↦ lbDot g p.2 (zDir p)) (c₂ := fun p ↦ lbDot g p.2 (rotI (zDir p)))
    (fun p ↦ by
      by_cases hpu : (endFlow p).val.proj ∈ U
      · exact (rotUnit_props g U u horth (endFlow p) hpu).1.symm
      · dsimp only [rotI, rotUnit]; rw [dite_eq_right hpu])
    (continuous_subtypeVal.continuousAt.comp hu1_c)
    (continuous_subtypeVal.continuousAt.comp hr1_c) hc1_c hc2_c
  exact ((continuousAt_unitSphere_iff g).mpr (hlc.congr (by
    filter_upwards [hO.mem_nhds ⟨hqW, hqV⟩] with p hp
    have hpm : (0 < dist (baseProjection g p.2) p.1 ∧ dist (baseProjection g p.2) p.1 < r_cov) ∧
        baseProjection g p.2 ∈ V := ⟨hp.1, hp.2⟩
    change _ = (frameTransport g r_cov hr_cov U V u horth hball zDir hzDir p).val
    conv_rhs => dsimp only [frameTransport]; rw [dite_eq_left hpm]
    rfl))).continuousWithinAt

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [ConnectedSpace M] in
private lemma fold_ti_meas_eq (g : SmoothMetric B M) {n : ℕ}
    (W : Set (M × UnitSphere g)) (hW : IsOpen W)
    (V : Fin n → Set M) (hV : ∀ i, IsOpen (V i))
    (Ti : Fin n → M × UnitSphere g → UnitSphere g)
    (hTi : ∀ i, ContinuousOn (Ti i) (W ∩ {q : M × UnitSphere g | baseProjection g q.2 ∈ V i})) :
    ∃ F : M × UnitSphere g → UnitSphere g, Measurable F ∧
      (∀ q, q ∉ W → F q = q.2) ∧
      ∀ q ∈ W, ∀ i : Fin n, baseProjection g q.2 ∈ V i →
        ∃ j : Fin n, baseProjection g q.2 ∈ V j ∧ F q = Ti j q := by
  let S : Fin n → Set (M × UnitSphere g) :=
    fun i ↦ W ∩ {q : M × UnitSphere g | baseProjection g q.2 ∈ V i}
  let foldT : ∀ k : ℕ, k ≤ n → (M × UnitSphere g → UnitSphere g) :=
    Nat.rec (fun _ q ↦ q.2) fun k ih hk ↦
      let i : Fin n := ⟨k, hk⟩
      (S i).piecewise (Ti i) (ih (Nat.le_of_succ_le hk))
  have hfold_meas : ∀ (k : ℕ) (hk : k ≤ n), Measurable (foldT k hk) := by
    intro k; induction k with
    | zero => intro _; exact measurable_snd
    | succ k ih =>
      intro hk
      let i : Fin n := ⟨k, hk⟩
      have hO : IsOpen (S i) :=
        hW.inter ((hV i).preimage ((baseProjection g).continuous.comp continuous_snd))
      change Measurable ((S i).piecewise (Ti i) (foldT k (Nat.le_of_succ_le hk)))
      convert measurable_piecewise_open_continuousOn hO (hTi i) (ih (Nat.le_of_succ_le hk))
  have hfold_eq : ∀ (k : ℕ) (hk : k ≤ n) (q : M × UnitSphere g),
      (q ∉ W → foldT k hk q = q.2) ∧
      (∀ (i : Fin n), i.1 < k → q ∈ W → baseProjection g q.2 ∈ V i →
        ∃ j : Fin n, j.1 < k ∧ baseProjection g q.2 ∈ V j ∧ foldT k hk q = Ti j q) := by
    intro k; induction k with
    | zero => intro _ q; exact ⟨fun _ ↦ rfl, fun i hi ↦ (Nat.not_lt_zero _ hi).elim⟩
    | succ k ih =>
      intro hk q
      let ik : Fin n := ⟨k, hk⟩
      refine ⟨fun hqW ↦ ?_, fun i hi hqW hqVi ↦ ?_⟩
      · show (S ik).piecewise (Ti ik) (foldT k (Nat.le_of_succ_le hk)) q = q.2
        rw [Set.piecewise_eq_of_notMem _ _ _ (fun h : q ∈ S ik ↦ hqW h.1)]
        exact (ih (Nat.le_of_succ_le hk) q).1 hqW
      · by_cases hVi : baseProjection g q.2 ∈ V ik
        · exact ⟨ik, Nat.lt_succ_self k, hVi, Set.piecewise_eq_of_mem _ _ _ ⟨hqW, hVi⟩⟩
        · have hik : i.1 < k := by
            rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
            · exact h
            · exfalso; exact hVi (by convert hqVi using 2; exact Fin.ext h.symm)
          obtain ⟨j, hj_lt, hj_V, hj_eq⟩ := (ih (Nat.le_of_succ_le hk) q).2 i hik hqW hqVi
          refine ⟨j, Nat.lt_succ_of_lt hj_lt, hj_V, ?_⟩
          show (S ik).piecewise (Ti ik) (foldT k (Nat.le_of_succ_le hk)) q = Ti j q
          rw [Set.piecewise_eq_of_notMem _ _ _ (fun h : q ∈ S ik ↦ hVi h.2)]; exact hj_eq
  refine ⟨foldT n le_rfl, hfold_meas n le_rfl, fun q hq ↦ (hfold_eq n le_rfl q).1 hq,
    fun q hq i hi ↦ ?_⟩
  obtain ⟨j, _, hjV, hjEq⟩ := (hfold_eq n le_rfl q).2 i i.2 hq hi
  exact ⟨j, hjV, hjEq⟩

private lemma exists_transport_witness (g : SmoothMetric B M) :
    ∃ T : M → UnitSphere g → UnitSphere g,
      Measurable (Function.uncurry T) ∧ ∃ r : ℝ, r > 0 ∧
        ∀ (w : UnitSphere g) (x : M), lbDist g (baseProjection g w) x < r →
          (baseProjection g w = x → T x w = w) ∧
          (baseProjection g w ≠ x →
            ∃ (z : UnitSphere g) (v : ℝ → UnitSphere g),
              baseProjection g z = baseProjection g w ∧
              baseProjection g (geodesicFlow g (lbDist g (baseProjection g w) x) z) = x ∧
              v 0 = w ∧ v (lbDist g (baseProjection g w) x) = T x w ∧ Continuous v ∧
              ∀ t : ℝ, baseProjection g (v t) = baseProjection g (geodesicFlow g t z) ∧
                lbDot g (v t) (geodesicFlow g t z) = lbDot g w z) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  have hd := lbDist_eq_dist g
  obtain ⟨r₀, hr₀_pos, hnorm⟩ := exists_injRadius_pos g
  obtain ⟨n, U, V, u, r_cov, hr_cov_pos, hr_cov_le, hcover, hprops⟩ :=
    exists_open_frame_cover g r₀ hr₀_pos
  let W : Set (M × UnitSphere g) :=
    {q | 0 < dist (baseProjection g q.2) q.1 ∧ dist (baseProjection g q.2) q.1 < r_cov}
  have hdist_c : Continuous (fun q : M × UnitSphere g ↦ dist (baseProjection g q.2) q.1) :=
    continuous_dist.comp (((baseProjection g).continuous.comp continuous_snd).prodMk continuous_fst)
  have hW_open : IsOpen W :=
    (isOpen_lt continuous_const hdist_c).inter (isOpen_lt hdist_c continuous_const)
  obtain ⟨zDir, hzOut, hzDir_props⟩ :=
    exists_zDir_map g r₀ r_cov hr₀_pos hr_cov_pos hr_cov_le hnorm
  let endFlow : M × UnitSphere g → UnitSphere g :=
    fun q ↦ geodesicFlow g (dist (baseProjection g q.2) q.1) (zDir q)
  let rotI : Fin n → UnitSphere g → UnitSphere g :=
    fun i w ↦ rotUnit g (U i) (u i) (hprops i).2.2.2.1 w
  let Ti : Fin n → M × UnitSphere g → UnitSphere g := fun i ↦
    frameTransport g r_cov hr_cov_pos (U i) (V i) (u i) (hprops i).2.2.2.1 (hprops i).2.2.2.2
      zDir hzDir_props
  obtain ⟨F, hF_meas, hF_out, hF_in⟩ := fold_ti_meas_eq g W hW_open V (fun i ↦ (hprops i).2.1) Ti
    fun i ↦ ti_continuousOn g r_cov hr_cov_pos (U i) (V i) (u i) (hprops i).1 (hprops i).2.1
      (hprops i).2.2.1 (hprops i).2.2.2.1 (hprops i).2.2.2.2 zDir hzOut hzDir_props
  refine ⟨fun x w ↦ F (x, w), hF_meas, r_cov, hr_cov_pos, fun w x hlt ↦ ?_⟩
  rw [hd] at hlt
  refine ⟨fun hEq ↦ hF_out (x, w) fun hW ↦ by
      have h0 : 0 < dist (baseProjection g w) x := hW.1
      rw [hEq, dist_self] at h0; exact lt_irrefl 0 h0, fun hNe ↦ ?_⟩
  have hqW : (x, w) ∈ W := ⟨dist_pos.mpr hNe, hlt⟩
  obtain ⟨i₁, hi₁⟩ := hcover (baseProjection g w)
  obtain ⟨i₀, hi₀V, hTeq⟩ := hF_in (x, w) hqW i₁ hi₁
  let z := zDir (x, w)
  have hzP := hzDir_props (x, w) hqW
  obtain ⟨N, hN_cont, hN_proj, hN_orth, hN_0, hN_L⟩ :=
    grid_normal_curve g U V u r_cov hr_cov_pos hcover hprops z i₀ (by rw [hzP.1]; exact hi₀V)
  have hzu : z.val.proj ∈ U i₀ := (hprops i₀).2.2.2.2 _ hi₀V (by
    change baseProjection g z ∈ Metric.ball (baseProjection g (x, w).2) r_cov
    rw [hzP.1, Metric.mem_ball, dist_self]; exact hr_cov_pos)
  have hrz := rotUnit_props g (U i₀) (u i₀) (hprops i₀).2.2.2.1 z hzu
  have hcs := pair_sq_eq_one g hzP.1.symm hrz.1.symm hrz.2
  let c : ℝ := lbDot g w z
  let s : ℝ := lbDot g w (rotI i₀ z)
  let v : ℝ → UnitSphere g := fun t ↦
    linCombUnit g (geodesicFlow g t z) (N t) (hN_proj t).symm (hN_orth t) c s hcs
  have hΦ_cont : Continuous (fun t : ℝ ↦ geodesicFlow g t z) :=
    (GrassmannianEquidistribution.UnitTangent.flow IB M).continuous continuous_id continuous_const
  have hv_cont : Continuous v := continuous_iff_continuousAt.mpr fun t₀ ↦
    (continuousAt_unitSphere_iff g).mpr (continuousAt_linear_comb_tangent g (a₀ := t₀)
      (u₁ := fun t ↦ (geodesicFlow g t z).val) (u₂ := fun t ↦ (N t).val)
      (c₁ := fun _ ↦ c) (c₂ := fun _ ↦ s) (fun t ↦ (hN_proj t).symm)
      (continuous_subtypeVal.continuousAt.comp hΦ_cont.continuousAt)
      (continuous_subtypeVal.continuousAt.comp hN_cont.continuousAt)
      continuousAt_const continuousAt_const)
  have hsub : ∀ {a b : UnitSphere g} (h1 : a = b) {n₁ n₂ : UnitSphere g} (h2 : n₁ = n₂)
      (hp1 : a.val.proj = n₁.val.proj) (hp2 : b.val.proj = n₂.val.proj),
      TotalSpace.mk' B a.val.proj (c • a.val.snd + s • (hp1.symm ▸ n₁.val.snd)) =
      TotalSpace.mk' B b.val.proj (c • b.val.snd + s • (hp2.symm ▸ n₂.val.snd)) := by
    intro a b h1 n₁ n₂ h2 _ _; subst h1; subst h2; rfl
  refine ⟨z, v, hzP.1, by rw [hd]; exact hzP.2.1, ?_, ?_, hv_cont, fun t ↦ ⟨rfl, ?_⟩⟩
  · have hv0 : v 0 = linCombUnit g z (rotI i₀ z) hrz.1.symm hrz.2 c s hcs :=
      Subtype.ext (hsub (Flow.map_zero_apply _ z) hN_0 (hN_proj 0).symm hrz.1.symm)
    rw [hv0]; exact linCombUnit_self_eq g hzP.1.symm hrz.1.symm hrz.2
  · dsimp only; rw [hTeq, hd]
    have hu1U : (endFlow (x, w)).val.proj ∈ U i₀ := (hprops i₀).2.2.2.2 _ hi₀V (by
      rw [Metric.mem_ball, dist_comm]
      change dist (baseProjection g w) (baseProjection g (endFlow (x, w))) < r_cov
      rw [hzP.2.1]; exact hlt)
    have hrp := rotUnit_props g (U i₀) (u i₀) (hprops i₀).2.2.2.1 (endFlow (x, w)) hu1U
    have hTi_val : Ti i₀ (x, w) =
        linCombUnit g (endFlow (x, w)) (rotI i₀ (endFlow (x, w))) hrp.1.symm hrp.2 c s hcs := by
      have hpm : (0 < dist (baseProjection g (x, w).2) (x, w).1 ∧
          dist (baseProjection g (x, w).2) (x, w).1 < r_cov) ∧
          baseProjection g (x, w).2 ∈ V i₀ := ⟨hqW, hi₀V⟩
      dsimp only [Ti, frameTransport]; rw [dite_eq_left hpm]
    rw [hTi_val]
    exact Subtype.ext (hsub rfl (hN_L (dist (baseProjection g w) x) dist_nonneg hlt)
      (hN_proj (dist (baseProjection g w) x)).symm hrp.1.symm)
  · have hpeq : (v t).val.proj = (geodesicFlow g t z).val.proj := rfl
    unfold lbDot; rw [dite_eq_left hpeq]
    change ⟪c • (geodesicFlow g t z).val.snd + s • ((hN_proj t).symm ▸ (N t).val.snd),
      (geodesicFlow g t z).val.snd⟫ = c
    have ho : ⟪(geodesicFlow g t z).val.snd, (hN_proj t).symm ▸ (N t).val.snd⟫ = 0 := by
      have h := hN_orth t; unfold lbDot at h; rw [dite_eq_left (hN_proj t).symm] at h; exact h
    rw [inner_add_left, real_inner_smul_left, real_inner_smul_left, real_inner_self_eq_norm_sq,
      (geodesicFlow g t z).property, one_pow, mul_one, real_inner_comm, ho, mul_zero, add_zero]

/-- The self-intersection of the endpoint current is bounded above by the angular energy
integrated against the conditional disintegration over area (`GE-S4-first`). -/
theorem angularLowerBound
    (g h : SmoothMetric B M) (χ : surfaceEuler B M < 0)
    (hg : NoConjugatePoints g) (o : M)
    (ν : FiniteMeasure (UnitSphere g))
    (hr : (ν : Measure (UnitSphere g)).map (reversal g) = (ν : Measure (UnitSphere g)))
    (hi : ∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) =
      (ν : Measure (UnitSphere g)))
    (hm : (ν : Measure (UnitSphere g)).map (baseProjection g) = (area g : Measure M))
    (κ : Kernel M (UnitSphere g)) (hk : IsMarkovKernel κ)
    (hd : ((area g : Measure M)).bind κ = (ν : Measure (UnitSphere g)))
    (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let S : Type _ := UnitSphere g
    let A₀ : Measure M := (area g : Measure M)
    let dot : S → S → ℝ := fun z w ↦
      if hEq : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0
    let sine : S → S → ℝ := fun z w ↦ Real.sqrt (1 - dot z w ^ 2)
    let J : ℝ := ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂A₀
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val,
                (boundary δ a).val * (boundary δ b).val)) →
        ∀ (α : (geodesicCurrents action).1), (endpointCurrent g p hp).2.2 ν α.val →
          ∀ D : {U : Set (E × E) // MeasurableSet U ∧ U ⊆ (currentIntersection action).1 ∧
            ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ U ∧
              ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)},
            (currentIntersection action).2 D α α ≤ ENNReal.ofReal J := by
  dsimp only
  intro e p hp hproj hdist deck boundary action hdeck hbdy hact α hα D
  obtain ⟨r₀, hr₀_pos, hnorm⟩ := exists_injRadius_pos g
  have hshort := exists_short_from_normal g r₀ hr₀_pos hnorm
  let s : ℝ := r₀ / 4
  have hs_pos : 0 < s := hshort.1
  obtain ⟨T, hT⟩ := exists_transport_witness g
  have hId := GrassmannianYangyang.shortIdentity g h χ hg o ν hr hi hm s hshort
    e p hp hproj hdist deck boundary action hdeck hbdy hact α hα D
  have hFatou := GrassmannianYangyang.crossingFatou g χ hg ν hr hi hm s T hshort hT
  have hDiff := GrassmannianYangyang.angularDifferentiation g χ hg (ν : Measure (UnitSphere g))
    κ T hT inferInstance hr hi hm ⟨hk, hd, hf⟩
  have hLim : Filter.liminf (fun ε ↦ ENNReal.ofReal (∫ z, ∫ w,
      (if lbDist g (baseProjection g z) (baseProjection g w) < ε then
        1 / (Real.pi * ε ^ 2) else 0) *
        Real.sqrt (1 - lbDot g z (T (baseProjection g z) w) ^ 2)
      ∂(ν : Measure (UnitSphere g)) ∂(ν : Measure (UnitSphere g)))) (𝓝[>] 0) =
      ENNReal.ofReal (∫ x, ∫ z, ∫ w,
        Real.sqrt (1 - lbDot g z w ^ 2) ∂κ x ∂κ x ∂(area g : Measure M)) :=
    (ENNReal.continuous_ofReal.continuousAt.tendsto.comp hDiff).liminf_eq
  have hmul : ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α ≤
      ENNReal.ofReal (s ^ 2) * ENNReal.ofReal (∫ x, ∫ z, ∫ w,
        Real.sqrt (1 - lbDot g z w ^ 2) ∂κ x ∂κ x ∂(area g : Measure M)) := by
    rw [← hId, ← hLim]
    exact hFatou
  have hs2_ne0 : ENNReal.ofReal (s ^ 2) ≠ 0 := (ENNReal.ofReal_pos.mpr (sq_pos_of_pos hs_pos)).ne'
  exact (ENNReal.mul_le_mul_iff_right hs2_ne0 ENNReal.ofReal_ne_top).mp hmul

end TransportAndMain

end GrassmannianYangyang.Provider
