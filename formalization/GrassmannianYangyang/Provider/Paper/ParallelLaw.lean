module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import TauCeti.Geometry.Manifold.Orientation.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Provider.Paper.ParallelLaw.CoverMotion
import GrassmannianYangyang.Provider.Paper.ParallelLaw.FlatCover
import GrassmannianYangyang.Provider.Paper.ParallelLaw.SectionMeasure
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Geodesic
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Geodesic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.VectorSpace

@[expose] public noncomputable section

open Bundle Function MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "IC" => 𝓘(ℝ, ℂ)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g

open ParallelLaw

private theorem hasDerivAt_affineLine (z d : ℂ) (t : ℝ) :
    HasDerivAt (fun s : ℝ ↦ z + s • d) d t := by
  simpa only [id_eq, one_smul] using ((hasDerivAt_id t).smul_const d).const_add z

private theorem affineLineGeodesic (z d : ℂ) :
    IsGeodesicCurveOnFrom IC (fun t : ℝ ↦ z + t • d) univ z d := by
  let γ (t : ℝ) := z + t • d
  have hvel : (fun t ↦ (curveVelocityWithin IC γ univ t : ℂ)) = fun _ ↦ d := by
    funext t
    rw [curveVelocityWithin_eq_derivWithin, derivWithin_univ]
    exact (hasDerivAt_affineLine z d t).deriv
  have hs : ContDiff ℝ 2 γ := by unfold γ; fun_prop
  refine ⟨⟨uniqueDiffOn_univ, hs.contMDiff.contMDiffOn, ?_⟩, mem_univ _, ?_⟩
  · intro t _
    change CovariantDerivative.accelerationWithin
      (CovariantDerivative.leviCivitaConnection IC ℂ) γ univ t = 0
    rw [CovariantDerivative.accelerationWithin_def]
    let D (V : ℝ → ℂ) : ℂ := (CovariantDerivative.leviCivitaConnection IC ℂ).alongCurveWithin γ
      (fun r ↦ (V r : TangentSpace IC (γ r))) univ t
    change D (fun r ↦ curveVelocityWithin IC γ univ r) = 0
    rw [hvel]
    exact (alongCurveWithin_leviCivitaConnection_model_space γ (fun _ ↦ d) univ t).trans
      (by rw [derivWithin_univ]; exact deriv_const t d)
  · apply TotalSpace.ext
    · simp
    · exact heq_of_eq (congrFun hvel 0)

