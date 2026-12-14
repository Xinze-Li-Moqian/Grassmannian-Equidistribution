module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MetricDependence
import GrassmannianYangyang.Frozen.Paper.UniqueNondegenerate
import GrassmannianYangyang.Library.Measures.RadialFlow
import GrassmannianYangyang.Provider.Paper.OrbitContinuation.RadialSpray
import TauCeti.Geometry.Manifold.ExtChartAt.LocallyCompact
import TauCeti.Geometry.Manifold.Flow.Parametric
import TauCeti.Geometry.Manifold.Flow.Straightening
import TauCeti.Geometry.Manifold.Topology
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.FiniteAtlas
import TauCeti.Geometry.Manifold.VectorBundle.Section.CompletelyMetrizable
import TauCeti.Geometry.Manifold.VectorBundle.Section.Evaluation
import TauCeti.Geometry.Manifold.VectorBundle.Submersion

/-!
# Provider for `GE-S5-continue`: Continuation at a prescribed period

Proves `GrassmannianYangyang.Provider.orbitContinuation` from `GE-L5.2` (`uniqueNondegenerate`).
Using the smooth 3-manifold structure and radial geodesic spray from
`OrbitContinuation.RadialSpray`, transfers `NondegenerateReturn` to `TauCeti.returnDerivative`
via the straightening theorem (`TauCeti.exists_partialDiffeomorph_mfderiv_eq_const`), continues the
nondegenerate closed orbit on the open positive-definite cone inside the Banach space of `C²`
symmetric bilinear sections (`TauCeti.exists_contMDiffAt_closedOrbit_continuation` at `n = 1`),
preserves the unoriented free homotopy class by `HasMonodromy.eventually_of_continuous`, and
upgrades to `C^∞` dependence along finite-dimensional smooth families via local uniqueness.
-/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric Filter Manifold MeasureTheory Module Set TauCeti
  TauCeti.Manifold TopologicalSpace GrassmannianYangyang.Provider.OrbitContinuation
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-! ### Section 1: Straightening chart and nondegeneracy bridge -/

section NondegeneracyBridge

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

omit [Fact (finrank ℝ B = 2)] in
private lemma radialSpray_self_ne_zero (g : SmoothMetric B M) (p₀ : UnitSphere g) :
    letI := unitSphereChartedSpace g
    radialSpray g p₀ (k := ∞) (by simp) g p₀ ≠ 0 := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  intro hzero
  have hγ : IsMIntegralCurve (fun t : ℝ ↦ geodesicFlow g t p₀)
      (radialSpray g p₀ (by simp) g) := by
    have h := fun t ↦ flowOf_radialSpray g p₀ g t p₀
    have hsmooth : ContMDiff 𝓘(ℝ, SphereModel B) (𝓘(ℝ, SphereModel B)).tangent 1
        (fun y : UnitSphere g ↦ (⟨y, radialSpray g p₀ (by simp) g y⟩ :
          TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) := by
      have hm : ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, B))
          ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
          (fun q : ℝ × M ↦ TotalSpace.mk' (E := BilinE (B := B))
            (B →L[ℝ] B →L[ℝ] ℝ) q.2 (g.inner q.2)) :=
        g.contMDiff.comp contMDiff_snd
      exact (contMDiff_radialSpray_family g p₀ (m₀ := ∞) (n := 1) (by simp) (by simp)
        (m := fun _ : ℝ ↦ g) hm).comp (contMDiff_const (c := (0 : ℝ)) |>.prodMk contMDiff_id)
    have hcomp := isCompleteVectorField_of_compactSpace hsmooth
    have heq : (fun t : ℝ ↦ geodesicFlow g t p₀) =
        fun t ↦ flowOf (radialSpray g p₀ (by simp) g) t p₀ := funext fun t ↦ by
      rw [h t, g.radial_self, g.radial_self]
    rw [heq]
    exact fun t ↦ (TauCeti.isMIntegralCurveAt_flowOf hsmooth
      (hcomp.mem_flowDomain t p₀)).hasMFDerivAt
  have h0_eq : geodesicFlow g 0 p₀ = p₀ := Flow.map_zero_apply _ _
  have hproj_d : HasMFDerivAt 𝓘(ℝ) 𝓘(ℝ, B)
      (fun t : ℝ ↦ (geodesicFlow g t p₀).val.proj) 0 0 := by
    have hp_d := ((Bundle.contMDiff_proj (n := ∞) (IB := 𝓘(ℝ, B)) (F := B)
      (TangentSpace 𝓘(ℝ, B)) (geodesicFlow g 0 p₀).val).mdifferentiableAt (by simp)).hasMFDerivAt
    have h1 := hp_d.comp 0
      (((unitSphere_isSmoothEmbedding_val g).contMDiff (geodesicFlow g 0 p₀)).mdifferentiableAt
        (by simp) |>.hasMFDerivAt.comp 0 (hγ 0))
    dsimp only [Function.comp_apply] at h1
    rw [h0_eq, hzero] at h1
    have h0_clm : ((mfderiv (𝓘(ℝ, B)).tangent 𝓘(ℝ, B) TotalSpace.proj p₀.val).comp
        ((mfderiv 𝓘(ℝ, SphereModel B) (𝓘(ℝ, B)).tangent Subtype.val p₀).comp
          ((1 : ℝ →L[ℝ] ℝ).smulRight (0 : TangentSpace 𝓘(ℝ, SphereModel B) p₀)))) = 0 := by
      rw [ContinuousLinearMap.smulRight_zero, ContinuousLinearMap.comp_zero,
        ContinuousLinearMap.comp_zero]
    exact h1.congr_mfderiv h0_clm
  have hgeo : HasMFDerivAt 𝓘(ℝ) 𝓘(ℝ, B)
      (fun t : ℝ ↦ (geodesicFlow g t p₀).val.proj) 0
      ((1 : ℝ →L[ℝ] ℝ).smulRight p₀.val.snd) := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      (Bundle.instIsContMDiffRiemannianBundle g).of_le (by simp)
    have hsp := (isMIntegralCurve_globalFlow contMDiff_one_geodesicSpray
      GrassmannianEquidistribution.UnitTangent.complete_spray p₀.val) 0
    have hsp0 : GrassmannianEquidistribution.metricSprayFlow g 0 p₀.val = p₀.val :=
      congrArg Subtype.val h0_eq
    have hbase := ((Bundle.contMDiff_proj (n := ∞) (IB := 𝓘(ℝ, B)) (F := B)
      (TangentSpace 𝓘(ℝ, B))
      (GrassmannianEquidistribution.metricSprayFlow g 0 p₀.val)).mdifferentiableAt
      (by simp)).hasMFDerivAt.comp 0 hsp
    have hval_eq : (fun t : ℝ ↦ (geodesicFlow g t p₀).val.proj) =
        fun t ↦ (GrassmannianEquidistribution.metricSprayFlow g t p₀.val).proj := rfl
    rw [hval_eq]
    refine hbase.congr_mfderiv ?_
    apply ContinuousLinearMap.ext
    intro (s : ℝ)
    change mfderiv (𝓘(ℝ, B)).tangent 𝓘(ℝ, B) TotalSpace.proj
      (GrassmannianEquidistribution.metricSprayFlow g 0 p₀.val)
      (s • geodesicSpray 𝓘(ℝ, B) M
        (GrassmannianEquidistribution.metricSprayFlow g 0 p₀.val)) =
      s • p₀.val.snd
    rw [hsp0, map_smul, Bundle.mfderiv_proj, geodesicSpray_apply]
    rfl
  have h0 : p₀.val.snd = 0 := by
    have heq := congrArg (fun L : ℝ →L[ℝ] TangentSpace 𝓘(ℝ, B) (geodesicFlow g 0 p₀).val.proj ↦ L 1)
      (hgeo.mfderiv.symm.trans hproj_d.mfderiv)
    rw [h0_eq] at heq
    change (1 : ℝ) • p₀.val.snd = 0 at heq
    simpa using heq
  exact g.unit_ne_zero p₀ h0

