module
import Optimization.Direct
public import Grassmannian.Paper.Theorem_1_3.Alternative.CriticalTestDensity
public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericApproximation
public import Grassmannian.Paper.Theorem_1_3.Alternative.OrientationCover
public import Grassmannian.Paper.Preliminaries.EquidistributionUpgrade
public import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Grassmannian.Geometry.Surface.ImmersedZero
import Grassmannian.Topology.ResidualHits
import Grassmannian.Paper.Preliminaries.ClosedGeodesics
import Grassmannian.MeasureTheory.Probability.Borel
import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.Geometry.Liouville.ConformalAreaRay
import all Grassmannian.Paper.Preliminaries.ExtendTests
import all Grassmannian.Paper.Theorem_1_3.Alternative.SingleTestDensity
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Baire.BaireMeasurable

@[expose] public noncomputable section
open Bundle TauCeti TauCeti.Manifold Filter Set Module MeasureTheory TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Optimization

open CriticalSelection Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

/-!
# Relative selection and rigidity
The marked perturbation, persistence and spectral argument below adapt the
captured Alternative proofs. They record membership in S before taking any
countable intersection. S need not be open in the space of metrics.
-/

/-- Saturation by smooth conformal changes. -/
def Saturated (S : Set G) : Prop :=
  ∀ g ∈ S, ∀ u : Tests, g.conformal u ∈ S

/-- The actual image of all smooth factors, carrying the induced metric topology. -/
def Slice (g : G) : Set G := range g.conformal

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem saturated_slice (g : G) : Saturated (Slice g) := by
  rintro _ ⟨u, rfl⟩ v
  exact ⟨u + v, (g.conformal_add u v).symm⟩

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem mem_slice (g : G) : g ∈ Slice g := ⟨0, g.conformal_zero⟩

variable {S : Set (SmoothMetric B M)} (hS : Saturated S)
include hS

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- The exceptional set is countable for the *given* mark. No assumption
about either the primitive period or its higher iterates enters. -/
theorem perturb_relative (g : G) (hg : g ∈ S) (z : g.Sphere) {T : ℝ} (hT : 0 < T)
    (hfix : g.flow T z = z) {U : Set G} (hU : U ∈ 𝓝 g) :
    ∃ h ∈ U, h ∈ S ∧ ∃ w : h.Sphere, w.val = z.val ∧ h.flow T w = w ∧ h.NondegenerateReturn w T := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let γ := fun t : ℝ ↦ g.base (g.flow t z)
  have hper : Function.Periodic γ T := by
    intro t
    simp only [γ, g.flow.map_add, hfix]
  have hv (t : ℝ) : mfderiv 𝓘(ℝ) IB γ t (1 : ℝ) ≠ 0 := by
    rw [← curveVelocity_apply]
    have h := g.unit_ne_zero (g.flow t z)
    rw [g.flow_is_velocity] at h
    exact h
  obtain ⟨f,hf,hr⟩ := exists_regular_zero_on_periodic_curve hT hper (g.smooth_base_orbit z) hv
  obtain ⟨A,hA,hgood⟩ := square_countable_exceptions g z hT hfix f hf hr
  have hev : ∀ᶠ s : ℝ in 𝓝 0, g.conformal (s • (f * f)) ∈ U := by
    apply (g.continuous_conformal_ray (f * f)).continuousAt.preimage_mem_nhds
    rwa [zero_smul, g.conformal_zero]
  obtain ⟨s,hs,hs'⟩ := ((mem_closure_iff_frequently.mp (hA.dense_compl ℝ 0)).and_eventually
    hev).exists
  exact ⟨_,hs',hS g hg _,hgood s hs⟩

