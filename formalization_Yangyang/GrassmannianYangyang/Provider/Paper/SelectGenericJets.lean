module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import Mathlib.Topology.Baire.Lemmas
import GrassmannianYangyang.Frozen.Paper.ExternalGenericJets
import GrassmannianYangyang.Library.Dynamics.SelectJetsFlowBox
import GrassmannianYangyang.Library.Dynamics.SelectJetsContact
import GrassmannianYangyang.Library.Dynamics.SelectJetsRealization
import GrassmannianYangyang.Library.Dynamics.SelectJetsTransverse
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MetricDependence
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff

/-!
# Provider for GE-S3-selectJets

Translates the registered Contreras chart genericity data (`GE-T2.11`) and the
symplectic return normal form (`GE-X-symplecticReturn`) into the frozen smooth
surface predicates `GenericJets` and `TransverseIntersections`.
-/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology RealInnerProductSpace ComplexConjugate
open scoped GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang.Library.Dynamics

namespace GrassmannianYangyang.Provider

universe u v

section TopologyBridge

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {M : Type v} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]

local notation "IE" => 𝓘(ℝ, E)
local notation "G" => SmoothMetric E M

private def MetricOpen (U : Set G) : Prop :=
  ∀ g : G, g ∈ U → ∃ (n k : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ),
    (k : WithTop ℕ∞) ≤ ∞ ∧ 0 < ε ∧
    (∀ i : Fin n, IsCompact (K i) ∧ K i ⊆ (chartAt E (p i)).target) ∧
    ∀ h : G, (∀ i : Fin n, ∀ d : ℕ, d ≤ k → ∀ x : E, x ∈ K i →
      ‖iteratedFDeriv ℝ d (h.toNondegenerateMetric.chartMetric (p i)) x -
       iteratedFDeriv ℝ d (g.toNondegenerateMetric.chartMetric (p i)) x‖ < ε) → h ∈ U

private def metricBall (g : G) (n k : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ) : Set G :=
  {h : G | ∀ i : Fin n, ∀ d : ℕ, d ≤ k → ∀ x : E, x ∈ K i →
    ‖iteratedFDeriv ℝ d (h.toNondegenerateMetric.chartMetric (p i)) x -
     iteratedFDeriv ℝ d (g.toNondegenerateMetric.chartMetric (p i)) x‖ < ε}