private lemma exists_cle_map_unit {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] (hdim : finrank ℝ E = 3) {u : E} (hu : u ≠ 0) :
    ∃ L : E ≃L[ℝ] ℝ × (ℝ × ℝ), L u = (1, (0, 0)) := by
  classical
  have hs : LinearIndepOn ℝ id ({u} : Set E) := by
    rw [linearIndepOn_iff']
    intro t c hts hsum i hi
    have hi' : i = u := hts hi
    have ht : t = {u} := Finset.Subset.antisymm (fun x hx ↦ Finset.mem_singleton.mpr (hts hx))
      (Finset.singleton_subset_iff.mpr (hi' ▸ hi))
    subst ht hi'
    simpa [hu] using hsum
  let s : Set E := hs.extend (Set.subset_univ _)
  let hbasis : Module.Basis s ℝ E := Module.Basis.extend hs
  have _ : Finite s := Module.Finite.finite_basis hbasis
  let _ : Fintype s := Fintype.ofFinite s
  have hcard : Fintype.card s = 3 := by
    rw [← Module.finrank_eq_card_basis hbasis, hdim]
  have hu_mem : u ∈ s := hs.subset_extend (Set.subset_univ _) (Set.mem_singleton u)
  let u' : s := ⟨u, hu_mem⟩
  have hcard' : Fintype.card {x : s // x ≠ u'} = 2 := by
    have := Fintype.card_subtype_compl (fun x : s ↦ x = u')
    simp only [Fintype.card_unique, hcard] at this
    omega
  let e2 : {x : s // x ≠ u'} ≃ Fin 2 := Fintype.equivFinOfCardEq hcard'
  let e3 : s ≃ Option (Fin 2) :=
    { toFun := fun x ↦ if hx : x = u' then none else some (e2 ⟨x, hx⟩)
      invFun := fun o ↦ match o with | none => u' | some i => (e2.symm i).val
      left_inv := fun x ↦ by
        by_cases hx : x = u'
        · simp [hx]
        · simp [hx]
      right_inv := fun o ↦ by
        cases o with
        | none => simp
        | some i => simp [(e2.symm i).property] }
  let b3 : Module.Basis (Option (Fin 2)) ℝ E := hbasis.reindex e3
  let eq1 : E ≃ₗ[ℝ] (Option (Fin 2) → ℝ) := b3.equivFun
  let eq2 : (Option (Fin 2) → ℝ) ≃ₗ[ℝ] ℝ × (ℝ × ℝ) :=
    { toFun := fun f ↦ (f none, (f (some 0), f (some 1)))
      invFun := fun p o ↦ match o with | none => p.1 | some 0 => p.2.1 | some 1 => p.2.2
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl
      left_inv := fun f ↦ funext fun o ↦ by
        cases o with
        | none => rfl
        | some i => fin_cases i <;> rfl
      right_inv := fun ⟨_, _, _⟩ ↦ rfl }
  refine ⟨(eq1.trans eq2).toContinuousLinearEquiv, ?_⟩
  have hb0 : b3 none = u := by
    rw [Module.Basis.reindex_apply]
    change Module.Basis.extend hs ⟨u, hu_mem⟩ = u
    exact Module.Basis.extend_apply_self hs ⟨u, hu_mem⟩
  rw [← hb0]
  change eq2 (eq1 (b3 none)) = (1, (0, 0))
  simp [eq1, eq2]

omit [Fact (finrank ℝ B = 2)] in
private lemma straightening_time_eq (g : SmoothMetric B M) (a : MarkedOrbit g) :
    letI := unitSphereChartedSpace g
    haveI : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) :=
      (unitSphere_isManifold g).of_le (by simp)
    ∀ (Φ : PartialDiffeomorph 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B)
        (UnitSphere g) (SphereModel B) (⊤ : ℕ∞))
      (L : SphereModel B ≃L[ℝ] ℝ × (ℝ × ℝ)),
      a.point ∈ Φ.source → Φ a.point = 0 →
      ContMDiff 𝓘(ℝ, SphereModel B) (𝓘(ℝ, SphereModel B)).tangent 1
        (fun y : UnitSphere g ↦ (⟨y, radialSpray g a.point (k := ∞) (by simp) g y⟩ :
          TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) →
      (∀ y ∈ (Φ.toOpenPartialHomeomorph.trans L.toHomeomorph.toOpenPartialHomeomorph).source,
        mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ))
          (Φ.toOpenPartialHomeomorph.trans L.toHomeomorph.toOpenPartialHomeomorph) y
          (radialSpray g a.point (k := ∞) (by simp) g y) = (1, (0, 0))) →
      let e₀ := Φ.toOpenPartialHomeomorph.trans L.toHomeomorph.toOpenPartialHomeomorph
      ∀ᶠ w : ℝ × (ℝ × ℝ) in 𝓝 0, e₀.symm w = geodesicFlow g w.1 (e₀.symm (0, w.2)) := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  intro Φ L haΦ hΦ0 hV₀1 he₀V
  let V₀ := radialSpray g a.point (k := ∞) (by simp) g
  let e₀ := Φ.toOpenPartialHomeomorph.trans L.toHomeomorph.toOpenPartialHomeomorph
  have ha_src : a.point ∈ e₀.source := by simpa [e₀] using haΦ
  have he₀0 : e₀ a.point = 0 := by simp [e₀, hΦ0]
  have hflow_eq : ∀ t z, flowOf V₀ t z = geodesicFlow g t z := fun t z ↦ by
    rw [flowOf_radialSpray, g.radial_self, g.radial_self]
  have h0_tgt : (0 : ℝ × (ℝ × ℝ)) ∈ e₀.target := he₀0 ▸ e₀.map_source ha_src
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp e₀.open_target 0 h0_tgt
  filter_upwards [Metric.ball_mem_nhds (0 : ℝ × (ℝ × ℝ)) (half_pos hδ)] with w hw
  have hw_norm : ‖w‖ < δ / 2 := by simpa [Metric.mem_ball, dist_zero_right] using hw
  have hseg : ∀ s ∈ Ioo (-(δ / 2)) (δ / 2), (s, w.2) ∈ e₀.target := fun s hs ↦ by
    apply hball
    rw [Metric.mem_ball, dist_zero_right, Prod.norm_def, Real.norm_eq_abs]
    exact max_lt ((abs_lt.mpr hs).trans (half_lt_self hδ))
      (((le_max_right _ _).trans_lt hw_norm).trans (half_lt_self hδ))
  let c : ℝ → UnitSphere g := fun s ↦ e₀.symm (s, w.2)
  have hc_ic : IsMIntegralCurveOn c V₀ (Ioo (-(δ / 2)) (δ / 2)) := fun s hs ↦ by
    have hst : (s, w.2) ∈ e₀.target := hseg s hs
    have hc_src : c s ∈ e₀.source := e₀.map_target hst
    have he₀symm_d : MDifferentiableAt 𝓘(ℝ, ℝ × (ℝ × ℝ)) 𝓘(ℝ, SphereModel B) e₀.symm (s, w.2) :=
      (Φ.symm.mdifferentiableAt (by simp) (by simpa [e₀] using hst)).comp (s, w.2)
        L.symm.hasFDerivAt.hasMFDerivAt.mdifferentiableAt
    have hline : HasMFDerivAt 𝓘(ℝ) 𝓘(ℝ, ℝ × (ℝ × ℝ)) (fun r : ℝ ↦ (r, w.2)) s
        ((1 : ℝ →L[ℝ] ℝ).smulRight ((1, (0, 0)) : ℝ × (ℝ × ℝ))) := by
      have h := (hasFDerivAt_id s).prodMk (hasFDerivAt_const (𝕜 := ℝ) w.2 s)
      exact h.hasMFDerivAt.congr_mfderiv (by
        apply ContinuousLinearMap.ext
        intro (r : ℝ)
        change (r, (0 : ℝ × ℝ)) = r • ((1 : ℝ), (0 : ℝ × ℝ))
        simp [Prod.smul_mk])
    have hcomp := he₀symm_d.hasMFDerivAt.comp s hline
    have hinv_id : mfderiv 𝓘(ℝ, ℝ × (ℝ × ℝ)) 𝓘(ℝ, SphereModel B) e₀.symm (s, w.2)
        (1, (0, 0)) = V₀ (c s) := by
      rw [← he₀V (c s) hc_src]
      have hleft : e₀.symm ∘ e₀ =ᶠ[𝓝 (c s)] id :=
        Filter.mem_of_superset (e₀.open_source.mem_nhds hc_src) fun z hz ↦ e₀.left_inv hz
      have hde : HasMFDerivAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) e₀ (c s)
          (L.toContinuousLinearMap.comp
            (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) Φ (c s))) :=
        L.hasFDerivAt.hasMFDerivAt.comp (c s)
          (Φ.mdifferentiableAt (by simp) (by simpa [e₀] using hc_src)).hasMFDerivAt
      have he₀symm_at : MDifferentiableAt 𝓘(ℝ, ℝ × (ℝ × ℝ)) 𝓘(ℝ, SphereModel B)
          e₀.symm (e₀ (c s)) := by rwa [e₀.right_inv hst]
      have hchain := (he₀symm_at.hasMFDerivAt.comp (c s) hde).mfderiv
      have hid : mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) (e₀.symm ∘ e₀) (c s) =
          ContinuousLinearMap.id ℝ _ := by
        rw [hleft.mfderiv_eq]
        exact mfderiv_id
      have := congrArg (fun A ↦ A (V₀ (c s))) (hchain.symm.trans hid)
      rw [← hde.mfderiv, e₀.right_inv hst] at this
      exact this
    refine (hcomp.congr_mfderiv ?_).hasMFDerivWithinAt
    apply ContinuousLinearMap.ext
    intro (r : ℝ)
    exact (map_smul (mfderiv 𝓘(ℝ, ℝ × (ℝ × ℝ)) 𝓘(ℝ, SphereModel B) e₀.symm (s, w.2)) r
      ((1, (0, 0)) : TangentSpace 𝓘(ℝ, ℝ × (ℝ × ℝ)) (s, w.2))).trans (congrArg (r • ·) hinv_id)
  have hγ_ic : IsMIntegralCurve (fun s ↦ flowOf V₀ s (e₀.symm (0, w.2))) V₀ :=
    fun s ↦ (TauCeti.isMIntegralCurveAt_flowOf hV₀1
      ((isCompleteVectorField_of_compactSpace hV₀1).mem_flowDomain s _)).hasMFDerivAt
  have h0_mem : (0 : ℝ) ∈ Ioo (-(δ / 2)) (δ / 2) := ⟨by linarith, half_pos hδ⟩
  have hw1_mem : w.1 ∈ Ioo (-(δ / 2)) (δ / 2) :=
    abs_lt.mp (by rw [← Real.norm_eq_abs]; exact (le_max_left _ _).trans_lt hw_norm)
  have huniq := isMIntegralCurveOn_Ioo_eqOn_of_contMDiff_boundaryless h0_mem hV₀1
    hc_ic (hγ_ic.isMIntegralCurveOn _) (by simp [c])
  have h := huniq hw1_mem
  dsimp only [c] at h
  rwa [hflow_eq] at h

omit [Fact (finrank ℝ B = 2)] in
private lemma straightening_slice_surj (g : SmoothMetric B M) (a : MarkedOrbit g) :
    letI := unitSphereChartedSpace g
    ∀ (Φ : PartialDiffeomorph 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B)
        (UnitSphere g) (SphereModel B) (⊤ : ℕ∞))
      (L : SphereModel B ≃L[ℝ] ℝ × (ℝ × ℝ)),
      a.point ∈ Φ.source → Φ a.point = 0 →
      ∀ v : TangentSpace 𝓘(ℝ, SphereModel B) a.point,
        mvfderiv 𝓘(ℝ, SphereModel B)
          (fun z ↦ ((Φ.toOpenPartialHomeomorph.trans L.toHomeomorph.toOpenPartialHomeomorph) z).1)
          a.point v = 0 →
        ∃ w : ℝ × ℝ,
          mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B)
            (fun z : ℝ × ℝ ↦
              (Φ.toOpenPartialHomeomorph.trans L.toHomeomorph.toOpenPartialHomeomorph).symm (0, z))
            0 w = v := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  intro Φ L haΦ hΦ0 v hv_ker
  let e₀ := Φ.toOpenPartialHomeomorph.trans L.toHomeomorph.toOpenPartialHomeomorph
  have ha_src : a.point ∈ e₀.source := by simpa [e₀] using haΦ
  have he₀0 : e₀ a.point = 0 := by simp [e₀, hΦ0]
  have h0_tgt : (0 : ℝ × (ℝ × ℝ)) ∈ e₀.target := he₀0 ▸ e₀.map_source ha_src
  have hde₀ : HasMFDerivAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) e₀ a.point
      (L.toContinuousLinearMap.comp
        (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) Φ a.point)) :=
    L.hasFDerivAt.hasMFDerivAt.comp a.point
      (Φ.mdifferentiableAt (by simp) haΦ).hasMFDerivAt
  let w : ℝ × ℝ := (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) e₀ a.point v).2
  refine ⟨w, ?_⟩
  have he₀_v : (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) e₀ a.point v : ℝ × (ℝ × ℝ)) =
      (0, w) := by
    refine Prod.ext ?_ rfl
    have hcomp := (hasFDerivAt_fst (p := e₀ a.point)).hasMFDerivAt.comp a.point hde₀
    have h1 : ((mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) e₀ a.point v :
        ℝ × (ℝ × ℝ))).1 = mvfderiv 𝓘(ℝ, SphereModel B) (fun z ↦ (e₀ z).1) a.point v := by
      change ((mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) e₀ a.point v : ℝ × (ℝ × ℝ))).1 =
        (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ) (Prod.fst ∘ e₀) a.point v : ℝ)
      rw [hcomp.mfderiv, ← hde₀.mfderiv]
      rfl
    rw [h1, hv_ker]
  have he₀symm_d : MDifferentiableAt 𝓘(ℝ, ℝ × (ℝ × ℝ)) 𝓘(ℝ, SphereModel B) e₀.symm 0 :=
    (Φ.symm.mdifferentiableAt (by simp) (by simpa [e₀] using h0_tgt)).comp 0
      L.symm.hasFDerivAt.hasMFDerivAt.mdifferentiableAt
  have hline : HasMFDerivAt 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, ℝ × (ℝ × ℝ)) (fun z : ℝ × ℝ ↦ ((0 : ℝ), z)) 0
      ((0 : (ℝ × ℝ) →L[ℝ] ℝ).prod (ContinuousLinearMap.id ℝ (ℝ × ℝ))) :=
    ((hasFDerivAt_const (0 : ℝ) (0 : ℝ × ℝ)).prodMk (hasFDerivAt_id (0 : ℝ × ℝ))).hasMFDerivAt
  have hchain := (he₀symm_d.hasMFDerivAt.comp 0 hline).mfderiv
  change mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B)
    (e₀.symm ∘ fun z : ℝ × ℝ ↦ ((0 : ℝ), z)) 0 w = v
  rw [hchain]
  change mfderiv 𝓘(ℝ, ℝ × (ℝ × ℝ)) 𝓘(ℝ, SphereModel B) e₀.symm 0 (0, w) = v
  rw [← he₀_v]
  have hleft : e₀.symm ∘ e₀ =ᶠ[𝓝 a.point] id :=
    Filter.mem_of_superset (e₀.open_source.mem_nhds ha_src) fun z hz ↦ e₀.left_inv hz
  have he₀symm_at : MDifferentiableAt 𝓘(ℝ, ℝ × (ℝ × ℝ)) 𝓘(ℝ, SphereModel B)
      e₀.symm (e₀ a.point) := by rwa [he₀0]
  have hcomp := (he₀symm_at.hasMFDerivAt.comp a.point hde₀).mfderiv
  have hid : mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) (e₀.symm ∘ e₀) a.point =
      ContinuousLinearMap.id ℝ _ := by
    rw [hleft.mfderiv_eq]
    exact mfderiv_id
  have := congrArg (fun A ↦ A v) (hcomp.symm.trans hid)
  rw [← hde₀.mfderiv, he₀0] at this
  exact this

