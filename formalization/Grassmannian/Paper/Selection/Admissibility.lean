module

public import Grassmannian.Paper.Selection.AdmissibleMetrics
public import Grassmannian.External.VolumeSpectrum
public import Grassmannian.Paper.Selection.SimultaneousPerturbation
public import Grassmannian.Paper.Preliminaries.ConformalBaire
import Grassmannian.Paper.Selection.CriticalTestDensity
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.Geometry.Riemannian.Topology
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Geometry.Manifold.SmoothApprox

/-! Openness and density of the strict tests in Proposition 3.7. -/

@[expose] public noncomputable section

open Filter MeasureTheory Set Module
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Bundle.ContMDiffRiemannianMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

/-- A primitive nondegenerate witness persists with the strict
arclength–area comparison. -/
theorem isOpen_testAdmissible (f : Tests) (ε : ℝ) : IsOpen (testAdmissible f ε) := by
  refine isOpen_iff_mem_nhds.mpr fun g hg ↦ ?_
  obtain ⟨γ, hp, hnd, ha⟩ := hg
  let F : C(M, ℝ) := ⟨f, f.contMDiff.continuous⟩
  let V := {q : G × g.Sphere × ℝ |
    (∫ x, F x ∂(q.1.areaProbability : Measure M)) - ε < g.segmentAverage F q}
  have hV : IsOpen V := isOpen_lt
    (((ProbabilityMeasure.continuous_integral_continuousMap F).comp
      (SmoothMetric.continuous_areaProbability B M)).comp continuous_fst |>.sub continuous_const)
    (g.continuous_segmentAverage F)
  have hv : (g, g.radial g γ.point, γ.period) ∈ V := by
    change _ - ε < g.segmentAverage F (g, g.radial g γ.point, γ.period)
    rwa [g.segmentAverage_eq F g γ.point γ.period_pos]
  filter_upwards [primitive_nondegenerate_persists g g γ hp hnd (hV.mem_nhds hv)]
    with h hh
  obtain ⟨δ, hprim, hreg, hstrict⟩ := hh
  refine ⟨δ, hprim, hreg, ?_⟩
  change _ - ε < g.segmentAverage F (h, h.radial g δ.point, δ.period) at hstrict
  rwa [g.segmentAverage_eq F h δ.point δ.period_pos] at hstrict

