module

public import Grassmannian.Paper.Closing.EndpointRank
public import Grassmannian.Paper.Closing.ForcedJacobi
public import Grassmannian.Paper.Closing.NormalVariation
public import Grassmannian.Paper.Closing.PrimitiveArc
public import Grassmannian.Paper.Closing.SphereEndpoint

/-! Move every periodic ray by two localized conformal perturbations. -/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric CovariantDerivative Filter Module Set TauCeti TauCeti.Manifold
open scoped ContDiff InnerProductSpace Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IBm" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "Tests" => C^∞⟮IBm, M; IR, ℝ⟯

private theorem injective_frame {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {P : Fin 2 → E} (ho : Orthonormal ℝ P) :
    Function.Injective (fun q : ℝ × ℝ ↦ q.1 • P 1 + q.2 • P 0) := by
  intro q r h
  have hinner := orthonormal_iff_ite.mp ho
  apply Prod.ext
  · simpa [inner_add_right, real_inner_smul_right, hinner, ho.ne_zero] using congrArg (inner ℝ (P 1)) h
  · simpa [inner_add_right, real_inner_smul_right, hinner, ho.ne_zero] using congrArg (inner ℝ (P 0)) h

set_option maxHeartbeats 1800000 in
/-- Each periodic ray has a neighborhood of rays that are periodic for metrics
in any specified conformal neighborhood of the original metric. -/
theorem conformalRayNeighborhood : ConformalRayNeighborhood B M := by
  intro g z hz U hU
  obtain ⟨T', hT', hret'⟩ := hz
  have hret' : g.flow T' z = z := by simpa only [g.radial_self] using hret'
  let δ : g.flow.PeriodicTrajectory := ⟨z, T', hT', hret', g.exists_flow_ne z⟩
  let T := δ.primitive.period
  have hT : 0 < T := δ.primitive.period_pos
  have hret : g.flow T z = z := by
    simpa only [δ.point_primitive] using δ.primitive.apply_period
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle IBm ∞ B (fun x : M ↦ TangentSpace IBm x) :=
    instIsContMDiffRiemannianBundle g
  let γ := g.geodesic z.val
  have hbase (t : ℝ) : γ t = g.base (g.flow t z) := g.geodesic_unit z t
  have hγ : IsGeodesicCurve IBm γ :=
    isGeodesicCurveOn_univ.mp
      (isGeodesicCurveOnFrom_maximalGeodesic_univ_of_compactSpace z.val.proj z.val.snd).isGeodesicCurveOn
  have hper : Function.Periodic γ T := (g.periodic_iff_return z T).mpr hret
  have hspeed (t : ℝ) : ‖curveVelocity IBm γ t‖ = 1 := by
    have he : (g.flow t z).val = TotalSpace.mk' B (γ t) (curveVelocity IBm γ t) :=
      metricSprayFlow_eq_geodesic_lift g z.val t
    exact ((congrArg (fun x : TangentBundle IBm M ↦ ‖x.snd‖) he).symm).trans (g.flow t z).property
  obtain ⟨P, hTan, hPar, hOrtho⟩ := parallel_tangent_frame hγ (hspeed 0) Fact.out
  have hframe (t : ℝ) : Function.Injective
      (fun q : ℝ × ℝ ↦ q.1 • P 1 t + q.2 • curveVelocity IBm γ t) := by
    rw [← hTan t]
    exact injective_frame (hOrtho t)
  obtain ⟨t₀, ht₀, htuniq⟩ := exists_singly_visited_primitive_arc g δ
  have htuniq' (t : ℝ) (ht : t ∈ Icc 0 T) (he : γ t = γ t₀) : t = t₀ :=
    htuniq t ht ((hbase t).symm.trans (he.trans (hbase t₀)))
  obtain ⟨a, b, ha, hab, hb, hbump⟩ := exists_normalBump γ (P 1) ht₀ htuniq'
    hγ.contMDiff_infty.continuous (fun t ↦ (hPar 1 t).1) (hframe t₀)
  let K := fun t ↦ g.scalarCurvature (γ t) / 2
  have hK : ContDiff ℝ ∞ K := contMDiff_iff_contDiff.mp
    ((g.contMDiff_scalarCurvature.comp hγ.contMDiff_infty).div_const 2)
  obtain ⟨ρ₁, j₁, hρ₁, hρ₁s, hj₁, hj₁₀, hj₁d₀, hj₁T, _, hODE₁⟩ :=
    exists_forced_jacobi_endpoint hK ha hab hb (1, 0)
  obtain ⟨ρ₂, j₂, hρ₂, hρ₂s, hj₂, hj₂₀, hj₂d₀, hj₂T, hj₂dT, hODE₂⟩ :=
    exists_forced_jacobi_endpoint hK ha hab hb (0, 1)
  obtain ⟨u, hu₀, hu⟩ := hbump ρ₁ hρ₁ ((subset_tsupport _).trans hρ₁s)
  obtain ⟨v, hv₀, hv⟩ := hbump ρ₂ hρ₂ ((subset_tsupport _).trans hρ₂s)
  have hvan (w : Tests) (hw : ∀ t ∈ Icc 0 T, w (γ t) = 0) (t : ℝ) : w (γ t) = 0 := by
    obtain ⟨s, hs, hst⟩ := hper.exists_mem_Ico₀ hT t
    exact (congrArg (w : M → ℝ) hst).trans (hw s (Ico_subset_Icc_self hs))
  have hPar' i t : ContMDiffAt IR (IBm).tangent ∞
      (fun s ↦ TotalSpace.mk' B (γ s) (P i s)) t ∧ alongCurve g.leviCivita γ (P i) t = 0 :=
    hPar i t
  have hjet₁ := conformal_geodesic_variation_normal_jet g u z.val hT P ρ₁ j₁ hTan hPar' hOrtho
    (hvan u fun t ht ↦ (hu t ht).1) (fun t ht ↦ (hu t ht).2) hj₁ hj₁₀ hj₁d₀ hODE₁ T ⟨hT.le, le_rfl⟩
  have hjet₂ := conformal_geodesic_variation_normal_jet g v z.val hT P ρ₂ j₂ hTan hPar' hOrtho
    (hvan v fun t ht ↦ (hv t ht).1) (fun t ht ↦ (hv t ht).2) hj₂ hj₂₀ hj₂d₀ hODE₂ T ⟨hT.le, le_rfl⟩
  have hu₀' : (u : M → ℝ) =ᶠ[𝓝 (g.base z)] 0 := by
    simpa only [hbase 0, g.flow.map_zero_apply] using hu₀
  have hv₀' : (v : M → ℝ) =ᶠ[𝓝 (g.base z)] 0 := by
    simpa only [hbase 0, g.flow.map_zero_apply] using hv₀
  let k := fun q : ℝ × ℝ × ℝ ↦ conformalBumpFamily g u v (q.1, q.2.1)
  have hk : Tendsto k (𝓝 (0, 0, T)) (𝓝 ⟨g, g.mem_conformalClass_self⟩) := by
    have hk' : Continuous k := (continuous_conformalBumpFamily g u v).comp
      (continuous_fst.prodMk (continuous_fst.comp continuous_snd))
    have ht : Tendsto k (𝓝 (0, 0, T)) (𝓝 (k (0, 0, T))) := hk'.continuousAt.tendsto
    have hcenter : k (0, 0, T) = ⟨g, g.mem_conformalClass_self⟩ := conformalBumpFamily_zero g u v
    rw [hcenter] at ht
    exact ht
  have hτ : ∀ᶠ q : ℝ × ℝ × ℝ in 𝓝 (0, 0, T), 0 < q.2.2 :=
    (continuous_snd.comp continuous_snd).continuousAt.preimage_mem_nhds (Ioi_mem_nhds hT)
  refine conformal_move_of_ambient_endpoint g z (0, 0, T) k (fun q ↦ q.2.2) hk hτ
    (conformalEndpoint g u v) (smooth_conformalEndpoint g u v).contMDiffAt
    (conformalEndpoint_center g u v z hret) (conformalEndpoint_eventually_eq_radialFlow g u v z hret hu₀' hv₀')
    ?_ U hU
  have hj₁T' : j₁ T = 1 := hj₁T
  have hj₂T' : j₂ T = 0 := hj₂T
  have hj₂dT' : deriv j₂ T = 1 := hj₂dT
  refine conformalEndpoint_injective_of_jets g u v z T (P 1 T : B) (hframe T)
    (hjet₁.1.trans ((congrArg (fun r : ℝ ↦ r • (P 1 T : B)) hj₁T').trans (one_smul ℝ _)))
    (hjet₂.1.trans ((congrArg (fun r : ℝ ↦ r • (P 1 T : B)) hj₂T').trans (zero_smul ℝ _))) ?_
  have hn : P 1 T ≠ 0 := (hOrtho T).ne_zero 1
  dsimp only
  intro h
  apply hn
  have he : (g.conformal ((0 : ℝ) • v)).geodesic z.val = g.geodesic z.val := by simp
  rw [he] at h
  exact ((congrArg (fun r : ℝ ↦ r • P 1 T) hj₂dT').trans (one_smul ℝ _)).symm.trans
    (hjet₂.2.symm.trans h)

end Grassmannian