private lemma straightening_flowCoordinates (g : SmoothMetric B M) (a : MarkedOrbit g) :
    letI := unitSphereChartedSpace g
    ∃ e : GrassmannianEquidistribution.FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ),
      ContMDiffAt 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) ∞ e.slice 0 ∧
      ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × ℝ) ∞ e.project a.point ∧
      ContMDiffOn 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ e.clock e.source ∧
      mvfderiv 𝓘(ℝ, SphereModel B) e.clock a.point
        (radialSpray g a.point (k := ∞) (by simp) g a.point) = 1 ∧
      ∀ v : TangentSpace 𝓘(ℝ, SphereModel B) a.point,
        mvfderiv 𝓘(ℝ, SphereModel B) e.clock a.point v = 0 →
        ∃ w : ℝ × ℝ, mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0 w = v := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  let V₀ := radialSpray g a.point (k := ∞) (by simp) g
  have hV₀ : ContMDiff 𝓘(ℝ, SphereModel B) (𝓘(ℝ, SphereModel B)).tangent ∞
      (fun y : UnitSphere g ↦ (⟨y, V₀ y⟩ : TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) := by
    have hm : ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, B))
        ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
        (fun q : ℝ × M ↦ TotalSpace.mk' (E := BilinE (B := B))
          (B →L[ℝ] B →L[ℝ] ℝ) q.2 (g.inner q.2)) :=
      g.contMDiff.comp contMDiff_snd
    exact (contMDiff_radialSpray_family g a.point (m₀ := ∞) (n := (⊤ : ℕ∞)) (by simp) (by simp)
      (m := fun _ : ℝ ↦ g) hm).comp (contMDiff_const (c := (0 : ℝ)) |>.prodMk contMDiff_id)
  obtain ⟨Φ, u, haΦ, hΦ0, hu, hΦV⟩ :=
    TauCeti.exists_partialDiffeomorph_mfderiv_eq_const (I := 𝓘(ℝ, SphereModel B))
      (m := (⊤ : ℕ∞)) (n := ∞) (by simp) (by simp) hV₀.contMDiffOn univ_mem
      (radialSpray_self_ne_zero g a.point)
  have hdim : finrank ℝ (SphereModel B) = 3 := by
    simp [SphereModel, Module.finrank_prod, (Fact.out : finrank ℝ B = 2)]
  obtain ⟨L, hLu⟩ := exists_cle_map_unit hdim hu
  let e₀ : OpenPartialHomeomorph (UnitSphere g) (ℝ × (ℝ × ℝ)) :=
    Φ.toOpenPartialHomeomorph.trans L.toHomeomorph.toOpenPartialHomeomorph
  have ha_src : a.point ∈ e₀.source := by simpa [e₀] using haΦ
  have he₀0 : e₀ a.point = 0 := by simp [e₀, hΦ0]
  have he₀V : ∀ y ∈ e₀.source,
      mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) e₀ y (V₀ y) = (1, (0, 0)) := fun y hy ↦ by
    have hyΦ : y ∈ Φ.source := by simpa [e₀] using hy
    have hcomp := (L.hasFDerivAt.hasMFDerivAt.comp y
      (Φ.mdifferentiableAt (by simp) hyΦ).hasMFDerivAt).mfderiv
    change mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) (L ∘ Φ) y (V₀ y) = _
    rw [hcomp]
    change L (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) Φ y (V₀ y)) = (1, (0, 0))
    rw [hΦV y hyΦ, hLu]
  let e : GrassmannianEquidistribution.FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ) :=
    { toOpenPartialHomeomorph := e₀
      mem := ha_src
      center := he₀0
      time := straightening_time_eq g a Φ L haΦ hΦ0
        (hV₀.of_le (by norm_num : (1 : ℕ∞ω) ≤ ∞)) he₀V }
  have h0_tgt : (0 : ℝ × (ℝ × ℝ)) ∈ e₀.target := he₀0 ▸ e₀.map_source ha_src
  have hde₀ : HasMFDerivAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) e₀ a.point
      (L.toContinuousLinearMap.comp
        (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) Φ a.point)) :=
    L.hasFDerivAt.hasMFDerivAt.comp a.point
      (Φ.mdifferentiableAt (by simp) haΦ).hasMFDerivAt
  have hΦ_at : ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) ∞ Φ a.point :=
    Φ.contMDiffOn_toFun.contMDiffAt (Φ.open_source.mem_nhds haΦ)
  have hΦs_at : ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) ∞ Φ.symm (L.symm 0) :=
    Φ.contMDiffOn_invFun.contMDiffAt (Φ.open_target.mem_nhds (by simpa [e₀] using h0_tgt))
  refine ⟨e, ?_, ?_, ?_, ?_, straightening_slice_surj g a Φ L haΦ hΦ0⟩
  · exact (hΦs_at.comp (0 : ℝ × (ℝ × ℝ)) L.symm.contDiff.contMDiff.contMDiffAt).comp (0 : ℝ × ℝ)
      ((contDiff_const (c := (0 : ℝ)) |>.prodMk contDiff_id).contMDiff.contMDiffAt)
  · exact contDiff_snd.contMDiff.contMDiffAt.comp a.point
      (L.contDiff.contMDiff.contMDiffAt.comp a.point hΦ_at)
  · have hsrc : e.source = Φ.source := by simp [e, e₀]
    rw [hsrc]
    exact (contDiff_fst.contMDiff.comp L.contDiff.contMDiff).comp_contMDiffOn Φ.contMDiffOn_toFun
  · have hcomp := (hasFDerivAt_fst (p := e₀ a.point)).hasMFDerivAt.comp a.point hde₀
    have h1 : (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ) e.clock a.point (V₀ a.point) : ℝ) = 1 := by
      change (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ) (Prod.fst ∘ e₀) a.point (V₀ a.point) : ℝ) = 1
      rw [hcomp.mfderiv]
      change ((L.toContinuousLinearMap.comp
        (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) Φ a.point)) (V₀ a.point)).1 = 1
      have hv : (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × (ℝ × ℝ)) e₀ a.point (V₀ a.point) :
          ℝ × (ℝ × ℝ)) = (1, (0, 0)) := he₀V a.point ha_src
      rw [← hde₀.mfderiv]
      exact congrArg Prod.fst hv
    exact h1

omit [Fact (finrank ℝ B = 2)] in
private lemma mfderiv_slice_injective (g : SmoothMetric B M) (a : MarkedOrbit g)
    (e : GrassmannianEquidistribution.FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ)) :
    letI := unitSphereChartedSpace g
    ContMDiffAt 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) ∞ e.slice 0 →
    ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × ℝ) ∞ e.project a.point →
    Function.Injective (mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0) := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  intro he_slice_smooth he_proj_smooth
  have he_proj_d' : MDifferentiableAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × ℝ) e.project (e.slice 0) := by
    rw [e.slice_zero]
    exact he_proj_smooth.mdifferentiableAt (by simp)
  have hcomp := he_proj_d'.hasMFDerivAt.comp 0
    (he_slice_smooth.mdifferentiableAt (by simp)).hasMFDerivAt
  have hleft : (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × ℝ) e.project a.point).comp
      (mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0) =
      ContinuousLinearMap.id ℝ (ℝ × ℝ) := by
    have hid : e.project ∘ e.slice =ᶠ[𝓝 (0 : ℝ × ℝ)] id := e.project_slice
    have hm := hcomp.mfderiv
    rw [e.slice_zero] at hm
    rw [← hm, hid.mfderiv_eq, mfderiv_id]
    ext x
    rfl
  intro x₁ x₂ hx
  have h1 := congrArg (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × ℝ) e.project a.point) hx
  change ((mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × ℝ) e.project a.point).comp
    (mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0)) x₁ =
    ((mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × ℝ) e.project a.point).comp
    (mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0)) x₂ at h1
  rwa [hleft] at h1

