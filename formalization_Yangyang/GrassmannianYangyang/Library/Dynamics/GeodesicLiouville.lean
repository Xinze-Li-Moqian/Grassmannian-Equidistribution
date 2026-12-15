module

public import GrassmannianPorted.Paper.External.Liouville
import GrassmannianYangyang.Library.Dynamics.CartanLiouvilleMeasure
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Trajectory

/-!
# Liouville's theorem for the unit-speed geodesic flow on a closed surface

We prove that on every closed connected smooth Riemannian surface `(M, g)`, the unnormalized
Liouville integral `dA_g dθ` on the unit tangent bundle is invariant under every time map of the
unit-speed geodesic flow (`liouvilleIntegral_comp_flow`).

## Proof outline

1. `CartanLiouvilleMeasure.lean` proves that the geodesic spray flow on `TM` preserves the
   symplectic Cartan-Liouville measure `cartanLiouvilleMeasure` and disintegrates it into
   `riemannianVolume` on `M` and Lebesgue measure on `ℂ ≃ₗᵢ[ℝ] T_x M`.
2. Geodesic speed rescaling (`sprayFlow_smul`) identifies the spray flow at speed `r > 0` with
   the unit-speed geodesic flow at time `r * t`.
3. Integrating the radial-invariant lift of a nonnegative continuous test `F : C(g.Sphere, ℝ)`
   over the open annulus `{1 < ‖v‖_g < b}` via polar coordinates in `ℂ` and differentiating at
   `b = 1` by the fundamental theorem of calculus yields invariance of `External.liouvilleIntegral`.
-/

@[expose] public noncomputable section

open Bundle FiberBundle Filter MeasureTheory Module Real Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal InnerProductSpace Manifold Topology

namespace GrassmannianYangyang.Library.Dynamics

universe u v

section GeodesicLiouville

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]

