module

public import Grassmannian.Geometry.GeodesicFlow.Nonconjugate
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.GeodesicCurrents.CurrentIntersection
public import Grassmannian.Paper.NoConjugate.Currents.IntersectingLinesDisjointEndpoints
public import Grassmannian.Paper.NoConjugate.MinimizingGeodesics.UniversalCoverMinimization
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Grassmannian.Geometry.GeodesicCurrents.DiskCrosscut

public noncomputable section

open Bundle Filter Function Manifold Metric Module Set
open TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surfaces

universe u v w

/-- A lift of a unit-sphere orbit solves the geodesic equation and has unit speed
for the pullback metric. -/
private theorem linked_lift_geodesic
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    {X : Type w} [TopologicalSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    (g : SmoothMetric B M) (q : X → M) (γ : C(ℝ, X)) (z : UnitSphere g)
    (hproj : ∀ t : ℝ, q (γ t) = baseProjection g (geodesicFlow g t z)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q →
      IsGeodesicCurve 𝓘(ℝ, B) γ ∧ ∀ t : ℝ, ‖curveVelocity 𝓘(ℝ, B) γ t‖ = 1 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    instIsContMDiffRiemannianBundle g
  intro hq
  have hproj' : q ∘ γ = fun t ↦ baseProjection g (geodesicFlow g t z) := funext hproj
  have hbase : IsGeodesicCurveOn 𝓘(ℝ, B) (q ∘ γ) univ := by
    rw [hproj']
    exact (Grassmannian.UnitTangent.geodesic z).isGeodesicCurveOn
  have hγ : ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) 2 γ univ :=
    ((hq.isLocalDiffeomorph (n := 2) (by norm_num) (by simp)).comp_contMDiffOn_iff
      γ.continuous.continuousOn).mp hbase.contMDiffOn
  refine ⟨isGeodesicCurveOn_univ.mp ((hq.isGeodesicCurveOn_comp_iff hγ).mp hbase), fun t ↦ ?_⟩
  have hspeed : ‖curveVelocity 𝓘(ℝ, B) (q ∘ γ) t‖ = ‖curveVelocity 𝓘(ℝ, B) γ t‖ := by
    rw [curveVelocity_map (hq.mdifferentiableAt (γ t))
      ((contMDiffOn_univ.mp hγ).mdifferentiable (by norm_num) t)]
    exact hq.norm_mfderiv _ _
  have hmax : (fun t ↦ baseProjection g (geodesicFlow g t z)) =
      maximalGeodesic 𝓘(ℝ, B) M z.val.proj z.val.snd := by
    funext t
    exact congrArg TotalSpace.proj (Grassmannian.UnitTangent.velocity_lift z t)
  rw [← hspeed, hproj', hmax]
  exact (congrArg (fun v : TangentBundle 𝓘(ℝ, B) M ↦ ‖v.snd‖)
    (Grassmannian.UnitTangent.velocity_lift z t)).symm.trans
      (geodesicFlow g t z).property

/-- When centered at any chosen time, a geodesic is radial in the exponential coordinates
at the chosen position. -/
private theorem centered_exp
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {X : Type v} [TopologicalSpace X] [T2Space X] [ChartedSpace B X]
    [IsManifold 𝓘(ℝ, B) ∞ X] [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    {γ : ℝ → X} (hγ : IsGeodesicCurve 𝓘(ℝ, B) γ)
    {s : ℝ} {p : X} (hp : γ s = p) (t : ℝ) :
    γ t = riemannianExp 𝓘(ℝ, B) X p
      ((t - s) • (hp ▸ curveVelocity 𝓘(ℝ, B) γ s : TangentSpace 𝓘(ℝ, B) p)) := by
  subst p
  exact hγ.eq_riemannianExp_sub_smul s t

/-- Two distinct lifted lines cannot have the same projected velocity, even after reversal,
at one of their common points. -/
private theorem linked_transverse
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    {X : Type w} [TopologicalSpace X] {q : X → M} (hq : IsCoveringMap q)
    (g : SmoothMetric B M) (γ η : C(ℝ, X)) (v w : UnitSphere g)
    (hγ : ∀ t : ℝ, q (γ t) = baseProjection g (geodesicFlow g t v))
    (hη : ∀ t : ℝ, q (η t) = baseProjection g (geodesicFlow g t w))
    (hrange : range γ ≠ range η) {s t : ℝ} (hmeet : γ s = η t) :
    geodesicFlow g s v ≠ geodesicFlow g t w ∧
      geodesicFlow g s v ≠ reversal g (geodesicFlow g t w) := by
  have hshiftγ (r : ℝ) : q (γ (r + s)) =
      baseProjection g (geodesicFlow g r (geodesicFlow g s v)) := by
    simpa only [(geodesicFlow g).map_add] using hγ (r + s)
  have hshiftη (r : ℝ) : q (η (r + t)) =
      baseProjection g (geodesicFlow g r (geodesicFlow g t w)) := by
    simpa only [(geodesicFlow g).map_add] using hη (r + t)
  constructor
  · intro heq
    have hlift : (fun r : ℝ ↦ γ (r + s)) = (fun r : ℝ ↦ η (r + t)) :=
      hq.eq_of_comp_eq (g₁ := fun r : ℝ ↦ γ (r + s))
        (g₂ := fun r : ℝ ↦ η (r + t)) (by fun_prop)
        (by fun_prop)
        (funext fun r ↦ by
          change q (γ (r + s)) = q (η (r + t))
          rw [hshiftγ, hshiftη, heq]) 0
        (by simpa only [zero_add] using hmeet : γ (0 + s) = η (0 + t))
    apply hrange
    have hs : Surjective (fun r : ℝ ↦ r + s) := fun r ↦ ⟨r - s, by ring⟩
    have ht : Surjective (fun r : ℝ ↦ r + t) := fun r ↦ ⟨r - t, by ring⟩
    exact (hs.range_comp γ).symm.trans ((congrArg range hlift).trans (ht.range_comp η))
  · intro heq
    have hlift : (fun r : ℝ ↦ γ (r + s)) = (fun r : ℝ ↦ η (-r + t)) :=
      hq.eq_of_comp_eq (g₁ := fun r : ℝ ↦ γ (r + s))
        (g₂ := fun r : ℝ ↦ η (-r + t)) (by fun_prop)
        (by fun_prop)
        (funext fun r ↦ by
          change q (γ (r + s)) = q (η (-r + t))
          rw [hshiftγ, heq]
          change g.base (g.flow r (g.reverse (g.flow t w))) = q (η (-r + t))
          rw [g.flow_reverse, g.base_reverse]
          exact (hshiftη (-r)).symm) 0
        (by simpa only [neg_zero, zero_add] using hmeet : γ (0 + s) = η (-0 + t))
    apply hrange
    have hs : Surjective (fun r : ℝ ↦ r + s) := fun r ↦ ⟨r - s, by ring⟩
    have ht : Surjective (fun r : ℝ ↦ -r + t) := fun r ↦ ⟨t - r, by ring⟩
    exact (hs.range_comp γ).symm.trans ((congrArg range hlift).trans (ht.range_comp η))

/-- The lifted exponential is a global homeomorphism. Local invertibility is transferred
from the base along the Riemannian covering, and global bijectivity is an input. -/
private theorem exp_homeomorph
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    {X : Type w} [TopologicalSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X]
    [T2Space X] [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (p : X)
    (hbij : Bijective (riemannianExp 𝓘(ℝ, B) X p)) {q : X → M} (hq : IsCoveringMap q) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q →
      ∃ e : TangentSpace 𝓘(ℝ, B) p ≃ₜ X, ⇑e = riemannianExp 𝓘(ℝ, B) X p := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle g
  intro hi
  have hcomplete : IsGeodesicallyCompleteAt I X p :=
    hi.isGeodesicallyCompleteAt_of_isCoveringMap hq (isGeodesicallyCompleteAt_of_compactSpace (q p))
  have hexp : expDomain I X p = univ := expDomain_eq_univ_iff.mpr hcomplete
  have hcont : Continuous (riemannianExp I X p) := by
    rw [← continuousOn_univ, ← hexp]
    exact continuousOn_riemannianExp p
  obtain ⟨d, hd⟩ := hi.isInvertible_mfderiv p
  have hprojection : q ∘ riemannianExp I X p = riemannianExp I M (q p) ∘ d :=
    funext fun u ↦ by
      change q (riemannianExp I X p u) = riemannianExp I M (q p) (d u)
      rw [← hi.riemannianExp_mfderiv hcomplete u, ← hd]
      rfl
  have hlocal : IsLocalDiffeomorph 𝓘(ℝ, TangentSpace I p) I ∞ (riemannianExp I X p) := by
    intro u
    have hbase := Grassmannian.isLocalDiffeomorph_exp_of_no_conjugate hg (q p)
    have hcomp : IsLocalDiffeomorphAt 𝓘(ℝ, TangentSpace I p) I ∞
        (q ∘ riemannianExp I X p) u := by
      rw [hprojection]
      exact (d.toDiffeomorph.isLocalDiffeomorph u).comp (hg := hbase (d u))
    exact hcomp.of_comp_left (hi.isLocalDiffeomorph (n := ∞) (by simp) (by simp) _)
      hcont.continuousAt
  exact ⟨hlocal.isLocalHomeomorph.toHomeomorphOfBijective hbij, rfl⟩

/-- The second coordinate in the basis of two independent directions separates the
first line from the two halves of the second line. -/
private theorem exists_transverse_coordinate {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [FiniteDimensional ℝ V] {u v : V} (hdim : finrank ℝ V = 2)
    (hv : v ≠ 0) (huv : ∀ r : ℝ, r • v ≠ u) :
    ∃ k : V →L[ℝ] ℝ, (∀ x : V, k x = 0 ↔ ∃ r : ℝ, x = r • u) ∧ ∀ r : ℝ, k (r • v) = r := by
  let f : Fin 2 → V := ![u, v]
  have hf : LinearIndependent ℝ f := linearIndependent_fin2.mpr ⟨hv, huv⟩
  let b := basisOfLinearIndependentOfCardEqFinrank hf (Fintype.card_fin 2 |>.trans hdim.symm)
  have hb (i : Fin 2) : b i = f i := congrFun (coe_basisOfLinearIndependentOfCardEqFinrank hf _) i
  let k := b.equivFun.toContinuousLinearEquiv
  have hku : k u = Pi.single 0 1 := by
    change b.equivFun u = Pi.single 0 1
    rw [← show b 0 = u from hb 0]
    ext i
    simp [b.equivFun_self, Pi.single_apply, eq_comm]
  have hkv : k v = Pi.single 1 1 := by
    change b.equivFun v = Pi.single 1 1
    rw [← show b 1 = v from hb 1]
    ext i
    simp [b.equivFun_self, Pi.single_apply, eq_comm]
  refine ⟨(ContinuousLinearMap.proj 1).comp k.toContinuousLinearMap, ?_, ?_⟩
  · intro x
    change k x 1 = 0 ↔ _
    constructor
    · intro hx
      refine ⟨k x 0, k.injective ?_⟩
      rw [map_smul, hku]
      ext i
      fin_cases i <;> simp_all
    · rintro ⟨r, rfl⟩
      rw [map_smul, hku]
      simp
  · intro r
    change k (r • v) 1 = r
    rw [map_smul, hkv]
    simp

/-- Center both geodesics at the meeting and use a coordinate that vanishes on the first
radial line and reads off elapsed time along the second. -/
private theorem linked_coordinate_at_meeting
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {U : Type v} [TopologicalSpace U] [T2Space U] [ChartedSpace B U] [IsManifold 𝓘(ℝ, B) ∞ U]
    [RiemannianBundle (fun p : U ↦ TangentSpace 𝓘(ℝ, B) p)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun p : U ↦ TangentSpace 𝓘(ℝ, B) p)]
    {D : Type w} [TopologicalSpace D] (e : U ≃ₜ D) (c d : C(ℝ, D))
    (hc_inj : Injective c) (hne : range c ≠ range d)
    (hγ : IsGeodesicCurve 𝓘(ℝ, B) (e.symm ∘ c))
    (hη : IsGeodesicCurve 𝓘(ℝ, B) (e.symm ∘ d))
    (hηspeed : ∀ t, ‖curveVelocity 𝓘(ℝ, B) (e.symm ∘ d) t‖ = 1)
    (hexp : ∀ p : U, ∃ E : TangentSpace 𝓘(ℝ, B) p ≃ₜ U, ⇑E = riemannianExp 𝓘(ℝ, B) U p)
    {s t : ℝ} (hmeet : c s = d t) :
    ∃ F : C(D, ℝ), (∀ z, F z = 0 ↔ z ∈ range c) ∧ ∀ r : ℝ, F (d r) = r - t := by
  let I := 𝓘(ℝ, B)
  let γ := e.symm ∘ c
  let η := e.symm ∘ d
  let p : U := γ s
  have hp : η t = p := congrArg e.symm hmeet.symm
  let u : TangentSpace I p := curveVelocity I γ s
  let v' : TangentSpace I p := hp ▸ curveVelocity I η t
  have transport_norm {z : U} (hz : η t = z) :
      ‖(hz ▸ curveVelocity I η t : TangentSpace I z)‖ = 1 := by
    subst z
    exact hηspeed t
  have hv' : v' ≠ 0 :=
    norm_ne_zero_iff.mp (by rw [show ‖v'‖ = 1 from transport_norm hp]; norm_num)
  let exp := riemannianExp I U p
  have hγ_exp (r : ℝ) : γ r = exp ((r - s) • u) := centered_exp hγ rfl r
  have hη_exp (r : ℝ) : η r = exp ((r - t) • v') := centered_exp hη hp r
  have hnot (a : ℝ) : a • v' ≠ u := by
    intro ha
    have ha₀ : a ≠ 0 := by
      intro h
      have hu₀ : u = 0 := by simpa [h] using ha.symm
      have heq : γ (s + 1) = γ s := by rw [hγ_exp, hγ_exp, hu₀, smul_zero, smul_zero]
      have := hc_inj (e.symm.injective heq)
      linarith
    let φ (r : ℝ) := (r - s) * a + t
    have hφ : Surjective φ := fun r ↦ ⟨(r - t) / a + s, by
      dsimp only [φ]
      rw [add_sub_cancel_right, div_mul_cancel₀ _ ha₀, sub_add_cancel]⟩
    have heq (r : ℝ) : γ r = η (φ r) := by
      rw [hγ_exp, hη_exp, ← ha, smul_smul]
      simp [φ]
    apply hne
    calc
      range c = range (d ∘ φ) := congrArg range (funext fun r ↦ e.symm.injective (heq r))
      _ = range d := hφ.range_comp d
  obtain ⟨E, hE⟩ := hexp p
  change ⇑E = exp at hE
  have hdim : finrank ℝ (TangentSpace I p) = 2 := by
    change finrank ℝ B = 2
    exact Fact.out
  obtain ⟨ℓ, hℓ, hℓv⟩ := exists_transverse_coordinate hdim hv' hnot
  let F : C(D, ℝ) := ⟨ℓ ∘ E.symm ∘ e.symm,
    ℓ.continuous.comp (E.symm.continuous.comp e.symm.continuous)⟩
  have hγ_coord (r : ℝ) : E.symm (γ r) = (r - s) • u := by
    rw [hγ_exp, ← hE]
    exact E.symm_apply_apply _
  have hη_coord (r : ℝ) : E.symm (η r) = (r - t) • v' := by
    rw [hη_exp, ← hE]
    exact E.symm_apply_apply _
  refine ⟨F, fun z ↦ ?_, fun r ↦ ?_⟩
  · change ℓ (E.symm (e.symm z)) = 0 ↔ z ∈ range c
    constructor
    · intro hz
      obtain ⟨r, hr⟩ := (hℓ _).mp hz
      refine ⟨r + s, e.symm.injective (E.symm.injective ?_)⟩
      change E.symm (γ (r + s)) = E.symm (e.symm z)
      rw [hγ_coord, add_sub_cancel_right, hr]
    · rintro ⟨r, rfl⟩
      rw [show e.symm (c r) = γ r from rfl, hγ_coord]
      exact (hℓ _).mpr ⟨r - s, rfl⟩
  · change ℓ (E.symm (η r)) = r - t
    rw [hη_coord, hℓv]

/-- Lift the lines by local isometry and use global minimization to recover their
injectivity and the transverse coordinate at each meeting. -/
private theorem linked_geometry
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    (o : M) (g : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let D := Metric.ball (0 : ℂ) 1
    ∀ (e : UniversalCover o ≃ₜ D) (c d : C(ℝ, D)) (v w : UnitSphere g),
      (∀ t, UniversalCover.proj (e.symm (c t)) = baseProjection g (geodesicFlow g t v)) →
      (∀ t, UniversalCover.proj (e.symm (d t)) = baseProjection g (geodesicFlow g t w)) →
      range c ≠ range d →
      Injective c ∧ Injective d ∧
      (∀ s t : ℝ, c s = d t →
        ∃ F : C(D, ℝ), (∀ z : D, F z = 0 ↔ z ∈ range c) ∧ ∀ r : ℝ, F (d r) = r - t) := by
  dsimp only
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  let U := UniversalCover o
  let D := Metric.ball (0 : ℂ) 1
  intro e c d v w hc hd hne
  let k := g.universalCover o
  let _ : RiemannianBundle (fun p : U ↦ TangentSpace I p) := ⟨k.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun p : U ↦ TangentSpace I p) :=
    instIsContMDiffRiemannianBundle k
  let _ : IsContinuousRiemannianBundle B (fun p : U ↦ TangentSpace I p) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := I) (n := ∞)
  let _ : LocallyCompactSpace U := Manifold.locallyCompact_of_finiteDimensional I
  let _ : MetricSpace U := TauCeti.MetricSpace.ofRiemannianMetric I U
  let _ : IsRiemannianManifold I U := ⟨fun _ _ ↦ rfl⟩
  let γ : C(ℝ, U) := ⟨e.symm ∘ c, e.symm.continuous.comp c.continuous⟩
  let η : C(ℝ, U) := ⟨e.symm ∘ d, e.symm.continuous.comp d.continuous⟩
  let q : U → M := UniversalCover.proj
  have hq : IsCoveringMap q := UniversalCover.isCoveringMap o
  have hi := g.isLocalRiemannianIsometry_universalCoverProj o
  obtain ⟨hγ, hγspeed⟩ := linked_lift_geodesic g q γ v hc hi
  obtain ⟨hη, hηspeed⟩ := linked_lift_geodesic g q η w hd hi
  obtain ⟨-, hbij, -, hdist⟩ := _root_.Grassmannian.Surfaces.universalCoverMinimization g hg q hq hi
  have hinj (f : C(ℝ, D)) (l : C(ℝ, U))
      (hl : IsGeodesicCurve I l) (hunit : ∀ t, ‖curveVelocity I l t‖ = 1)
      (hfl : ∀ t, l t = e.symm (f t)) : Injective f := by
    intro s t heq
    have hs := hdist l hl hunit s t
    rw [hfl, hfl, heq, dist_self] at hs
    exact (sub_eq_zero.mp (abs_eq_zero.mp hs.symm)).symm
  have hc_inj : Injective c := hinj c γ hγ hγspeed (fun _ ↦ rfl)
  have hd_inj : Injective d := hinj d η hη hηspeed (fun _ ↦ rfl)
  refine ⟨hc_inj, hd_inj, ?_⟩
  intro s t hmeet
  exact linked_coordinate_at_meeting e c d hc_inj hne hγ hη hηspeed
    (fun p ↦ exp_homeomorph g hg p (hbij p) hq hi) hmeet

/-- Two distinct lifted geodesics of a common metric without conjugate points cross
exactly when their unordered ideal endpoints are linked. The crossing parameters
are unique and the two unit directions agree in neither orientation. -/
theorem linkedCrossingCriterion
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (o : M) (g h : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ e : UniversalCover o ≃ₜ disk,
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ action : FundamentalGroup M o →* (E ≃ₜ E),
        let isLift : UnitSphere g → C(ℝ, disk) → Prop := fun v c ↦
          ∀ t : ℝ, UniversalCover.proj (e.symm (c t)) = baseProjection g (geodesicFlow g t v)
        let hasEnds : C(ℝ, disk) → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        ∀ (c d : C(ℝ, disk)) (v w : UnitSphere g),
          isLift v c → isLift w d → range c ≠ range d →
          ∀ a b : E, hasEnds c a → hasEnds d b →
            ((∃ s t : ℝ, c s = d t) ↔ (a, b) ∈ (currentIntersection action).1) ∧
            {q : ℝ × ℝ | c q.1 = d q.2}.Subsingleton ∧
            ∀ s t : ℝ, c s = d t →
              geodesicFlow g s v ≠ geodesicFlow g t w ∧
                geodesicFlow g s v ≠ reversal g (geodesicFlow g t w) :=
  by
    dsimp only
    let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    intro e hdisk action c d v w hc hd hne A B ⟨a, b, habot, hbtop, hA⟩ ⟨x, y, hxbot, hytop, hB⟩
    obtain ⟨ha, hb, -⟩ := DiskCrosscut.linked_endpoint_conditions hA
    obtain ⟨hx, hy, -⟩ := DiskCrosscut.linked_endpoint_conditions hB
    obtain ⟨hc_inj, -, hcoord⟩ := linked_geometry o g hg e c d v w hc hd hne
    have hdistinct_of_hit (hhit : ∃ s t : ℝ, c s = d t) :
        x ≠ a ∧ x ≠ b ∧ y ≠ a ∧ y ≠ b := by
      let circle : Set ℂ := Metric.sphere 0 1
      let a' : circle := ⟨a, by simpa only [circle, Metric.mem_sphere, dist_zero_right] using ha⟩
      let b' : circle := ⟨b, by simpa only [circle, Metric.mem_sphere, dist_zero_right] using hb⟩
      let x' : circle := ⟨x, by simpa only [circle, Metric.mem_sphere, dist_zero_right] using hx⟩
      let y' : circle := ⟨y, by simpa only [circle, Metric.mem_sphere, dist_zero_right] using hy⟩
      have hdisj := _root_.Grassmannian.Surfaces.intersectingLinesDisjointEndpoints
        o g h hg e hdisk c d v w hc hd hne hhit a' b' x' y' ⟨habot, hbtop⟩ ⟨hxbot, hytop⟩
      have hsep (u : circle) (hu : u ∈ ({a', b'} : Set circle))
          (z : circle) (hz : z ∈ ({x', y'} : Set circle)) : z.val ≠ u.val :=
        fun heq ↦ Set.disjoint_left.mp hdisj hu (Subtype.ext heq ▸ hz)
      exact ⟨hsep a' (by simp) x' (by simp), hsep b' (by simp) x' (by simp),
        hsep a' (by simp) y' (by simp), hsep b' (by simp) y' (by simp)⟩
    refine ⟨⟨?_, DiskCrosscut.meeting_of_linked action c d hc_inj habot hbtop
      hxbot hytop hA hB⟩, ?_, ?_⟩
    · intro hhit
      exact DiskCrosscut.linked_of_meeting action c d hc_inj habot hbtop hxbot hytop
        hA hB (hdistinct_of_hit hhit) hcoord hhit
    · rintro ⟨s, t⟩ hs ⟨s', t'⟩ hs'
      obtain ⟨F, hzero, hF⟩ := hcoord s t hs
      have hFt : F (d t') = 0 := (hzero _).mpr ⟨s', hs'⟩
      rw [hF] at hFt
      have ht : t' = t := sub_eq_zero.mp hFt
      exact Prod.ext (hc_inj (hs.trans (ht ▸ hs').symm)) ht.symm
    · intro s t hmeet
      let γ : C(ℝ, UniversalCover o) := ⟨e.symm ∘ c, e.symm.continuous.comp c.continuous⟩
      let η : C(ℝ, UniversalCover o) := ⟨e.symm ∘ d, e.symm.continuous.comp d.continuous⟩
      have hrange : range γ ≠ range η := by
        intro heq
        apply hne
        have himage := congrArg (fun S ↦ e '' S) heq
        have hγ : e ∘ γ = c := funext fun r ↦ e.apply_symm_apply (c r)
        have hη : e ∘ η = d := funext fun r ↦ e.apply_symm_apply (d r)
        rwa [← range_comp, ← range_comp, hγ, hη] at himage
      exact linked_transverse (UniversalCover.isCoveringMap o)
        g γ η v w hc hd hrange (congrArg e.symm hmeet)

end Grassmannian.Surfaces