omit [Fact (finrank ℝ B = 2)] in
private lemma flowTransition_eq_slice_poincare (g : SmoothMetric B M) (a : MarkedOrbit g)
    (e : GrassmannianEquidistribution.FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ)) :
    letI := unitSphereChartedSpace g
    haveI : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) :=
      (unitSphere_isManifold g).of_le (by simp)
    ContMDiff 𝓘(ℝ, SphereModel B) (𝓘(ℝ, SphereModel B)).tangent 1
      (fun y : UnitSphere g ↦ (⟨y, radialSpray g a.point (k := ∞) (by simp) g y⟩ :
        TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) →
    ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ e.clock a.point →
    mvfderiv 𝓘(ℝ, SphereModel B) e.clock a.point
      (radialSpray g a.point (k := ∞) (by simp) g a.point) = 1 →
    ∀ᶠ z in 𝓝 (0 : ℝ × ℝ),
      TauCeti.flowTransition (radialSpray g a.point (k := ∞) (by simp) g) e.clock
        a.period a.point (e.slice z) =
        e.slice (e.poincare a.period z) := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  intro hV₀1 hφ_smooth hφ_mvf
  let V₀ := radialSpray g a.point (k := ∞) (by simp) g
  have hflow_eq : ∀ t z, flowOf V₀ t z = geodesicFlow g t z := fun t z ↦ by
    rw [flowOf_radialSpray, g.radial_self, g.radial_self]
  have hdom := (isCompleteVectorField_of_compactSpace hV₀1).mem_flowDomain a.period a.point
  have hper : flowOf V₀ a.period a.point = a.point := by rw [hflow_eq]; exact a.apply_period
  have huniq := TauCeti.eventually_eq_flowHittingTime_iff hV₀1 hdom
    (by rw [hper]; exact hφ_smooth.of_le (by simp)) (by rw [hper, hφ_mvf]; exact one_ne_zero)
  have hpair : Tendsto (fun z : ℝ × ℝ ↦ (e.returnTime a.period z, e.slice z)) (𝓝 0)
      (𝓝 (a.period, a.point)) :=
    (e.returnTime_tendsto a.apply_period).prodMk_nhds e.slice_tendsto
  have hφ_slice : ∀ᶠ z in 𝓝 (0 : ℝ × ℝ), e.clock (e.slice z) = 0 := by
    have h0_tgt : (0 : ℝ × (ℝ × ℝ)) ∈ e.target := e.center ▸ e.map_source e.mem
    filter_upwards [(continuousAt_const.prodMk continuousAt_id).tendsto
      (e.open_target.mem_nhds h0_tgt)] with z hz
    have hz' : (0, z) ∈ e.target := hz
    change (e.toOpenPartialHomeomorph (e.toOpenPartialHomeomorph.symm (0, z))).1 = 0
    rw [e.right_inv hz']
  filter_upwards [hpair.eventually huniq, e.poincare_flow a.apply_period,
    (e.poincare_tendsto a.apply_period).eventually hφ_slice] with z hu hpf hφp
  have hhit := hu.1 (by
    rw [hflow_eq, ← hpf]
    change e.clock (e.slice (e.poincare a.period z)) = e.clock (flowOf V₀ a.period a.point)
    rw [hφp, hper]
    exact e.clock_center.symm)
  rw [TauCeti.flowTransition_apply, ← hhit, hflow_eq, ← hpf]

omit [Fact (finrank ℝ B = 2)] in
private lemma returnDerivative_no_eig_one (g : SmoothMetric B M) (a : MarkedOrbit g)
    (hnd : g.NondegenerateReturn a.point a.period)
    (e : GrassmannianEquidistribution.FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ))
    (hpoinc_diff : DifferentiableAt ℝ (e.poincare a.period) 0)
    (hrc : g.ReturnChart a.period e) :
    letI := unitSphereChartedSpace g
    haveI : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) :=
      (unitSphere_isManifold g).of_le (by simp)
    ContMDiff 𝓘(ℝ, SphereModel B) (𝓘(ℝ, SphereModel B)).tangent 1
      (fun y : UnitSphere g ↦ (⟨y, radialSpray g a.point (k := ∞) (by simp) g y⟩ :
        TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) →
    ContMDiffAt 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) ∞ e.slice 0 →
    ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, ℝ × ℝ) ∞ e.project a.point →
    ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ e.clock a.point →
    mvfderiv 𝓘(ℝ, SphereModel B) e.clock a.point
      (radialSpray g a.point (k := ∞) (by simp) g a.point) = 1 →
    (∀ v : TangentSpace 𝓘(ℝ, SphereModel B) a.point,
      mvfderiv 𝓘(ℝ, SphereModel B) e.clock a.point v = 0 →
      ∃ w : ℝ × ℝ, mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0 w = v) →
    ¬ (TauCeti.returnDerivative (radialSpray g a.point (k := ∞) (by simp) g)
        e.clock a.period a.point).HasEigenvalue 1 := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  intro hV₀1 he_slice_smooth he_proj_smooth hφ_smooth hφ_mvf hslice_surj heig
  let V₀ := radialSpray g a.point (k := ∞) (by simp) g
  have hflow_eq : ∀ t z, flowOf V₀ t z = geodesicFlow g t z := fun t z ↦ by
    rw [flowOf_radialSpray, g.radial_self, g.radial_self]
  have hdom := (isCompleteVectorField_of_compactSpace hV₀1).mem_flowDomain a.period a.point
  have hper : flowOf V₀ a.period a.point = a.point := by rw [hflow_eq]; exact a.apply_period
  obtain ⟨v, hv⟩ := heig.exists_hasEigenvector
  have hv_fix : TauCeti.returnDerivative V₀ e.clock a.period a.point v = v := by
    simpa using hv.apply_eq_smul
  have hv_ker : mvfderiv 𝓘(ℝ, SphereModel B) e.clock a.point v = 0 :=
    TauCeti.range_returnDerivative_le_ker hV₀1 hdom hper (hφ_smooth.of_le (by simp))
      (by rw [hφ_mvf]; exact one_ne_zero) ⟨v, hv_fix⟩
  obtain ⟨w, hslice_w⟩ := hslice_surj v hv_ker
  have hw_ne : w ≠ 0 := fun hw0 ↦ hv.2 (by
    rw [hw0] at hslice_w
    exact hslice_w.symm.trans (map_zero _))
  have htrans_slice := flowTransition_eq_slice_poincare g a e hV₀1 hφ_smooth hφ_mvf
  have htrans_d := (TauCeti.contMDiffAt_flowTransition (n := 1) le_rfl hV₀1 hdom
    (by rw [hper]; exact hφ_smooth.of_le (by simp))
    (by rw [hper, hφ_mvf]; exact one_ne_zero)).mdifferentiableAt one_ne_zero
  have htrans_d' : MDifferentiableAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B)
      (TauCeti.flowTransition V₀ e.clock a.period a.point) (e.slice 0) := by
    rwa [e.slice_zero]
  have hlhs := htrans_d'.hasMFDerivAt.comp 0
    (he_slice_smooth.mdifferentiableAt (by simp)).hasMFDerivAt
  have he_slice_d' : MDifferentiableAt 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice
      (e.poincare a.period 0) := by
    rw [e.poincare_zero a.apply_period]
    exact he_slice_smooth.mdifferentiableAt (by simp)
  have hrhs := he_slice_d'.hasMFDerivAt.comp 0 hpoinc_diff.hasFDerivAt.hasMFDerivAt
  have hderiv_eq :=
    ((hlhs.congr_of_eventuallyEq (htrans_slice.mono fun _ h ↦ h.symm)).mfderiv).symm.trans
      hrhs.mfderiv
  have hslice_eq : mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0
      (fderiv ℝ (e.poincare a.period) 0 w) =
      mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0 w := by
    have hpt1 : (e.slice ∘ e.poincare a.period) 0 = a.point := by
      simp only [Function.comp_apply, e.poincare_zero a.apply_period, e.slice_zero]
    have hpt0 : (TauCeti.flowTransition V₀ e.clock a.period a.point ∘ e.slice) 0 = a.point :=
      htrans_slice.self_of_nhds.trans hpt1
    have h1' : mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice (e.poincare a.period 0)
        (fderiv ℝ (e.poincare a.period) 0 w) =
      (tangentSpaceCast 𝓘(ℝ, SphereModel B)
        ((TauCeti.flowTransition V₀ e.clock a.period a.point ∘ e.slice) 0)
        ((e.slice ∘ e.poincare a.period) 0))
        (mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B)
          (TauCeti.flowTransition V₀ e.clock a.period a.point) (e.slice 0)
          (mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0 w)) :=
      congrArg (fun A ↦ A w) hderiv_eq.symm
    rw [e.poincare_zero a.apply_period, hpt0, hpt1, e.slice_zero] at h1'
    have hret : (tangentSpaceCast 𝓘(ℝ, SphereModel B) a.point a.point)
        ((mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B)
          (TauCeti.flowTransition V₀ e.clock a.period a.point) a.point)
          (mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0 w)) =
        mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, SphereModel B) e.slice 0 w := by
      have h2 : (tangentSpaceCast 𝓘(ℝ, SphereModel B) a.point a.point)
          ((mfderiv 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B)
            (TauCeti.flowTransition V₀ e.clock a.period a.point) a.point) v) =
          TauCeti.returnDerivative V₀ e.clock a.period a.point v := by
        rw [TauCeti.returnDerivative_apply]
        rfl
      rw [hslice_w, h2, hv_fix]
    exact h1'.trans hret
  have hw_fix : (fderiv ℝ (e.poincare a.period) 0) w = w :=
    mfderiv_slice_injective g a e he_slice_smooth he_proj_smooth hslice_eq
  have heig_P : Module.End.HasEigenvalue (fderiv ℝ (e.poincare a.period) 0).toLinearMap 1 :=
    Module.End.hasEigenvalue_of_hasEigenvector
      ⟨Module.End.mem_eigenspace_iff.mpr (by simpa using hw_fix), hw_ne⟩
  exact hnd ((g.hasMultiplier_iff a.apply_period hrc).mpr
    (by exact_mod_cast GrassmannianEquidistribution.Planar.multiplier_ofReal.mpr heig_P))

private lemma exists_transverse_nondegenerate_section (g : SmoothMetric B M) (a : MarkedOrbit g)
    (hnd : g.NondegenerateReturn a.point a.period) :
    letI := unitSphereChartedSpace g
    haveI : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) :=
      (unitSphere_isManifold g).of_le (by simp)
    ∃ (φ : UnitSphere g → ℝ) (S : Set (UnitSphere g)),
      IsOpen S ∧ a.point ∈ S ∧
      ContMDiffOn 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ S ∧
      mvfderiv 𝓘(ℝ, SphereModel B) φ a.point
        (radialSpray g a.point (k := ∞) (by simp) g a.point) ≠ 0 ∧
      ¬ (TauCeti.returnDerivative (radialSpray g a.point (k := ∞) (by simp) g)
          φ a.period a.point).HasEigenvalue 1 := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  let V₀ := radialSpray g a.point (k := ∞) (by simp) g
  have hV₀ : ContMDiff 𝓘(ℝ, SphereModel B) (𝓘(ℝ, SphereModel B)).tangent ∞
      (fun y : UnitSphere g ↦ (⟨y, V₀ y⟩ : TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) := by
    have hm : ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, B))
        ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
        (fun q : ℝ × M ↦ TotalSpace.mk' (E := BilinE (B := B))
          (B →L[ℝ] B →L[ℝ] ℝ) q.2 (g.inner q.2)) :=
      g.contMDiff.comp contMDiff_snd
    exact (contMDiff_radialSpray_family g a.point (m₀ := ∞) (n := (⊤ : ℕ∞)) (by simp) (by simp)
      (m := fun _ : ℝ ↦ g) hm).comp (contMDiff_const (c := (0 : ℝ)) |>.prodMk contMDiff_id)
  have hV₀1 := hV₀.of_le (by simp : (1 : ℕ∞ω) ≤ ∞)
  have hflow_eq : ∀ t z, flowOf V₀ t z = geodesicFlow g t z := fun t z ↦ by
    rw [flowOf_radialSpray, g.radial_self, g.radial_self]
  obtain ⟨e, he_slice_smooth, he_proj_smooth, hφ_on, hφ_mvf, hslice_surj⟩ :=
    straightening_flowCoordinates g a
  have hφ_smooth : ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ e.clock a.point :=
    hφ_on.contMDiffAt (e.open_source.mem_nhds e.mem)
  have hreg : e.Regular (𝓘(ℝ, B)).tangent (fun z ↦ (z.val : TangentBundle 𝓘(ℝ, B) M)) :=
    ⟨(((unitSphere_isSmoothEmbedding_val g).contMDiff a.point).comp_of_eq
        he_slice_smooth e.slice_zero).mdifferentiableAt (by simp),
      e.project ∘ retractToSphere g a.point,
      (he_proj_smooth.comp_of_eq (contMDiffAt_retractToSphere g a.point (g.unit_ne_zero a.point))
        (retractToSphere_val g a.point a.point)).mdifferentiableAt (by simp),
      Eventually.of_forall fun z ↦ by simp [retractToSphere_val]⟩
  have hpoinc_diff : DifferentiableAt ℝ (e.poincare a.period) 0 := by
    have hflow_s : ContMDiff 𝓘(ℝ, SphereModel B) 𝓘(ℝ, SphereModel B) ∞
        (fun z : UnitSphere g ↦ geodesicFlow g a.period z) := fun z ↦ by
      have hdom := (isCompleteVectorField_of_compactSpace hV₀1).mem_flowDomain a.period z
      exact (TauCeti.contMDiffAt_flowOf_comp (n := (⊤ : ℕ∞)) le_top hV₀ contMDiffAt_const
        contMDiffAt_id hdom).congr_of_eventuallyEq
        (Eventually.of_forall fun y ↦ (hflow_eq a.period y).symm)
    exact (contMDiffAt_iff_contDiffAt.mp (he_proj_smooth.comp_of_eq
      ((hflow_s a.point).comp_of_eq he_slice_smooth e.slice_zero)
      (by dsimp only [Function.comp_apply]; rw [e.slice_zero, a.apply_period]))).differentiableAt
      (by simp)
  have hrc : g.ReturnChart a.period e := ⟨hreg, hpoinc_diff⟩
  exact ⟨e.clock, e.source, e.open_source, e.mem, hφ_on, by rw [hφ_mvf]; exact one_ne_zero,
    returnDerivative_no_eig_one g a hnd e hpoinc_diff hrc hV₀1 he_slice_smooth he_proj_smooth
      hφ_smooth hφ_mvf hslice_surj⟩