/-- The interior here is ambient. Only its preimage has to be dense in S. -/
theorem test_mem_closure {q : S} {f : M → ℝ} (hf : Continuous f) {ε : ℝ}
    (he : TestAbove q.val f ε) :
    q ∈ closure {r : S | r.val ∈ interior {h : G | TestAbove h f ε}} := by
  let g := q.val
  let F : C(M, ℝ) := ⟨f,hf⟩
  let W := {p : G × g.Sphere × ℝ |
    (∫ x, F x ∂(p.1.areaProbability : Measure M)) < g.segmentAverage F p + ε}
  have ho : IsOpen W := isOpen_lt
    ((ProbabilityMeasure.continuous_integral_continuousMap F).comp
      ((SmoothMetric.continuous_areaProbability B M).comp continuous_fst))
    ((g.continuous_segmentAverage F).add continuous_const)
  obtain ⟨γ,hγ⟩ := he
  let p := (g.radial g γ.point, γ.period)
  have hw : (g,p) ∈ W := by
    change _ < g.segmentAverage F (g, g.radial g γ.point, γ.period) + ε
    rw [g.segmentAverage_eq F g γ.point γ.period_pos]
    exact hγ
  have hh : {h : G | (h,p) ∈ W} ∈ 𝓝 g :=
    (ho.preimage (continuous_id.prodMk (continuous_const (y := p)))).mem_nhds hw
  rw [mem_closure_iff]
  intro U hu hg
  obtain ⟨V,hV,rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨h,⟨hhU,hhW⟩,hs,w,hw',hret,hnd⟩ :=
    perturb_relative hS g q.property γ.point γ.period_pos γ.apply_period (inter_mem (hV.mem_nhds hg) hh)
  have hr : h.radial g w = g.radial g γ.point :=
    Subtype.ext (congrArg g.normalizeVector hw')
  refine ⟨⟨h,hs⟩,hhU,mem_interior_iff_mem_nhds.mpr ?_⟩
  have hhit := (isOpen_nondegenerateMarked_total g ho).mem_nhds
    (x := h) ⟨w,γ.period,γ.period_pos,hret,hnd,by rw [hr]; exact hhW⟩
  filter_upwards [hhit] with k hk
  obtain ⟨v,T,ht,hf',_,hv⟩ := hk
  refine ⟨⟨v,T,ht,hf',k.exists_flow_ne v⟩,?_⟩
  change _ < g.segmentAverage F (k,k.radial g v,T) + ε at hv
  rw [g.segmentAverage_eq F k v ht] at hv
  exact hv

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Approximation on the same metric, at generic points of S. -/
theorem relativePeriodicApproximation :
    ∀ᶠ g : S in residual S, PeriodicApproximation g.val := by
  by_cases hG : Nonempty G
  case neg => exact Eventually.of_forall fun g ↦ (hG ⟨g.val⟩).elim
  obtain ⟨r⟩ := hG
  let _ : SecondCountableTopology r.Sphere := r.sphereSecondCountable
  let A := fun g : S ↦ g.val.radial r '' {z | ∃ T : ℝ, 0 < T ∧ g.val.flow T z = z}
  let D := fun g : S ↦ g.val.radial r '' NondegenerateVectors g.val
  have ho : ∀ W : Set r.Sphere, IsOpen W → IsOpen {g | ∃ y ∈ D g, y ∈ W} := by
    intro W hW
    simpa only [D, exists_mem_image, preimage_ofPred_eq] using!
      (isOpen_nondegenerateVectors r hW).preimage (continuous_subtypeVal (p := (· ∈ S)))
  have hpert : ∀ g, ∀ y ∈ A g, g ∈ closure {h | y ∈ D h} := by
    rintro g _ ⟨z,⟨T,hT,hfix⟩,rfl⟩
    rw [mem_closure_iff]
    intro U hU hg
    obtain ⟨V,hV,rfl⟩ := isOpen_induced_iff.mp hU
    obtain ⟨h,hh,hs,w,hw,ht,hn⟩ := perturb_relative hS g.val g.property z hT hfix (hV.mem_nhds hg)
    refine ⟨⟨h,hs⟩,hh,w,⟨T,hT,ht,hn⟩,?_⟩
    exact Subtype.ext (congrArg r.normalizeVector hw)
  filter_upwards [residual_of_open_hits A D ho hpert] with g hg
  intro p hp
  have h : g.val.radial r p ∈ closure (g.val.radial r '' NondegenerateVectors g.val) :=
    hg ⟨p,hp,rfl⟩
  rw [← (g.val.radial r).image_closure] at h
  exact (g.val.radial r).injective.mem_set_image.mp h

omit [SecondCountableTopology M] in
/-- One conformal ray suffices in every open neighborhood relative to S. -/
theorem relative_dense_test
    {W : ℕ → G → ℝ} {scale : ℕ → ℝ} {c : ℝ} (f : Tests) (ε : ℝ) (hε : 0 < ε)
    (hc : 0 < c) (hscale : ∀ n, 0 < scale n)
    (hreal : RealizedLengths W)
    (hW : ∀ n (g : G), Continuous (fun t : ℝ ↦ W n (g.conformal (t • f))))
    (hlim : ∀ g : G, Tendsto (fun n ↦ W n g / scale n) atTop (𝓝 (c * √(g.area.mass : ℝ)))) :
    Dense {q : S | TestAbove q.val f ε} := by
  intro q
  let g := q.val
  rw [mem_closure_iff]
  intro U hU hg
  obtain ⟨V,hV,rfl⟩ := isOpen_induced_iff.mp hU
  let σ := fun t : ℝ ↦ g.conformal (t • f)
  have hu : σ ⁻¹' V ∈ 𝓝 (0 : ℝ) :=
    (g.continuous_conformal_ray f).continuousAt.preimage_mem_nhds
      (hV.mem_nhds (by simpa [σ] using (show g ∈ V from hg)))
  obtain ⟨δ, hδ, hδU⟩ := Metric.mem_nhds_iff.mp hu
  let R := fun (t a : ℝ) ↦ ∃ γ : (σ t).flow.PeriodicTrajectory,
    (∫ s in (0 : ℝ)..γ.period, f ((σ t).base ((σ t).flow s γ.point))) / γ.period = a
  let avg := fun t ↦ ∫ x, f x ∂((σ t).areaProbability : Measure M)
  obtain ⟨L, hL⟩ := exists_segment_models g f
  have h := exists_above_of_segments (R := R) (A := g.rayArea f) (mean := avg)
    (W := fun n t ↦ W n (σ t)) L hδ hε hc hscale (fun t _ ↦ g.rayArea_pos f t)
    (fun _ _ ↦ (g.contDiff_rayArea f).contDiffAt) (fun t _ ↦ g.hasDerivAt_rayArea f t)
    (fun n ↦ (hW n g).continuousOn) (fun n t _ ↦ hreal.pos n (σ t)) (hlim _) (hlim _) (by
      intro n t ht
      obtain ⟨k, m, γ, -, hm, he⟩ := hreal n (σ t)
      refine ⟨k, m, fun i ↦ (γ i).period, fun i ↦
        (∫ s in (0 : ℝ)..(γ i).period, f ((σ t).base ((σ t).flow s (γ i).point))) /
        (γ i).period, he, fun i ↦ ?_⟩
      exact ⟨hm i, (γ i).period_pos, ⟨γ i, rfl⟩, hL t (γ i)⟩)
  obtain ⟨t, ht, a, ⟨γ, rfl⟩, ha⟩ := h
  have htU : σ t ∈ V := hδU (by simpa [Real.dist_eq, abs_of_pos ht.1] using ht.2)
  exact ⟨⟨σ t,hS g q.property _⟩, htU, γ, ha⟩

/-- A countable choice of smooth tests is made after the parameter space is fixed. -/
theorem relative_single_test
    (h : ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f → ∀ ε : ℝ, 0 < ε →
      Dense {q : S | TestAbove q.val f ε}) :
    ∀ᶠ g : S in residual S, SingleTestUpper g.val := by
  let A := {H : C(M, ℝ) | ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ H}
  have hA : Dense A := by
    intro F
    apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨u, hu, _⟩ := F.continuous.exists_contMDiff_approx 𝓘(ℝ,B) ⊤
      continuous_const (fun _ ↦ hε)
    refine ⟨⟨u, u.contMDiff.continuous⟩, u.contMDiff.of_le (by simp), ?_⟩
    rw [dist_comm]
    exact ContinuousMap.dist_lt_iff_of_nonempty.mpr hu
  obtain ⟨D, hDA, hD, hd⟩ := hA.exists_countable_dense_subset
  have hall : ∀ᶠ g : S in residual S, ∀ H ∈ D, ∀ n : ℕ, TestAbove g.val H (1 / ((n : ℝ) + 1)) := by
    refine (eventually_countable_ball hD).mpr fun H hH ↦ eventually_countable_forall.mpr fun n ↦ ?_
    let δ := 1 / ((n : ℝ) + 1)
    let Z := interior {g : G | TestAbove g H δ}
    have hdZ : Dense ((Subtype.val : S → G) ⁻¹' Z) := fun q ↦
      closure_minimal (fun _ he ↦ test_mem_closure hS H.continuous he)
        isClosed_closure (h H (hDA hH) δ (by unfold δ; positivity) q)
    exact mem_of_superset (residual_of_dense_open (isOpen_interior.preimage continuous_subtypeVal)
      hdZ) (fun q hg ↦ (show q.val ∈ {g : G | TestAbove g H δ} from interior_subset hg))
  filter_upwards [hall] with q hg f hf ε hε
  let g := q.val
  let F : C(M, ℝ) := ⟨f, hf.continuous⟩
  have hδ : 0 < ε / 3 := by positivity
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  obtain ⟨H, hH, hdist⟩ := Metric.mem_closure_iff.mp (hd F) _ hδ
  obtain ⟨γ, hγ⟩ := hg H hH n
  have hb : ∀ x, dist (F x) (H x) ≤ ε / 3 := fun x ↦
    (ContinuousMap.dist_apply_le_dist x).trans hdist.le
  have h₁ := probIntegral_dist_le g.areaProbability F H hb
  have h₂ := probIntegral_dist_le ((symmetrizedOrbit g.reverse γ).map g.base) F H hb
  refine ⟨γ, ?_⟩
  change (∫ x, F x ∂g.areaProbability.toMeasure) ≤
    (∫ t in (0 : ℝ)..γ.period, F (g.base (g.flow t γ.point))) / γ.period + ε
  rw [projected_integral g γ H] at hγ
  rw [projected_integral g γ F]
  rw [Real.dist_eq, abs_le] at h₁ h₂
  linarith only [h₁.2, h₂.1, hγ, hn]

/-- Width continuity comes from min--max comparison. The three hypotheses here
are mathematical inputs and are not postulated as Lean axioms. -/
theorem relative_selected {W : ℕ → G → ℝ} (hmm : IsSurfaceMinmax W)
    (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ)))) :
    ∀ᶠ q : S in residual S, SingleTestUpper q.val ∧ PeriodicApproximation q.val := by
  obtain ⟨c,hc,hlim⟩ := hweyl
  refine Eventually.and (relative_single_test hS ?_) (relativePeriodicApproximation hS)
  intro f hf ε hε
  let F : Tests := ⟨f,hf⟩
  refine relative_dense_test hS (scale := fun n : ℕ ↦ √((n : ℝ) + 1)) F ε hε hc
    (fun _ ↦ by positivity) hreal ?_ hlim
  intro n g
  obtain ⟨T,hT⟩ := hmm n g
  exact (hT F).continuous F.contMDiff.continuous