/-- The equal mixture of two parallel opposite directions on an oriented flat surface. -/
theorem parallelLaw
    (ho : Orientable IB M) (_h : surfaceEuler B M = 0) (hk : ∀ x : M, g.scalarCurvature x = 0) :
    ∃ v : C(M,S), (∀ x : M, baseProjection g (v x) = x) ∧
      (∀ (x : M) (t : ℝ), Φ t (v x) = v (baseProjection g (Φ t (v x)))) ∧
      ∃ μ : ProbabilityMeasure S, μ ∈ admissible g ∧ μ ≠ liouville g ∧ ∀ f : C(S,ℝ),
        (∫ z, f z ∂(μ : Measure S)) =
        ∫ x, (f (v x) + f (reversal g (v x)))/2 ∂(areaProbability g : Measure M) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let : IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x) :=
    Bundle.instIsContMDiffRiemannianBundle g
  obtain ⟨q, hcover, hsurj, hq, hfibre⟩ := existsFlatCover g (Classical.choice inferInstance) ho hk
  obtain ⟨T, hT⟩ := existsCoverMotion g hsurj hq hfibre
  let push (d : ℂ) (hd : ‖d‖ = 1) (z : ℂ) : S :=
    ⟨⟨q z, mfderiv IC IB q z d⟩, (hq.norm_mfderiv z d).trans
      (norm_tangentSpace_vectorSpace.trans hd)⟩
  let line (z d : ℂ) : ℝ → M := q ∘ fun t : ℝ ↦ z + t • d
  have hlineVel (z d : ℂ) (t : ℝ) :
      curveVelocity IB (line z d) t = mfderiv IC IB q (z + t • d) d :=
    (hq.mdifferentiableAt _).curveVelocity_comp_mfderiv
      (hasDerivAt_affineLine z d t)
  have hlineLift (z d : ℂ) (hd : ‖d‖ = 1) (t : ℝ) :
      TotalSpace.mk' B (line z d t) (curveVelocity IB (line z d) t) =
        (push d hd (z + t • d)).val := by
    rw [hlineVel]
    rfl
  let v₀ := push 1 (by simp)
  have hv₀ : Continuous v₀ := by
    apply Continuous.subtype_mk
    have hc : Continuous (fun z : ℂ ↦ (⟨z, (1 : ℂ)⟩ : TangentBundle IC ℂ)) :=
      (tangentBundleModelSpaceHomeomorph IC).symm.continuous.comp
        (continuous_id.prodMk (continuous_const (y := (1 : ℂ))))
    exact (hq.contMDiff.continuous_tangentMap (by simp)).comp hc
  have hvfibre {x y : ℂ} (hxy : q x = q y) : v₀ x = v₀ y := by
    have he : line x 1 = line y 1 := funext fun t ↦ hfibre hxy (t • (1 : ℂ))
    apply Subtype.ext
    have hx := hlineLift x 1 (by simp) 0
    have hy := hlineLift y 1 (by simp) 0
    simp only [zero_smul, add_zero] at hx hy
    exact hx.symm.trans
      ((congrArg (fun γ : ℝ → M ↦ TotalSpace.mk' B (γ 0) (curveVelocity IB γ 0)) he).trans hy)
  have hdesc (z : ℂ) : v₀ (surjInv hsurj (q z)) = v₀ z :=
    hvfibre (surjInv_eq hsurj (q z))
  let v : C(M,S) := ⟨v₀ ∘ surjInv hsurj, (hcover.isQuotientMap hsurj).continuous_iff.2
    (by rwa [show (v₀ ∘ surjInv hsurj) ∘ q = v₀ from funext hdesc])⟩
  have hvq (z : ℂ) : v (q z) = v₀ z := hdesc z
  have hv (x : M) : baseProjection g (v x) = x := by
    obtain ⟨z, rfl⟩ := hsurj x
    rw [hvq]
    rfl
  let motion (t : ℝ) : C(M,M) := ⟨T (t • (1 : ℂ)), (T _).toDiffeomorph.continuous⟩
  have hflow (t : ℝ) (x : M) : Φ t (v x) = v (motion t x) := by
    obtain ⟨z, rfl⟩ := hsurj x
    have hm : motion t (q z) = q (z + t • (1 : ℂ)) := hT _ _
    rw [hm, hvq, hvq]
    have hgeo := hq.isGeodesicCurveOnFrom_comp (affineLineGeodesic z 1)
    have he : g.geodesic (v₀ z).val = line z 1 :=
      funext hgeo.eq_maximalGeodesic_of_univ
    apply Subtype.ext
    have hf := GrassmannianEquidistribution.UnitTangent.velocity_lift (v₀ z) t
    change (Φ t (v₀ z)).val = (v₀ (z + t • (1 : ℂ))).val
    rw [show (Φ t (v₀ z)).val =
      TotalSpace.mk' B (g.geodesic (v₀ z).val t) (curveVelocity IB (g.geodesic (v₀ z).val) t)
      from hf, he]
    exact hlineLift z 1 (by simp) t
  have harea (t : ℝ) : g.areaProbability.map (motion t) = g.areaProbability :=
    map_areaProbability_isometry g (T (t • (1 : ℂ)))
  have hproper : (range v ∪ range (g.reverse ∘ v))ᶜ.Nonempty := by
    let w := push Complex.I (by simp) 0
    refine ⟨w, ?_⟩
    intro hw
    rcases hw with ⟨x, hx⟩ | ⟨x, hx⟩
    · have he : x = q 0 := (hv x).symm.trans (congrArg (baseProjection g) hx)
      rw [he, hvq] at hx
      have hd := congrArg (fun u : S ↦ (u.val.snd : B)) hx
      have hI : (1 : ℂ) = Complex.I := hq.mfderiv_injective 0 hd
      simpa using congrArg Complex.im hI
    · have he : x = q 0 := (hv x).symm.trans
        ((g.base_reverse (v x)).symm.trans (congrArg (baseProjection g) hx))
      change g.reverse (v x) = w at hx
      rw [he, hvq] at hx
      have hd := congrArg (fun u : S ↦ (u.val.snd : B)) hx
      let e : TangentSpace IC (0 : ℂ) := (1 : ℂ)
      have hd' : mfderiv IC IB q 0 (-e) = mfderiv IC IB q 0 Complex.I :=
        (map_neg (mfderiv IC IB q 0) e).trans hd
      have hI := hq.mfderiv_injective 0 hd'
      have him : (- (1 : ℂ)).im = Complex.I.im := congrArg Complex.im hI
      rw [Complex.neg_im, Complex.one_im, neg_zero, Complex.I_im] at him
      exact zero_ne_one him
  refine ⟨v, hv, ?_, existsSectionMeasure g v hv motion hflow harea hproper⟩
  intro x t
  rw [hflow, hv]

end GrassmannianYangyang.Provider