private theorem isOpen_of_metricOpen {U : Set G} (hU : MetricOpen U) : IsOpen U := by
  let _ : NormedAddCommGroup (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  rw [isOpen_iff_mem_nhds]
  intro g hg
  obtain ⟨n, k, p, K, ε, _, hε, hK, hsub⟩ := hU g hg
  have hten := (ContMDiffRiemannianMetric.tendsto_chartCk_iff (I := IE) (M := M) (k := ⊤)
    (l := 𝓝 g) (g := id) (g₀ := g)).mp tendsto_id
  have hall : ∀ i : Fin n, ∀ d : Fin (k + 1),
      ∀ᶠ h : G in 𝓝 g, ∀ x ∈ K i,
        ‖iteratedFDeriv ℝ d.val (h.toNondegenerateMetric.chartMetric (p i)) x -
         iteratedFDeriv ℝ d.val (g.toNondegenerateMetric.chartMetric (p i)) x‖ < ε := by
    intro i d
    have hu := hten (p i) d.val (le_top) (K i) (by simpa using (hK i).2) (hK i).1
    filter_upwards [Metric.tendstoUniformlyOn_iff.mp hu ε hε] with h hh x hx
    have hdist := hh x hx
    rw [dist_comm, dist_eq_norm] at hdist
    exact hdist
  have hev : ∀ᶠ h : G in 𝓝 g, h ∈ metricBall g n k p K ε := by
    have hfin : ∀ᶠ h : G in 𝓝 g, ∀ i : Fin n, ∀ d : Fin (k + 1), ∀ x ∈ K i,
        ‖iteratedFDeriv ℝ d.val (h.toNondegenerateMetric.chartMetric (p i)) x -
         iteratedFDeriv ℝ d.val (g.toNondegenerateMetric.chartMetric (p i)) x‖ < ε :=
      eventually_all.mpr fun i ↦ eventually_all.mpr fun d ↦ hall i d
    filter_upwards [hfin] with h hh i d hd x hx
    exact hh i ⟨d, Nat.lt_succ_of_le hd⟩ x hx
  exact Filter.mem_of_superset hev hsub

private theorem metricOpen_of_isOpen {U : Set G} (hU : IsOpen U) : MetricOpen U := by
  let _ : NormedAddCommGroup (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  intro g hg
  let B : Set (Set G) :=
    {S | ∃ (n k : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ),
      0 < ε ∧ (∀ i, IsCompact (K i) ∧ K i ⊆ (chartAt E (p i)).target) ∧
      S = metricBall g n k p K ε}
  let l : Filter G := Filter.generate B
  have hl : Tendsto id l (𝓝 g) := by
    rw [ContMDiffRiemannianMetric.tendsto_chartCk_iff (I := IE) (M := M) (k := ⊤)]
    intro x m _ K hKx hK
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    have hmem : metricBall g 1 m (fun _ ↦ x) (fun _ ↦ K) ε ∈ l :=
      Filter.mem_generate_of_mem ⟨1, m, fun _ ↦ x, fun _ ↦ K, ε, hε,
        fun _ ↦ ⟨hK, by simpa using hKx⟩, rfl⟩
    refine Filter.mem_of_superset hmem fun h hh z hz ↦ ?_
    have h1 := hh 0 m le_rfl z hz
    rwa [dist_comm, dist_eq_norm]
  have hUl : U ∈ l := hl (hU.mem_nhds hg)
  rw [Filter.mem_generate_iff] at hUl
  obtain ⟨t, htB, htf, htsub⟩ := hUl
  have hgood : ∀ S ∈ t, ∃ (n k : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ),
      0 < ε ∧ (∀ i, IsCompact (K i) ∧ K i ⊆ (chartAt E (p i)).target) ∧
      S = metricBall g n k p K ε := fun S hS ↦ htB hS
  -- Combine finitely many metricBalls into one by induction on the finite set `t`.
  have hcomb : ∀ (s : Set (Set G)), s.Finite → s ⊆ B →
      ∃ (n k : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ),
        0 < ε ∧ (∀ i, IsCompact (K i) ∧ K i ⊆ (chartAt E (p i)).target) ∧
        metricBall g n k p K ε ⊆ ⋂₀ s := by
    intro s hs
    refine Set.Finite.induction_on (motive := fun s _ ↦ s ⊆ B →
      ∃ (n k : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ),
        0 < ε ∧ (∀ i, IsCompact (K i) ∧ K i ⊆ (chartAt E (p i)).target) ∧
        metricBall g n k p K ε ⊆ ⋂₀ s) s hs (fun _ ↦ ?_) (fun {a s} _ _ ih hsub ↦ ?_)
    · refine ⟨0, 0, Fin.elim0, Fin.elim0, 1, zero_lt_one, fun i ↦ i.elim0, fun _ _ ↦ by simp⟩
    · obtain ⟨n₁, k₁, p₁, K₁, ε₁, hε₁, hK₁, ha⟩ := hsub (mem_insert a s)
      obtain ⟨n₂, k₂, p₂, K₂, ε₂, hε₂, hK₂, hs'⟩ := ih (subset_trans (subset_insert a s) hsub)
      refine ⟨n₁ + n₂, max k₁ k₂, Fin.append p₁ p₂, Fin.append K₁ K₂, min ε₁ ε₂,
        lt_min hε₁ hε₂, fun i ↦ ?_, fun h hh ↦ ?_⟩
      · refine Fin.addCases (fun j ↦ ?_) (fun j ↦ ?_) i
        · simpa [Fin.append_left] using hK₁ j
        · simpa [Fin.append_right] using hK₂ j
      · rw [sInter_insert, mem_inter_iff]
        refine ⟨?_, hs' fun j d hd x hx ↦ ?_⟩
        · rw [ha]
          intro j d hd x hx
          have h1 := hh (Fin.castAdd n₂ j) d (hd.trans (le_max_left k₁ k₂)) x
            (by simpa [Fin.append_left] using hx)
          simp only [Fin.append_left] at h1
          exact h1.trans_le (min_le_left ε₁ ε₂)
        · have h2 := hh (Fin.natAdd n₁ j) d (hd.trans (le_max_right k₁ k₂)) x
            (by simpa [Fin.append_right] using hx)
          simp only [Fin.append_right] at h2
          exact h2.trans_le (min_le_right ε₁ ε₂)
  obtain ⟨n, k, p, K, ε, hε, hK, hball⟩ := hcomb t htf htB
  exact ⟨n, k, p, K, ε, by simp, hε, hK, fun h hh ↦ htsub (hball hh)⟩

private theorem metricOpen_iff_isOpen (U : Set G) : MetricOpen U ↔ IsOpen U :=
  ⟨isOpen_of_metricOpen, metricOpen_of_isOpen⟩

private theorem dense_of_metricOpen_inter {U : Set G}
    (hinter : ∀ V : Set G, MetricOpen V → V.Nonempty → (U ∩ V).Nonempty) :
    Dense U := by
  rw [dense_iff_inter_open]
  intro V hV hVne
  obtain ⟨x, hxU, hxV⟩ := hinter V (metricOpen_of_isOpen hV) hVne
  exact ⟨x, hxV, hxU⟩

private theorem mem_residual_of_metricOpen_dense {U : ℕ → Set G}
    (hU : ∀ i : ℕ, MetricOpen (U i) ∧
      ∀ V : Set G, MetricOpen V → V.Nonempty → (U i ∩ V).Nonempty) :
    (⋂ i, U i) ∈ residual G :=
  countable_iInter_mem.mpr fun i ↦
    residual_of_dense_open (isOpen_of_metricOpen (hU i).1)
      (dense_of_metricOpen_inter (hU i).2)

end TopologyBridge

section EllipticGenericJets

open GrassmannianEquidistribution

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "P" => ℝ × ℝ

private abbrev CL : ℂ ≃L[ℝ] (ℝ × ℝ) := Complex.equivRealProdCLM

omit [Fact (finrank ℝ B = 2)] in
/-- Reparameterize a smooth surface flow box `e` by a `C^∞` local diffeomorphism `h : P → P`
fixing `0`, obtaining a new smooth flow box `e'` with `e'.slice u = e.slice (h u)`. -/
private theorem flowBox_reparam (g : SmoothMetric B M) {p : g.Sphere}
    (e : FlowCoordinates g.flow p P)
    (hsl : ∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun u ↦ (e.slice u).val) y)
    (Fp : TM → P) (hFp : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp z)
    (hFp_ev : e.project =ᶠ[𝓝 p] fun x ↦ Fp x.val)
    (h : P → P) (hh_nhds : ∀ᶠ y in 𝓝 (0 : P), ContDiffAt ℝ ∞ h y) (hh0 : h 0 = 0)
    (hdet : LinearMap.det (fderiv ℝ h 0).toLinearMap ≠ 0) :
    ∃ (e' : FlowCoordinates g.flow p P) (hinv : P → P) (Fp' : TM → P),
      (∀ u, e'.slice u = e.slice (h u)) ∧
      (∀ x, e'.project x = hinv (e.project x)) ∧
      (∀ x, e'.clock x = e.clock x) ∧
      (∀ᶠ y in 𝓝 (0 : P), ContDiffAt ℝ ∞ hinv y) ∧ hinv 0 = 0 ∧
      (hinv ∘ h =ᶠ[𝓝 (0 : P)] id) ∧ (h ∘ hinv =ᶠ[𝓝 (0 : P)] id) ∧
      (∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun u ↦ (e'.slice u).val) y) ∧
      (∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp' z) ∧
      (e'.project =ᶠ[𝓝 p] fun x ↦ Fp' x.val) ∧
      e'.RegularDisk (IB).tangent (fun w ↦ (w.val : TM)) := by
  have hh : ContDiffAt ℝ ∞ h 0 := hh_nhds.self_of_nhds
  let eh : P ≃L[ℝ] P :=
    (LinearEquiv.ofIsUnitDet (by
      rw [LinearMap.det_toMatrix (Basis.finTwoProd ℝ)]
      exact isUnit_iff_ne_zero.mpr hdet)).toContinuousLinearEquiv
  have heh_eq : eh.toContinuousLinearMap = fderiv ℝ h 0 := by
    apply ContinuousLinearMap.ext; intro v
    change (LinearEquiv.ofIsUnitDet (by
      rw [LinearMap.det_toMatrix (Basis.finTwoProd ℝ)]
      exact isUnit_iff_ne_zero.mpr hdet)).toLinearMap v = fderiv ℝ h 0 v
    simp [LinearEquiv.ofIsUnitDet]
  have hfderiv0 : HasFDerivAt h eh.toContinuousLinearMap 0 := by
    rw [heh_eq]; exact (hh.differentiableAt (by simp)).hasFDerivAt
  have hstrict : HasStrictFDerivAt h eh.toContinuousLinearMap 0 :=
    hh.hasStrictFDerivAt hfderiv0 (by norm_num)
  let φh := hstrict.toOpenPartialHomeomorph h
  let hinv : P → P := φh.symm
  have hhinv_cd_nhds : ∀ᶠ y in 𝓝 (0 : P), ContDiffAt ℝ ∞ hinv y := by
    change ∀ᶠ y in 𝓝 (0 : P), ContDiffAt ℝ ∞ (hstrict.localInverse h eh 0) y
    simpa [hh0] using eventually_contDiffAt_infty_localInverse hh_nhds hstrict
  have hhinv0 : hinv 0 = 0 := by
    change hstrict.localInverse h eh 0 0 = 0
    simpa [hh0] using hstrict.localInverse_apply_image
  have hleft : hinv ∘ h =ᶠ[𝓝 (0 : P)] id := hstrict.eventually_left_inverse
  have hright : h ∘ hinv =ᶠ[𝓝 (0 : P)] id := by
    have h1 := hstrict.eventually_right_inverse
    rw [hh0] at h1
    exact h1
  have h0_target : (0 : P) ∈ φh.target := by
    rw [← hh0]; exact φh.map_source (hstrict.mem_toOpenPartialHomeomorph_source)
  let e' : FlowCoordinates g.flow p P := {
    toOpenPartialHomeomorph :=
      e.toOpenPartialHomeomorph.trans ((OpenPartialHomeomorph.refl ℝ).prod φh.symm)
    mem := ⟨e.mem, ⟨trivial, by simpa [e.center_eq] using h0_target⟩⟩
    center := by
      change (e.clock p, hinv (e.project p)) = (0, 0)
      rw [e.clock_center, e.project_center, hhinv0]
    time := by
      have ht : Tendsto (fun w : ℝ × P ↦ (w.1, h w.2)) (𝓝 (0 : ℝ × P)) (𝓝 (0 : ℝ × P)) := by
        have h1 : ContinuousAt (fun w : ℝ × P ↦ (w.1, h w.2)) (0 : ℝ × P) :=
          continuousAt_fst.prodMk
            (ContinuousAt.comp (g := h) (f := Prod.snd) hh.continuousAt continuousAt_snd)
        have h2 := h1.tendsto
        have h0 : ((0 : ℝ × P).1, h (0 : ℝ × P).2) = (0 : ℝ × P) := by
          change ((0 : ℝ), h 0) = (0, 0); rw [hh0]
        rwa [h0] at h2
      exact ht.eventually e.time }
  have hsl' : ∀ᶠ y in 𝓝 (0 : P),
      ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun u ↦ (e'.slice u).val) y := by
    have ht : Tendsto h (𝓝 (0 : P)) (𝓝 (0 : P)) := by simpa [hh0] using hh.continuousAt.tendsto
    filter_upwards [hh_nhds, ht.eventually hsl] with y hhy hsly
    exact ContMDiffAt.comp (g := fun u ↦ (e.slice u).val) (f := h) y hsly
      (contMDiffAt_iff_contDiffAt.mpr hhy)
  let Fp' : TM → P := fun z ↦ hinv (Fp z)
  have hFp0 : Fp p.val = 0 := by
    have h := hFp_ev.self_of_nhds
    simpa [e.project_center] using h.symm
  have hFp' : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp' z := by
    have ht : Tendsto Fp (𝓝 p.val) (𝓝 (0 : P)) := by
      simpa [hFp0] using hFp.self_of_nhds.continuousAt.tendsto
    filter_upwards [hFp, ht.eventually hhinv_cd_nhds] with z hFpz hhinvz
    exact (contMDiffAt_iff_contDiffAt.mpr hhinvz).comp z hFpz
  have hFp'_ev : e'.project =ᶠ[𝓝 p] fun x ↦ Fp' x.val :=
    hFp_ev.mono fun x hx ↦ congrArg hinv hx
  have hreg : e'.RegularDisk (IB).tangent (fun w ↦ (w.val : TM)) := by
    have hts : Tendsto e'.slice (𝓝 (0 : P)) (𝓝 p) := by
      simpa [e'.slice_zero] using e'.continuousAt_slice.tendsto
    have htv : Tendsto (fun u : P ↦ (e'.slice u).val) (𝓝 (0 : P)) (𝓝 p.val) := by
      simpa [e'.slice_zero] using hsl'.self_of_nhds.continuousAt.tendsto
    filter_upwards [hsl', htv.eventually hFp', hts.eventually hFp'_ev.eventually_nhds] with
      y hy hFpy hevy
    exact ⟨hy.mdifferentiableAt (by simp), Fp', hFpy.mdifferentiableAt (by simp), hevy⟩
  exact ⟨e', hinv, Fp', fun _ ↦ rfl, fun _ ↦ rfl, fun _ ↦ rfl, hhinv_cd_nhds, hhinv0, hleft, hright,
    hsl', hFp', hFp'_ev, hreg⟩

/-- From `externalGenericJets` return data at every periodic orbit, `g.SimpleReturns` holds. -/
private theorem simpleReturns_of_external (g : SmoothMetric B M)
    (hjet : ∀ c : ℝ → M, UnitLine g c → ∀ T : ℝ, 0 < T → Function.Periodic c T →
      ∃ (s : (Fin 2 → ℝ) → ℝ → M) (F : (Fin 2 → ℝ) → (Fin 2 → ℝ)),
        SectionReturn g c T s F ∧
        ∃ roots : Fin 2 → ℂ, Function.Injective roots ∧ ∀ i : Fin 2, EigenVec F (roots i)) :
    g.SimpleReturns := by
  intro γ
  let c : ℝ → M := fun t ↦ g.base (g.flow t γ.point)
  obtain ⟨hul, _⟩ := unitLine_of_flow g γ.point
  have hper : Function.Periodic c γ.period := fun t ↦ by
    simp only [c, SmoothMetric.base]
    exact congrArg (fun x : g.Sphere ↦ x.val.proj) (γ.periodic t)
  obtain ⟨s, F, hsr, roots, hinj, hroots⟩ := hjet c hul γ.period γ.period_pos hper
  obtain ⟨e₀, Fp₀, Fc₀, hsl₀, hFp₀, hFp₀_ev, hFc₀, hFc₀_ev⟩ :=
    exists_smooth_surface_flowBox g γ.point
  have hper_pt : g.flow γ.period γ.point = γ.point := by
    simpa [zero_add, (g.flow).map_zero'] using γ.periodic 0
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hspec⟩ :=
    sectionReturn_conjugacy g hper_pt hsr e₀ hsl₀ hFp₀ hFp₀_ev hFc₀ hFc₀_ev
  refine ⟨roots 0, roots 1, (hspec (roots 0)).mp (hroots 0), (hspec (roots 1)).mp (hroots 1), ?_⟩
  exact fun h ↦ absurd (hinj h) (by decide)

omit [Fact (finrank ℝ B = 2)] in
/-- Helper: `q = 1` and order-4 nonresonance from `jetQ` at an elliptic periodic orbit. -/
private theorem elliptic_q_eq_one_and_nonres (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory)
    (F : (Fin 2 → ℝ) → (Fin 2 → ℝ))
    (hspec : ∀ z : ℂ, EigenVec F z ↔ g.HasMultiplier γ.point γ.period z)
    (hell : ∀ z : ℂ, g.HasMultiplier γ.point γ.period z → z.im ≠ 0 ∧ ‖z‖ = 1)
    (roots : Fin 2 → ℂ) (hroots : ∀ i : Fin 2, EigenVec F (roots i))
    {q : ℕ} (a : Fin q → ℝ) (j : (Fin q → ℂ) → (Fin 2 → ℝ))
    (hcover : ∀ z : ℂ, EigenVec F z → ‖z‖ = 1 →
      ∃ i : Fin q, z = Complex.exp ((2 * Real.pi * a i : ℝ) * Complex.I) ∨
        z = conj (Complex.exp ((2 * Real.pi * a i : ℝ) * Complex.I)))
    (hnonres : ∀ ν : Fin q → ℤ, (∑ i, (ν i).natAbs) ∈ Icc 1 4 →
      ∏ i, Complex.exp ((2 * Real.pi * a i : ℝ) * Complex.I) ^ (ν i) ≠ 1)
    (hj_inj : Function.Injective (fderiv ℝ j 0)) :
    q = 1 ∧ ∀ z : ℂ, g.HasMultiplier γ.point γ.period z → ∀ k : ℕ, 1 ≤ k → k ≤ 4 → z ^ k ≠ 1 := by
  have hq_pos : 0 < q := by
    have hr0 := hroots 0
    have hnorm := (hell (roots 0) ((hspec _).mp hr0)).2
    obtain ⟨i, _⟩ := hcover (roots 0) hr0 hnorm
    exact Fin.pos i
  have hq_le : q ≤ 1 := by
    have hle := LinearMap.finrank_le_finrank_of_injective (f := (fderiv ℝ j 0).toLinearMap) hj_inj
    have h1 : finrank ℝ (Fin q → ℂ) = 2 * q := by
      have hC : finrank ℝ ℂ = 2 := by
        rw [CL.toLinearEquiv.finrank_eq]; simp
      rw [Module.finrank_pi_fintype, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        hC, smul_eq_mul, mul_comm]
    have h2 : finrank ℝ (Fin 2 → ℝ) = 2 := by simp
    omega
  have hq : q = 1 := by omega
  subst hq
  refine ⟨rfl, fun z hz k hk1 hk4 ↦ ?_⟩
  have heig : EigenVec F z := (hspec z).mpr hz
  have hnorm : ‖z‖ = 1 := (hell z hz).2
  obtain ⟨i, hi⟩ := hcover z heig hnorm
  have hi0 : i = 0 := Subsingleton.elim i 0
  subst hi0
  have hρk : Complex.exp ((2 * Real.pi * a 0 : ℝ) * Complex.I) ^ k ≠ 1 := by
    have h := hnonres (fun _ ↦ (k : ℤ)) (by simp [hk1, hk4])
    simpa [zpow_natCast] using h
  rcases hi with rfl | rfl
  · exact hρk
  · intro hzk
    apply hρk
    have h1 : conj (Complex.exp ((2 * Real.pi * a 0 : ℝ) * Complex.I) ^ k) = 1 := by
      simpa [map_pow] using hzk
    have h2 := congrArg conj h1
    simpa using h2

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
private theorem centerForm_partial_eq (eC : P ≃L[ℝ] (Fin 1 → ℂ))
    (α : (Fin 1 → ℂ) → (Fin 1 → ℂ) → ℝ) (f : P → ℝ) (w dir : P) (γ : ℝ → P) (t₀ : ℝ)
    (hγ0 : γ t₀ = w) (hγ_d : HasDerivAt γ dir t₀)
    (hev : (fun u : P ↦ α (eC (0, 1)) (eC u)) =ᶠ[𝓝 w] f) (hf_c1 : ContDiffAt ℝ 1 f w) :
    fderiv ℝ (α (eC (0, 1))) (eC w) (eC dir) = deriv (f ∘ γ) t₀ := by
  have hcomp_diff : DifferentiableAt ℝ (fun u : P ↦ α (eC (0, 1)) (eC u)) w :=
    (hf_c1.differentiableAt one_ne_zero).congr_of_eventuallyEq hev
  have hα_diff : DifferentiableAt ℝ (α (eC (0, 1))) (eC w) := by
    have h := (by simpa using hcomp_diff :
      DifferentiableAt ℝ (fun u : P ↦ α (eC (0, 1)) (eC u)) (eC.symm (eC w))).comp
        (eC w) eC.symm.differentiableAt
    have heq : (fun u ↦ α (eC (0, 1)) (eC u)) ∘ eC.symm = α (eC (0, 1)) := by funext z; simp
    simpa [heq] using h
  have hchain := (hα_diff.hasFDerivAt.comp w eC.hasFDerivAt).fderiv
  have hval : fderiv ℝ (α (eC (0, 1))) (eC w) (eC dir) = fderiv ℝ f w dir :=
    congrArg (fun L : P →L[ℝ] ℝ ↦ L dir) (hchain.symm.trans (Filter.EventuallyEq.fderiv_eq hev))
  have hcomp :=
    (hγ0.symm ▸ (hf_c1.differentiableAt one_ne_zero).hasFDerivAt).comp_hasDerivAt t₀ hγ_d
  rw [hγ0] at hcomp
  exact hval.trans hcomp.deriv.symm

omit [Fact (finrank ℝ B = 2)] in
/-- Convert `centerForm` at `q = 1` to `contactArea g φ_c =ᶠ[𝓝 0] -1`. -/
private theorem contactArea_of_centerForm (g : SmoothMetric B M) (p : M)
    (φ : P → g.Sphere) (hφ : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 3 (fun u ↦ (φ u).val) 0)
    (hp : (φ 0).val.proj = p)
    (d : (Fin 1 → ℂ) → B × B)
    (hd_ev : ∀ᶠ u : P in 𝓝 (0 : P),
      d (fun _ ↦ CL.symm u) = (extChartAt (IB).tangent ⟨p, 0⟩ (φ u).val))
    (hcf : let α := fun (u z : Fin 1 → ℂ) ↦
        chartComponents g p (d z).1 (d z).2 (fderiv ℝ d z u).1
      ∀ᶠ z in 𝓝 (0 : Fin 1 → ℂ), ∀ u v : Fin 1 → ℂ,
        fderiv ℝ (α v) z u - fderiv ℝ (α u) z v =
          ∑ i : Fin 1, ((u i).im * (v i).re - (u i).re * (v i).im)) :
    ∀ᶠ w in 𝓝 (0 : P), contactArea g φ w = -1 := by
  let eC : P ≃L[ℝ] (Fin 1 → ℂ) :=
    CL.symm.trans (ContinuousLinearEquiv.funUnique (Fin 1) ℝ ℂ).symm
  let a₀ : TM := ⟨p, 0⟩
  let QV : P → B × B := fun u ↦ extChartAt (IB).tangent a₀ (φ u).val
  let Q : P → B := fun u ↦ (QV u).1; let V : P → B := fun u ↦ (QV u).2
  have hp_mem : (φ 0).val.proj ∈ (chartAt B p).source := by rw [hp]; exact mem_chart_source B p
  have hQV : ContDiffAt ℝ 3 QV 0 :=
    contMDiffAt_iff_contDiffAt.mp
      ((contMDiffAt_extChartAt' (I := (IB).tangent) (x := a₀) (n := 3)
        ((TangentBundle.mem_chart_source_iff _ a₀).2 hp_mem)).comp 0 hφ)
  have hd_eq : (d ∘ eC) =ᶠ[𝓝 (0 : P)] QV := hd_ev
  have hd_cd : ContDiffAt ℝ 3 d 0 := by
    have h1 : ContDiffAt ℝ 3 (d ∘ eC) 0 := hQV.congr_of_eventuallyEq hd_eq
    have h2 : d = (d ∘ eC) ∘ eC.symm := by funext z; simp
    rw [h2]
    exact (show ContDiffAt ℝ 3 (d ∘ eC) (eC.symm 0) by simpa using h1).comp 0
      (eC.symm.contDiff.contDiffAt (x := (0 : Fin 1 → ℂ)))
  let α := fun (u z : Fin 1 → ℂ) ↦ chartComponents g p (d z).1 (d z).2 (fderiv ℝ d z u).1
  have hα_eq : ∀ v : P, (fun w : P ↦ α (eC v) (eC w)) =ᶠ[𝓝 (0 : P)]
      fun w ↦ contactOneForm g φ w v := by
    intro v
    have hch' : (fun w ↦ contactOneForm g φ w v) =ᶠ[𝓝 (0 : P)]
        fun w ↦ chartComponents g p (Q w) (V w) (fderiv ℝ Q w v) := by
      simpa [hp, a₀, Q, V, QV] using contactOneForm_chart_eq g φ 0 (hφ.of_le (by norm_num)) v
    have h1 : (fun w : P ↦ α (eC v) (eC w)) =ᶠ[𝓝 (0 : P)]
        fun w ↦ chartComponents g p (Q w) (V w) (fderiv ℝ Q w v) := by
      filter_upwards [hd_eq.eventually_nhds,
        (hQV.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 3)).eventually (by simp),
        (eC.continuous.continuousAt.tendsto.eventually
          ((hd_cd.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 3)).eventually (by simp)))] with
        w hdw hQVw hdw_cd
      have hfd_comp : fderiv ℝ (d ∘ eC) w = (fderiv ℝ d (eC w)).comp eC.toContinuousLinearMap :=
        ((hdw_cd.differentiableAt one_ne_zero).hasFDerivAt.comp w eC.hasFDerivAt).fderiv
      have hfd_Q : (fderiv ℝ d (eC w) (eC v)).1 = fderiv ℝ Q w v := by
        have h := congrArg (fun L : P →L[ℝ] B × B ↦ (L v).1)
          (hfd_comp.symm.trans (Filter.EventuallyEq.fderiv_eq hdw))
        have hQ_fd : fderiv ℝ Q w = (ContinuousLinearMap.fst ℝ B B).comp (fderiv ℝ QV w) :=
          ((ContinuousLinearMap.fst ℝ B B).hasFDerivAt.comp w
            (hQVw.differentiableAt one_ne_zero).hasFDerivAt).fderiv
        simpa [hQ_fd] using h
      have hdw0 : d (eC w) = QV w := hdw.self_of_nhds
      simp only [α, hdw0, hfd_Q]; rfl
    exact h1.trans hch'.symm
  have heC_t : Tendsto eC (𝓝 (0 : P)) (𝓝 (0 : Fin 1 → ℂ)) := by
    have h1 := (eC.continuous.continuousAt (x := (0 : P))).tendsto; rwa [map_zero] at h1
  have hform_c1 : ∀ v : P, ContDiffAt ℝ 1 (fun w ↦ contactOneForm g φ w v) 0 := fun v ↦
    contDiffAt_contactOneForm g φ 0 (hφ.of_le (by norm_num)) v
  filter_upwards [heC_t.eventually hcf,
    (hα_eq (1, 0)).eventually_nhds, (hα_eq (0, 1)).eventually_nhds,
    (hform_c1 (1, 0)).eventually (by simp), (hform_c1 (0, 1)).eventually (by simp)] with
    w hcfw hA_ev hB_ev hA_c1 hB_c1
  rcases w with ⟨x, y⟩
  have h1 := hcfw (eC (1, 0)) (eC (0, 1))
  have hrhs : ∑ i : Fin 1,
      ((eC (1, 0) i).im * (eC (0, 1) i).re - (eC (1, 0) i).re * (eC (0, 1) i).im) = -1 := by
    simp [eC, CL]
  rw [hrhs] at h1
  have hd_B : fderiv ℝ (α (eC (0, 1))) (eC (x, y)) (eC (1, 0)) =
      deriv (fun r ↦ contactOneForm g φ (r, y) (0, 1)) x :=
    centerForm_partial_eq eC α (fun u ↦ contactOneForm g φ u (0, 1)) (x, y) (1, 0)
      (fun r ↦ (r, y)) x rfl ((hasDerivAt_id x).prodMk (hasDerivAt_const x y)) hB_ev hB_c1
  have hd_A : fderiv ℝ (α (eC (1, 0))) (eC (x, y)) (eC (0, 1)) =
      deriv (fun r ↦ contactOneForm g φ (x, r) (1, 0)) y := by
    let α' : (Fin 1 → ℂ) → (Fin 1 → ℂ) → ℝ := fun _ z ↦ α (eC (1, 0)) z
    exact centerForm_partial_eq eC α' (fun u ↦ contactOneForm g φ u (1, 0)) (x, y) (0, 1)
      (fun r ↦ (x, r)) y rfl ((hasDerivAt_const y x).prodMk (hasDerivAt_id y)) hA_ev hA_c1
  change deriv (fun r ↦ contactOneForm g φ (r, y) (0, 1)) x -
      deriv (fun r ↦ contactOneForm g φ (x, r) (1, 0)) y = -1
  rw [← hd_B, ← hd_A]; exact h1

omit [Fact (finrank ℝ B = 2)] in
/-- If `e'` is a reparameterization of `e` with `e'.slice u = e.slice (h u)`,
`e'.project x = hinv (e.project x)`, `e'.clock x = e.clock x`, then
`e'.poincare T =ᶠ[𝓝 0] hinv ∘ e.poincare T ∘ h`. -/
private theorem poincare_reparam_conj (g : SmoothMetric B M) {p : g.Sphere} {T : ℝ}
    (hper : g.flow T p = p)
    (e e' : FlowCoordinates g.flow p P) (h hinv : P → P)
    (hslice : ∀ u, e'.slice u = e.slice (h u))
    (hproj : ∀ x, e'.project x = hinv (e.project x))
    (_hclock : ∀ x, e'.clock x = e.clock x)
    (hh_cont : ContinuousAt h 0) (hh0 : h 0 = 0) :
    e'.poincare T =ᶠ[𝓝 (0 : P)] fun u ↦ hinv (e.poincare T (h u)) := by
  have hht : Tendsto h (𝓝 (0 : P)) (𝓝 (0 : P)) := by
    have h1 := hh_cont.tendsto; rwa [hh0] at h1
  have hfl : Tendsto (fun u : P ↦ g.flow T (e.slice (h u))) (𝓝 (0 : P)) (𝓝 p) :=
    (e.end_tendsto hper).comp hht
  filter_upwards [hfl.eventually (e.toOpenPartialHomeomorph.open_source.mem_nhds e.mem)] with u _
  simp only [FlowCoordinates.poincare, hslice, hproj]

/-- Area preservation in `ℂ` coordinates from `det(D P (CL x)) = 1`. -/
private theorem symplectic_area_of_det_one (Pmap : P → P) (x : ℂ)
    (hP : DifferentiableAt ℝ Pmap (CL x))
    (hdet : LinearMap.det (fderiv ℝ Pmap (CL x)).toLinearMap = 1) (u v : ℂ) :
    let F : ℂ → ℂ := fun z ↦ CL.symm (Pmap (CL z))
    (fderiv ℝ F x u).im * (fderiv ℝ F x v).re - (fderiv ℝ F x u).re * (fderiv ℝ F x v).im =
      u.im * v.re - u.re * v.im := by
  intro F
  have hF : fderiv ℝ F x =
      (CL.symm.toContinuousLinearMap.comp (fderiv ℝ Pmap (CL x))).comp CL.toContinuousLinearMap :=
    ((CL.symm.hasFDerivAt.comp (CL x) hP.hasFDerivAt).comp x CL.hasFDerivAt).fderiv
  have hCL_apply : ∀ w : ℂ, CL w = (w.re, w.im) := fun _ ↦ rfl
  have hsymm_re : ∀ p : P, (CL.symm p).re = p.1 := fun _ ↦ rfl
  have hsymm_im : ∀ p : P, (CL.symm p).im = p.2 := fun _ ↦ rfl
  let A : P →L[ℝ] P := fderiv ℝ Pmap (CL x)
  have hA_exp : ∀ p : P, A p = p.1 • A (1, 0) + p.2 • A (0, 1) := fun p ↦ by
    have hp : p = p.1 • ((1, 0) : P) + p.2 • ((0, 1) : P) := by ext <;> simp
    conv_lhs => rw [hp]
    rw [map_add, map_smul, map_smul]
  have hdet' : (A (1, 0)).1 * (A (0, 1)).2 - (A (0, 1)).1 * (A (1, 0)).2 = 1 := by
    change (A.toLinearMap (1, 0)).1 * (A.toLinearMap (0, 1)).2 -
      (A.toLinearMap (0, 1)).1 * (A.toLinearMap (1, 0)).2 = 1
    rw [← det_prod_eq A.toLinearMap]; exact hdet
  have hu : fderiv ℝ F x u = CL.symm (A (CL u)) := by rw [hF]; rfl
  have hv : fderiv ℝ F x v = CL.symm (A (CL v)) := by rw [hF]; rfl
  rw [hu, hv, hsymm_re, hsymm_im, hsymm_re, hsymm_im, hA_exp (CL u), hA_exp (CL v)]
  simp only [Prod.smul_fst, Prod.smul_snd, Prod.fst_add, Prod.snd_add, smul_eq_mul, hCL_apply]
  calc (u.re * (A (1, 0)).2 + u.im * (A (0, 1)).2) * (v.re * (A (1, 0)).1 + v.im * (A (0, 1)).1) -
        (u.re * (A (1, 0)).1 + u.im * (A (0, 1)).1) * (v.re * (A (1, 0)).2 + v.im * (A (0, 1)).2)
      = ((A (1, 0)).1 * (A (0, 1)).2 - (A (0, 1)).1 * (A (1, 0)).2) *
          (u.im * v.re - u.re * v.im) := by ring
    _ = u.im * v.re - u.re * v.im := by rw [hdet', one_mul]

omit [Fact (finrank ℝ B = 2)] in
private theorem symplecticDiskReturn_of_darboux_flowBox (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) (ef : FlowCoordinates g.flow γ.point P)
    {Fpf : TM → P} {Fc₀ : TM → ℝ}
    (hslf : ∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (ef.slice w).val) y)
    (hFpf : ∀ᶠ z in 𝓝 γ.point.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fpf z)
    (hFpf_ev : ef.project =ᶠ[𝓝 γ.point] fun x ↦ Fpf x.val)
    (hFc₀ : ∀ᶠ z in 𝓝 γ.point.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc₀ z)
    (hFcf_ev : ef.clock =ᶠ[𝓝 γ.point] fun x ↦ Fc₀ x.val)
    (hreg_f : ef.RegularDisk (IB).tangent (fun w : g.Sphere ↦ (w.val : TM)))
    (hca_ef : ∀ᶠ u in 𝓝 (0 : P), contactArea g ef.slice u = -1) :
    g.SymplecticDiskReturn γ ef (fun z ↦ CL.symm (ef.poincare γ.period (CL z)))
      (fun z ↦ ef.returnTime γ.period (CL z)) := by
  have hper_pt : g.flow γ.period γ.point = γ.point := by
    simpa [zero_add, (g.flow).map_zero'] using γ.periodic 0
  let Pf : P → P := ef.poincare γ.period; let τf : P → ℝ := ef.returnTime γ.period
  obtain ⟨hPf_cd_nhds, hτf_cd_nhds⟩ :=
    contDiffAt_poincare_of_smooth_flowBox g hper_pt ef hslf hFpf hFpf_ev hFc₀ hFcf_ev
  have hPf_cd : ContDiffAt ℝ ∞ Pf 0 := hPf_cd_nhds.self_of_nhds
  have hPf0 : Pf 0 = 0 := by simp [Pf, FlowCoordinates.poincare, ef.slice_zero, hper_pt]
  have hτf0 : τf 0 = γ.period := by simp [τf, FlowCoordinates.returnTime, ef.slice_zero, hper_pt]
  have hPf_hit : ∀ᶠ u in 𝓝 (0 : P), ef.slice (Pf u) = g.flow (τf u) (ef.slice u) := by
    filter_upwards [(ef.end_tendsto hper_pt).eventually ef.flow_slice] with u hu
    have h1 := congrArg (g.flow (-ef.clock (g.flow γ.period (ef.slice u)))) hu
    rw [← (g.flow).map_add', neg_add_cancel, (g.flow).map_zero'] at h1
    have h2 : g.flow (-ef.clock (g.flow γ.period (ef.slice u))) (g.flow γ.period (ef.slice u)) =
        g.flow (τf u) (ef.slice u) := by
      rw [← (g.flow).map_add']; congr 1; simp [τf, FlowCoordinates.returnTime]; ring
    exact h1.trans h2
  have hPf_det : ∀ᶠ u in 𝓝 (0 : P), LinearMap.det (fderiv ℝ Pf u).toLinearMap = 1 := by
    have hPft : Tendsto Pf (𝓝 (0 : P)) (𝓝 (0 : P)) := by
      simpa [hPf0] using hPf_cd.continuousAt.tendsto
    filter_upwards [hca_ef, hPft.eventually hca_ef, hslf, hPft.eventually hslf,
      hPf_cd_nhds, hτf_cd_nhds, hPf_hit.eventually_nhds] with u hcau hcaPu hslu hslPu hPfu hτfu hhit
    have hpb1 := contactArea_pullback g ef.slice (ef.slice ∘ Pf) Pf (fun _ ↦ 0) u
      (hslPu.of_le (by norm_num)) (hPfu.of_le (by norm_num)) contDiffAt_const
      (Eventually.of_forall fun v ↦ by simp [(g.flow).map_zero'])
    have hpb2 := contactArea_pullback g ef.slice (ef.slice ∘ Pf) id τf u
      (hslu.of_le (by norm_num)) contDiffAt_id (hτfu.of_le (by norm_num)) hhit
    have hdet_id : LinearMap.det (fderiv ℝ (id : P → P) u).toLinearMap = 1 := by
      rw [fderiv_id]; exact LinearMap.det_id
    rw [hcaPu] at hpb1; simp only [id_eq] at hpb2; rw [hdet_id, one_mul, hcau] at hpb2; linarith
  refine ⟨hreg_f, by change CL.symm (Pf (CL 0)) = 0; rw [map_zero, hPf0, map_zero],
    by change τf (CL 0) = γ.period; rw [map_zero, hτf0], ?_⟩
  have hCLt : Tendsto CL (𝓝 (0 : ℂ)) (𝓝 (0 : P)) := by
    have h1 := (CL.continuous.continuousAt (x := (0 : ℂ))).tendsto; rwa [map_zero] at h1
  filter_upwards [hCLt.eventually hPf_cd_nhds, hCLt.eventually hτf_cd_nhds,
    hCLt.eventually hPf_hit, hCLt.eventually hPf_det] with x hPfx hτfx hhitx hdetx
  exact ⟨CL.symm.contDiff.contDiffAt.comp x (hPfx.comp x CL.contDiff.contDiffAt),
    hτfx.comp x CL.contDiff.contDiffAt, hhitx,
    symplectic_area_of_det_one Pf x (hPfx.differentiableAt (by simp)) hdetx⟩

omit [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] in
private theorem elliptic_flatJet_conj_P {Pf P₁ T₁ Tinf Tinf_inv G_P : P → P}
    (hP₁_cd : ContDiffAt ℝ ∞ P₁ 0) (hP₁0 : P₁ 0 = 0)
    (hT₁_cd : ContDiffAt ℝ 3 T₁ 0) (hT₁0 : T₁ 0 = 0)
    (hT₁_det0 : LinearMap.det (fderiv ℝ T₁ 0).toLinearMap = 1)
    (hTinf_cd : ContDiffAt ℝ ∞ Tinf 0) (hTinf0 : Tinf 0 = 0)
    (hTinf_inv_cd : ContDiffAt ℝ ∞ Tinf_inv 0) (hTinf_inv0 : Tinf_inv 0 = 0)
    (hTinf_left : Tinf_inv ∘ Tinf =ᶠ[𝓝 (0 : P)] id)
    (hG_P_cd : ContDiffAt ℝ 3 G_P 0) (hG_P0 : G_P 0 = 0)
    (hPf_conj : Pf =ᶠ[𝓝 (0 : P)] fun u ↦ Tinf_inv (P₁ (Tinf u)))
    (hflat_Tinf_T1 : FlatJetThree (Tinf - T₁))
    (hflat_P1T1 : FlatJetThree (P₁ ∘ T₁ - T₁ ∘ G_P)) :
    FlatJetThree (Pf - G_P) := by
  let eT₁ : P ≃L[ℝ] P :=
    (LinearEquiv.ofIsUnitDet (by
      rw [LinearMap.det_toMatrix (Basis.finTwoProd ℝ), hT₁_det0]; exact isUnit_one)
    ).toContinuousLinearEquiv
  have heT₁_eq : eT₁.toContinuousLinearMap = fderiv ℝ T₁ 0 := by
    apply ContinuousLinearMap.ext; intro v
    change (LinearEquiv.ofIsUnitDet (by
      rw [LinearMap.det_toMatrix (Basis.finTwoProd ℝ), hT₁_det0]; exact isUnit_one)).toLinearMap v =
      fderiv ℝ T₁ 0 v
    simp [LinearEquiv.ofIsUnitDet]
  have hT₁_fd0 : HasFDerivAt T₁ eT₁.toContinuousLinearMap 0 := by
    rw [heT₁_eq]; exact (hT₁_cd.differentiableAt (by norm_num)).hasFDerivAt
  have hT₁_strict := hT₁_cd.hasStrictFDerivAt hT₁_fd0 (by norm_num)
  let T₁_inv : P → P := hT₁_cd.localInverse hT₁_fd0 (by norm_num)
  have hT₁_inv_cd : ContDiffAt ℝ 3 T₁_inv 0 := by
    simpa [T₁_inv, hT₁0] using hT₁_cd.to_localInverse hT₁_fd0 (by norm_num)
  have hT₁_inv0 : T₁_inv 0 = 0 := by
    simpa [T₁_inv, hT₁0, ContDiffAt.localInverse] using hT₁_strict.localInverse_apply_image
  have hT₁_left : T₁_inv ∘ T₁ =ᶠ[𝓝 (0 : P)] id := hT₁_strict.eventually_left_inverse
  have hT₁_right : T₁ ∘ T₁_inv =ᶠ[𝓝 (0 : P)] id := by
    have h := hT₁_strict.eventually_right_inverse; rwa [hT₁0] at h
  have hflat_inv : FlatJetThree (Tinf_inv - T₁_inv) :=
    flatJetThree_inv (hTinf_cd.of_le (by norm_num)) hT₁_cd (hTinf_inv_cd.of_le (by norm_num))
      hT₁_inv_cd hTinf0 hT₁0 hTinf_inv0 hT₁_inv0 hTinf_left hT₁_right hflat_Tinf_T1
  have hflat_P1_diff : FlatJetThree (P₁ ∘ Tinf - T₁ ∘ G_P) := by
    have h1 : FlatJetThree (P₁ ∘ Tinf - P₁ ∘ T₁) :=
      flatJetThree_comp (hP₁_cd.of_le (by norm_num)) (hP₁_cd.of_le (by norm_num))
        (hTinf_cd.of_le (by norm_num)) hT₁_cd hTinf0 hT₁0
        ((flatJetThree_sub_iff (hP₁_cd.of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞))
          (hP₁_cd.of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞))).mpr fun _ _ ↦ rfl) hflat_Tinf_T1
    have hP1Tinf : ContDiffAt ℝ 3 (P₁ ∘ Tinf) 0 :=
      (hTinf0.symm ▸ hP₁_cd.of_le (by norm_num)).comp 0 (hTinf_cd.of_le (by norm_num))
    have hP1T1 : ContDiffAt ℝ 3 (P₁ ∘ T₁) 0 :=
      (hT₁0.symm ▸ hP₁_cd.of_le (by norm_num)).comp 0 hT₁_cd
    have hT1GP : ContDiffAt ℝ 3 (T₁ ∘ G_P) 0 := (hG_P0.symm ▸ hT₁_cd).comp 0 hG_P_cd
    rw [flatJetThree_sub_iff hP1Tinf hP1T1] at h1
    rw [flatJetThree_sub_iff hP1T1 hT1GP] at hflat_P1T1
    rw [flatJetThree_sub_iff hP1Tinf hT1GP]
    exact fun i hi ↦ (h1 i hi).trans (hflat_P1T1 i hi)
  have hcomp := flatJetThree_comp (hTinf_inv_cd.of_le (by norm_num)) hT₁_inv_cd
    ((hTinf0.symm ▸ hP₁_cd.of_le (by norm_num)).comp 0 (hTinf_cd.of_le (by norm_num)))
    ((hG_P0.symm ▸ hT₁_cd).comp 0 hG_P_cd)
    (by simp [hTinf0, hP₁0]) (by simp [hG_P0, hT₁0]) hflat_inv hflat_P1_diff
  have hG_Pt : Tendsto G_P (𝓝 (0 : P)) (𝓝 (0 : P)) := by
    simpa [hG_P0] using hG_P_cd.continuousAt.tendsto
  have hev : (Pf - G_P) =ᶠ[𝓝 (0 : P)] (Tinf_inv ∘ (P₁ ∘ Tinf) - T₁_inv ∘ (T₁ ∘ G_P)) := by
    filter_upwards [hPf_conj, hG_Pt.eventually hT₁_left] with u hfu hGu
    simp only [Pi.sub_apply, Function.comp_apply]
    have hGu' : T₁_inv (T₁ (G_P u)) = G_P u := hGu
    rw [hfu, hGu']
  rw [← iteratedFDeriv_eq_zero_iff_flatJetThree] at hcomp ⊢
  intro i hi; rw [(hev.iteratedFDeriv ℝ i).self_of_nhds]; exact hcomp i hi

omit [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] in
private theorem elliptic_flatJet_normalForm {Pf : P → P}
    {a : Fin 1 → ℝ} {β : Matrix (Fin 1) (Fin 1) ℝ} {G : (Fin 1 → ℂ) → (Fin 1 → ℂ)}
    (hPf_cd : ContDiffAt ℝ ∞ Pf 0) (hG_cd : ContDiffAt ℝ 3 G 0)
    (hflat_Pf_GP : FlatJetThree (Pf - fun u ↦ CL (G (fun _ ↦ CL.symm u) 0)))
    (hG_nf : FlatJetThree (G - fun z i ↦
      Complex.exp ((2 * Real.pi * (a i + ∑ l, β i l * ‖z l‖ ^ 2) : ℝ) * Complex.I) * z i)) :
    FlatJetThree ((fun z : ℂ ↦ CL.symm (Pf (CL z))) - fun z : ℂ ↦
      Complex.exp ((2 * Real.pi * (a 0 + β 0 0 * ‖z‖ ^ 2) : ℝ) * Complex.I) * z) := by
  let F_final : ℂ → ℂ := fun z ↦ CL.symm (Pf (CL z))
  let NF : ℂ → ℂ := fun z ↦
    Complex.exp ((2 * Real.pi * (a 0 + β 0 0 * ‖z‖ ^ 2) : ℝ) * Complex.I) * z
  let G_C : ℂ → ℂ := fun z ↦ G (fun _ ↦ z) 0
  let G_P : P → P := fun u ↦ CL (G (fun _ ↦ CL.symm u) 0)
  let eC : P ≃L[ℝ] (Fin 1 → ℂ) :=
    CL.symm.trans (ContinuousLinearEquiv.funUnique (Fin 1) ℝ ℂ).symm
  have hG_P_cd : ContDiffAt ℝ 3 G_P 0 :=
    eC.symm.contDiff.contDiffAt.comp 0
      ((show ContDiffAt ℝ 3 G (eC 0) by simpa using hG_cd).comp 0 eC.contDiff.contDiffAt)
  have hCL_c3 : ContDiffAt ℝ 3 (CL : ℂ → P) 0 :=
    (CL.contDiff.contDiffAt (x := (0 : ℂ))).of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞)
  have hflat_1 : FlatJetThree (F_final - G_C) := by
    have heq : (F_final - G_C) = CL.symm.toContinuousLinearMap ∘ ((Pf - G_P) ∘ CL) := by
      funext z
      change CL.symm (Pf (CL z)) - G (fun _ ↦ z) 0 =
        CL.symm (Pf (CL z) - CL (G (fun _ ↦ CL.symm (CL z)) 0))
      rw [map_sub, CL.symm_apply_apply, CL.symm_apply_apply]
    have hPG_c3 : ContDiffAt ℝ 3 (Pf - G_P) 0 :=
      (hPf_cd.of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞)).sub hG_P_cd
    have h1 : FlatJetThree ((Pf - G_P) ∘ CL - (0 : P → P) ∘ CL) :=
      flatJetThree_comp hPG_c3 contDiffAt_const hCL_c3 hCL_c3 (map_zero CL) (map_zero CL)
        (by simpa [G_P] using hflat_Pf_GP) ((flatJetThree_sub_iff hCL_c3 hCL_c3).mpr fun _ _ ↦ rfl)
    have h1' : FlatJetThree ((Pf - G_P) ∘ CL) := by simpa using h1
    rw [← iteratedFDeriv_eq_zero_iff_flatJetThree] at h1' ⊢
    intro i hi
    have hsub : ContDiffAt ℝ 3 ((Pf - G_P) ∘ CL) 0 :=
      ((map_zero CL).symm ▸ hPG_c3).comp 0 hCL_c3
    rw [heq, ContinuousLinearMap.iteratedFDeriv_comp_left _ hsub (by exact_mod_cast hi), h1' i hi]
    exact ContinuousMultilinearMap.ext fun _ ↦ by simp
  let diag1 : ℂ →L[ℝ] (Fin 1 → ℂ) :=
    (ContinuousLinearEquiv.funUnique (Fin 1) ℝ ℂ).symm.toContinuousLinearMap
  have hdiag_c3 : ContDiffAt ℝ 3 (diag1 : ℂ → (Fin 1 → ℂ)) 0 :=
    (diag1.contDiff.contDiffAt (x := (0 : ℂ))).of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞)
  let ev0 : (Fin 1 → ℂ) →L[ℝ] ℂ := ContinuousLinearMap.proj (0 : Fin 1)
  have hflat_2 : FlatJetThree (G_C - NF) := by
    let Dnf : (Fin 1 → ℂ) → (Fin 1 → ℂ) := G - fun z i ↦
      Complex.exp ((2 * Real.pi * (a i + ∑ l, β i l * ‖z l‖ ^ 2) : ℝ) * Complex.I) * z i
    have heq : (G_C - NF) = ev0 ∘ (Dnf ∘ diag1) := by
      funext z; simp [G_C, NF, ev0, Dnf, diag1]; rfl
    have hnf_cd : ContDiffAt ℝ 3 (fun z : Fin 1 → ℂ ↦ fun i : Fin 1 ↦
        Complex.exp ((2 * Real.pi * (a i + ∑ l, β i l * ‖z l‖ ^ 2) : ℝ) * Complex.I) * z i) 0 := by
      refine contDiffAt_pi.mpr fun i ↦ ?_
      have hsq : ContDiff ℝ ∞ (fun z : Fin 1 → ℂ ↦ ∑ l : Fin 1, β i l * ‖z l‖ ^ 2) :=
        ContDiff.sum fun l _ ↦
          contDiff_const.mul ((contDiff_apply ℝ (fun _ : Fin 1 ↦ ℂ) l).norm_sq ℝ)
      have hexp : ContDiff ℝ ∞ (fun z : Fin 1 → ℂ ↦
          Complex.exp ((2 * Real.pi * (a i + ∑ l : Fin 1, β i l * ‖z l‖ ^ 2) : ℝ) * Complex.I)) :=
        Complex.contDiff_exp.comp
          ((Complex.ofRealCLM.contDiff.comp
            (contDiff_const.mul (contDiff_const.add hsq))).mul contDiff_const)
      exact ((hexp.mul (contDiff_apply ℝ (fun _ : Fin 1 ↦ ℂ) i)).contDiffAt).of_le (by norm_num)
    have hDnf_cd : ContDiffAt ℝ 3 Dnf 0 := hG_cd.sub hnf_cd
    have h1 : FlatJetThree (Dnf ∘ diag1 - (0 : (Fin 1 → ℂ) → (Fin 1 → ℂ)) ∘ diag1) :=
      flatJetThree_comp hDnf_cd contDiffAt_const hdiag_c3 hdiag_c3 (map_zero diag1) (map_zero diag1)
        (by simpa [Dnf] using hG_nf) ((flatJetThree_sub_iff hdiag_c3 hdiag_c3).mpr fun _ _ ↦ rfl)
    have h1' : FlatJetThree (Dnf ∘ diag1) := by simpa using h1
    rw [← iteratedFDeriv_eq_zero_iff_flatJetThree] at h1' ⊢
    intro i hi
    have hsub : ContDiffAt ℝ 3 (Dnf ∘ diag1) 0 :=
      (show ContDiffAt ℝ 3 Dnf (diag1 0) by simpa using hDnf_cd).comp 0 hdiag_c3
    rw [heq, ContinuousLinearMap.iteratedFDeriv_comp_left _ hsub (by exact_mod_cast hi), h1' i hi]
    exact ContinuousMultilinearMap.ext fun _ ↦ by simp
  have hF_cd : ContDiffAt ℝ 3 F_final 0 :=
    ContDiffAt.comp (g := CL.symm) (f := Pf ∘ CL) (0 : ℂ)
      ((CL.symm.contDiff.contDiffAt (x := Pf (CL 0))).of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞))
      (((map_zero CL).symm ▸ (hPf_cd.of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞))).comp 0 hCL_c3)
  have hGC_cd : ContDiffAt ℝ 3 G_C 0 := by
    change ContDiffAt ℝ 3 (ev0 ∘ G ∘ diag1) 0
    exact ((ev0.contDiff.contDiffAt (x := G (diag1 0))).of_le
      (by norm_num : (3 : WithTop ℕ∞) ≤ ∞)).comp 0
        ((show ContDiffAt ℝ 3 G (diag1 0) by simpa using hG_cd).comp 0 hdiag_c3)
  have hNF_cd : ContDiffAt ℝ 3 NF 0 :=
    ((Complex.contDiff_exp.comp
      ((Complex.ofRealCLM.contDiff.comp (contDiff_const.mul (contDiff_const.add
        (contDiff_const.mul (contDiff_id.norm_sq ℝ))))).mul contDiff_const)).mul
      contDiff_id).contDiffAt.of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞)
  rw [flatJetThree_sub_iff hF_cd hGC_cd] at hflat_1
  rw [flatJetThree_sub_iff hGC_cd hNF_cd] at hflat_2
  rw [flatJetThree_sub_iff hF_cd hNF_cd]
  exact fun i hi ↦ (hflat_1 i hi).trans (hflat_2 i hi)

omit [Fact (finrank ℝ B = 2)] in
private theorem elliptic_darboux_reparam_chain (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory)
    (e₀ : FlowCoordinates g.flow γ.point P) {Fp₀ : TM → P} {Fc₀ : TM → ℝ}
    (hsl₀ : ∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (e₀.slice w).val) y)
    (hFp₀ : ∀ᶠ z in 𝓝 γ.point.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp₀ z)
    (hFp₀_ev : e₀.project =ᶠ[𝓝 γ.point] fun w ↦ Fp₀ w.val)
    (hFc₀ : ∀ᶠ z in 𝓝 γ.point.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc₀ z)
    (hFc₀_ev : e₀.clock =ᶠ[𝓝 γ.point] fun w ↦ Fc₀ w.val)
    (φ_c : P → g.Sphere) (hφ_c0 : φ_c 0 = γ.point)
    (hφ_c_cd : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 3 (fun u ↦ (φ_c u).val) 0)
    (hca_φc : ∀ᶠ w in 𝓝 (0 : P), contactArea g φ_c w = -1) :
    ∃ (e₁ ef : FlowCoordinates g.flow γ.point P) (Ψ Ψinv Tinf Tinf_inv : P → P) (Fp₁ Fpf : TM → P),
      (∀ u, e₁.slice u = e₀.slice (Ψ u)) ∧ (∀ x, e₁.project x = Ψinv (e₀.project x)) ∧
      (∀ x, e₁.clock x = e₀.clock x) ∧ (∀ u, ef.slice u = e₁.slice (Tinf u)) ∧
      (∀ x, ef.project x = Tinf_inv (e₁.project x)) ∧ (∀ x, ef.clock x = e₁.clock x) ∧
      ContDiffAt ℝ ∞ Ψ 0 ∧ Ψ 0 = 0 ∧ ContDiffAt ℝ ∞ Ψinv 0 ∧ Ψinv 0 = 0 ∧
      Ψ ∘ Ψinv =ᶠ[𝓝 (0 : P)] id ∧ ContDiffAt ℝ ∞ Tinf 0 ∧ Tinf 0 = 0 ∧
      ContDiffAt ℝ ∞ Tinf_inv 0 ∧ Tinf_inv 0 = 0 ∧ Tinf_inv ∘ Tinf =ᶠ[𝓝 (0 : P)] id ∧
      (∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (e₁.slice w).val) y) ∧
      (∀ᶠ z in 𝓝 γ.point.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp₁ z) ∧
      e₁.project =ᶠ[𝓝 γ.point] (fun w ↦ Fp₁ w.val) ∧
      (∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (ef.slice w).val) y) ∧
      (∀ᶠ z in 𝓝 γ.point.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fpf z) ∧
      ef.project =ᶠ[𝓝 γ.point] (fun w ↦ Fpf w.val) ∧
      ef.RegularDisk (IB).tangent (fun w : g.Sphere ↦ (w.val : TM)) ∧
      (∀ᶠ u in 𝓝 (0 : P), contactArea g ef.slice u = -1) ∧
      ContDiffAt ℝ 3 (fun w ↦ e₁.project (φ_c w)) 0 ∧
      LinearMap.det (fderiv ℝ (fun w ↦ e₁.project (φ_c w)) 0).toLinearMap = 1 ∧
      FlatJetThree (Tinf - fun w ↦ e₁.project (φ_c w)) := by
  let T₀ : P → P := fun w ↦ e₀.project (φ_c w); let τ₀ : P → ℝ := fun w ↦ e₀.clock (φ_c w)
  have hT₀0 : T₀ 0 = 0 := by simp [T₀, hφ_c0]
  have hφ_c_cont : Tendsto φ_c (𝓝 (0 : P)) (𝓝 γ.point) := by
    simpa only [hφ_c0] using
      ((show Topology.IsInducing (Subtype.val : g.Sphere → TM) from ⟨rfl⟩).continuousAt_iff.mpr
        hφ_c_cd.continuousAt).tendsto
  have hT₀_cd : ContDiffAt ℝ 3 T₀ 0 :=
    (contMDiffAt_iff_contDiffAt.mp
      ((hFp₀.self_of_nhds.of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞)).comp_of_eq hφ_c_cd
        (congrArg Subtype.val hφ_c0))).congr_of_eventuallyEq (hφ_c_cont.eventually hFp₀_ev)
  have hτ₀_cd : ContDiffAt ℝ 3 τ₀ 0 :=
    (contMDiffAt_iff_contDiffAt.mp
      ((hFc₀.self_of_nhds.of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞)).comp_of_eq hφ_c_cd
        (congrArg Subtype.val hφ_c0))).congr_of_eventuallyEq (hφ_c_cont.eventually hFc₀_ev)
  have hca_e0_ne : contactArea g e₀.slice 0 ≠ 0 := by
    have hpb := contactArea_pullback g e₀.slice φ_c T₀ τ₀ 0
      (by simpa [hT₀0] using hsl₀.self_of_nhds.of_le (by norm_num)) (hT₀_cd.of_le (by norm_num))
      (hτ₀_cd.of_le (by norm_num)) ((hφ_c_cont.eventually e₀.flow_slice).mono fun _ h ↦ h.symm)
    rw [hca_φc.self_of_nhds, hT₀0] at hpb; intro h0; rw [h0, mul_zero] at hpb; norm_num at hpb
  obtain ⟨Ψ, hΨ_cd_nhds, hΨ0, hΨ_det⟩ := smooth_darboux_reparam (contactArea g e₀.slice)
    (hsl₀.mono fun u hu ↦ contDiffAt_contactArea g e₀.slice u hu) hca_e0_ne
  have hΨ_det0 : LinearMap.det (fderiv ℝ Ψ 0).toLinearMap ≠ 0 := by
    have h := hΨ_det.self_of_nhds; intro h0; rw [h0, zero_mul] at h; norm_num at h
  obtain ⟨e₁, Ψinv, Fp₁, he₁_slice, he₁_proj, he₁_clock, hΨinv_cd_nhds, hΨinv0, _, hΨ_right,
    hsl₁, hFp₁, hFp₁_ev, _⟩ := flowBox_reparam g e₀ hsl₀ Fp₀ hFp₀ hFp₀_ev Ψ hΨ_cd_nhds hΨ0 hΨ_det0
  have hca_e1 : ∀ᶠ u in 𝓝 (0 : P), contactArea g e₁.slice u = -1 := by
    have hΨt : Tendsto Ψ (𝓝 (0 : P)) (𝓝 (0 : P)) := by
      simpa [hΨ0] using hΨ_cd_nhds.self_of_nhds.continuousAt.tendsto
    filter_upwards [hΨ_det, hΨt.eventually hsl₀, hΨ_cd_nhds] with u hdetu hslu hΨu
    rw [contactArea_pullback g e₀.slice e₁.slice Ψ (fun _ ↦ 0) u (hslu.of_le (by norm_num))
      (hΨu.of_le (by norm_num)) contDiffAt_const
      (Eventually.of_forall fun v ↦ by rw [he₁_slice v, (g.flow).map_zero']), hdetu]
  let T₁ : P → P := fun w ↦ e₁.project (φ_c w); let τ₁ : P → ℝ := fun w ↦ e₁.clock (φ_c w)
  have hT₁0 : T₁ 0 = 0 := by simp [T₁, hφ_c0]
  have hT₁_cd : ContDiffAt ℝ 3 T₁ 0 := by
    rw [show T₁ = Ψinv ∘ T₀ from funext fun w ↦ he₁_proj (φ_c w)]
    exact ((hT₀0.symm ▸ hΨinv_cd_nhds.self_of_nhds).of_le (by norm_num)).comp 0 hT₀_cd
  have hτ₁_cd : ContDiffAt ℝ 3 τ₁ 0 := by
    rw [show τ₁ = τ₀ from funext fun w ↦ he₁_clock (φ_c w)]; exact hτ₀_cd
  have hφc_eq1 : ∀ᶠ w in 𝓝 (0 : P), φ_c w = g.flow (τ₁ w) (e₁.slice (T₁ w)) :=
    (hφ_c_cont.eventually e₁.flow_slice).mono fun _ hw ↦ hw.symm
  have hT₁_det : ∀ᶠ w in 𝓝 (0 : P), LinearMap.det (fderiv ℝ T₁ w).toLinearMap = 1 := by
    have hT₁t : Tendsto T₁ (𝓝 (0 : P)) (𝓝 (0 : P)) := by
      simpa [hT₁0] using hT₁_cd.continuousAt.tendsto
    filter_upwards [hca_φc, hT₁t.eventually hca_e1, hT₁t.eventually hsl₁,
      (hT₁_cd.of_le (by norm_num : (2 : WithTop ℕ∞) ≤ 3)).eventually (by simp),
      (hτ₁_cd.of_le (by norm_num : (2 : WithTop ℕ∞) ≤ 3)).eventually (by simp),
      hφc_eq1.eventually_nhds] with w hca_w hca_e1w hsl1w hT1w hτ1w hφw
    have hpb :=
      contactArea_pullback g e₁.slice φ_c T₁ τ₁ w (hsl1w.of_le (by norm_num)) hT1w hτ1w hφw
    rw [hca_w, hca_e1w] at hpb; linarith
  obtain ⟨Tinf, hTinf_cd_nhds, hTinf0, hTinf_det, hflat_Tinf_T1⟩ :=
    smooth_symplectic_threeJet_realization T₁ hT₁_cd hT₁0 hT₁_det
  obtain ⟨ef, Tinf_inv, Fpf, hef_slice, hef_proj, hef_clock, hTinf_inv_cd_nhds, hTinf_inv0,
    hTinf_left, _, hslf, hFpf, hFpf_ev, hreg_f⟩ :=
    flowBox_reparam g e₁ hsl₁ Fp₁ hFp₁ hFp₁_ev Tinf hTinf_cd_nhds hTinf0
      (by rw [hTinf_det.self_of_nhds]; exact one_ne_zero)
  have hca_ef : ∀ᶠ u in 𝓝 (0 : P), contactArea g ef.slice u = -1 := by
    have hTt : Tendsto Tinf (𝓝 (0 : P)) (𝓝 (0 : P)) := by
      simpa [hTinf0] using hTinf_cd_nhds.self_of_nhds.continuousAt.tendsto
    filter_upwards [hTinf_det, hTt.eventually hca_e1, hTt.eventually hsl₁, hTinf_cd_nhds] with
      u hdetu hca1u hsl1u hTu
    rw [contactArea_pullback g e₁.slice ef.slice Tinf (fun _ ↦ 0) u (hsl1u.of_le (by norm_num))
      (hTu.of_le (by norm_num)) contDiffAt_const
      (Eventually.of_forall fun v ↦ by rw [hef_slice v, (g.flow).map_zero']), hdetu, hca1u, one_mul]
  exact ⟨e₁, ef, Ψ, Ψinv, Tinf, Tinf_inv, Fp₁, Fpf, he₁_slice, he₁_proj, he₁_clock, hef_slice,
    hef_proj, hef_clock, hΨ_cd_nhds.self_of_nhds, hΨ0, hΨinv_cd_nhds.self_of_nhds, hΨinv0,
    hΨ_right, hTinf_cd_nhds.self_of_nhds, hTinf0, hTinf_inv_cd_nhds.self_of_nhds, hTinf_inv0,
    hTinf_left, hsl₁, hFp₁, hFp₁_ev, hslf, hFpf, hFpf_ev, hreg_f, hca_ef, hT₁_cd,
    hT₁_det.self_of_nhds, hflat_Tinf_T1⟩

omit [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] in
private theorem elliptic_flatJet_P1T1 {F_c : (Fin 2 → ℝ) → (Fin 2 → ℝ)}
    {j : (Fin 1 → ℂ) → (Fin 2 → ℝ)} {G : (Fin 1 → ℂ) → (Fin 1 → ℂ)}
    {ψ₁ : (Fin 2 → ℝ) → P} {P₁ T₁ : P → P}
    (eC : P ≃L[ℝ] (Fin 1 → ℂ)) (heC : ∀ u, eC u = fun _ ↦ CL.symm u)
    (hFc0 : F_c 0 = 0) (hFc_cd : ContDiffAt ℝ 3 F_c 0)
    (hj0 : j 0 = 0) (hj_cd : ContDiffAt ℝ 3 j 0)
    (hG0 : G 0 = 0) (hG_cd : ContDiffAt ℝ 3 G 0)
    (hψ₁_cd : ContDiffAt ℝ 3 ψ₁ 0)
    (hψ₁_conj : ψ₁ ∘ F_c =ᶠ[𝓝 (0 : Fin 2 → ℝ)] P₁ ∘ ψ₁)
    (hconj_j : FlatJetThree (F_c ∘ j - j ∘ G))
    (hT₁_eq : ∀ u, T₁ u = ψ₁ (j (eC u))) :
    FlatJetThree (P₁ ∘ T₁ - T₁ ∘ fun u ↦ CL (G (fun _ ↦ CL.symm u) 0)) := by
  have heC_c3 : ContDiffAt ℝ 3 eC 0 :=
    (eC.contDiff.contDiffAt (x := (0 : P))).of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞)
  have hflat_eC := flatJetThree_comp ((hj0.symm ▸ hFc_cd).comp 0 hj_cd)
    ((hG0.symm ▸ hj_cd).comp 0 hG_cd) heC_c3 heC_c3 (map_zero eC) (map_zero eC) hconj_j
    ((flatJetThree_sub_iff heC_c3 heC_c3).mpr fun _ _ ↦ rfl)
  have hflat_ψ₁ := flatJetThree_comp hψ₁_cd hψ₁_cd
    ((show ContDiffAt ℝ 3 (F_c ∘ j) (eC 0) by simpa using (hj0.symm ▸ hFc_cd).comp 0 hj_cd).comp
      0 heC_c3)
    ((show ContDiffAt ℝ 3 (j ∘ G) (eC 0) by simpa using (hG0.symm ▸ hj_cd).comp 0 hG_cd).comp
      0 heC_c3)
    (by simp [hj0, hFc0]) (by simp [hG0, hj0])
    ((flatJetThree_sub_iff hψ₁_cd hψ₁_cd).mpr fun _ _ ↦ rfl) hflat_eC
  have hjeC_t : Tendsto (fun u : P ↦ j (eC u)) (𝓝 (0 : P)) (𝓝 (0 : Fin 2 → ℝ)) := by
    have hjeC_cd : ContDiffAt ℝ 3 (fun u : P ↦ j (eC u)) 0 :=
      (show ContDiffAt ℝ 3 j (eC 0) by simpa using hj_cd).comp 0 eC.contDiff.contDiffAt
    simpa [hj0] using hjeC_cd.continuousAt.tendsto
  have hev : (P₁ ∘ T₁ - T₁ ∘ fun u ↦ CL (G (fun _ ↦ CL.symm u) 0)) =ᶠ[𝓝 (0 : P)]
      (ψ₁ ∘ (F_c ∘ j ∘ eC) - ψ₁ ∘ (j ∘ G ∘ eC)) := by
    filter_upwards [hjeC_t.eventually hψ₁_conj] with u hu
    have hT₁_G : T₁ (CL (G (fun _ ↦ CL.symm u) 0)) = ψ₁ (j (G (eC u))) := by
      rw [hT₁_eq]
      have heq : eC (CL (G (fun _ ↦ CL.symm u) 0)) = G (eC u) := funext fun i ↦ by
        fin_cases i; rw [heC, heC]; exact CL.symm_apply_apply _
      rw [heq]
    change P₁ (T₁ u) - T₁ (CL (G (fun _ ↦ CL.symm u) 0)) =
      ψ₁ (F_c (j (eC u))) - ψ₁ (j (G (eC u)))
    rw [hT₁_eq u, hT₁_G]
    exact congrArg (· - _) (show ψ₁ (F_c (j (eC u))) = P₁ (ψ₁ (j (eC u))) from hu).symm
  rw [← iteratedFDeriv_eq_zero_iff_flatJetThree] at hflat_ψ₁ ⊢
  intro i hi; rw [(hev.iteratedFDeriv ℝ i).self_of_nhds]; exact hflat_ψ₁ i hi

omit [Fact (finrank ℝ B = 2)] in
private theorem elliptic_center_contactArea (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) (s : (Fin 2 → ℝ) → ℝ → M)
    (F_c : (Fin 2 → ℝ) → (Fin 2 → ℝ))
    (hsr : SectionReturn g (fun t ↦ g.base (g.flow t γ.point)) γ.period s F_c)
    (σ : (Fin 2 → ℝ) → g.Sphere) (j : (Fin 1 → ℂ) → (Fin 2 → ℝ))
    (eC : P ≃L[ℝ] (Fin 1 → ℂ)) (heC : ∀ u, eC u = fun _ ↦ CL.symm u)
    (hσ0 : σ 0 = γ.point)
    (hσ_flow : ∀ᶠ y in 𝓝 (0 : Fin 2 → ℝ), ∀ t : ℝ, liftedCurve (s y) t = (g.flow t (σ y)).val)
    (hσ_smooth : ContMDiffAt 𝓘(ℝ, Fin 2 → ℝ) (IB).tangent 3 (fun y ↦ (σ y).val) 0)
    (hj0 : j 0 = 0) (hj_cd : ContDiffAt ℝ 3 j 0)
    (hcf : ∀ᶠ z in 𝓝 (0 : Fin 1 → ℂ), ∀ u v : Fin 1 → ℂ,
      fderiv ℝ (fun w ↦ chartComponents g (g.base (g.flow 0 γ.point))
          ((velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w).1
          ((velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w).2
          (fderiv ℝ (velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w v).1) z u -
        fderiv ℝ (fun w ↦ chartComponents g (g.base (g.flow 0 γ.point))
          ((velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w).1
          ((velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w).2
          (fderiv ℝ (velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w u).1) z v =
        ∑ i, ((u i).im * (v i).re - (u i).re * (v i).im)) :
    let φ_c : P → g.Sphere := fun u ↦ σ (j (eC u))
    φ_c 0 = γ.point ∧ ContMDiffAt 𝓘(ℝ, P) (IB).tangent 3 (fun u ↦ (φ_c u).val) 0 ∧
      ∀ᶠ w in 𝓝 (0 : P), contactArea g φ_c w = -1 := by
  intro φ_c
  have hφ_c0 : φ_c 0 = γ.point := by simp [φ_c, hj0, hσ0]
  have hjeC_cd : ContDiffAt ℝ 3 (fun u : P ↦ j (eC u)) 0 :=
    (show ContDiffAt ℝ 3 j (eC 0) by simpa using hj_cd).comp 0 eC.contDiff.contDiffAt
  have hφ_c_cd : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 3 (fun u ↦ (φ_c u).val) 0 :=
    ContMDiffAt.comp (g := fun y ↦ (σ y).val) (f := fun u : P ↦ j (eC u)) (0 : P)
      (by simpa [hj0] using hσ_smooth) (contMDiffAt_iff_contDiffAt.mpr hjeC_cd)
  refine ⟨hφ_c0, hφ_c_cd, ?_⟩
  let c : ℝ → M := fun t ↦ g.base (g.flow t γ.point)
  have hp : (φ_c 0).val.proj = c 0 := by rw [hφ_c0]; dsimp [c]; rw [(g.flow).map_zero']; rfl
  have hd_ev : ∀ᶠ u : P in 𝓝 (0 : P),
      (velCoord (B := B) (c 0) ∘ s ∘ j) (fun _ ↦ CL.symm u) =
        extChartAt (IB).tangent ⟨c 0, 0⟩ (φ_c u).val := by
    have ht : Tendsto (fun u : P ↦ j (eC u)) (𝓝 (0 : P)) (𝓝 (0 : Fin 2 → ℝ)) := by
      simpa [hj0] using hjeC_cd.continuousAt.tendsto
    filter_upwards [ht.eventually hsr.2.2.2.choose_spec.2.2.2.2, ht.eventually hσ_flow] with
      u ⟨hulu, hmemu, _⟩ hσu
    have hlift_u : (φ_c u).val = liftedCurve (B := B) (s (j (eC u))) 0 := by
      simpa [φ_c, (g.flow).map_zero'] using (hσu 0).symm
    rw [hlift_u, extChartAt_tangent_liftedCurve (B := B) (c := s (j (eC u))) (t := 0)
      (a := ⟨c 0, 0⟩) rfl ((hulu.1 0).mdifferentiableAt (by simp)) hmemu, ← heC u]; rfl
  exact contactArea_of_centerForm g (c 0) φ_c hφ_c_cd hp (velCoord (B := B) (c 0) ∘ s ∘ j)
    hd_ev hcf

/-- Full elliptic `GenericJets` assembly at an elliptic periodic orbit `γ` from
`externalGenericJets` return and `jetQ` data. -/
private theorem elliptic_genericJets_of_jetQ (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory)
    (hell : ∀ z : ℂ, g.HasMultiplier γ.point γ.period z → z.im ≠ 0 ∧ ‖z‖ = 1)
    (s : (Fin 2 → ℝ) → ℝ → M) (F_c : (Fin 2 → ℝ) → (Fin 2 → ℝ))
    (hsr : SectionReturn g (fun t ↦ g.base (g.flow t γ.point)) γ.period s F_c)
    (roots : Fin 2 → ℂ) (hroots : ∀ i : Fin 2, EigenVec F_c (roots i))
    (q : ℕ) (a : Fin q → ℝ) (β : Matrix (Fin q) (Fin q) ℝ)
    (j : (Fin q → ℂ) → (Fin 2 → ℝ)) (G : (Fin q → ℂ) → (Fin q → ℂ))
    (hcover : ∀ z : ℂ, EigenVec F_c z → ‖z‖ = 1 →
      ∃ i : Fin q, z = Complex.exp ((2 * Real.pi * a i : ℝ) * Complex.I) ∨
        z = conj (Complex.exp ((2 * Real.pi * a i : ℝ) * Complex.I)))
    (hnonres : ∀ ν : Fin q → ℤ, (∑ i, (ν i).natAbs) ∈ Icc 1 4 →
      ∏ i, Complex.exp ((2 * Real.pi * a i : ℝ) * Complex.I) ^ (ν i) ≠ 1)
    (hβ_det : β.det ≠ 0) (hj0 : j 0 = 0) (hj_cd : ContDiffAt ℝ 3 j 0)
    (hj_inj : Function.Injective (fderiv ℝ j 0))
    (hcf : ∀ᶠ z in 𝓝 (0 : Fin q → ℂ), ∀ u v : Fin q → ℂ,
      fderiv ℝ (fun w ↦ chartComponents g (g.base (g.flow 0 γ.point))
          ((velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w).1
          ((velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w).2
          (fderiv ℝ (velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w v).1) z u -
        fderiv ℝ (fun w ↦ chartComponents g (g.base (g.flow 0 γ.point))
          ((velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w).1
          ((velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w).2
          (fderiv ℝ (velCoord (B := B) (g.base (g.flow 0 γ.point)) ∘ s ∘ j) w u).1) z v =
        ∑ i, ((u i).im * (v i).re - (u i).re * (v i).im))
    (hG_cd : ContDiffAt ℝ 3 G 0) (hconj_j : FlatJetThree (F_c ∘ j - j ∘ G))
    (hG_nf : FlatJetThree (G - fun z i ↦
      Complex.exp ((2 * Real.pi * (a i + ∑ l, β i l * ‖z l‖ ^ 2) : ℝ) * Complex.I) * z i)) :
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    (∀ z : ℂ, g.HasMultiplier γ.point γ.period z → ∀ k : ℕ, 1 ≤ k → k ≤ 4 → z ^ k ≠ 1) ∧
    ∃ (e : FlowCoordinates g.flow γ.point P) (F : ℂ → ℂ) (δ : ℂ → ℝ) (a₀ : ℝ)
      (β₀ : Matrix (Fin 1) (Fin 1) ℝ), g.SymplecticDiskReturn γ e F δ ∧
      (∀ᶠ y : P in 𝓝 (0 : P),
        ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w : P ↦ (e.slice w).val) y) ∧
      (∀ᶠ u : P in 𝓝 (0 : P), |contactArea g e.slice u| = 1) ∧ β₀.det ≠ 0 ∧
      FlatJetThree (F - fun z : ℂ ↦
        Complex.exp ((2 * Real.pi * (a₀ + β₀ 0 0 * ‖z‖ ^ 2) : ℝ) * Complex.I) * z) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hper_pt : g.flow γ.period γ.point = γ.point := by
    simpa [zero_add, (g.flow).map_zero'] using γ.periodic 0
  obtain ⟨e₀, Fp₀, Fc₀, hsl₀, hFp₀, hFp₀_ev, hFc₀, hFc₀_ev⟩ :=
    exists_smooth_surface_flowBox g γ.point
  obtain ⟨σ, ψ₀, _, hσ0, hσ_flow, hσ_smooth, hψ₀_def, hψ₀0, hψ₀_c3, _, hconj₀, hspec⟩ :=
    sectionReturn_conjugacy g hper_pt hsr e₀ hsl₀ hFp₀ hFp₀_ev hFc₀ hFc₀_ev
  obtain ⟨hq, hnonres_out⟩ := elliptic_q_eq_one_and_nonres g γ F_c hspec hell roots hroots
    a j hcover hnonres hj_inj
  subst hq; refine ⟨hnonres_out, ?_⟩
  let eC : P ≃L[ℝ] (Fin 1 → ℂ) := CL.symm.trans (ContinuousLinearEquiv.funUnique (Fin 1) ℝ ℂ).symm
  let φ_c : P → g.Sphere := fun u ↦ σ (j (eC u))
  obtain ⟨hφ_c0, hφ_c_cd, hca_φc⟩ := elliptic_center_contactArea g γ s F_c hsr σ j eC (fun _ ↦ rfl)
    hσ0 hσ_flow hσ_smooth hj0 hj_cd hcf
  obtain ⟨e₁, ef, Ψ, Ψinv, Tinf, Tinf_inv, Fp₁, Fpf, he₁_slice, he₁_proj, he₁_clock,
    hef_slice, hef_proj, hef_clock, hΨ_cd, hΨ0, hΨinv_cd, hΨinv0, hΨ_right, hTinf_cd, hTinf0,
    hTinf_inv_cd, hTinf_inv0, hTinf_left, hsl₁, hFp₁, hFp₁_ev, hslf, hFpf, hFpf_ev, hreg_f,
    hca_ef, hT₁_cd, hT₁_det0, hflat_Tinf_T1⟩ :=
    elliptic_darboux_reparam_chain g γ e₀ hsl₀ hFp₀ hFp₀_ev hFc₀ hFc₀_ev φ_c hφ_c0 hφ_c_cd hca_φc
  have hFcf_ev : ef.clock =ᶠ[𝓝 γ.point] fun x ↦ Fc₀ x.val :=
    hFc₀_ev.mono fun x hx ↦ (hef_clock x).trans ((he₁_clock x).trans hx)
  let Pf : P → P := ef.poincare γ.period; let P₁ : P → P := e₁.poincare γ.period
  let T₁ : P → P := fun w ↦ e₁.project (φ_c w)
  have hPf_cd : ContDiffAt ℝ ∞ Pf 0 := (contDiffAt_poincare_of_smooth_flowBox g hper_pt ef hslf
    hFpf hFpf_ev hFc₀ hFcf_ev).1.self_of_nhds
  have hP₁_cd : ContDiffAt ℝ ∞ P₁ 0 := (contDiffAt_poincare_of_smooth_flowBox g hper_pt e₁ hsl₁
    hFp₁ hFp₁_ev hFc₀ (hFc₀_ev.mono fun x hx ↦ (he₁_clock x).trans hx)).1.self_of_nhds
  let ψ₁ : (Fin 2 → ℝ) → P := fun y ↦ Ψinv (ψ₀ y)
  have hψ₁_cd : ContDiffAt ℝ 3 ψ₁ 0 :=
    (hψ₀0.symm ▸ (hΨinv_cd.of_le (by norm_num : (3 : WithTop ℕ∞) ≤ ∞))).comp 0 hψ₀_c3
  have hψ₁_conj : ψ₁ ∘ F_c =ᶠ[𝓝 (0 : Fin 2 → ℝ)] P₁ ∘ ψ₁ := by
    have hψ₁t : Tendsto ψ₁ (𝓝 (0 : Fin 2 → ℝ)) (𝓝 (0 : P)) := by
      simpa [show ψ₁ 0 = 0 by simp [ψ₁, hψ₀0, hΨinv0]] using hψ₁_cd.continuousAt.tendsto
    have hψ₀t : Tendsto ψ₀ (𝓝 (0 : Fin 2 → ℝ)) (𝓝 (0 : P)) := by
      simpa [hψ₀0] using hψ₀_c3.continuousAt.tendsto
    filter_upwards [hconj₀, hψ₁t.eventually (poincare_reparam_conj g hper_pt e₀ e₁ Ψ Ψinv
      he₁_slice he₁_proj he₁_clock hΨ_cd.continuousAt hΨ0), hψ₀t.eventually hΨ_right] with
      y hcy hP1y hΨy
    change Ψinv ((ψ₀ ∘ F_c) y) = e₁.poincare γ.period (ψ₁ y); rw [hcy, hP1y]
    simp only [Function.comp_apply, ψ₁, show Ψ (Ψinv (ψ₀ y)) = ψ₀ y from hΨy]
  let G_P : P → P := fun u ↦ CL (G (fun _ ↦ CL.symm u) 0)
  have hG0 : G 0 = 0 := funext fun i ↦ by simpa using congrFun (sub_eq_zero.mp hG_nf.1) i
  have hG_P_cd : ContDiffAt ℝ 3 G_P 0 := eC.symm.contDiff.contDiffAt.comp 0
    ((show ContDiffAt ℝ 3 G (eC 0) by simpa using hG_cd).comp 0 eC.contDiff.contDiffAt)
  have hflat_Pf_GP := elliptic_flatJet_conj_P hP₁_cd
    (by simp [P₁, FlowCoordinates.poincare, e₁.slice_zero, hper_pt])
    hT₁_cd (by rw [show φ_c 0 = γ.point from hφ_c0, e₁.project_center]) hT₁_det0
    hTinf_cd hTinf0 hTinf_inv_cd hTinf_inv0 hTinf_left hG_P_cd
    (by change CL (G 0 0) = 0; simp [hG0])
    (poincare_reparam_conj g hper_pt e₁ ef Tinf Tinf_inv hef_slice hef_proj hef_clock
      hTinf_cd.continuousAt hTinf0) hflat_Tinf_T1
    (elliptic_flatJet_P1T1 eC (fun _ ↦ rfl) hsr.2.2.1 hsr.2.2.2.choose_spec.2.1 hj0 hj_cd hG0 hG_cd
      hψ₁_cd hψ₁_conj hconj_j (fun u ↦ by simp [ψ₁, hψ₀_def, he₁_proj, φ_c]))
  exact ⟨ef, fun z ↦ CL.symm (Pf (CL z)), fun z ↦ ef.returnTime γ.period (CL z), a 0, β,
    symplecticDiskReturn_of_darboux_flowBox g γ ef hslf hFpf hFpf_ev hFc₀ hFcf_ev hreg_f hca_ef,
    hslf, hca_ef.mono fun u hu ↦ by rw [hu]; norm_num, hβ_det,
    elliptic_flatJet_normalForm hPf_cd hG_cd hflat_Pf_GP hG_nf⟩

end EllipticGenericJets

/-! ### Step 5: Main provider theorem `selectGenericJets` -/

/-- Provider for `GE-S3-selectJets`: for a closed connected smooth surface, the smooth metrics
having both generic return jets and transverse intersections form a residual set. -/
theorem selectGenericJets
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [ConnectedSpace M] :
    ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M),
      GenericJets g ∧ g.TransverseIntersections := by
  have hd : finrank ℝ B = 1 + 1 := Fact.out
  obtain ⟨U, hU, hgen⟩ :=
    externalGenericJets (E := B) (M := M) (r := ∞) 1 one_pos hd (by norm_num) le_rfl
  have hres : ⋂ i, U i ∈ residual (SmoothMetric B M) :=
    mem_residual_of_metricOpen_dense hU
  filter_upwards [hres] with g hg
  obtain ⟨htrans, hper_jet⟩ := hgen g hg
  refine ⟨⟨simpleReturns_of_external g (fun c hc T hT hper ↦ ?_), fun γ hell ↦ ?_⟩,
    transverseIntersections_of_external g (fun c hc T hT hper ↦ ?_) htrans⟩
  · obtain ⟨s, F, hsr, hroots, _⟩ := hper_jet c hc T hT hper
    exact ⟨s, F, hsr, hroots⟩
  · let c : ℝ → M := fun t ↦ g.base (g.flow t γ.point)
    obtain ⟨hul, _⟩ := unitLine_of_flow g γ.point
    have hper : Function.Periodic c γ.period := fun t ↦ by
      dsimp only [c]
      exact congrArg (fun x : g.Sphere ↦ x.val.proj) (γ.periodic t)
    obtain ⟨s, F_c, hsr, ⟨roots, _, hroots⟩, q, a, β, j, G,
      hcover, hnonres, hβ_det, hj0, hj_cd, hj_inj, hcf, hG_cd, hconj_j, hG_nf⟩ :=
      hper_jet c hul γ.period γ.period_pos hper
    exact elliptic_genericJets_of_jetQ g γ hell s F_c hsr roots hroots
      q a β j G hcover hnonres hβ_det hj0 hj_cd hj_inj hcf hG_cd hconj_j hG_nf
  · obtain ⟨s, F, hsr, _⟩ := hper_jet c hc T hT hper
    exact ⟨s, F, hsr⟩

end GrassmannianYangyang.Provider
