module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Nonconjugate
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.IntersectingLinesDisjointEndpoints
public import GrassmannianYangyang.Frozen.Paper.UniversalCoverMinimization
public import Mathlib.Analysis.SpecialFunctions.Log.ENNRealLogExp
public import TauCeti.Analysis.Complex.Conformal.PrimeEnd.Crosscut.Decomposition
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology

public noncomputable section

open Bundle Filter Function Manifold Metric Module Set
open TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang.Provider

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
    exact (GrassmannianEquidistribution.UnitTangent.geodesic z).isGeodesicCurveOn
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
    exact congrArg TotalSpace.proj (GrassmannianEquidistribution.UnitTangent.velocity_lift z t)
  rw [← hspeed, hproj', hmax]
  exact (congrArg (fun v : TangentBundle 𝓘(ℝ, B) M ↦ ‖v.snd‖)
    (GrassmannianEquidistribution.UnitTangent.velocity_lift z t)).symm.trans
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
    have hbase := GrassmannianEquidistribution.isLocalDiffeomorph_exp_of_no_conjugate hg (q p)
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

private def chordDet (u v : ℂ) : ℝ := u.re * v.im - u.im * v.re

/-- A monic quadratic determines its unordered pair of complex roots. -/
private theorem same_quadratic_roots {a b x y : ℂ}
    (h : (a + b, a * b) = (x + y, x * y)) :
    (a = x ∧ b = y) ∨ (a = y ∧ b = x) := by
  have hsum : a + b = x + y := congrArg Prod.fst h
  have hprod : a * b = x * y := congrArg Prod.snd h
  have hp : (a - x) * (a - y) = 0 := by
    calc
      (a - x) * (a - y) = a * a - a * (x + y) + x * y := by ring
      _ = 0 := by rw [← hsum, ← hprod]; ring
  rcases mul_eq_zero.mp hp with hx | hy
  · have hax := sub_eq_zero.mp hx
    subst x
    exact Or.inl ⟨rfl, add_left_cancel hsum⟩
  · have hay := sub_eq_zero.mp hy
    subst y
    exact Or.inr ⟨rfl, by linear_combination hsum⟩

/-- The determinant specifying the side of a chord reverses when its endpoints are swapped. -/
private theorem chordDet_swap (a b z : ℂ) :
    chordDet (a - b) (z - b) = -chordDet (b - a) (z - a) := by
  simp only [chordDet, Complex.sub_re, Complex.sub_im]
  ring

/-- The line through two distinct points of the unit circle meets the circle there only. -/
private theorem chordDet_ne_zero {a b z : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b) (hz : ‖z‖ = 1)
    (hza : z ≠ a) (hzb : z ≠ b) : chordDet (b - a) (z - a) ≠ 0 := by
  open scoped ComplexConjugate in
  intro hzero
  have conj_mul_one (w : ℂ) (hw : ‖w‖ = 1) : conj w * w = 1 := by
    rw [mul_comm, Complex.mul_conj', hw]
    norm_num
  let u := b - a
  let v := z - a
  have hu : conj u ≠ 0 := fun h ↦ sub_ne_zero.mpr hab.symm
    (by simpa using congrArg (starRingEnd ℂ) h)
  have hdir : conj u * (a * b) = -u := by
    dsimp [u]
    rw [map_sub]
    linear_combination a * conj_mul_one b hb - b * conj_mul_one a ha
  have hconj : v * conj u = conj v * u := by
    apply Complex.ext <;>
      simp only [Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im]
    · ring
    · change chordDet u v = 0 at hzero
      unfold chordDet at hzero
      linarith
  have hzdir : (v + conj v * (a * b)) * conj u = 0 := by
    calc
      (v + conj v * (a * b)) * conj u = v * conj u - conj v * u := by
        rw [add_mul, mul_assoc (conj v), mul_comm (a * b), hdir]
        ring
      _ = 0 := sub_eq_zero.mpr hconj
  have hva : conj a * (a * b) = b := by rw [← mul_assoc, conj_mul_one a ha, one_mul]
  have heq : z + conj z * (a * b) = a + b := by
    have hs := (mul_eq_zero_iff_right hu).mp hzdir
    simp only [v, map_sub] at hs
    linear_combination hs + hva
  have hroots : (z - a) * (z - b) = 0 := by
    linear_combination z * heq - (a * b) * conj_mul_one z hz
  exact (mul_ne_zero (sub_ne_zero.mpr hza) (sub_ne_zero.mpr hzb)) hroots

/-- The two normalized perpendicular directions witness both signs on the unit circle. -/
private theorem chordDet_opposite_witnesses {a b : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b) :
    ∃ p q : ℂ, ‖p‖ = 1 ∧ ‖q‖ = 1 ∧
      chordDet (b - a) (p - a) * chordDet (b - a) (q - a) < 0 := by
  let u := b - a
  let r := ‖u‖
  let p := r⁻¹ • (Complex.I * u)
  have hr : 0 < r := norm_pos_iff.mpr (sub_ne_zero.mpr hab.symm)
  have hp : ‖p‖ = 1 := by
    dsimp only [p]
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hr), norm_mul, Complex.norm_I, one_mul]
    exact inv_mul_cancel₀ hr.ne'
  have hn (z : ℂ) : ‖z‖ ^ 2 = z.re ^ 2 + z.im ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    ring
  have hsquare : r ^ 2 = u.re ^ 2 + u.im ^ 2 := hn u
  have ha₂ : a.re ^ 2 + a.im ^ 2 = 1 := by simpa [ha] using (hn a).symm
  have hb₂ : (u.re + a.re) ^ 2 + (u.im + a.im) ^ 2 = 1 := by
    have h : u + a = b := sub_add_cancel b a
    have hn' := (hn (u + a)).symm
    rw [← h] at hb
    simpa only [Complex.add_re, Complex.add_im, hb, one_pow] using hn'
  have hdot : u.re * a.re + u.im * a.im = -(r ^ 2) / 2 := by
    linear_combination (hb₂ - ha₂ + hsquare) / 2
  have hdet_sq : r ^ 2 - chordDet u a ^ 2 = (r ^ 2 / 2) ^ 2 := by
    have hsum : (u.re * a.re + u.im * a.im) ^ 2 + chordDet u a ^ 2 =
        (u.re ^ 2 + u.im ^ 2) * (a.re ^ 2 + a.im ^ 2) := by
      unfold chordDet
      ring
    rw [hdot, ← hsquare, ha₂, mul_one] at hsum
    nlinarith
  have hperp : chordDet u p = r := by
    simp only [p, chordDet, Complex.smul_re, Complex.smul_im, Complex.I_mul_re, Complex.I_mul_im,
      smul_eq_mul]
    calc
      u.re * (r⁻¹ * u.re) - u.im * (r⁻¹ * -u.im) = r⁻¹ * (u.re ^ 2 + u.im ^ 2) := by ring
      _ = r := by rw [← hsquare, pow_two, ← mul_assoc, inv_mul_cancel₀ hr.ne', one_mul]
  refine ⟨p, -p, hp, norm_neg p |>.trans hp, ?_⟩
  change chordDet u (p - a) * chordDet u (-p - a) < 0
  have h₁ : chordDet u (p - a) = chordDet u p - chordDet u a := by
    simp only [chordDet, Complex.sub_re, Complex.sub_im]
    ring
  have h₂ : chordDet u (-p - a) = -chordDet u p - chordDet u a := by
    simp only [chordDet, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im]
    ring
  rw [h₁, h₂, hperp]
  have hpos : 0 < (r ^ 2 / 2) ^ 2 := by positivity
  nlinarith

/-- Extending a real trajectory at its two ideal endpoints gives a disk crosscut.
The interior of the crosscut has exactly the original trajectory as its image. -/
private theorem exists_disk_crosscut
    (c : C(ℝ, Metric.ball (0 : ℂ) 1)) (hc : Injective c)
    {a b : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    (hbot : Tendsto (fun t ↦ (c t).val) atBot (𝓝 a))
    (htop : Tendsto (fun t ↦ (c t).val) atTop (𝓝 b)) :
    ∃ γ : Path a b, γ.IsCrosscut (Metric.ball 0 1) ∧
      range γ ∩ Metric.ball 0 1 = range fun t ↦ (c t).val := by
  let f (x : EReal) : ℂ := EReal.rec a (fun t ↦ (c t).val) b x
  have hf : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    induction x using EReal.rec with
    | bot =>
      rw [continuousAt_iff_punctured_nhds, EReal.nhdsWithin_bot, Filter.tendsto_map'_iff]
      exact hbot
    | coe t =>
      rw [ContinuousAt, EReal.nhds_coe, Filter.tendsto_map'_iff]
      exact (continuous_subtypeVal.comp c.continuous).continuousAt
    | top =>
      rw [continuousAt_iff_punctured_nhds, EReal.nhdsWithin_top, Filter.tendsto_map'_iff]
      exact htop
  have hnorm (t : ℝ) : ‖(c t).val‖ < 1 := by
    simpa only [Metric.mem_ball, dist_zero_right] using (c t).property
  have hf_inj : Injective f := by
    intro x y hxy
    induction x using EReal.rec with
    | bot =>
      induction y using EReal.rec with
      | bot => rfl
      | coe t => exact False.elim ((hnorm t).ne ((congrArg norm hxy).symm.trans ha))
      | top => exact False.elim (hab hxy)
    | coe t =>
      induction y using EReal.rec with
      | bot => exact False.elim ((hnorm t).ne ((congrArg norm hxy).trans ha))
      | coe s => exact congrArg Real.toEReal (hc (Subtype.ext hxy))
      | top => exact False.elim ((hnorm t).ne ((congrArg norm hxy).trans hb))
    | top =>
      induction y using EReal.rec with
      | bot => exact False.elim (hab hxy.symm)
      | coe t => exact False.elim ((hnorm t).ne ((congrArg norm hxy).symm.trans hb))
      | top => rfl
  let e : unitInterval ≃o EReal :=
    ENNReal.orderIsoUnitIntervalBirational.symm.trans ENNReal.logOrderIso
  have he₀ : e 0 = ⊥ := e.map_bot
  have he₁ : e 1 = ⊤ := e.map_top
  let γ : Path a b :=
    ⟨⟨f ∘ e, hf.comp e.continuous⟩, by change f (e 0) = a; rw [he₀]; rfl,
      by change f (e 1) = b; rw [he₁]; rfl⟩
  have hγ_image : γ '' Ioo (0 : unitInterval) 1 = range (fun t ↦ (c t).val) := by
    change (f ∘ e) '' Ioo (0 : unitInterval) 1 = _
    rw [image_comp, e.image_Ioo, he₀, he₁, ← EReal.range_coe_eq_Ioo, ← range_comp]
    rfl
  have ha' : a ∈ frontier (Metric.ball (0 : ℂ) 1) := by
    rwa [frontier_ball _ one_ne_zero, Metric.mem_sphere, dist_zero_right]
  have hb' : b ∈ frontier (Metric.ball (0 : ℂ) 1) := by
    rwa [frontier_ball _ one_ne_zero, Metric.mem_sphere, dist_zero_right]
  have hγ : γ.IsCrosscut (Metric.ball 0 1) := by
    rw [Path.isCrosscut_def]
    exact ⟨hf_inj.comp e.injective, ha', hb', fun t ht ↦ by
      obtain ⟨s, hs⟩ := hγ_image.subset (mem_image_of_mem γ ht)
      rw [← hs]
      exact (c s).property⟩
  exact ⟨γ, hγ, (hγ.range_inter_eq_image_Ioo isOpen_ball).trans hγ_image⟩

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
  obtain ⟨-, hbij, -, hdist⟩ := _root_.GrassmannianYangyang.universalCoverMinimization g hg q hq hi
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

/-- The sign of the chord determinant is constant on an open boundary arc. -/
private theorem arc_chord_sign {a b : ℂ} {α : Path a b} (hinj : Injective α)
    (hα : range α ⊆ Metric.sphere (0 : ℂ) 1)
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    {x y : ℂ} (hx : x ∈ range α) (hy : y ∈ range α)
    (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b) :
    (0 < chordDet (b - a) (x - a)) ↔ (0 < chordDet (b - a) (y - a)) := by
  let S := Ioo (0 : unitInterval) 1
  have mem_interior (t : unitInterval) (h₀ : α t ≠ a) (h₁ : α t ≠ b) : t ∈ S := by
    have ht₀ : (0 : unitInterval) ≠ t := fun h ↦ h₀ (h ▸ α.source)
    have ht₁ : t ≠ (1 : unitInterval) := fun h ↦ h₁ (h ▸ α.target)
    exact ⟨lt_of_le_of_ne bot_le ht₀, lt_of_le_of_ne le_top ht₁⟩
  let f (t : unitInterval) := chordDet (b - a) (α t - a)
  have hcont : Continuous f := by
    unfold f chordDet
    fun_prop
  have hnonzero (t : unitInterval) (ht : t ∈ S) : f t ≠ 0 := by
    have hn : ‖α t‖ = 1 := by
      simpa only [Metric.mem_sphere, dist_zero_right] using hα (mem_range_self t)
    exact chordDet_ne_zero ha hb hab hn
      (fun heq ↦ (ne_of_gt ht.1) (hinj (heq.trans α.source.symm)))
      (fun heq ↦ (ne_of_lt ht.2) (hinj (heq.trans α.target.symm)))
  obtain ⟨s, rfl⟩ := hx
  obtain ⟨t, rfl⟩ := hy
  rcases isPreconnected_Ioo.mapsTo_Ioi_or_Iio hcont.continuousOn hnonzero with h | h
  · exact iff_of_true (h (mem_interior s hxa hxb)) (h (mem_interior t hya hyb))
  · exact iff_of_false (not_lt_of_gt (h (mem_interior s hxa hxb)))
      (not_lt_of_gt (h (mem_interior t hya hyb)))

private theorem mul_neg_iff_different_signs {x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    x * y < 0 ↔ ¬ (0 < x ↔ 0 < y) := by
  rcases lt_or_gt_of_ne hx with hxs | hxs <;> rcases lt_or_gt_of_ne hy with hys | hys
  · exact iff_of_false (not_lt_of_ge (mul_nonneg_of_nonpos_of_nonpos hxs.le hys.le))
      (not_not_intro (iff_of_false (not_lt_of_gt hxs) (not_lt_of_gt hys)))
  · exact iff_of_true (mul_neg_of_neg_of_pos hxs hys)
      (fun h ↦ (not_lt_of_gt hxs) (h.mpr hys))
  · exact iff_of_true (mul_neg_of_pos_of_neg hxs hys)
      (fun h ↦ (not_lt_of_gt hys) (h.mp hxs))
  · exact iff_of_false (not_lt_of_ge (mul_pos hxs hys).le)
      (not_not_intro (iff_of_true hxs hys))

/-- Points of the circle off the endpoints have opposite determinant signs exactly
when they lie on the two different boundary arcs. -/
private theorem arc_linking {a b : ℂ} {α β : Path a b}
    (hα : Injective α) (hβ : Injective β)
    (hunion : range α ∪ range β = Metric.sphere (0 : ℂ) 1)
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    {x y : ℂ} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b) :
    chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0 ↔
      (x ∈ range α ∧ y ∈ range β) ∨ (x ∈ range β ∧ y ∈ range α) := by
  let P (z : ℂ) := 0 < chordDet (b - a) (z - a)
  have hα' : range α ⊆ Metric.sphere (0 : ℂ) 1 := hunion ▸ subset_union_left
  have hβ' : range β ⊆ Metric.sphere (0 : ℂ) 1 := hunion ▸ subset_union_right
  have cover {z : ℂ} (hz : ‖z‖ = 1) : z ∈ range α ∨ z ∈ range β := by
    change z ∈ range α ∪ range β
    simpa only [hunion, Metric.mem_sphere, dist_zero_right] using hz
  rw [mul_neg_iff_different_signs (chordDet_ne_zero ha hb hab hx hxa hxb)
    (chordDet_ne_zero ha hb hab hy hya hyb)]
  change (¬ (P x ↔ P y)) ↔ _
  constructor
  · intro h
    rcases cover hx with hαx | hβx <;> rcases cover hy with hαy | hβy
    · exact False.elim (h (arc_chord_sign hα hα' ha hb hab hαx hαy hxa hxb hya hyb))
    · exact Or.inl ⟨hαx, hβy⟩
    · exact Or.inr ⟨hβx, hαy⟩
    · exact False.elim (h (arc_chord_sign hβ hβ' ha hb hab hβx hβy hxa hxb hya hyb))
  · have diff {z w : ℂ} (hz : z ∈ range α) (hw : w ∈ range β)
        (hza : z ≠ a) (hzb : z ≠ b) (hwa : w ≠ a) (hwb : w ≠ b) : ¬ (P z ↔ P w) := by
      intro hsame
      have all_same {v : ℂ} (hv : ‖v‖ = 1) (hva : v ≠ a) (hvb : v ≠ b) : P v ↔ P z := by
        rcases cover hv with h | h
        · exact arc_chord_sign hα hα' ha hb hab h hz hva hvb hza hzb
        · exact (arc_chord_sign hβ hβ' ha hb hab h hw hva hvb hwa hwb).trans hsame.symm
      obtain ⟨c, d, hc, hd, hprod⟩ := chordDet_opposite_witnesses ha hb hab
      have ends {z w : ℂ} (h : chordDet (b - a) (z - a) * chordDet (b - a) (w - a) < 0) :
          z ≠ a ∧ z ≠ b := by
        constructor <;> intro heq <;> subst z <;> simp [chordDet, mul_comm] at h
      obtain ⟨hca, hcb⟩ := ends hprod
      obtain ⟨hda, hdb⟩ := ends (by rwa [mul_comm])
      have hopposite := (mul_neg_iff_different_signs (chordDet_ne_zero ha hb hab hc hca hcb)
        (chordDet_ne_zero ha hb hab hd hda hdb)).mp hprod
      exact hopposite ((all_same hc hca hcb).trans (all_same hd hda hdb).symm)
    rintro (⟨hx', hy'⟩ | ⟨hx', hy'⟩)
    · exact diff hx' hy' hxa hxb hya hyb
    · exact fun h ↦ diff hy' hx' hya hyb hxa hxb h.symm

/-- A ray approaching the boundary of one cell eventually lies in that cell,
provided the limit is outside the other closed hull. -/
private theorem eventually_in_crosscut_cell {τ W W' K : Set ℂ}
    (hcover : W ∪ W' = Metric.ball 0 1 \ τ) (hW' : W' ⊆ K) (hτ : τ ⊆ K)
    (hK : IsClosed K) (d : C(ℝ, Metric.ball (0 : ℂ) 1)) {l : Filter ℝ} {z : ℂ}
    (hd : Tendsto (fun t ↦ (d t).val) l (𝓝 z)) (hz : z ∉ K) :
    ∀ᶠ t in l, (d t).val ∈ W := by
  filter_upwards [hd (hK.isOpen_compl.mem_nhds hz)] with t ht
  have hmem : (d t).val ∈ Metric.ball 0 1 \ τ := ⟨(d t).property, fun h ↦ ht (hτ h)⟩
  rw [← hcover] at hmem
  exact hmem.resolve_right fun h ↦ ht (hW' h)

/-- If both tails lie in a connected cell of the crosscut complement, its transverse
coordinate cannot change sign and there is no meeting. -/
private theorem no_hit_same_cell (c d : C(ℝ, Metric.ball (0 : ℂ) 1))
    {T W : Set ℂ} (hτrange : T ∩ Metric.ball 0 1 = range fun r ↦ (c r).val)
    (hcoordinate : ∀ s t : ℝ, c s = d t →
      ∃ F : C(Metric.ball (0 : ℂ) 1, ℝ),
        (∀ z, F z = 0 ↔ z ∈ range c) ∧ ∀ r : ℝ, F (d r) = r - t)
    (hW : W ⊆ Metric.ball 0 1 \ T) (hconnected : IsPreconnected W)
    (hbot : ∀ᶠ r in atBot, (d r).val ∈ W) (htop : ∀ᶠ r in atTop, (d r).val ∈ W) :
    ¬ (∃ s t : ℝ, c s = d t) := by
  rintro ⟨s, t, hmeet⟩
  obtain ⟨F, hzero, hdF⟩ := hcoordinate s t hmeet
  let V : Set ↑(Metric.ball (0 : ℂ) 1) := Subtype.val ⁻¹' W
  have hV : IsPreconnected V := by
    apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rwa [image_preimage_eq_inter_range, Subtype.range_val,
      inter_eq_left.mpr (hW.trans sdiff_subset)]
  have hne : ∀ z ∈ V, F z ≠ 0 := by
    intro z hz hFz
    obtain ⟨r, rfl⟩ := (hzero z).mp hFz
    exact (hW hz).2
      ((hτrange.symm ▸ (mem_range_self r : (c r).val ∈ range fun u ↦ (c u).val)).1)
  obtain ⟨u, hu', hut⟩ := (hbot.and (eventually_lt_atBot t)).exists
  obtain ⟨v, hv', htv⟩ := (htop.and (eventually_gt_atTop t)).exists
  rcases hV.mapsTo_Ioi_or_Iio F.continuous.continuousOn hne with h | h
  · have hpos : 0 < F (d u) := h hu'
    rw [hdF] at hpos
    linarith
  · have hneg : F (d v) < 0 := h hv'
    rw [hdF] at hneg
    linarith

/-- A disk crosscut encloses two connected cells against the two circle arcs.
If the second trajectory hits it, the transverse coordinate places its two tails in
different cells. If the tails belong to different cells, connectedness forces a hit. -/
private theorem disk_crossing_iff_det
    (c d : C(ℝ, Metric.ball (0 : ℂ) 1))
    {a b x y : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b)
    (hxend : Tendsto (fun t ↦ (d t).val) atBot (𝓝 x))
    (hyend : Tendsto (fun t ↦ (d t).val) atTop (𝓝 y))
    {τ : Path a b} (hτ : τ.IsCrosscut (Metric.ball 0 1))
    (hτrange : range τ ∩ Metric.ball 0 1 = range fun r ↦ (c r).val)
    (hcoordinate : ∀ s t : ℝ, c s = d t →
      ∃ F : C(Metric.ball (0 : ℂ) 1, ℝ),
        (∀ z, F z = 0 ↔ z ∈ range c) ∧ ∀ r : ℝ, F (d r) = r - t) :
    (∃ s t : ℝ, c s = d t) ↔ chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0 := by
  obtain ⟨α, β, hα, hβ, hu, hi, hJα, hJβ, -, -⟩ :=
    hτ.exists_filledHull_union_filledHull_eq_closedBall
  let Kα := filledHull (range τ ∪ range α)
  let Kβ := filledHull (range τ ∪ range β)
  let Wα := Kα \ (range τ ∪ range α)
  let Wβ := Kβ \ (range τ ∪ range β)
  have hαs : range α ⊆ Metric.sphere (0 : ℂ) 1 := hu ▸ subset_union_left
  have hβs : range β ⊆ Metric.sphere (0 : ℂ) 1 := hu ▸ subset_union_right
  have hfr : frontier (Metric.ball (0 : ℂ) 1) = Metric.sphere 0 1 := frontier_ball _ one_ne_zero
  have ⟨hdisj, hcover⟩ : Disjoint Wα Wβ ∧ Wα ∪ Wβ = Metric.ball 0 1 \ range τ :=
    hτ.disjoint_and_union_filledHull_sdiff isOpen_ball isBounded_ball
      (hfr.symm ▸ isJordanCurve_sphere (0 : ℂ) zero_lt_one)
      hα hβ (hfr.symm ▸ hαs) (hfr.symm ▸ hβs) hi
  have hleft {z : ℂ} (hz : z ∈ range α) (hza : z ≠ a) (hzb : z ≠ b) :
      z ∉ Kβ := by
    intro hK
    have hz' : z ∈ range β := (hτ.filledHull_range_union_range_inter_sphere hβs) ▸ ⟨hK, hαs hz⟩
    have hpair : z ∈ ({a, b} : Set ℂ) := hi ▸ ⟨hz, hz'⟩
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, hza, hzb, or_self] at hpair
  have hright {z : ℂ} (hz : z ∈ range β) (hza : z ≠ a) (hzb : z ≠ b) :
      z ∉ Kα := by
    intro hK
    have hz' : z ∈ range α := (hτ.filledHull_range_union_range_inter_sphere hαs) ▸ ⟨hK, hβs hz⟩
    have hpair : z ∈ ({a, b} : Set ℂ) := hi ▸ ⟨hz', hz⟩
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, hza, hzb, or_self] at hpair
  have tail_left {z : ℂ} {l : Filter ℝ} (h : Tendsto (fun t ↦ (d t).val) l (𝓝 z))
      (hz : z ∈ range α) (hza : z ≠ a) (hzb : z ≠ b) : ∀ᶠ r in l, (d r).val ∈ Wα :=
    eventually_in_crosscut_cell hcover (sdiff_subset : Wβ ⊆ Kβ)
      (subset_union_left.trans subset_filledHull) hJβ.isClosed.isClosed_filledHull
      d h (hleft hz hza hzb)
  have tail_right {z : ℂ} {l : Filter ℝ} (h : Tendsto (fun t ↦ (d t).val) l (𝓝 z))
      (hz : z ∈ range β) (hza : z ≠ a) (hzb : z ≠ b) : ∀ᶠ r in l, (d r).val ∈ Wβ :=
    eventually_in_crosscut_cell (by rwa [union_comm]) (sdiff_subset : Wα ⊆ Kα)
      (subset_union_left.trans subset_filledHull) hJα.isClosed.isClosed_filledHull
      d h (hright hz hza hzb)
  have hWα : Wα ⊆ Metric.ball 0 1 \ range τ := hcover ▸ subset_union_left
  have hWβ : Wβ ⊆ Metric.ball 0 1 \ range τ := hcover ▸ subset_union_right
  have hhit (r : ℝ) : (d r).val ∈ range τ ↔ ∃ s : ℝ, c s = d r := by
    constructor
    · intro hr
      have hmem : (d r).val ∈ range (fun s ↦ (c s).val) :=
        hτrange ▸ ⟨hr, (d r).property⟩
      obtain ⟨s, hs⟩ := hmem
      exact ⟨s, Subtype.ext hs⟩
    · rintro ⟨s, hs⟩
      have hmem : (d r).val ∈ range (fun s ↦ (c s).val) := ⟨s, congrArg Subtype.val hs⟩
      rw [← hτrange] at hmem
      exact hmem.1
  have hit_different_cells {r s : ℝ} (hr : (d r).val ∈ Wα) (hs : (d s).val ∈ Wβ) :
      ∃ u v : ℝ, c u = d v := by
    by_contra hn
    have drange : range (fun u ↦ (d u).val) ⊆ Wα ∪ Wβ := by
      rintro _ ⟨u, rfl⟩
      rw [hcover]
      exact ⟨(d u).property, fun h ↦ hn (let ⟨v, hv⟩ := (hhit u).mp h; ⟨v, u, hv⟩)⟩
    have hoα := hJα.isClosed.isOpen_filledHull_sdiff
    have hoβ := hJβ.isClosed.isOpen_filledHull_sdiff
    rcases IsPreconnected.subset_or_subset hoα hoβ hdisj drange
        (isPreconnected_range (continuous_subtypeVal.comp d.continuous)) with h | h
    · exact Set.disjoint_left.mp hdisj (h (mem_range_self s)) hs
    · exact Set.disjoint_left.mp hdisj hr (h (mem_range_self r))
  rw [arc_linking hα hβ hu ha hb hab hx hy hxa hxb hya hyb]
  constructor
  · intro hmeet
    have mem_both {z : ℂ} (hz : ‖z‖ = 1) : z ∈ range α ∨ z ∈ range β := by
      change z ∈ range α ∪ range β
      simpa only [hu, Metric.mem_sphere, dist_zero_right] using hz
    rcases mem_both hx with hx' | hx' <;> rcases mem_both hy with hy' | hy'
    · exact False.elim (no_hit_same_cell c d hτrange hcoordinate hWα
        hJα.isConnected_filledHull_sdiff.isPreconnected
        (tail_left hxend hx' hxa hxb) (tail_left hyend hy' hya hyb) hmeet)
    · exact Or.inl ⟨hx', hy'⟩
    · exact Or.inr ⟨hx', hy'⟩
    · exact False.elim (no_hit_same_cell c d hτrange hcoordinate hWβ
        hJβ.isConnected_filledHull_sdiff.isPreconnected
        (tail_right hxend hx' hxa hxb) (tail_right hyend hy' hya hyb) hmeet)
  · rintro (⟨hx', hy'⟩ | ⟨hx', hy'⟩)
    · obtain ⟨r, hr⟩ := (tail_left hxend hx' hxa hxb).exists
      obtain ⟨s, hs⟩ := (tail_right hyend hy' hya hyb).exists
      exact hit_different_cells hr hs
    · obtain ⟨r, hr⟩ := (tail_left hyend hy' hya hyb).exists
      obtain ⟨s, hs⟩ := (tail_right hxend hx' hxa hxb).exists
      exact hit_different_cells hr hs

private abbrev LinkedEndpointPair := {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

/-- The coefficient pair determines the unit circle endpoints, including their distinctness. -/
private theorem linked_endpoint_conditions {a b : ℂ} {A : LinkedEndpointPair}
    (h : (a + b, a * b) = A.val) : ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b := by
  obtain ⟨x, y, hx, hy, hxy, hpair⟩ := A.property
  rcases same_quadratic_roots (h.trans hpair.symm) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact ⟨hx, hy, hxy⟩
  · exact ⟨hy, hx, hxy.symm⟩

/-- The frozen linked set tests the determinant of any ordering of the endpoints. -/
private theorem linked_mem_of_endpoints {Γ : Type*} [Group Γ]
    (action : Γ →* (LinkedEndpointPair ≃ₜ LinkedEndpointPair))
    {A B : LinkedEndpointPair} {a b x y : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hA : (a + b, a * b) = A.val) (hB : (x + y, x * y) = B.val) :
    (A, B) ∈ (currentIntersection action).1 ↔
      chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0 := by
  constructor
  · rintro ⟨a', b', x', y', -, -, -, -, hA', hB', hlt⟩
    change chordDet (b' - a') (x' - a') * chordDet (b' - a') (y' - a') < 0 at hlt
    rcases same_quadratic_roots (hA'.trans hA.symm) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      rcases same_quadratic_roots (hB'.trans hB.symm) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hlt
    · simpa only [mul_comm] using hlt
    · rwa [chordDet_swap b' a', chordDet_swap b' a', neg_mul_neg] at hlt
    · rw [chordDet_swap b' a', chordDet_swap b' a', neg_mul_neg] at hlt
      simpa only [mul_comm] using hlt
  · intro h
    exact ⟨a, b, x, y, ha, hb, hx, hy, hA, hB, h⟩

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
    obtain ⟨ha, hb, hab⟩ := linked_endpoint_conditions hA
    obtain ⟨hx, hy, -⟩ := linked_endpoint_conditions hB
    obtain ⟨hc_inj, -, hcoord⟩ := linked_geometry o g hg e c d v w hc hd hne
    obtain ⟨τ, hτ, hτrange⟩ := exists_disk_crosscut c hc_inj ha hb hab habot hbtop
    have hdistinct_of_hit (hhit : ∃ s t : ℝ, c s = d t) :
        x ≠ a ∧ x ≠ b ∧ y ≠ a ∧ y ≠ b := by
      let circle : Set ℂ := Metric.sphere 0 1
      let a' : circle := ⟨a, by simpa only [circle, Metric.mem_sphere, dist_zero_right] using ha⟩
      let b' : circle := ⟨b, by simpa only [circle, Metric.mem_sphere, dist_zero_right] using hb⟩
      let x' : circle := ⟨x, by simpa only [circle, Metric.mem_sphere, dist_zero_right] using hx⟩
      let y' : circle := ⟨y, by simpa only [circle, Metric.mem_sphere, dist_zero_right] using hy⟩
      have hdisj := _root_.GrassmannianYangyang.intersectingLinesDisjointEndpoints
        o g h hg e hdisk c d v w hc hd hne hhit a' b' x' y' ⟨habot, hbtop⟩ ⟨hxbot, hytop⟩
      have hsep (u : circle) (hu : u ∈ ({a', b'} : Set circle))
          (z : circle) (hz : z ∈ ({x', y'} : Set circle)) : z.val ≠ u.val :=
        fun heq ↦ Set.disjoint_left.mp hdisj hu (Subtype.ext heq ▸ hz)
      exact ⟨hsep a' (by simp) x' (by simp), hsep b' (by simp) x' (by simp),
        hsep a' (by simp) y' (by simp), hsep b' (by simp) y' (by simp)⟩
    have hdistinct_of_det (hdet : chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0) :
        x ≠ a ∧ x ≠ b ∧ y ≠ a ∧ y ≠ b := by
      refine ⟨?_, ?_, ?_, ?_⟩ <;> intro heq <;> rw [heq] at hdet <;>
        simp [chordDet, mul_comm] at hdet
    have hdet_iff : (∃ s t : ℝ, c s = d t) ↔
        chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0 := by
      constructor
      · intro hhit
        obtain ⟨hxa, hxb, hya, hyb⟩ := hdistinct_of_hit hhit
        exact (disk_crossing_iff_det c d ha hb hab hx hy hxa hxb hya hyb hxbot hytop
          hτ hτrange hcoord).mp hhit
      · intro hdet
        obtain ⟨hxa, hxb, hya, hyb⟩ := hdistinct_of_det hdet
        exact (disk_crossing_iff_det c d ha hb hab hx hy hxa hxb hya hyb hxbot hytop
          hτ hτrange hcoord).mpr hdet
    refine ⟨hdet_iff.trans (linked_mem_of_endpoints action ha hb hx hy hA hB).symm, ?_, ?_⟩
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

end GrassmannianYangyang.Provider