omit hS in
/-- The deterministic part does not involve residual sets. -/
theorem rigid_selected (g : G) (hg : ¬g.noConjugatePoints) (hs : SingleTestUpper g)
    (ha : PeriodicApproximation g) : g.admissible = {g.liouville} := by
  obtain ⟨μ,hm,hc⟩ := hs.exists_admissible
  exact fixedMetric_wr g hg (((Alternative.supportInclusion_wr g μ hm).trans hc).trans
    (closure_minimal (fun p hp ↦ ha p hp) isClosed_closure))

/-- Relative Theorem 1.3, including its quantifier over all base-equidistributed sequences. -/
theorem relative_rigidity {W : ℕ → G → ℝ} (hmm : IsSurfaceMinmax W)
    (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ)))) :
    ∀ᶠ q : ↥{q : S | ¬q.val.noConjugatePoints} in residual _,
      q.val.val.admissible = {q.val.val.liouville} ∧
      ∀ γ : ℕ → q.val.val.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ q.val.val.base q.val.val.areaProbability →
        Tendsto (cumulative (fun j ↦ (γ j).period_pos)
          (fun j ↦ symmetrizedOrbit q.val.val.reverse (γ j))) atTop (𝓝 q.val.val.liouville) := by
  have ho : IsOpen {q : S | ¬q.val.noConjugatePoints} :=
    (closedNoConjugate (B := B) (M := M)).isOpen_compl.preimage continuous_subtypeVal
  have ht := tendsto_residual_of_isOpenMap continuous_subtypeVal ho.isOpenMap_subtypeVal
  filter_upwards [ht.eventually (relative_selected hS hmm hreal hweyl)] with q hq
  have hr := rigid_selected q.val.val q.property hq.1 hq.2
  refine ⟨hr, fun γ hb ↦ ?_⟩
  exact cumulative_tendsto_of_unique_admissible hr q.val.val.reverse_involutive
    q.val.val.flow_reverse γ
    ((projectedEquidistributed_iff γ q.val.val.reverse q.val.val.base
      q.val.val.base_reverse _).mp hb)

end Grassmannian.Optimization