end NondegeneracyBridge

/-! ### Section 2: `C²` Banach continuation, monodromy constancy, and `C^∞` families -/

private lemma continuous_smoothMetric_of_contMDiff
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    {d : ℕ} {h : (Fin d → ℝ) → SmoothMetric B M}
    (hh : ContMDiff ((𝓘(ℝ, Fin d → ℝ)).prod 𝓘(ℝ, B))
      ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
      (fun q : (Fin d → ℝ) × M ↦ TotalSpace.mk' (E := BilinE (B := B))
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).inner q.2))) :
    Continuous h := by
  let _ : NormedAddCommGroup (B →L[ℝ] ℝ) := inferInstance
  let _ : NormedSpace ℝ (B →L[ℝ] ℝ) := inferInstance
  let _ : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := inferInstance
  let _ : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := inferInstance
  refine (continuous_chartCk_iff (I := 𝓘(ℝ, B)) (M := M) ⊤).2 fun x₀ m _ ↦
    continuous_iff_continuousAt.2 fun ⟨t₀, z₀⟩ ↦ ?_
  have hcm : ContMDiffAt ((𝓘(ℝ, Fin d → ℝ)).prod 𝓘(ℝ, B)) 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ) ∞
      (fun p : (Fin d → ℝ) × B ↦ (h p.1).toNondegenerateMetric.chartMetric x₀ p.2) (t₀, z₀.val) :=
    contMDiffAt_chartMetric_family (m := h) hh x₀ z₀.property
  have hcd : ContDiffAt ℝ ∞
      (fun p : (Fin d → ℝ) × B ↦ (h p.1).toNondegenerateMetric.chartMetric x₀ p.2) (t₀, z₀.val) :=
    contMDiffAt_iff_contDiffAt.mp
      (hcm.comp (t₀, z₀.val) (contDiffAt_fst.contMDiffAt.prodMk contDiffAt_snd.contMDiffAt))
  have hiter : ContinuousAt
      (fun p : (Fin d → ℝ) × B ↦
        iteratedFDeriv ℝ m (fun w ↦ (h p.1).toNondegenerateMetric.chartMetric x₀ w) p.2)
      (t₀, z₀.val) := by
    have h1 := hcd.continuousAt_iteratedFDeriv (k := m) (by simp)
    have hcomp := (ContinuousMultilinearMap.compContinuousLinearMapL
      (fun _ : Fin m ↦ ContinuousLinearMap.inr ℝ (Fin d → ℝ) B)).continuous.continuousAt.comp h1
    refine hcomp.congr ?_
    obtain ⟨U, hU_nhds, hUcd⟩ := (hcd.of_le (by simp : (m : ℕ∞ω) ≤ ∞)).contDiffOn
      (m := (m : ℕ∞ω)) le_rfl (by simp)
    obtain ⟨W, hWU, hWo, hWmem⟩ := mem_nhds_iff.mp hU_nhds
    filter_upwards [hWo.mem_nhds hWmem] with p hp
    let L := ContinuousLinearMap.inr ℝ (Fin d → ℝ) B
    let F : (Fin d → ℝ) × B → (B →L[ℝ] B →L[ℝ] ℝ) :=
      fun q ↦ (h q.1).toNondegenerateMetric.chartMetric x₀ q.2
    let G : (Fin d → ℝ) × B → (B →L[ℝ] B →L[ℝ] ℝ) := fun q ↦ F (q + (p.1, 0))
    let W' : Set ((Fin d → ℝ) × B) := (fun q ↦ q + (p.1, 0)) ⁻¹' W
    have hW'o : IsOpen W' := hWo.preimage (continuous_id.add continuous_const)
    have hp' : L p.2 ∈ W' := by simpa [W', L] using hp
    have hGcd : ContDiffOn ℝ m G W' :=
      (hUcd.mono hWU).comp (contDiff_id.add contDiff_const).contDiffOn (fun _ hq ↦ hq)
    have hLWo : IsOpen (L ⁻¹' W') := hW'o.preimage L.continuous
    have hch :=
      L.iteratedFDerivWithin_comp_right hGcd hW'o.uniqueDiffOn hLWo.uniqueDiffOn hp' le_rfl
    rw [iteratedFDerivWithin_of_isOpen m hLWo hp', iteratedFDerivWithin_of_isOpen m hW'o hp'] at hch
    have hadd := iteratedFDeriv_comp_add_right (𝕜 := ℝ) m ((p.1, 0) : (Fin d → ℝ) × B)
      (f := F) (L p.2)
    have hFL : (fun w : B ↦ (h p.1).toNondegenerateMetric.chartMetric x₀ w) = G ∘ L := by
      funext w
      simp [G, F, L]
    have hp_eq : L p.2 + (p.1, 0) = p := by simp [L]
    rw [hFL, hch, hadd, hp_eq]
    rfl
  exact hiter.comp_of_eq
    (continuousAt_fst.prodMk (continuous_subtypeVal.continuousAt.comp continuousAt_snd)) rfl

private lemma continuous_toC2_finiteAtlas
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    {N : ℕ}
    (eA : Fin N → Trivialization (symmetricBilinearMaps ℝ B ℝ)
      (π (symmetricBilinearMaps ℝ B ℝ)
        (fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace 𝓘(ℝ, B) x) ℝ)))
    [∀ i, MemTrivializationAtlas (eA i)]
    (UA : Fin N → Opens M) (hUA : ∀ i, (UA i : Set M) ⊆ (eA i).baseSet)
    (cA : ∀ i, UA i) (KA : ∀ i, Compacts (extChartAt 𝓘(ℝ, B) (cA i)).target)
    (hKA : ∀ y : M, ∃ i, ∃ hyU : y ∈ UA i,
      ∃ hy : (⟨y, hyU⟩ : UA i) ∈ (extChartAt 𝓘(ℝ, B) (cA i)).source,
        (⟨extChartAt 𝓘(ℝ, B) (cA i) ⟨y, hyU⟩, (extChartAt 𝓘(ℝ, B) (cA i)).map_source hy⟩ :
          (extChartAt 𝓘(ℝ, B) (cA i)).target) ∈
          interior (KA i : Set (extChartAt 𝓘(ℝ, B) (cA i)).target)) :
    letI := ContMDiffSection.finiteAtlasNormedAddCommGroup (𝕜 := ℝ) 2 eA UA hUA hKA
    Continuous (fun k : SmoothMetric B M ↦
      (k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection) := by
  let SymB := symmetricBilinearMaps ℝ B ℝ
  let SymV : M → Type _ := fun x ↦ symmetricBilinearMaps ℝ (TangentSpace 𝓘(ℝ, B) x) ℝ
  let V₂ := Cₛ^(2 : ℕ)⟮𝓘(ℝ, B); SymB, SymV⟯
  let _ := ContMDiffSection.finiteAtlasNormedAddCommGroup (𝕜 := ℝ) 2 eA UA hUA hKA
  have hcont_c2 : @Continuous (SmoothMetric B M) V₂
      (chartC2Topology (I := 𝓘(ℝ, B)) (M := M)) _
      (fun k : SmoothMetric B M ↦ (k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection) := by
    rw [chartC2Topology_eq_finiteAtlasTopology eA UA hUA hKA]
    let _ := finiteAtlasPseudoMetricSpace eA UA hUA cA KA 2
    rw [← topologicalSpace_finiteAtlasPseudoMetricSpace eA UA hUA cA KA 2]
    refine Metric.continuous_iff.mpr fun k₀ ε hε ↦ ⟨ε, hε, fun k hk ↦ ?_⟩
    rw [ContMDiffSection.dist_finiteAtlas 2 eA UA hUA hKA]
    rw [dist_finiteAtlasPseudoMetricSpace] at hk
    refine lt_of_le_of_lt ?_ hk
    refine (ContMDiffSection.finiteAtlasSeminorm_le_iff eA UA hUA cA KA 2 le_rfl _
      (finiteAtlasDist_nonneg eA UA hUA cA KA 2 k k₀)).mpr fun i m hm z hz ↦ ?_
    have hc : ⇑((eA i).frameCoordinates (hUA i)
        ((k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection -
          (k₀.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection)) =
        ⇑((eA i).frameCoordinates (hUA i) (k.toSymmetricSection - k₀.toSymmetricSection)) := by
      funext y
      have h1 : (k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection y.val =
          k.toSymmetricSection y.val := by
        apply Subtype.ext
        rw [ContMDiffRiemannianMetric.coe_toSymmetricSection_apply,
          ContMDiffRiemannianMetric.coe_toSymmetricSection_apply]
        exact congrFun (k.ofLE_inner (by simp : (2 : ℕ∞ω) ≤ ∞)) y.val
      have h2 : (k₀.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection y.val =
          k₀.toSymmetricSection y.val := by
        apply Subtype.ext
        rw [ContMDiffRiemannianMetric.coe_toSymmetricSection_apply,
          ContMDiffRiemannianMetric.coe_toSymmetricSection_apply]
        exact congrFun (k₀.ofLE_inner (by simp : (2 : ℕ∞ω) ≤ ∞)) y.val
      simp only [map_sub, ContMDiffMap.coe_sub, Pi.sub_apply,
        Trivialization.frameCoordinates_apply, h1, h2]
    have hjet : ContMDiffMap.chartIteratedFDeriv ((eA i).frameCoordinates (hUA i)
          ((k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection -
            (k₀.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection))
        (cA i) m ((Nat.cast_le.mpr hm).trans le_rfl) z =
      ContMDiffMap.chartIteratedFDeriv ((eA i).frameCoordinates (hUA i)
          (k.toSymmetricSection - k₀.toSymmetricSection))
        (cA i) m ((Nat.cast_le.mpr hm).trans (by simp)) z := by
      simp only [ContMDiffMap.chartIteratedFDeriv_self_target_apply, hc]
    rw [hjet]
    exact (ContMDiffSection.finiteAtlasSeminorm_le_iff eA UA hUA cA KA 2 (by simp) _
      (finiteAtlasDist_nonneg eA UA hUA cA KA 2 k k₀)).mp
      (le_of_eq (finiteAtlasDist_def eA UA hUA cA KA 2 k k₀).symm) i m hm z hz
  exact @Continuous.comp _ _ _ (chartCInftyTopology (I := 𝓘(ℝ, B)) (M := M))
    (chartC2Topology (I := 𝓘(ℝ, B)) (M := M)) _ _ _ hcont_c2
    (@continuous_id_of_le _ (chartCInftyTopology (I := 𝓘(ℝ, B)) (M := M))
      (chartC2Topology (I := 𝓘(ℝ, B)) (M := M)) chartCInftyTopology_le_chartC2Topology)

private lemma banach_open_nhds_of_continuation
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    {V₂ : Type*} [NormedAddCommGroup V₂] [NormedSpace ℝ V₂] {Ω₂ : Opens V₂}
    (g : SmoothMetric B M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (a : MarkedOrbit g)
    {φ : UnitSphere g → ℝ} {S : Set (UnitSphere g)} (hSo : IsOpen S) (haS : a.point ∈ S)
    {V_ban : Ω₂ → (z : UnitSphere g) →
      letI := unitSphereChartedSpace g; TangentSpace 𝓘(ℝ, SphereModel B) z}
    {toC2 : SmoothMetric B M → Ω₂} (htoC2_cont : Continuous toC2)
    (hV_eq : ∀ k : SmoothMetric B M, V_ban (toC2 k) =
      radialSpray g a.point (k := ∞) (by simp) k)
    {τ : Ω₂ → ℝ} {c : Ω₂ → UnitSphere g} (hτ0 : τ (toC2 g) = a.period)
    (hc0 : c (toC2 g) = a.point) :
    letI := unitSphereChartedSpace g
    haveI : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) :=
      (unitSphere_isManifold g).of_le (by simp)
    ContMDiffOn 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ S →
    ContMDiffAt 𝓘(ℝ, V₂) 𝓘(ℝ) 1 τ (toC2 g) →
    ContMDiffAt 𝓘(ℝ, V₂) 𝓘(ℝ, SphereModel B) 1 c (toC2 g) →
    (∀ᶠ σ in 𝓝 (toC2 g), (τ σ, c σ) ∈ flowDomain (V_ban σ) ∧
      flowOf (V_ban σ) (τ σ) (c σ) = c σ ∧ φ (c σ) = φ a.point ∧
      mvfderiv 𝓘(ℝ, SphereModel B) φ (c σ) (V_ban σ (c σ)) ≠ 0 ∧
      ¬ (TauCeti.returnDerivative (V_ban σ) φ (τ σ) (c σ)).HasEigenvalue 1) →
    ∃ (U₀ : Set (SmoothMetric B M)) (T : SmoothMetric B M → ℝ)
      (y : SmoothMetric B M → UnitSphere g),
      IsOpen U₀ ∧ g ∈ U₀ ∧ U₀ ⊆ interior {k : SmoothMetric B M | NoConjugatePoints k} ∧
      T g = a.period ∧ y g = a.point ∧ ContinuousOn T U₀ ∧ ContinuousOn y U₀ ∧
      (∀ k ∈ U₀, 0 < T k ∧
        radial k g (geodesicFlow k (T k) (radial g k (y k))) = y k ∧
        φ (y k) = φ a.point ∧
        ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ (y k) ∧
        mvfderiv 𝓘(ℝ, SphereModel B) φ (y k)
          (radialSpray g a.point (k := ∞) (by simp) k (y k)) ≠ 0 ∧
        ¬ (TauCeti.returnDerivative (radialSpray g a.point (k := ∞) (by simp) k)
            φ (T k) (y k)).HasEigenvalue 1) := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  intro hφ_on hτC hcC horbit
  have hW_mem : {σ : Ω₂ | ContinuousAt τ σ ∧ ContinuousAt c σ ∧ 0 < τ σ ∧
      flowOf (V_ban σ) (τ σ) (c σ) = c σ ∧ φ (c σ) = φ a.point ∧
      ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ (c σ) ∧
      mvfderiv 𝓘(ℝ, SphereModel B) φ (c σ) (V_ban σ (c σ)) ≠ 0 ∧
      ¬ (TauCeti.returnDerivative (V_ban σ) φ (τ σ) (c σ)).HasEigenvalue 1} ∈ 𝓝 (toC2 g) := by
    have hτ_n : ∀ᶠ σ in 𝓝 (toC2 g), ContinuousAt τ σ :=
      ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp hτC).mono fun _ h ↦ h.continuousAt
    have hc_n : ∀ᶠ σ in 𝓝 (toC2 g), ContinuousAt c σ :=
      ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp hcC).mono fun _ h ↦ h.continuousAt
    have hpos : ∀ᶠ σ in 𝓝 (toC2 g), 0 < τ σ :=
      hτC.continuousAt.eventually (by rw [hτ0]; exact Ioi_mem_nhds a.period_pos)
    have hφ_n : ∀ᶠ σ in 𝓝 (toC2 g), ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ (c σ) :=
      ((hc0 ▸ hcC.continuousAt.tendsto).eventually (hSo.mem_nhds haS)).mono
        fun _ h ↦ hφ_on.contMDiffAt (hSo.mem_nhds h)
    filter_upwards [hτ_n, hc_n, hpos, horbit, hφ_n] with σ h1 h2 h3 h4 h5
    exact ⟨h1, h2, h3, h4.2.1, h4.2.2.1, h5, h4.2.2.2.1, h4.2.2.2.2⟩
  obtain ⟨W, hWsub, hWo, hgW⟩ := mem_nhds_iff.mp hW_mem
  refine ⟨toC2 ⁻¹' W ∩ interior {k | NoConjugatePoints k}, fun k ↦ τ (toC2 k),
    fun k ↦ c (toC2 k), (hWo.preimage htoC2_cont).inter isOpen_interior, ⟨hgW, hg⟩,
    inter_subset_right, hτ0, hc0,
    continuousOn_iff_continuous_domRestrict.mpr (continuous_iff_continuousAt.mpr fun k ↦
      ((hWsub k.property.1).1.comp htoC2_cont.continuousAt).comp
        continuous_subtypeVal.continuousAt),
    continuousOn_iff_continuous_domRestrict.mpr (continuous_iff_continuousAt.mpr fun k ↦
      ((hWsub k.property.1).2.1.comp htoC2_cont.continuousAt).comp
        continuous_subtypeVal.continuousAt),
    fun k hk ↦ ?_⟩
  have hkW := hWsub hk.1
  refine ⟨hkW.2.2.1, ?_, hkW.2.2.2.2.1, hkW.2.2.2.2.2.1,
    by rw [← hV_eq k]; exact hkW.2.2.2.2.2.2.1, by rw [← hV_eq k]; exact hkW.2.2.2.2.2.2.2⟩
  have hfl := hkW.2.2.2.1
  rw [hV_eq k, flowOf_radialSpray] at hfl
  exact hfl

private lemma continuation_on_banach_cone
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (a : MarkedOrbit g)
    {φ : UnitSphere g → ℝ} {S : Set (UnitSphere g)} (hSo : IsOpen S) (haS : a.point ∈ S)
    {N : ℕ}
    (eA : Fin N → Trivialization (symmetricBilinearMaps ℝ B ℝ)
      (π (symmetricBilinearMaps ℝ B ℝ)
        (fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace 𝓘(ℝ, B) x) ℝ)))
    [∀ i, MemTrivializationAtlas (eA i)]
    (UA : Fin N → Opens M) (hUA : ∀ i, (UA i : Set M) ⊆ (eA i).baseSet)
    (cA : ∀ i, UA i) (KA : ∀ i, Compacts (extChartAt 𝓘(ℝ, B) (cA i)).target)
    (hKA : ∀ y : M, ∃ i, ∃ hyU : y ∈ UA i,
      ∃ hy : (⟨y, hyU⟩ : UA i) ∈ (extChartAt 𝓘(ℝ, B) (cA i)).source,
        (⟨extChartAt 𝓘(ℝ, B) (cA i) ⟨y, hyU⟩, (extChartAt 𝓘(ℝ, B) (cA i)).map_source hy⟩ :
          (extChartAt 𝓘(ℝ, B) (cA i)).target) ∈
          interior (KA i : Set (extChartAt 𝓘(ℝ, B) (cA i)).target)) :
    letI := unitSphereChartedSpace g
    haveI : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) :=
      (unitSphere_isManifold g).of_le (by simp)
    ContMDiffOn 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ S →
    mvfderiv 𝓘(ℝ, SphereModel B) φ a.point
      (radialSpray g a.point (k := ∞) (by simp) g a.point) ≠ 0 →
    ¬ (TauCeti.returnDerivative (radialSpray g a.point (k := ∞) (by simp) g)
        φ a.period a.point).HasEigenvalue 1 →
    ∃ (U₀ : Set (SmoothMetric B M)) (T : SmoothMetric B M → ℝ)
      (y : SmoothMetric B M → UnitSphere g),
      IsOpen U₀ ∧ g ∈ U₀ ∧ U₀ ⊆ interior {k : SmoothMetric B M | NoConjugatePoints k} ∧
      T g = a.period ∧ y g = a.point ∧ ContinuousOn T U₀ ∧ ContinuousOn y U₀ ∧
      (∀ k ∈ U₀, 0 < T k ∧
        radial k g (geodesicFlow k (T k) (radial g k (y k))) = y k ∧
        φ (y k) = φ a.point ∧
        ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ (y k) ∧
        mvfderiv 𝓘(ℝ, SphereModel B) φ (y k)
          (radialSpray g a.point (k := ∞) (by simp) k (y k)) ≠ 0 ∧
        ¬ (TauCeti.returnDerivative (radialSpray g a.point (k := ∞) (by simp) k)
            φ (T k) (y k)).HasEigenvalue 1) := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  intro hφ_on hφ_v hφ_nd
  have hφ_s : ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ a.point :=
    hφ_on.contMDiffAt (hSo.mem_nhds haS)
  let SymB := symmetricBilinearMaps ℝ B ℝ
  let SymV : M → Type _ := fun x ↦ symmetricBilinearMaps ℝ (TangentSpace 𝓘(ℝ, B) x) ℝ
  let V₂ := Cₛ^(2 : ℕ)⟮𝓘(ℝ, B); SymB, SymV⟯
  let _ := ContMDiffSection.finiteAtlasNormedAddCommGroup (𝕜 := ℝ) 2 eA UA hUA hKA
  let _ := ContMDiffSection.finiteAtlasNormedSpace (𝕜 := ℝ) 2 eA UA hUA hKA
  have _ := ContMDiffSection.completeSpace_finiteAtlas (𝕜 := ℝ) 2 eA UA hUA hKA
  let Ω₂ : Opens V₂ := ⟨TauCeti.Manifold.positiveDefiniteSymmetricSections 𝓘(ℝ, B) 2 B
    (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x),
    TauCeti.Manifold.isOpen_positiveDefiniteSymmetricSections_finiteAtlas 2 eA UA hUA hKA⟩
  let m₂ : Ω₂ → ContMDiffRiemannianMetric 𝓘(ℝ, B) 2 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    fun σ ↦ ContMDiffRiemannianMetric.ofPositiveDefiniteSymmetricSection σ.val σ.property
  have hm₂ : ContMDiff (𝓘(ℝ, V₂).prod 𝓘(ℝ, B))
      ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) 2
      (fun q : Ω₂ × M ↦ TotalSpace.mk' (E := BilinE (B := B))
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((m₂ q.1).inner q.2)) := by
    have h1 := TauCeti.Manifold.contMDiff_symmetricBilinearMaps_iff.mp
      ((ContMDiffSection.contMDiff_totalSpace_eval_finiteAtlas (𝕜 := ℝ)
        2 eA UA hUA hKA).comp ((contMDiff_subtypeVal (U := Ω₂)).comp contMDiff_fst
          |>.prodMk contMDiff_snd))
    refine h1.congr fun ⟨σ, x⟩ ↦ TotalSpace.ext rfl (heq_of_eq ?_)
    exact ContMDiffRiemannianMetric.ofPositiveDefiniteSymmetricSection_inner σ.val σ.property x
  let V_ban : Ω₂ → (z : UnitSphere g) → TangentSpace 𝓘(ℝ, SphereModel B) z :=
    fun σ z ↦ radialSpray g a.point (k := (2 : ℕ∞ω)) (by norm_num) (m₂ σ) z
  have hV_ban : ContMDiff (𝓘(ℝ, V₂).prod 𝓘(ℝ, SphereModel B)) (𝓘(ℝ, SphereModel B)).tangent 1
      (fun p : Ω₂ × UnitSphere g ↦
        (⟨p.2, V_ban p.1 p.2⟩ : TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) :=
    contMDiff_radialSpray_family g a.point (m₀ := (2 : ℕ∞ω)) (n := 1) (by norm_num) (by norm_num)
      hm₂
  let toC2 : SmoothMetric B M → Ω₂ := fun k ↦
    ⟨(k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection,
      (k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toSymmetricSection_mem⟩
  have hV_eq : ∀ k : SmoothMetric B M, V_ban (toC2 k) =
      radialSpray g a.point (k := ∞) (by simp) k := fun k ↦ funext fun z ↦ by
    dsimp only [V_ban, toC2, m₂]
    rw [ContMDiffRiemannianMetric.ofPositiveDefiniteSymmetricSection_toSymmetricSection]
    exact radialSpray_eq_ofLE g a.point k z
  have htoC2_cont : Continuous toC2 :=
    (continuous_toC2_finiteAtlas eA UA hUA cA KA hKA).subtype_mk _
  have hdom : (a.period, a.point) ∈ flowDomain (V_ban (toC2 g)) := by
    rw [hV_eq g]
    exact (isCompleteVectorField_of_compactSpace (hV_ban.apply_param (toC2 g) |>.congr
      fun z ↦ by rw [hV_eq g])).mem_flowDomain a.period a.point
  have hper : flowOf (V_ban (toC2 g)) a.period a.point = a.point := by
    rw [hV_eq g, flowOf_radialSpray, g.radial_self, g.radial_self]
    exact a.apply_period
  obtain ⟨τ, c, hτ0, hc0, hτC, hcC, horbit, _⟩ :=
    TauCeti.exists_contMDiffAt_closedOrbit_continuation (n := 1) le_rfl hV_ban hdom hper
      (hφ_s.of_le (by simp)) (by rw [hV_eq g]; exact hφ_v) (by rw [hV_eq g]; exact hφ_nd)
  exact banach_open_nhds_of_continuation g hg a hSo haS htoC2_cont hV_eq hτ0 hc0
    hφ_on hτC hcC horbit

private lemma continuation_exists_banach
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (a : MarkedOrbit g) (hnd : g.NondegenerateReturn a.point a.period) :
    letI := unitSphereChartedSpace g
    haveI : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) :=
      (unitSphere_isManifold g).of_le (by simp)
    ∃ (φ : UnitSphere g → ℝ) (U₀ : Set (SmoothMetric B M))
      (T : SmoothMetric B M → ℝ) (y : SmoothMetric B M → UnitSphere g),
      IsOpen U₀ ∧ g ∈ U₀ ∧ U₀ ⊆ interior {k : SmoothMetric B M | NoConjugatePoints k} ∧
      T g = a.period ∧ y g = a.point ∧
      ContinuousOn T U₀ ∧ ContinuousOn y U₀ ∧
      (∀ k ∈ U₀, 0 < T k ∧
        radial k g (geodesicFlow k (T k) (radial g k (y k))) = y k ∧
        φ (y k) = φ a.point ∧
        ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ (y k) ∧
        mvfderiv 𝓘(ℝ, SphereModel B) φ (y k)
          (radialSpray g a.point (k := ∞) (by simp) k (y k)) ≠ 0 ∧
        ¬ (TauCeti.returnDerivative (radialSpray g a.point (k := ∞) (by simp) k)
            φ (T k) (y k)).HasEigenvalue 1) := by
  obtain ⟨φ, S, hSo, haS, hφ_on, hφ_v, hφ_nd⟩ := exists_transverse_nondegenerate_section g a hnd
  let SymB := symmetricBilinearMaps ℝ B ℝ
  let SymV : M → Type _ := fun x ↦ symmetricBilinearMaps ℝ (TangentSpace 𝓘(ℝ, B) x) ℝ
  have hcover : ∀ x : M, ∃ j : M, x ∈ (⟨(trivializationAt SymB SymV j).baseSet,
      (trivializationAt SymB SymV j).open_baseSet⟩ : Opens M) :=
    fun x ↦ ⟨x, FiberBundle.mem_baseSet_trivializationAt SymB SymV x⟩
  obtain ⟨N, r, cA, KA, hKA⟩ := TauCeti.exists_finite_compact_chart_cover_of_opens_cover
    (I := 𝓘(ℝ, B)) (fun j : M ↦ ⟨(trivializationAt SymB SymV j).baseSet,
      (trivializationAt SymB SymV j).open_baseSet⟩) hcover
  let eA : Fin N → Trivialization SymB (π SymB SymV) := fun i ↦ trivializationAt SymB SymV (r i)
  let UA : Fin N → Opens M := fun i ↦ ⟨(eA i).baseSet, (eA i).open_baseSet⟩
  have hUA : ∀ i, (UA i : Set M) ⊆ (eA i).baseSet := fun _ ↦ Subset.rfl
  obtain ⟨U₀, T, y, hrest⟩ := continuation_on_banach_cone g hg a hSo haS eA UA hUA cA KA hKA
    hφ_on hφ_v hφ_nd
  exact ⟨φ, U₀, T, y, hrest⟩

private lemma radial_radial
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g k : SmoothMetric B M) (z : UnitSphere k) :
    radial g k (radial k g z) = z :=
  k.radialMap_inverse g z

private lemma eventually_monodromy_open
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [ConnectedSpace M]
    {X : Type*} [TopologicalSpace X] {U₀ : Set X} (hU₀o : IsOpen U₀)
    {g : X} (hgU₀ : g ∈ U₀) {x : M} (δ : FundamentalGroup M x)
    (f : unitInterval → U₀ → M) (hf_cont : Continuous (Function.uncurry f))
    (hf_closed : ∀ k : U₀, f 1 k = f 0 k)
    (hinit : GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ
        (fun s ↦ f s ⟨g, hgU₀⟩) ∨
      GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ⁻¹
        (fun s ↦ f s ⟨g, hgU₀⟩)) :
    ∃ U : Set X, IsOpen U ∧ g ∈ U ∧ U ⊆ U₀ ∧
      ∀ k : U₀, k.val ∈ U →
        GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ
          (fun s ↦ f s k) ∨
        GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ⁻¹
          (fun s ↦ f s k) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  have hpq : IsQuotientCoveringMap (UniversalCover.proj (x₀ := x)) (FundamentalGroup M x) :=
    UniversalCover.isQuotientCoveringMap
  have hev : ∀ᶠ k : U₀ in 𝓝 ⟨g, hgU₀⟩,
      GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ (fun s ↦ f s k) ∨
      GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ⁻¹
        (fun s ↦ f s k) := by
    rcases hinit with h1 | h2
    · exact (GrassmannianEquidistribution.HasMonodromy.eventually_of_continuous hpq hf_cont
        h1).mono fun k hk ↦ Or.inl (hk (hf_closed k))
    · exact (GrassmannianEquidistribution.HasMonodromy.eventually_of_continuous hpq hf_cont
        h2).mono fun k hk ↦ Or.inr (hk (hf_closed k))
  obtain ⟨V, hVsub, hVo, hgV⟩ := mem_nhds_iff.mp hev
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
  exact ⟨W ∩ U₀, hWo.inter hU₀o, ⟨hgV, hgU₀⟩, inter_subset_right, fun k hk ↦ hVsub hk.1⟩

private lemma monodromy_open_subnhds
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]
    (g : SmoothMetric B M) {x : M} (δ : FundamentalGroup M x)
    (a : MarkedOrbit g) (ha : Represents g δ a)
    {U₀ : Set (SmoothMetric B M)} (hU₀o : IsOpen U₀) (hgU₀ : g ∈ U₀)
    {T : SmoothMetric B M → ℝ} {y : SmoothMetric B M → UnitSphere g}
    (hTg : T g = a.period) (hyg : y g = a.point)
    (hTcont : ContinuousOn T U₀) (hycont : ContinuousOn y U₀)
    (hclose : ∀ k ∈ U₀, radial k g (geodesicFlow k (T k) (radial g k (y k))) = y k) :
    ∃ U : Set (SmoothMetric B M), IsOpen U ∧ g ∈ U ∧ U ⊆ U₀ ∧
      ∀ k ∈ U,
        GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ
          (fun s : unitInterval ↦ k.base (geodesicFlow k (s.val * T k) (radial g k (y k)))) ∨
        GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ⁻¹
          (fun s : unitInterval ↦ k.base (geodesicFlow k (s.val * T k) (radial g k (y k)))) := by
  let f : unitInterval → U₀ → M := fun s k ↦
    k.val.base (k.val.flow (s.val * T k.val) (g.radial k.val (y k.val)))
  have hgeo_cont : Continuous (fun p : SmoothMetric B M × ℝ × g.Sphere ↦
      p.1.base (p.1.flow p.2.1 (g.radial p.1 p.2.2))) :=
    GrassmannianYangyang.Library.Measures.continuous_geodesic_from_reference g ⊤ le_top
  have harg_cont : Continuous (fun q : unitInterval × U₀ ↦
      (q.2.val, q.1.val * T q.2.val, y q.2.val)) :=
    (continuous_subtypeVal.comp continuous_snd).prodMk
      (((continuous_subtypeVal.comp continuous_fst).mul
        ((continuousOn_iff_continuous_domRestrict.mp hTcont).comp continuous_snd)).prodMk
        ((continuousOn_iff_continuous_domRestrict.mp hycont).comp continuous_snd))
  have hf_closed : ∀ k : U₀, f 1 k = f 0 k := fun k ↦ by
    have hhit : k.val.flow (T k.val) (g.radial k.val (y k.val)) =
        g.radial k.val (y k.val) :=
      (radial_radial g k.val _).symm.trans (congrArg (radial g k.val) (hclose k.val k.property))
    change k.val.base (k.val.flow (1 * T k.val) (g.radial k.val (y k.val))) =
      k.val.base (k.val.flow (0 * T k.val) (g.radial k.val (y k.val)))
    rw [one_mul, hhit, zero_mul, Flow.map_zero_apply]
  have hf_g : (fun s : unitInterval ↦ f s ⟨g, hgU₀⟩) = fun s ↦ g.traversal a s.val :=
    funext fun s ↦ by
      change g.base (g.flow (s.val * T g) (g.radial g (y g))) =
        g.base (g.flow (s.val * a.period) a.point)
      rw [hTg, hyg, g.radial_self]
  have hinit : GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ
      (fun s ↦ f s ⟨g, hgU₀⟩) ∨
      GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := x)) δ⁻¹
        (fun s ↦ f s ⟨g, hgU₀⟩) := by
    rcases ha with h1 | h2
    · exact Or.inl (by rwa [hf_g])
    · exact Or.inr (by rwa [hf_g])
  have hf_cont : Continuous (Function.uncurry f) :=
    (hgeo_cont.comp harg_cont).congr fun _ ↦ rfl
  rcases eventually_monodromy_open (B := B) (X := SmoothMetric B M) hU₀o hgU₀ δ f
    hf_cont hf_closed hinit with ⟨U, hUo, hgU, hUU₀, hU⟩
  exact ⟨U, hUo, hgU, hUU₀, fun k hk ↦ hU ⟨k, hUU₀ hk⟩ hk⟩

private lemma smooth_continuation_along_family
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (a : MarkedOrbit g)
    {φ : UnitSphere g → ℝ} {U₀ U : Set (SmoothMetric B M)}
    (hU₀o : IsOpen U₀) (hUU₀ : U ⊆ U₀)
    {T : SmoothMetric B M → ℝ} {y : SmoothMetric B M → UnitSphere g}
    (hTcont : ContinuousOn T U₀) (hycont : ContinuousOn y U₀)
    (hU₀prop : letI := unitSphereChartedSpace g
      haveI : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) :=
        (unitSphere_isManifold g).of_le (by simp)
      ∀ k ∈ U₀, radial k g (geodesicFlow k (T k) (radial g k (y k))) = y k ∧
        φ (y k) = φ a.point ∧
        ContMDiffAt 𝓘(ℝ, SphereModel B) 𝓘(ℝ) ∞ φ (y k) ∧
        mvfderiv 𝓘(ℝ, SphereModel B) φ (y k)
          (radialSpray g a.point (k := ∞) (by simp) k (y k)) ≠ 0 ∧
        ¬ (TauCeti.returnDerivative (radialSpray g a.point (k := ∞) (by simp) k)
            φ (T k) (y k)).HasEigenvalue 1)
    {d : ℕ} (h : (Fin d → ℝ) → U)
    (hh : ContMDiff ((𝓘(ℝ, Fin d → ℝ)).prod 𝓘(ℝ, B))
      ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
      (fun q : (Fin d → ℝ) × M ↦ TotalSpace.mk' (E := BilinE (B := B))
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).val.inner q.2))) :
    ContDiff ℝ ∞ (fun t : Fin d → ℝ ↦ T (h t).val) ∧
    ContMDiff 𝓘(ℝ, Fin d → ℝ) (𝓘(ℝ, B)).tangent ∞
      (fun t : Fin d → ℝ ↦ (radial g (h t).val (y (h t).val)).val) := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  have hh_cont : Continuous (fun t : Fin d → ℝ ↦ (h t).val) :=
    continuous_smoothMetric_of_contMDiff hh
  have hV_fam : ContMDiff ((𝓘(ℝ, Fin d → ℝ)).prod 𝓘(ℝ, SphereModel B))
      (𝓘(ℝ, SphereModel B)).tangent ∞
      (fun p : (Fin d → ℝ) × UnitSphere g ↦
        (⟨p.2, radialSpray g a.point (k := ∞) (by simp) (h p.1).val p.2⟩ :
          TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) :=
    contMDiff_radialSpray_family g a.point (m₀ := ∞) (n := (⊤ : ℕ∞)) (by simp) (by simp)
      (m := fun t ↦ (h t).val) hh
  have hloc : ∀ t₀ : Fin d → ℝ,
      ContDiffAt ℝ ∞ (fun t : Fin d → ℝ ↦ T (h t).val) t₀ ∧
      ContMDiffAt 𝓘(ℝ, Fin d → ℝ) 𝓘(ℝ, SphereModel B) ∞ (fun t ↦ y (h t).val) t₀ := fun t₀ ↦ by
    let k₀ := (h t₀).val
    have hk₀ : k₀ ∈ U₀ := hUU₀ (h t₀).property
    have hp₀ := hU₀prop k₀ hk₀
    have hVt : ContMDiff 𝓘(ℝ, SphereModel B) (𝓘(ℝ, SphereModel B)).tangent 1
        (fun z : UnitSphere g ↦
          (⟨z, radialSpray g a.point (k := ∞) (by simp) k₀ z⟩ :
            TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) :=
      (hV_fam.comp (contMDiff_const (c := t₀) |>.prodMk contMDiff_id)).of_le
        (by norm_num : (1 : ℕ∞ω) ≤ ∞)
    have hdom : (T k₀, y k₀) ∈ flowDomain (radialSpray g a.point (by simp) k₀) :=
      (isCompleteVectorField_of_compactSpace hVt).mem_flowDomain (T k₀) (y k₀)
    have hper : flowOf (radialSpray g a.point (by simp) k₀) (T k₀) (y k₀) = y k₀ := by
      rw [flowOf_radialSpray]
      exact hp₀.1
    obtain ⟨τh, ch, _, _, hτhC, hchC, _, huniq⟩ :=
      TauCeti.exists_contMDiffAt_closedOrbit_continuation
        (v := fun t z ↦ radialSpray g a.point (k := ∞) (by simp) (h t).val z)
        (n := (⊤ : ℕ∞)) le_top hV_fam hdom hper hp₀.2.2.1 hp₀.2.2.2.1 hp₀.2.2.2.2
    have hT_cont_t : ContinuousAt (fun t ↦ T (h t).val) t₀ :=
      (hTcont.continuousAt (hU₀o.mem_nhds hk₀)).comp hh_cont.continuousAt
    have hy_cont_t : ContinuousAt (fun t ↦ y (h t).val) t₀ :=
      (hycont.continuousAt (hU₀o.mem_nhds hk₀)).comp hh_cont.continuousAt
    have htrip : Tendsto (fun t ↦ (t, T (h t).val, y (h t).val)) (𝓝 t₀) (𝓝 (t₀, T k₀, y k₀)) :=
      tendsto_id.prodMk_nhds (hT_cont_t.tendsto.prodMk_nhds hy_cont_t.tendsto)
    have hagree : ∀ᶠ t in 𝓝 t₀, T (h t).val = τh t ∧ y (h t).val = ch t := by
      filter_upwards [htrip.eventually huniq] with t ht
      have hkt := hU₀prop (h t).val (hUU₀ (h t).property)
      exact ht.1 ⟨by rw [flowOf_radialSpray]; exact hkt.1, hkt.2.1.trans hp₀.2.1.symm⟩
    exact ⟨(contMDiffAt_iff_contDiffAt.mp hτhC).congr_of_eventuallyEq (hagree.mono fun _ h ↦ h.1),
      hchC.congr_of_eventuallyEq (hagree.mono fun _ h ↦ h.2)⟩
  refine ⟨contDiff_iff_contDiffAt.mpr fun t₀ ↦ (hloc t₀).1, fun t₀ ↦ ?_⟩
  have hy_tm := ((unitSphere_isSmoothEmbedding_val g).contMDiff (y (h t₀).val)).comp t₀ (hloc t₀).2
  exact contMDiffAt_normalizeVectorOfMetric (m := fun t ↦ (h t).val) hh
    contMDiffAt_id hy_tm (g.unit_ne_zero _)

/-- Provider proof for `GE-S5-continue` (`GrassmannianYangyang.orbitContinuation`). -/
theorem orbitContinuation
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    {x : M} (δ : FundamentalGroup M x) (_hd : δ ≠ 1)
    (a : MarkedOrbit g) (ha : Represents g δ a) :
    ∃ U : Set (SmoothMetric B M),
      IsOpen U ∧ g ∈ U ∧ U ⊆ interior {k : SmoothMetric B M | NoConjugatePoints k} ∧
      ∃ b : ∀ k : U, MarkedOrbit k.val,
        (∀ k : U, Represents k.val δ (b k)) ∧
        (∀ k : U, ∀ e : k.val = g, (e ▸ b k : MarkedOrbit g) = a) ∧
        (∀ k : U, geodesicFlow k.val (b k).period (b k).point = (b k).point) ∧
        Continuous (fun k : U ↦ (b k).period) ∧
        Continuous (fun k : U ↦ radial k.val g (b k).point) ∧
        ∀ (d : ℕ) (h : (Fin d → ℝ) → U),
          ContMDiff ((𝓘(ℝ, Fin d → ℝ)).prod 𝓘(ℝ, B))
            ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
            (fun q : (Fin d → ℝ) × M ↦
              TotalSpace.mk'
                (E := fun y : M ↦ TangentSpace 𝓘(ℝ, B) y →L[ℝ] TangentSpace 𝓘(ℝ, B) y →L[ℝ] ℝ)
                (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).val.inner q.2)) →
          ContDiff ℝ ∞ (fun t : Fin d → ℝ ↦ (b (h t)).period) ∧
          ContMDiff 𝓘(ℝ, Fin d → ℝ) (𝓘(ℝ, B)).tangent ∞
            (fun t : Fin d → ℝ ↦ (b (h t)).point.val) := by
  have hnd : g.NondegenerateReturn a.point a.period :=
    ((GrassmannianYangyang.uniqueNondegenerate g hg).2 a).1
  obtain ⟨φ, U₀, T, y, hU₀o, hgU₀, hU₀O, hTg, hyg, hTcont, hycont, hU₀prop⟩ :=
    continuation_exists_banach g hg a hnd
  obtain ⟨U, hUo, hgU, hUU₀, hUmon⟩ := monodromy_open_subnhds g δ a ha hU₀o hgU₀ hTg hyg
    hTcont hycont (fun k hk ↦ (hU₀prop k hk).2.1)
  let b : ∀ k : U, MarkedOrbit k.val := fun k ↦
    { point := radial g k.val (y k.val)
      period := T k.val
      period_pos := (hU₀prop k.val (hUU₀ k.property)).1
      apply_period :=
        (radial_radial g k.val _).symm.trans
          (congrArg (radial g k.val) (hU₀prop k.val (hUU₀ k.property)).2.1)
      exists_apply_ne := k.val.exists_flow_ne _ }
  refine ⟨U, hUo, hgU, hUU₀.trans hU₀O, b, fun k ↦ hUmon k.val k.property, ?_,
    fun k ↦ (b k).apply_period, continuousOn_iff_continuous_domRestrict.mp (hTcont.mono hUU₀),
    ?_, ?_⟩
  · rintro ⟨k, hk⟩ e
    dsimp only at e
    subst e
    have hpt : (b ⟨k, hk⟩).point = a.point := by
      change radial k k (y k) = a.point
      rw [hyg, k.radial_self]
    have hper : (b ⟨k, hk⟩).period = a.period := hTg
    rcases hb : b ⟨k, hk⟩ with ⟨p₁, T₁, _, _, _⟩
    rcases ha' : a with ⟨p₂, T₂, _, _, _⟩
    simp only [hb, ha'] at hpt hper
    subst hpt
    subst hper
    rfl
  · have hy_eq : (fun k : U ↦ radial k.val g (b k).point) = fun k : U ↦ y k.val :=
      funext fun k ↦ g.radialMap_inverse k.val (y k.val)
    rw [hy_eq]
    exact continuousOn_iff_continuous_domRestrict.mp (hycont.mono hUU₀)
  · intro d h hh
    exact smooth_continuation_along_family g a hU₀o hUU₀ hTcont hycont
      (fun k hk ↦ (hU₀prop k hk).2) h hh

end GrassmannianYangyang.Provider