/-! ### Step 4: Geodesic speed rescaling on `UnitTangent.sprayFlow` -/

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
private lemma sprayFlow_smul
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (t r : ℝ) (u : GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) :
    GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M t ⟨u.val.proj, r • u.val.snd⟩ =
      ⟨(GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M (r * t) u).val.proj,
        r • (GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M (r * t) u).val.snd⟩ := by
  rw [GrassmannianEquidistribution.UnitTangent.sprayFlow_eq,
    GrassmannianEquidistribution.UnitTangent.flow_val,
    GrassmannianEquidistribution.UnitTangent.sprayFlow_eq]
  have hdom (v : TangentSpace 𝓘(ℝ, B) u.val.proj) :
      geodesicInterval 𝓘(ℝ, B) M u.val.proj v = univ :=
    (isGeodesicallyCompleteAt_of_compactSpace (I := 𝓘(ℝ, B)) u.val.proj).geodesicInterval_eq_univ v
  have hbase : maximalGeodesic 𝓘(ℝ, B) M u.val.proj (r • u.val.snd) =
      (maximalGeodesic 𝓘(ℝ, B) M u.val.proj u.val.snd) ∘ (fun s ↦ r * s) := by
    funext s
    exact maximalGeodesic_smul (hdom (r • u.val.snd) ▸ mem_univ s)
  have hmd : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, B)
      (maximalGeodesic 𝓘(ℝ, B) M u.val.proj u.val.snd) (r * t) :=
    ((isGeodesicCurveOnFrom_maximalGeodesic_univ_of_compactSpace
      (I := 𝓘(ℝ, B)) u.val.proj u.val.snd).isGeodesicCurveOn.contMDiffOn.contMDiffAt
        univ_mem).mdifferentiableAt two_ne_zero
  rw [hbase]
  have hvel := curveVelocity_comp (I := 𝓘(ℝ, B))
    (γ := maximalGeodesic 𝓘(ℝ, B) M u.val.proj u.val.snd)
    (φ := fun s ↦ r * s) (hasDerivAt_const_mul r) hmd
  exact congrArg (TotalSpace.mk' B (maximalGeodesic 𝓘(ℝ, B) M u.val.proj u.val.snd (r * t))) hvel

/-! ### Step 5: Annulus polar disintegration and FTC at `b = 1` -/

omit [SecondCountableTopology M] in
private lemma continuous_integral_flow_angular
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : GrassmannianEquidistribution.SmoothMetric B M) (F : C(g.Sphere, ℝ)) :
    letI : MeasurableSpace g.Sphere := g.sphereMeasurable
    Continuous (fun p : ℝ × M ↦
      ∫ z, F (g.flow p.1 z) ∂(g.angular p.2 : Measure g.Sphere)) := by
  let _ : MeasurableSpace g.Sphere := g.sphereMeasurable
  have _ : BorelSpace g.Sphere := g.sphereBorel
  have _ : CompactSpace g.Sphere := g.sphere_compact
  have hflow_cont : Continuous (fun q : ℝ × g.Sphere ↦ F (g.flow q.1 q.2)) :=
    F.continuous.comp (g.flow.continuous continuous_fst continuous_snd)
  rw [continuous_iff_continuousAt]
  intro ⟨s₀, x₀⟩
  rw [Metric.continuousAt_iff']
  intro ε hε
  have hopen_tube : IsOpen {q : ℝ × g.Sphere | |F (g.flow q.1 q.2) - F (g.flow s₀ q.2)| < ε / 2} :=
    isOpen_lt (hflow_cont.sub (F.continuous.comp
      ((g.flow.continuous_toFun s₀).comp continuous_snd))).abs continuous_const
  obtain ⟨U, V, hUopen, -, hs₀U, hunivV, hUsub⟩ := generalized_tube_lemma
    (isCompact_singleton (x := s₀)) isCompact_univ hopen_tube (by
      rintro ⟨s, z⟩ ⟨hs, -⟩
      rcases mem_singleton_iff.mp hs with rfl
      simpa using half_pos hε)
  have hf0_cont : Continuous (fun x : M ↦
      ∫ z, F (g.flow s₀ z) ∂(g.angular x : Measure g.Sphere)) :=
    (ProbabilityMeasure.continuous_integral_boundedContinuousFunction
      (BoundedContinuousFunction.mkOfCompact
        (F.comp ⟨g.flow s₀, g.flow.continuous_toFun s₀⟩))).comp g.angular.continuous
  have hV : {x : M | dist (∫ z, F (g.flow s₀ z) ∂(g.angular x : Measure g.Sphere))
      (∫ z, F (g.flow s₀ z) ∂(g.angular x₀ : Measure g.Sphere)) < ε / 2} ∈ 𝓝 x₀ :=
    hf0_cont.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (half_pos hε))
  filter_upwards [prod_mem_nhds (hUopen.mem_nhds (hs₀U (mem_singleton s₀))) hV]
    with ⟨s, x⟩ ⟨hs, hx⟩
  have hpt : ∀ z : g.Sphere, |F (g.flow s z) - F (g.flow s₀ z)| < ε / 2 := fun z ↦
    hUsub (a := (s, z)) ⟨hs, hunivV (mem_univ z)⟩
  have hdiff1 : |∫ z, F (g.flow s z) ∂(g.angular x : Measure g.Sphere) -
      ∫ z, F (g.flow s₀ z) ∂(g.angular x : Measure g.Sphere)| ≤ ε / 2 := by
    have hint1 : Integrable (fun z ↦ F (g.flow s z)) (g.angular x : Measure g.Sphere) :=
      (F.continuous.comp (g.flow.continuous_toFun s)).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
    have hint2 : Integrable (fun z ↦ F (g.flow s₀ z)) (g.angular x : Measure g.Sphere) :=
      (F.continuous.comp (g.flow.continuous_toFun s₀)).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
    rw [← integral_sub hint1 hint2]
    calc |∫ z, (F (g.flow s z) - F (g.flow s₀ z)) ∂(g.angular x : Measure g.Sphere)|
        ≤ ∫ z, |F (g.flow s z) - F (g.flow s₀ z)| ∂(g.angular x : Measure g.Sphere) :=
          abs_integral_le_integral_abs
      _ ≤ ∫ _, (ε / 2) ∂(g.angular x : Measure g.Sphere) :=
          integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ abs_nonneg _)
            (integrable_const _) (Eventually.of_forall fun z ↦ (hpt z).le)
      _ = ε / 2 := by simp
  have hdiff2 : |∫ z, F (g.flow s₀ z) ∂(g.angular x : Measure g.Sphere) -
      ∫ z, F (g.flow s₀ z) ∂(g.angular x₀ : Measure g.Sphere)| < ε / 2 := by
    simpa [Real.dist_eq] using hx
  rw [Real.dist_eq]
  calc |∫ z, F (g.flow s z) ∂(g.angular x : Measure g.Sphere) -
        ∫ z, F (g.flow s₀ z) ∂(g.angular x₀ : Measure g.Sphere)|
      = |(∫ z, F (g.flow s z) ∂(g.angular x : Measure g.Sphere) -
          ∫ z, F (g.flow s₀ z) ∂(g.angular x : Measure g.Sphere)) +
         (∫ z, F (g.flow s₀ z) ∂(g.angular x : Measure g.Sphere) -
          ∫ z, F (g.flow s₀ z) ∂(g.angular x₀ : Measure g.Sphere))| := by ring_nf
    _ ≤ |∫ z, F (g.flow s z) ∂(g.angular x : Measure g.Sphere) -
          ∫ z, F (g.flow s₀ z) ∂(g.angular x : Measure g.Sphere)| +
        |∫ z, F (g.flow s₀ z) ∂(g.angular x : Measure g.Sphere) -
          ∫ z, F (g.flow s₀ z) ∂(g.angular x₀ : Measure g.Sphere)| := abs_add_le _ _
    _ < ε / 2 + ε / 2 := add_lt_add_of_le_of_lt hdiff1 hdiff2
    _ = ε := add_halves ε

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] in
private lemma continuousOn_smul_totalSpace
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    {A : Set (TangentBundle 𝓘(ℝ, B) M)} {c : TangentBundle 𝓘(ℝ, B) M → ℝ}
    (hc : ContinuousOn c A) :
    ContinuousOn
      (fun z : TangentBundle 𝓘(ℝ, B) M ↦ (⟨z.proj, c z • z.snd⟩ : TangentBundle 𝓘(ℝ, B) M))
      A := by
  intro z₀ hz₀
  set tr := trivializationAt B (TangentSpace 𝓘(ℝ, B)) z₀.proj
  have hz₀_base : z₀.proj ∈ tr.baseSet := FiberBundle.mem_baseSet_trivializationAt' z₀.proj
  have hz₀_src : z₀ ∈ tr.source := tr.mem_source.2 hz₀_base
  have hopen : tr.source ∈ 𝓝[A] z₀ :=
    nhdsWithin_le_nhds (tr.open_source.mem_nhds hz₀_src)
  refine (FiberBundle.continuousWithinAt_totalSpace B
      (fun z : TangentBundle 𝓘(ℝ, B) M ↦ (⟨z.proj, c z • z.snd⟩ : TangentBundle 𝓘(ℝ, B) M))).2 ?_
  refine ⟨(FiberBundle.continuous_proj _ _).continuousWithinAt, ?_⟩
  have heq : (fun z : TangentBundle 𝓘(ℝ, B) M ↦ (tr ⟨z.proj, c z • z.snd⟩).2) =ᶠ[𝓝[A] z₀]
      fun z : TangentBundle 𝓘(ℝ, B) M ↦ c z • (tr z).2 := by
    filter_upwards [hopen] with z hz
    have hzb : z.proj ∈ tr.baseSet := tr.mem_source.1 hz
    rw [tr.linear ℝ hzb |>.map_smul]
  have htr2 : ContinuousWithinAt (fun z : TangentBundle 𝓘(ℝ, B) M ↦ (tr z).2) A z₀ :=
    ((FiberBundle.continuousWithinAt_totalSpace B (id : TangentBundle 𝓘(ℝ, B) M → _)).1
      continuousWithinAt_id).2
  exact (hc z₀ hz₀ |>.smul htr2).congr_of_eventuallyEq heq (heq.self_of_nhdsWithin hz₀)

