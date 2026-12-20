module

public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnGeometry
public import Grassmannian.Geometry.UnitTangentBundle.Radial
import Grassmannian.Dynamics.Flow.LiftReturn
import Grassmannian.Dynamics.Flow.NondegenerateContinuation
import Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.Persistence.RadialTransfer
import all Grassmannian.Paper.Theorem_1_3.Proposition_4_4.Persistence.MarkedOrbits

/-! # Open sets of metrics with a nondegenerate return

The phase window is fixed by radial identification. The period may vary
and may be nonprime. We use metric interpolation, first countability and
the parameter-dependent spray from MarkedOrbits. All continuation takes
place on a transverse disk and requires only exclusion of the multiplier one.
-/

@[expose] public noncomputable section

open Bundle Filter Set TauCeti TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty

namespace Grassmannian.Surfaces.Alternative

open EmbeddedFlow ContMDiffRiemannianMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M
local notation "TM" => TangentBundle IB M
local notation "P" => ℝ × ℝ

/-- The reference metric may be changed without changing the ray. -/
theorem radial_comp (g h r : G) (z : g.Sphere) :
    h.radial r (g.radial h z) = g.radial r z := by
  let a := (Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd))⁻¹
  have ha : 0 < a := inv_pos.mpr (Real.sqrt_pos.mpr (h.pos _ _ (g.unit_ne_zero z)))
  apply Subtype.ext
  apply TotalSpace.mk_inj.mpr
  change (Real.sqrt (r.inner z.val.proj (a • z.val.snd) (a • z.val.snd)))⁻¹ • (a • z.val.snd) =
    (Real.sqrt (r.inner z.val.proj z.val.snd z.val.snd))⁻¹ • z.val.snd
  rw [r.fiber_square_smul, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq ha.le, mul_inv, smul_smul]
  congr 1
  field_simp [ha.ne']

variable [CompactSpace M] [T2Space M]

/-- Pass from a transverse disk for the conjugated flow to a return
chart on the actual unit sphere, with the same derivative. -/
private theorem radial_nondegenerate (r h : G) {x : r.Sphere} {T : ℝ}
    (hf : r.radialFlow h T x = x)
    (he : ∃ e : FlowCoordinates (r.radialFlow h) x P,
      e.Regular (IB).tangent (fun z ↦ (z.val : TM)) ∧
      DifferentiableAt ℝ (e.poincare T) 0 ∧
      ¬ Planar.Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap 1) :
    h.NondegenerateReturn (r.radial h x) T := by
  have ht : h.flow T (r.radial h x) = r.radial h x := by rw [← r.radial_forward, hf]
  have hi (y : h.Sphere) : h.normalizeVector (r.normalizeVector y.val) = y.val :=
    congrArg Subtype.val ((h.radial r).symm_apply_apply y)
  have hq : h.radial r (r.radial h x) = x := (r.radial h).symm_apply_apply x
  have he' : ∃ e : FlowCoordinates (r.radialFlow h) (h.radial r (r.radial h x)) P,
      e.Regular (IB).tangent (fun z ↦ (z.val : TM)) ∧
      DifferentiableAt ℝ (e.poincare T) 0 ∧
      ¬ Planar.Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap 1 := by rwa [hq]
  obtain ⟨e, hr, hd, hn⟩ := he'
  obtain ⟨D, hD, hg⟩ := FlowCoordinates.liftReturn
    (j := fun z : h.Sphere ↦ (z.val : TM)) (k := fun z : r.Sphere ↦ (z.val : TM))
    (h.radial r).isLocalHomeomorph (r.radial_backward h)
    (r.differentiable_normalize h (r.radial h x)) (fun _ ↦ rfl)
    (h.differentiable_normalize r _) (Eventually.of_forall hi) e hr
  intro hz
  have hm := (h.hasMultiplier_iff ht ⟨hD, hd.congr_of_eventuallyEq (hg T)⟩).mp hz
  rw [(hg T).fderiv_eq] at hm
  exact hn hm

variable [Fact (Module.finrank ℝ B = 2)]

/-- Start with a flow box at the marked vector. This construction does
not require a choice of orientation on the surface. -/
private theorem section_at (g : G) {φ : ℝ → Flow ℝ g.Sphere} (h0 : φ 0 = g.flow)
    (p : g.Sphere)
    (F : EmbeddedFlow (IB).tangent (fun z : g.Sphere ↦ (z.val : TM)) φ) :
    ∃ D : SectionFamily F, D.slice 0 0 = p := by
  have hbox : ∃ (e : FlowCoordinates (φ 0) p P) (A : TM → ℝ × P),
      ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ × P) 1 A p.val ∧
      e.toOpenPartialHomeomorph =ᶠ[𝓝 p] (A ∘ Subtype.val) ∧
      ContMDiffAt 𝓘(ℝ, P) (IB).tangent 1 (Subtype.val ∘ e.slice) 0 := by
    rw [h0]
    obtain ⟨e, Y, t, hs, hY, heY, ht, het⟩ := Dynamics.exists_smooth_surface_flowBox g p
    refine ⟨e, fun z ↦ (t z, Y z), ?_, ?_, hs.self_of_nhds.of_le (by simp)⟩
    · exact (ht.self_of_nhds.prodMk_space hY.self_of_nhds).of_le (by simp)
    · filter_upwards [het, heY] with z hz hz'
      exact Prod.ext hz hz'
  obtain ⟨e, A, ha, he, hs⟩ := hbox
  exact F.section_of_flowCoordinates e A ha he hs