/-- The continuously varying widths along a fixed conformal ray give
primitive witnesses arbitrarily close to every metric in its class. -/
private theorem dense_primitive_test (g₀ : G) (f : Tests) {ε : ℝ} (hε : 0 < ε) :
    Dense {g : g₀.conformalClass | PrimitiveTestAbove g.val f ε} := by
  obtain ⟨c, hc, hS⟩ := externalVolumeSpectrum
  obtain ⟨model, hrealization, hweyl⟩ := hS B M
  obtain ⟨S⟩ := surfaceVolumeSpectrum_of_minMaxModel model hrealization hweyl
  let W := fun n : ℕ ↦ S.width (n + 1)
  have hreal : RealizedLengths W := by
    intro n g
    obtain ⟨k, m, γ, hk, hm, hp, -, he⟩ := S.realization (n + 1) (by omega) g
    exact ⟨k, m, γ, hk, hm, hp, he⟩
  have hscale (n : ℕ) : 0 < √((n : ℝ) + 1) := by positivity
  have hcont (n : ℕ) (g : G) : Continuous (fun t : ℝ ↦ W n (g.conformal (t • f))) := by
    have htop : chartCInftyTopology (I := IB) (M := M) ≤ chartCkTopology 0 :=
      antitone_chartCkTopology (by simp)
    have hray : @Continuous ℝ G _ (chartCkTopology 0) (fun t : ℝ ↦ g.conformal (t • f)) :=
      continuous_def.mpr fun U hU ↦ (g.continuous_conformal_ray f).isOpen_preimage U (htop U hU)
    exact @Continuous.comp ℝ G ℝ _ (chartCkTopology 0) _ _ _
      (S.continuity (n + 1) (by omega)) hray
  have hlim (g : G) : Tendsto (fun n ↦ W n g / √((n : ℝ) + 1)) atTop
      (𝓝 (c * √(g.area.mass : ℝ))) := by
    have hshift : Tendsto (fun n : ℕ ↦ n + 1) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ Nat.le_succ n) tendsto_id
    have h := ((S.weylLaw g).comp hshift).mul_const √(g.area.mass : ℝ)
    apply h.congr
    intro n
    simp only [Function.comp_apply, Nat.cast_add, Nat.cast_one, W]
    rw [Real.sqrt_mul (by positivity : 0 ≤ (n : ℝ) + 1)]
    have harea : 0 < (g.area.mass : ℝ) := by
      simpa [SmoothMetric.rayArea] using g.rayArea_pos (0 : Tests) 0
    field_simp [(Real.sqrt_pos.mpr harea).ne']
  exact dense_conformal_testAbove_of_critical g₀ f ε hε hc hscale hreal hcont hlim

/-- Every strict test has nondegenerate primitive witnesses densely
in each conformal class. -/
theorem dense_conformal_testAdmissible (g₀ : G) (f : Tests) {ε : ℝ} (hε : 0 < ε) :
    Dense {g : g₀.conformalClass | g.val ∈ testAdmissible f ε} := by
  intro x
  refine closure_minimal ?_ isClosed_closure (dense_primitive_test g₀ f hε x)
  rintro g ⟨γ, hp, ha⟩
  rw [mem_closure_iff]
  intro U hU hgU
  obtain ⟨V, hV, heq⟩ := isOpen_induced_iff.mp hU
  have hgV : g.val ∈ V := by
    change g ∈ Subtype.val ⁻¹' V
    rwa [heq]
  let F : C(M, ℝ) := ⟨f, f.contMDiff.continuous⟩
  let a := (∫ t in (0 : ℝ)..γ.period, F (g.val.base (g.val.flow t γ.point))) / γ.period
  let A := {h : G | (∫ x, F x ∂(h.areaProbability : Measure M)) < a + ε}
  have hA : IsOpen A := isOpen_lt
    ((ProbabilityMeasure.continuous_integral_continuousMap F).comp
      (SmoothMetric.continuous_areaProbability B M)) continuous_const
  have hgA : g.val ∈ A := ha
  obtain ⟨h, hh, hc, δ, hT, hprim, hn, hcurve⟩ :=
    conformal_perturb_primitive g.val γ hp ((hV.inter hA).mem_nhds ⟨hgV, hgA⟩)
  have hc' : h ∈ g₀.conformalClass := g₀.conformalClass_eq g.property ▸ hc
  have hhU : (⟨h, hc'⟩ : g₀.conformalClass) ∈ U := by
    rw [← heq]
    exact hh.1
  refine ⟨⟨h, hc'⟩, hhU, δ, hprim, hn, ?_⟩
  have he (t : ℝ) : h.base (h.flow t δ.point) = g.val.base (g.val.flow t γ.point) :=
    congrArg Bundle.TotalSpace.proj (hcurve t)
  have hbound := hh.2
  change (∫ x, F x ∂(h.areaProbability : Measure M)) < a + ε at hbound
  rw [hT]
  simp only [he]
  exact sub_lt_iff_lt_add.mpr hbound

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Smooth tests admit a countable family that is uniformly dense among
all continuous real-valued functions on the surface. -/
theorem exists_dense_smooth_tests :
    ∃ f : ℕ → Tests, Dense (range fun j ↦ (⟨f j, (f j).contMDiff.continuous⟩ : C(M, ℝ))) := by
  let A := {H : C(M, ℝ) | ContMDiff IB 𝓘(ℝ) ∞ H}
  have hs : Dense A := by
    intro H
    apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨u, hu, _⟩ := H.continuous.exists_contMDiff_approx IB ⊤
      continuous_const (fun _ ↦ hε)
    refine ⟨⟨u, u.contMDiff.continuous⟩, u.contMDiff.of_le (by simp), ?_⟩
    rw [dist_comm]
    by_cases hM : Nonempty M
    · exact ContinuousMap.dist_lt_iff_of_nonempty.mpr hu
    · let _ : IsEmpty M := not_nonempty_iff.mp hM
      have he : (⟨u, u.contMDiff.continuous⟩ : C(M, ℝ)) = H :=
        ContinuousMap.ext fun x ↦ isEmptyElim x
      rwa [he, dist_self]
  obtain ⟨D, hDA, hD, hd⟩ := hs.exists_countable_dense_subset
  obtain ⟨u, hu⟩ := hD.exists_eq_range hd.nonempty
  have hsmooth j : ContMDiff IB 𝓘(ℝ) ∞ (u j) := hDA (hu.symm ▸ mem_range_self j)
  have he : (fun j ↦ (⟨u j, (hsmooth j).continuous⟩ : C(M, ℝ))) = u :=
    funext fun _ ↦ ContinuousMap.ext fun _ ↦ rfl
  refine ⟨fun j ↦ ⟨u j, hsmooth j⟩, ?_⟩
  change Dense (range fun j ↦ (⟨u j, (hsmooth j).continuous⟩ : C(M, ℝ)))
  rw [he, ← hu]
  exact hd

/-- Proposition 3.7 applies to any fixed countable family of smooth tests.
Uniform density is needed separately for convex separation. -/
theorem admissibleMetrics_denseGδ (f : ℕ → Tests) :
    Dense (admissibleMetrics f) ∧ IsGδ (admissibleMetrics f) ∧
      ∀ g : G, Dense {h : g.conformalClass | h.val ∈ admissibleMetrics f} ∧
        IsGδ {h : g.conformalClass | h.val ∈ admissibleMetrics f} := by
  let _ := Grassmannian.smoothMetric_baire B M
  let A := fun j n : ℕ ↦ testAdmissible (f j) (1 / ((n : ℝ) + 1))
  have ho j n : IsOpen (A j n) := isOpen_testAdmissible _ _
  have hr (g : G) (j n : ℕ) : Dense (Subtype.val ⁻¹' A j n : Set g.conformalClass) :=
    dense_conformal_testAdmissible g (f j) (by positivity)
  have hd j n : Dense (A j n) := by
    intro g
    have hm := (hr g j n) ⟨g, g.mem_conformalClass_self⟩
    exact closure_mono (image_preimage_subset _ _)
      (image_closure_subset_closure_image continuous_subtypeVal ⟨_, hm, rfl⟩)
  have hgδ : IsGδ (admissibleMetrics f) :=
    IsGδ.iInter fun j ↦ IsGδ.iInter_of_isOpen (ho j)
  refine ⟨dense_of_mem_residual (countable_iInter_mem.mpr fun j ↦
    countable_iInter_mem.mpr fun n ↦ residual_of_dense_open (ho j n) (hd j n)), hgδ, fun g ↦ ?_⟩
  let _ := g.conformalClass_baire
  refine ⟨?_, hgδ.preimage continuous_subtypeVal⟩
  change Dense (Subtype.val ⁻¹' (⋂ j : ℕ, ⋂ n : ℕ, A j n) : Set g.conformalClass)
  simp only [preimage_iInter]
  exact dense_of_mem_residual (countable_iInter_mem.mpr fun j ↦ countable_iInter_mem.mpr fun n ↦
    residual_of_dense_open ((ho j n).preimage continuous_subtypeVal) (hr g j n))

/-- The admissible set for a uniformly dense smooth test family is dense
Gδ in the ambient metric space and in every conformal class. -/
theorem exists_denseGδ_admissibleMetrics :
    ∃ f : ℕ → Tests, Dense (range fun j ↦ (⟨f j, (f j).contMDiff.continuous⟩ : C(M, ℝ))) ∧
      Dense (admissibleMetrics f) ∧ IsGδ (admissibleMetrics f) ∧
      ∀ g : G, Dense {h : g.conformalClass | h.val ∈ admissibleMetrics f} ∧
        IsGδ {h : g.conformalClass | h.val ∈ admissibleMetrics f} := by
  obtain ⟨f, hf⟩ := exists_dense_smooth_tests (B := B) (M := M)
  exact ⟨f, hf, admissibleMetrics_denseGδ f⟩

end Grassmannian.Surfaces.Alternative