omit [SecondCountableTopology M] in
private lemma fiber_intervalIntegral_eq_angular
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : GrassmannianEquidistribution.SmoothMetric B M) (F : C(g.Sphere, ℝ)) (s : ℝ) (x : M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    letI : MeasurableSpace g.Sphere := g.sphereMeasurable
    (∫ θ in (0 : ℝ)..2 * π,
      F (g.flow s (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B))
        (M := M) ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ))) =
    (2 * π) * ∫ z, F (g.flow s z) ∂(g.angular x : Measure g.Sphere) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace g.Sphere := g.sphereMeasurable
  have _ : BorelSpace g.Sphere := g.sphereBorel
  have hlaw := GrassmannianEquidistribution.UnitTangent.integral_framedLaw
    (I := 𝓘(ℝ, B)) (M := M) ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩
    (F.comp ⟨g.flow s, g.flow.continuous_toFun s⟩)
  change _ = (2 * π) * ∫ z, (F.comp ⟨g.flow s, g.flow.continuous_toFun s⟩) z
    ∂(GrassmannianEquidistribution.UnitTangent.angularLaw (I := 𝓘(ℝ, B)) x : Measure g.Sphere)
  rw [GrassmannianEquidistribution.UnitTangent.angularLaw, hlaw]
  have hpi : (2 * π : ℝ) ≠ 0 := by positivity
  change _ = (2 * π) * ((∫ θ in (0 : ℝ)..2 * π,
    F (g.flow s (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B))
      (M := M) ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ))) / (2 * π))
  field_simp

omit [SecondCountableTopology M] in
private lemma continuous_liouvilleIntegral_flow
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [Nonempty M]
    (g : GrassmannianEquidistribution.SmoothMetric B M) (F : C(g.Sphere, ℝ)) :
    Continuous (fun s : ℝ ↦
      GrassmannianEquidistribution.External.liouvilleIntegral g
        (F.comp ⟨g.flow s, g.flow.continuous_toFun s⟩)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace g.Sphere := g.sphereMeasurable
  have _ : BorelSpace g.Sphere := g.sphereBorel
  have _ : CompactSpace g.Sphere := g.sphere_compact
  have hjoint : Continuous (fun p : ℝ × M ↦
      (2 * π) * ∫ z, F (g.flow p.1 z) ∂(g.angular p.2 : Measure g.Sphere)) :=
    continuous_const.mul (continuous_integral_flow_angular g F)
  obtain ⟨C, hC⟩ := isCompact_univ.exists_bound_of_continuousOn F.continuous.continuousOn
  have hF_bdd : ∀ z : g.Sphere, |F z| ≤ C := fun z ↦ by
    simpa [Real.norm_eq_abs] using hC z (mem_univ z)
  have hI_rw : (fun s : ℝ ↦ GrassmannianEquidistribution.External.liouvilleIntegral g
        (F.comp ⟨g.flow s, g.flow.continuous_toFun s⟩)) =
      fun s ↦ ∫ x, (2 * π) * ∫ z, F (g.flow s z) ∂(g.angular x : Measure g.Sphere)
        ∂(g.area : Measure M) := by
    funext s
    simp only [GrassmannianEquidistribution.External.liouvilleIntegral]
    exact integral_congr_ae (Eventually.of_forall fun x ↦ fiber_intervalIntegral_eq_angular g F s x)
  rw [hI_rw]
  refine continuous_of_dominated (bound := fun _ ↦ (2 * π) * max C 0)
    (fun s ↦ (hjoint.comp (continuous_const.prodMk continuous_id)).aestronglyMeasurable)
    (fun s ↦ Eventually.of_forall fun x ↦ ?_)
    (integrable_const _)
    (Eventually.of_forall fun x ↦ hjoint.comp (continuous_id.prodMk continuous_const))
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * π)]
  gcongr
  calc |∫ z, F (g.flow s z) ∂(g.angular x : Measure g.Sphere)|
      ≤ ∫ z, |F (g.flow s z)| ∂(g.angular x : Measure g.Sphere) := abs_integral_le_integral_abs
    _ ≤ ∫ _, max C 0 ∂(g.angular x : Measure g.Sphere) := by
        refine integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ abs_nonneg _)
          (integrable_const _) (Eventually.of_forall fun z ↦ (hF_bdd _).trans (le_max_left C 0))
    _ = max C 0 := by simp