/-- A marked return persists along any family whose conjugated flow is
jointly of class C¹. Only the central return is assumed nondegenerate. -/
private theorem continue_return (g : G) {h : ℝ → G} (h0 : h 0 = g)
    (p : g.Sphere) (t : ℝ) (ht : 0 < t) (hf : g.flow t p = p)
    (hn : g.NondegenerateReturn p t)
    (F : EmbeddedFlow (IB).tangent (fun z : g.Sphere ↦ (z.val : TM))
      (fun s : ℝ ↦ g.radialFlow (h s))) :
    ∃ (x : ℝ → g.Sphere) (T : ℝ → ℝ),
      Tendsto (fun s ↦ (x s, T s)) (𝓝 0) (𝓝 (p, t)) ∧
      ∀ᶠ s in 𝓝 0, 0 < T s ∧
        (h s).flow (T s) (g.radial (h s) (x s)) = g.radial (h s) (x s) ∧
        (h s).NondegenerateReturn (g.radial (h s) (x s)) (T s) := by
  let φ := fun s : ℝ ↦ g.radialFlow (h s)
  have hbase : φ 0 = g.flow := by simpa only [φ, h0] using g.radialFlow_self
  obtain ⟨D, hD⟩ := section_at g hbase p F
  have hclose : φ 0 t (D.slice 0 0) = D.slice 0 0 := by rw [hbase, hD, hf]
  have hspec : ∀ d : FlowCoordinates (φ 0) (D.slice 0 0) P,
      d.Regular (IB).tangent (fun z ↦ (z.val : TM)) →
      ¬ Planar.Multiplier (fderiv ℝ (d.poincare t) 0).toLinearMap 1 := by
    rw [hD, hbase]
    exact fun d hr hm ↦ hn ⟨d, returnChart_of_regular g hf hr, hm⟩
  obtain ⟨d, hreg, hds, hdr⟩ := D.fiber.self_of_nhds
  specialize hspec d hreg
  rw [D.poincare_eq hds hdr (fun _ ↦ t)] at hspec
  obtain ⟨C, T, hC, hT, hP, hnd⟩ := SectionFamily.continue_nondegenerate ht hclose hspec
  have hx : Tendsto (fun s ↦ C.slice s 0) (𝓝 0) (𝓝 p) := by
    rw [← hD, ← hC]
    exact C.slice_tendsto.comp (tendsto_id.prodMk_nhds tendsto_const_nhds)
  refine ⟨fun s ↦ C.slice s 0, T, hx.prodMk_nhds (hT ▸ hP.smooth.continuousAt.tendsto), ?_⟩
  filter_upwards [hnd, hP.derivative, hP.closes, hP.eventually_pos, C.fiber]
    with s hn' hd hf' hp hsec
  obtain ⟨e, he, hsl, heq⟩ := hsec
  refine ⟨hp, ?_, radial_nondegenerate g (h s) hf' ⟨e, he, ?_⟩⟩
  · rw [← g.radial_forward, hf']
  · rw [C.poincare_eq hsl heq T]
    exact ⟨hd.1, hn'⟩

variable [SecondCountableTopology M]

/-- Persistence in an arbitrary open phase and period window, already
in the chart C² topology on smooth metrics. -/
theorem nondegenerateReturn_persists (g r : G)
    {p : g.Sphere} {t : ℝ} (ht : 0 < t) (hf : g.flow t p = p)
    (hn : g.NondegenerateReturn p t)
    {V : Set (r.Sphere × ℝ)} (hV : V ∈ 𝓝 (g.radial r p, t)) :
    ∀ᶠ h in @nhds G (chartCkTopology 2) g, ∃ (z : h.Sphere) (T : ℝ),
      0 < T ∧ h.flow T z = z ∧ h.NondegenerateReturn z T ∧ (h.radial r z, T) ∈ V := by
  let : TopologicalSpace G := chartCkTopology 2
  let U : Set G := {h | ∃ (z : h.Sphere) (T : ℝ),
    0 < T ∧ h.flow T z = z ∧ h.NondegenerateReturn z T ∧ (h.radial r z, T) ∈ V}
  change U ∈ 𝓝 g
  by_contra hu
  have hcl : g ∈ closure Uᶜ := by
    rw [closure_compl]
    exact fun hg ↦ hu (mem_interior_iff_mem_nhds.mp hg)
  have := chartC2FirstCountable (B := B) (M := M)
  obtain ⟨u, hbad, hlim⟩ := mem_closure_iff_seq_limit.mp hcl
  obtain ⟨k, s, H, _, hs, hH0, hH, hC2⟩ := interpolateMetrics hlim
  obtain ⟨x, T, hxt, hcont⟩ := continue_return g hH0 p t ht hf hn (c1RadialEmbedding g hC2)
  have hnear : Tendsto (fun a ↦ (g.radial r (x a), T a)) (𝓝 0) (𝓝 (g.radial r p, t)) :=
    (((g.radial r).continuous.tendsto p).comp hxt.fst_nhds).prodMk_nhds hxt.snd_nhds
  obtain ⟨i, ⟨hpos, hret, hnd⟩, hmem⟩ :=
    ((hs.eventually hcont).and ((hnear.comp hs).eventually hV)).exists
  have hgood : H (s i) ∈ U := by
    refine ⟨g.radial (H (s i)) (x (s i)), T (s i), hpos, hret, hnd, ?_⟩
    rw [radial_comp]
    exact hmem
  exact hbad (k i) (hH i ▸ hgood)

/-- In a fixed reference sphere, meeting an open window by some
nondegenerate periodic vector is an open condition on the metric. -/
theorem isOpen_nondegenerateVectors (r : G) {W : Set r.Sphere} (hW : IsOpen W) :
    IsOpen {g : G | ∃ z ∈ NondegenerateVectors g, g.radial r z ∈ W} := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro g ⟨z, ⟨t, ht, hf, hn⟩, hz⟩
  have htop : chartCInftyTopology (I := IB) (M := M) ≤ chartCkTopology 2 :=
    antitone_chartCkTopology (by simp)
  have hV : Prod.fst ⁻¹' W ∈ 𝓝 (g.radial r z, t) :=
    (hW.preimage continuous_fst).mem_nhds hz
  have hcont := nondegenerateReturn_persists g r ht hf hn hV
  filter_upwards [hcont.filter_mono (nhds_mono htop)] with h hh
  obtain ⟨x, T, hpos, hret, hnd, hx⟩ := hh
  exact ⟨x, ⟨T, hpos, hret, hnd⟩, hx⟩

end Grassmannian.Surfaces.Alternative