private def normalizeTangent
    (g : GrassmannianEquidistribution.SmoothMetric B M) (z : TangentBundle 𝓘(ℝ, B) M) : g.Sphere :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  if h0 : ‖z.snd‖ = 0 then
    ⟨⟨z.proj, GrassmannianEquidistribution.UnitTangent.frameAtPoint z.proj 1⟩, by simp⟩
  else
    ⟨⟨z.proj, ‖z.snd‖⁻¹ • z.snd⟩, by simp [norm_smul, inv_mul_cancel₀ h0]⟩

private def annulusLift
    (g : GrassmannianEquidistribution.SmoothMetric B M) (F : C(g.Sphere, ℝ)) (b : ℝ) :
    TangentBundle 𝓘(ℝ, B) M → ℝ≥0∞ :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  {z : TangentBundle 𝓘(ℝ, B) M | 1 < ‖z.snd‖ ∧ ‖z.snd‖ < b}.indicator
    fun z ↦ ENNReal.ofReal (F (normalizeTangent g z))

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma measurable_annulusLift
    [MeasurableSpace (TangentBundle 𝓘(ℝ, B) M)] [BorelSpace (TangentBundle 𝓘(ℝ, B) M)]
    (g : GrassmannianEquidistribution.SmoothMetric B M) (F : C(g.Sphere, ℝ)) (b : ℝ) :
    Measurable (annulusLift g F b) := by
  classical
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have _ : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    g.continuous_metric
  have hnorm_cont : Continuous (fun z : TangentBundle 𝓘(ℝ, B) M ↦ ‖z.snd‖) :=
    TauCeti.continuous_norm_bundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
  set A : Set (TangentBundle 𝓘(ℝ, B) M) := {z | 1 < ‖z.snd‖ ∧ ‖z.snd‖ < b}
  have hA_open : IsOpen A :=
    (isOpen_lt continuous_const hnorm_cont).inter (isOpen_lt hnorm_cont continuous_const)
  have hcont_on : ContinuousOn (fun z : TangentBundle 𝓘(ℝ, B) M ↦
      ENNReal.ofReal (F (normalizeTangent g z))) A := by
    have hval_cont : ContinuousOn (fun z : TangentBundle 𝓘(ℝ, B) M ↦
        (normalizeTangent g z).val) A := by
      have h_eq : EqOn (fun z : TangentBundle 𝓘(ℝ, B) M ↦ (normalizeTangent g z).val)
          (fun z : TangentBundle 𝓘(ℝ, B) M ↦ ⟨z.proj, ‖z.snd‖⁻¹ • z.snd⟩) A := by
        intro z hz
        have h0 : z.snd ≠ 0 := norm_ne_zero_iff.1 (zero_lt_one.trans hz.1).ne'
        simp [normalizeTangent, h0]
      refine ContinuousOn.congr ?_ h_eq
      have hinv : ContinuousOn (fun z : TangentBundle 𝓘(ℝ, B) M ↦ ‖z.snd‖⁻¹) A :=
        hnorm_cont.continuousOn.inv₀ fun z hz ↦ (zero_lt_one.trans hz.1).ne'
      exact continuousOn_smul_totalSpace hinv
    have hnorm_cont' : ContinuousOn (normalizeTangent g) A :=
      continuousOn_iff_continuous_domRestrict.2
        ((continuousOn_iff_continuous_domRestrict.1 hval_cont).subtype_mk _)
    exact ENNReal.continuous_ofReal.comp_continuousOn (F.continuous.comp_continuousOn hnorm_cont')
  refine measurable_of_isOpen fun U hU ↦ ?_
  have hpre_eq : annulusLift g F b ⁻¹' U =
      (A ∩ (fun z ↦ ENNReal.ofReal (F (normalizeTangent g z))) ⁻¹' U) ∪
        (if (0 : ℝ≥0∞) ∈ U then Aᶜ else ∅) := by
    ext z
    by_cases hz : z ∈ A <;> simp [annulusLift, A, hz]
  rw [hpre_eq]
  refine (hcont_on.isOpen_inter_preimage hA_open hU).measurableSet.union ?_
  split_ifs
  · exact hA_open.measurableSet.compl
  · exact MeasurableSet.empty

omit [SecondCountableTopology M] in
private lemma polarCoord_annulusLift_eq
    (g : GrassmannianEquidistribution.SmoothMetric B M) (F : C(g.Sphere, ℝ)) (b s : ℝ) (x : M)
    {p : ℝ × ℝ} (hp : p ∈ Complex.polarCoord.target) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ENNReal.ofReal p.1 * annulusLift g F b
      (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M s
        ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x (Complex.polarCoord.symm p)⟩) =
    (Ioo (1 : ℝ) b ×ˢ Ioo (-π) π).indicator (fun p : ℝ × ℝ ↦
      ENNReal.ofReal p.1 * ENNReal.ofReal (F (g.flow (p.1 * s)
        (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ p.2)))) p := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  rcases p with ⟨r, θ⟩
  rcases hp with ⟨hr, hθ⟩
  have hvec : Complex.polarCoord.symm (r, θ) =
      r • GrassmannianEquidistribution.angularVector (θ : AddCircle (2 * π)) := by
    simp only [Complex.polarCoord_symm_apply, GrassmannianEquidistribution.angularVector_coe,
      Complex.exp_mul_I, Complex.real_smul, Complex.ofReal_cos, Complex.ofReal_sin]
  set u : g.Sphere := GrassmannianEquidistribution.UnitTangent.framedDirection
    (I := 𝓘(ℝ, B)) (M := M)
    ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ
  have hfv : GrassmannianEquidistribution.UnitTangent.frameAtPoint x
      (Complex.polarCoord.symm (r, θ)) = r • u.val.snd := by
    rw [hvec, map_smul]; rfl
  have hsp := sprayFlow_smul (B := B) (M := M) s r u
  change ENNReal.ofReal r * annulusLift g F b (GrassmannianEquidistribution.UnitTangent.sprayFlow
    𝓘(ℝ, B) M s ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x
      (Complex.polarCoord.symm (r, θ))⟩) = _
  rw [hfv]
  have hmk : (⟨x, r • u.val.snd⟩ : TangentBundle 𝓘(ℝ, B) M) = ⟨u.val.proj, r • u.val.snd⟩ := rfl
  rw [hmk, hsp]
  have hnorm : ‖r • (GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M (r * s) u).val.snd‖ =
      r := by
    rw [norm_smul, Real.norm_of_nonneg hr.le,
      (GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M (r * s) u).property, mul_one]
  set A : Set (TangentBundle 𝓘(ℝ, B) M) := {z | 1 < ‖z.snd‖ ∧ ‖z.snd‖ < b}
  set S_ann : Set (ℝ × ℝ) := Ioo (1 : ℝ) b ×ˢ Ioo (-π) π
  have hmem_iff : (⟨(GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M (r * s) u).val.proj,
        r • (GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M (r * s) u).val.snd⟩ :
        TangentBundle 𝓘(ℝ, B) M) ∈ A ↔ (r, θ) ∈ S_ann := by
    simp [A, S_ann, hnorm, hθ]
  by_cases hmem : (r, θ) ∈ S_ann
  · rw [indicator_of_mem hmem]
    dsimp only [annulusLift]
    rw [indicator_of_mem (hmem_iff.mpr hmem)]
    congr 1
    have hr0 : r ≠ 0 := hr.ne'
    have hnorm_eq : normalizeTangent g
        ⟨(GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M (r * s) u).val.proj,
          r • (GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M (r * s) u).val.snd⟩ =
        g.flow (r * s) u := by
      apply Subtype.ext
      simp only [normalizeTangent, hnorm, hr0, ↓reduceDIte, smul_smul, inv_mul_cancel₀ hr0,
        one_smul]
      rfl
    rw [hnorm_eq]
  · rw [indicator_of_notMem hmem]
    dsimp only [annulusLift]
    rw [indicator_of_notMem (mt hmem_iff.mp hmem), mul_zero]

omit [SecondCountableTopology M] in
private lemma lintegral_complex_annulusLift
    (g : GrassmannianEquidistribution.SmoothMetric B M) (F : C(g.Sphere, ℝ)) (hF : ∀ z, 0 ≤ F z)
    (b s : ℝ) (x : M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∫⁻ w : ℂ, annulusLift g F b (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M s
        ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x w⟩) ∂volume =
      ∫⁻ r in Ioo (1 : ℝ) b, ENNReal.ofReal (r * ∫ θ in (0 : ℝ)..2 * π,
        F (g.flow (r * s) (GrassmannianEquidistribution.UnitTangent.framedDirection
          (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ))) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  rw [← Complex.lintegral_comp_polarCoord_symm]
  simp_rw [smul_eq_mul]
  have hpol_tgt : Complex.polarCoord.target = Ioi (0 : ℝ) ×ˢ Ioo (-π) π := rfl
  have hsub_pol : Ioo (1 : ℝ) b ×ˢ Ioo (-π) π ⊆ Complex.polarCoord.target := by
    rw [hpol_tgt]
    exact prod_mono (fun r hr ↦ zero_lt_one.trans hr.1) subset_rfl
  have hmeas_pol : Measurable (fun p : ℝ × ℝ ↦
      ENNReal.ofReal p.1 * ENNReal.ofReal (F (g.flow (p.1 * s)
        (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ p.2)))) := by
    have h1 : Continuous (fun p : ℝ × ℝ ↦
        GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ p.2) :=
      (GrassmannianEquidistribution.UnitTangent.continuous_framedDirection_at _).comp
        (AddCircle.continuous_mk' (2 * π) |>.comp continuous_snd)
    have h2 : Continuous (fun p : ℝ × ℝ ↦ g.flow (p.1 * s)
        (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ p.2)) :=
      g.flow.continuous (continuous_fst.mul continuous_const) h1
    exact (ENNReal.continuous_ofReal.comp continuous_fst).measurable.mul
      (ENNReal.continuous_ofReal.comp (F.continuous.comp h2)).measurable
  change ∫⁻ p in Complex.polarCoord.target,
    ENNReal.ofReal p.1 * annulusLift g F b
      (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M s
        ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x
          (Complex.polarCoord.symm p)⟩) = _
  rw [setLIntegral_congr_fun Complex.polarCoord.open_target.measurableSet
        (fun p hp ↦ polarCoord_annulusLift_eq g F b s x hp),
    lintegral_indicator (measurableSet_Ioo.prod measurableSet_Ioo),
    Measure.restrict_restrict_of_subset hsub_pol,
    Measure.volume_eq_prod, ← Measure.prod_restrict,
    lintegral_prod _ hmeas_pol.aemeasurable]
  refine setLIntegral_congr_fun measurableSet_Ioo fun r hr ↦ ?_
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have hθ_cont : Continuous (fun θ : ℝ ↦
      F (g.flow (r * s) (GrassmannianEquidistribution.UnitTangent.framedDirection
        (I := 𝓘(ℝ, B)) (M := M)
        ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ))) :=
    F.continuous.comp ((g.flow.continuous_toFun (r * s)).comp
      ((GrassmannianEquidistribution.UnitTangent.continuous_framedDirection_at _).comp
        (AddCircle.continuous_mk' (2 * π))))
  have hper : Function.Periodic (fun θ : ℝ ↦
      F (g.flow (r * s) (GrassmannianEquidistribution.UnitTangent.framedDirection
        (I := 𝓘(ℝ, B)) (M := M)
        ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ))) (2 * π) := by
    intro θ
    have hcoe : ((θ + 2 * π : ℝ) : AddCircle (2 * π)) = (θ : AddCircle (2 * π)) :=
      AddCircle.coe_add_period (2 * π) θ
    simp only [hcoe]
  have hθ_int : ∫⁻ θ in Ioo (-π) π,
      ENNReal.ofReal (F (g.flow (r * s)
        (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ))) =
      ENNReal.ofReal (∫ θ in (0 : ℝ)..2 * π,
        F (g.flow (r * s) (GrassmannianEquidistribution.UnitTangent.framedDirection
          (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ))) := by
    rw [setLIntegral_congr Ioo_ae_eq_Ioc,
      ← ofReal_integral_eq_lintegral_ofReal
        (hθ_cont.integrableOn_Ioc) (Eventually.of_forall fun _ ↦ hF _),
      ← intervalIntegral.integral_of_le (by linarith [Real.pi_pos])]
    congr 1
    have hshift := hper.intervalIntegral_add_eq (-π) 0
    have h1 : (-π : ℝ) + 2 * π = π := by ring
    have h2 : (0 : ℝ) + 2 * π = 2 * π := zero_add _
    rwa [h1, h2] at hshift
  rw [hθ_int, ← ENNReal.ofReal_mul (zero_lt_one.trans hr.1).le]

private lemma lintegral_cartanLiouville_annulusLift
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [Nonempty M]
    [MeasurableSpace (TangentBundle 𝓘(ℝ, B) M)] [BorelSpace (TangentBundle 𝓘(ℝ, B) M)]
    (g : GrassmannianEquidistribution.SmoothMetric B M) (F : C(g.Sphere, ℝ)) (hF : ∀ z, 0 ≤ F z)
    (b s : ℝ) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∫⁻ z, annulusLift g F b (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M s z)
        ∂(cartanLiouvilleMeasure (B := B) (M := M)) =
      ∫⁻ r in Ioo (1 : ℝ) b, ENNReal.ofReal (r *
        GrassmannianEquidistribution.External.liouvilleIntegral g
          (F.comp ⟨g.flow (r * s), g.flow.continuous_toFun (r * s)⟩)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace g.Sphere := g.sphereMeasurable
  have _ : BorelSpace g.Sphere := g.sphereBorel
  have _ : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    g.continuous_metric
  have _ : CompactSpace g.Sphere := g.sphere_compact
  have hh_comp : Measurable (fun z ↦
      annulusLift g F b (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M s z)) :=
    (measurable_annulusLift g F b).comp
      ((GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M).continuous_toFun
        s).measurable
  rw [lintegral_cartanLiouville_eq_riemannianVolume _ hh_comp,
    lintegral_congr (fun x ↦ lintegral_complex_annulusLift g F hF b s x)]
  have hjoint : Continuous (fun p : ℝ × M ↦
      (2 * π) * ∫ z, F (g.flow p.1 z) ∂(g.angular p.2 : Measure g.Sphere)) :=
    continuous_const.mul (continuous_integral_flow_angular g F)
  have hmeas_xr : AEMeasurable (fun p : M × ℝ ↦
      ENNReal.ofReal (p.2 * ∫ θ in (0 : ℝ)..2 * π,
        F (g.flow (p.2 * s) (GrassmannianEquidistribution.UnitTangent.framedDirection
          (I := 𝓘(ℝ, B)) (M := M)
          ⟨p.1, GrassmannianEquidistribution.UnitTangent.frameAtPoint p.1⟩ θ))))
      ((riemannianVolume 𝓘(ℝ, B) M).prod (volume.restrict (Ioo (1 : ℝ) b))) := by
    have hcont_xr : Continuous (fun p : M × ℝ ↦
        ENNReal.ofReal (p.2 * ((2 * π) *
          ∫ z, F (g.flow (p.2 * s) z) ∂(g.angular p.1 : Measure g.Sphere)))) :=
      ENNReal.continuous_ofReal.comp
        (continuous_snd.mul (hjoint.comp ((continuous_snd.mul continuous_const).prodMk
          continuous_fst)))
    refine hcont_xr.aemeasurable.congr (Eventually.of_forall fun ⟨x, r⟩ ↦ ?_)
    dsimp only
    rw [← fiber_intervalIntegral_eq_angular g F (r * s) x]
  rw [lintegral_lintegral_swap hmeas_xr]
  refine setLIntegral_congr_fun measurableSet_Ioo fun r hr ↦ ?_
  have hx_int : Integrable (fun x : M ↦
      r * ∫ θ in (0 : ℝ)..2 * π,
        F (g.flow (r * s) (GrassmannianEquidistribution.UnitTangent.framedDirection
          (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ)))
      (riemannianVolume 𝓘(ℝ, B) M) := by
    have hcont_x : Continuous (fun x : M ↦
        r * ((2 * π) * ∫ z, F (g.flow (r * s) z) ∂(g.angular x : Measure g.Sphere))) :=
      continuous_const.mul (hjoint.comp (continuous_const.prodMk continuous_id))
    have hint_x : Integrable (fun x : M ↦
        r * ((2 * π) * ∫ z, F (g.flow (r * s) z) ∂(g.angular x : Measure g.Sphere)))
        (riemannianVolume 𝓘(ℝ, B) M) :=
      hcont_x.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    exact hint_x.congr (Eventually.of_forall fun x ↦ by
      dsimp only
      rw [← fiber_intervalIntegral_eq_angular g F (r * s) x])
  rw [← ofReal_integral_eq_lintegral_ofReal hx_int
    (Eventually.of_forall fun x ↦ mul_nonneg (zero_lt_one.trans hr.1).le
      (intervalIntegral.integral_nonneg (by positivity) fun _ _ ↦ hF _)),
    integral_const_mul]
  rfl

private lemma liouvilleIntegral_comp_flow_of_nonneg
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : GrassmannianEquidistribution.SmoothMetric B M) (t : ℝ)
    (F : C(g.Sphere, ℝ)) (hF : ∀ z, 0 ≤ F z) :
    GrassmannianEquidistribution.External.liouvilleIntegral g
        (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) =
      GrassmannianEquidistribution.External.liouvilleIntegral g F := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (TangentBundle 𝓘(ℝ, B) M) := borel (TangentBundle 𝓘(ℝ, B) M)
  have _ : BorelSpace (TangentBundle 𝓘(ℝ, B) M) := ⟨rfl⟩
  rcases isEmpty_or_nonempty M with hM | hM
  · exact integral_congr_ae (Eventually.of_forall isEmptyElim)
  set I : ℝ → ℝ := fun s ↦
    GrassmannianEquidistribution.External.liouvilleIntegral g
      (F.comp ⟨g.flow s, g.flow.continuous_toFun s⟩)
  have hI_nonneg (s : ℝ) : 0 ≤ I s :=
    integral_nonneg fun _ ↦ intervalIntegral.integral_nonneg (by positivity) fun _ _ ↦ hF _
  have hcont_I : Continuous I := continuous_liouvilleIntegral_flow g F
  have hI_eq_on_Ici : ∀ b : ℝ, 1 ≤ b →
      (∫ r in (1 : ℝ)..b, r * I (r * t)) = ∫ r in (1 : ℝ)..b, r * I 0 := by
    intro b hb
    rcases eq_or_lt_of_le hb with rfl | _
    · simp
    have hmp := sprayFlow_measurePreserving_cartanLiouville (B := B) (M := M) t
    have hinv_lint : ∫⁻ z, annulusLift g F b
          (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M t z)
          ∂(cartanLiouvilleMeasure (B := B) (M := M)) =
        ∫⁻ z, annulusLift g F b z ∂(cartanLiouvilleMeasure (B := B) (M := M)) :=
      hmp.lintegral_comp_emb
        ((GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M).toHomeomorph
          t).measurableEmbedding (annulusLift g F b)
    have hlint_eq : ∫⁻ r in Ioo (1 : ℝ) b, ENNReal.ofReal (r * I (r * t)) =
        ∫⁻ r in Ioo (1 : ℝ) b, ENNReal.ofReal (r * I 0) := by
      have h0_eq : ∫⁻ z, annulusLift g F b
            (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M 0 z)
            ∂(cartanLiouvilleMeasure (B := B) (M := M)) =
          ∫⁻ z, annulusLift g F b z ∂(cartanLiouvilleMeasure (B := B) (M := M)) := by simp
      rw [← lintegral_cartanLiouville_annulusLift g F hF b t, hinv_lint, ← h0_eq,
        lintegral_cartanLiouville_annulusLift g F hF b 0]
      simp only [mul_zero]
      rfl
    have hofReal (s : ℝ) :
        ENNReal.ofReal (∫ r in (1 : ℝ)..b, r * I (r * s)) =
          ∫⁻ r in Ioo (1 : ℝ) b, ENNReal.ofReal (r * I (r * s)) := by
      have hcr : Continuous (fun r : ℝ ↦ r * I (r * s)) :=
        continuous_id.mul (hcont_I.comp (continuous_id.mul continuous_const))
      rw [intervalIntegral.integral_of_le hb, setLIntegral_congr Ioo_ae_eq_Ioc,
        ofReal_integral_eq_lintegral_ofReal hcr.integrableOn_Ioc]
      exact (ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun r hr ↦
        mul_nonneg (zero_lt_one.trans hr.1).le (hI_nonneg _))
    have h_eq_ofReal : ENNReal.ofReal (∫ r in (1 : ℝ)..b, r * I (r * t)) =
        ENNReal.ofReal (∫ r in (1 : ℝ)..b, r * I 0) := by
      rw [hofReal t, hlint_eq]
      simpa only [mul_zero] using (hofReal 0).symm
    exact (ENNReal.ofReal_eq_ofReal_iff
      (intervalIntegral.integral_nonneg hb fun r hr ↦
        mul_nonneg (zero_le_one.trans hr.1) (hI_nonneg _))
      (intervalIntegral.integral_nonneg hb fun r hr ↦
        mul_nonneg (zero_le_one.trans hr.1) (hI_nonneg _))).1 h_eq_ofReal
  have hdt : HasDerivWithinAt (fun b ↦ ∫ r in (1 : ℝ)..b, r * I (r * t)) (1 * I (1 * t))
      (Ici (1 : ℝ)) 1 :=
    (intervalIntegral.integral_hasDerivAt_right
      ((continuous_id.mul (hcont_I.comp (continuous_id.mul continuous_const))).intervalIntegrable
        1 1)
      ((continuous_id.mul (hcont_I.comp
        (continuous_id.mul continuous_const))).stronglyMeasurableAtFilter volume (𝓝 1))
      (continuous_id.mul (hcont_I.comp
        (continuous_id.mul continuous_const))).continuousAt).hasDerivWithinAt
  have hd0 : HasDerivWithinAt (fun b ↦ ∫ r in (1 : ℝ)..b, r * I 0) (1 * I 0)
      (Ici (1 : ℝ)) 1 :=
    (intervalIntegral.integral_hasDerivAt_right
      ((continuous_id.mul continuous_const).intervalIntegrable 1 1)
      ((continuous_id.mul continuous_const).stronglyMeasurableAtFilter volume (𝓝 1))
      (continuous_id.mul continuous_const).continuousAt).hasDerivWithinAt
  have hdt' : HasDerivWithinAt (fun b ↦ ∫ r in (1 : ℝ)..b, r * I 0) (1 * I (1 * t))
      (Ici (1 : ℝ)) 1 :=
    hdt.congr (fun b hb ↦ (hI_eq_on_Ici b hb).symm) (hI_eq_on_Ici 1 le_rfl).symm
  have huniq : 1 * I (1 * t) = 1 * I 0 :=
    (hdt'.derivWithin (uniqueDiffWithinAt_Ici (1 : ℝ))).symm.trans
      (hd0.derivWithin (uniqueDiffWithinAt_Ici (1 : ℝ)))
  have hid : F.comp ⟨g.flow 0, g.flow.continuous_toFun 0⟩ = F := by ext z; simp
  rw [one_mul, one_mul, one_mul] at huniq
  simpa only [I, hid] using huniq

/-- **Liouville's theorem for the unit-speed geodesic flow on a closed surface.**
On every closed connected smooth Riemannian surface `(M, g)`, the unnormalized Liouville integral
`dA_g dθ` is invariant under every time map of the unit-speed geodesic flow. -/
theorem liouvilleIntegral_comp_flow
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : GrassmannianEquidistribution.SmoothMetric B M) (t : ℝ) (F : C(g.Sphere, ℝ)) :
    GrassmannianEquidistribution.External.liouvilleIntegral g
        (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) =
      GrassmannianEquidistribution.External.liouvilleIntegral g F := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have _ : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  have _ : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    g.continuous_metric
  have _ : CompactSpace g.Sphere := g.sphere_compact
  let Fpos : C(g.Sphere, ℝ) := ⟨fun z ↦ max (F z) 0, F.continuous.max continuous_const⟩
  let Fneg : C(g.Sphere, ℝ) := ⟨fun z ↦ max (-F z) 0, F.continuous.neg.max continuous_const⟩
  have hdecomp (G : C(g.Sphere, ℝ)) (H₁ H₂ : C(g.Sphere, ℝ)) (hsub : ∀ z, G z = H₁ z - H₂ z) :
      GrassmannianEquidistribution.External.liouvilleIntegral g G =
        GrassmannianEquidistribution.External.liouvilleIntegral g H₁ -
          GrassmannianEquidistribution.External.liouvilleIntegral g H₂ := by
    have hInt (K : C(g.Sphere, ℝ)) : Integrable (fun x : M ↦
        ∫ θ in (0 : ℝ)..2 * π, K (GrassmannianEquidistribution.UnitTangent.framedDirection
          (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ))
        (g.area : Measure M) := by
      rcases isEmpty_or_nonempty M with hM | hM
      · exact Integrable.of_finite
      have hcont : Continuous (fun x : M ↦
          (2 * π) * ∫ z, K z ∂(g.angular x : Measure g.Sphere)) :=
        continuous_const.mul
          ((ProbabilityMeasure.continuous_integral_boundedContinuousFunction
            (BoundedContinuousFunction.mkOfCompact K)).comp g.angular.continuous)
      refine (hcont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)).congr
        (Eventually.of_forall fun x ↦ ?_)
      have hlaw := GrassmannianEquidistribution.UnitTangent.integral_framedLaw
        (I := 𝓘(ℝ, B)) (M := M) ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ K
      change (2 * π) * ∫ z, K z
        ∂(GrassmannianEquidistribution.UnitTangent.angularLaw (I := 𝓘(ℝ, B)) x : Measure g.Sphere)
        = _
      rw [GrassmannianEquidistribution.UnitTangent.angularLaw, hlaw]
      have hpi : (2 * π : ℝ) ≠ 0 := by positivity
      field_simp
    unfold GrassmannianEquidistribution.External.liouvilleIntegral
    rw [← integral_sub (hInt H₁) (hInt H₂)]
    refine integral_congr_ae (Eventually.of_forall fun x ↦ ?_)
    have hθ (K : C(g.Sphere, ℝ)) : IntervalIntegrable (fun θ : ℝ ↦
        K (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) (M := M)
          ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ θ)) volume 0 (2 * π) :=
      (K.continuous.comp ((GrassmannianEquidistribution.UnitTangent.continuous_framedDirection_at
        _).comp (AddCircle.continuous_mk' (2 * π)))).intervalIntegrable 0 (2 * π)
    dsimp only
    rw [← intervalIntegral.integral_sub (hθ H₁) (hθ H₂)]
    exact intervalIntegral.integral_congr fun θ _ ↦ hsub _
  have hsplit (z : g.Sphere) : F z = Fpos z - Fneg z := by
    simp only [Fpos, Fneg, ContinuousMap.coe_mk]
    rcases le_total 0 (F z) with h | h
    · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]
    · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]
  rw [hdecomp (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩)
        (Fpos.comp ⟨g.flow t, g.flow.continuous_toFun t⟩)
        (Fneg.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) (fun z ↦ hsplit (g.flow t z)),
      hdecomp F Fpos Fneg hsplit,
      liouvilleIntegral_comp_flow_of_nonneg g t Fpos (fun z ↦ le_max_right _ _),
      liouvilleIntegral_comp_flow_of_nonneg g t Fneg (fun z ↦ le_max_right _ _)]

end GeodesicLiouville

end GrassmannianYangyang.Library.Dynamics
