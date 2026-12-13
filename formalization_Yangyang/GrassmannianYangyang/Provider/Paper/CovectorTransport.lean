module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation

import GrassmannianYangyang.Frozen.Paper.OrientedFrameBrackets
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.JointAction
import TauCeti.Analysis.Calculus.SecondDerivative

@[expose] public noncomputable section

open Filter Bundle GrassmannianEquidistribution.Surface VectorField
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang.Provider

universe u v


section Variation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {t : ℝ} {x : E} {X : E → E} {F : ℝ → E → E}

-- Adapted from Dynamics/Flow/Variation, using only the germ at (t,x).
omit [FiniteDimensional ℝ E] in
private theorem spaceDerivative
    (hf : ContDiffAt ℝ ∞ (Function.uncurry F) (t, x))
    (hode : ∀ᶠ z in 𝓝 x, HasDerivAt (fun s ↦ F s z) (X (F t z)) t)
    (hX : DifferentiableAt ℝ X (F t x)) :
    ((fderiv ℝ (fderiv ℝ (Function.uncurry F)) (t, x)).flip (1, 0)).comp
      (ContinuousLinearMap.inr ℝ ℝ E) =
      (fderiv ℝ X (F t x)).comp (fderiv ℝ (F t) x) := by
  let J := Function.uncurry F
  have hd : ∀ᶠ p in 𝓝 (t, x), DifferentiableAt ℝ J p :=
    (hf.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).eventually (by simp) |>.mono
      fun _ h ↦ h.differentiableAt (by simp)
  let L := ContinuousLinearMap.inr ℝ ℝ E
  let v : ℝ × E := (1, 0)
  have htime (s : ℝ) (z : E) : HasDerivAt (fun r ↦ (r, z)) v s :=
    ((hasFDerivAt_id (𝕜 := ℝ) s).prodMk (hasFDerivAt_const z s)).hasDerivAt
  have hspace : HasFDerivAt (fun z ↦ (t, z)) L x :=
    (hasFDerivAt_const t x).prodMk (hasFDerivAt_id x)
  have he : (fun z ↦ fderiv ℝ J (t, z) v) =ᶠ[𝓝 x] X ∘ (F t) := by
    filter_upwards [hode, (continuousAt_const.prodMk continuousAt_id :
      ContinuousAt (fun z ↦ (t, z)) x).eventually hd] with z hz hdz
    have h := hdz.hasFDerivAt.comp_hasDerivAt t
      (htime t z)
    exact h.unique hz
  have h₁ := (hf.hasFDerivAt_fderiv_apply (by simp) v).comp x hspace
  have h₂ := hX.hasFDerivAt.comp x
    ((hf.comp x (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt
      (by simp)).hasFDerivAt
  exact h₁.unique (he.hasFDerivAt_iff.mpr h₂)

omit [FiniteDimensional ℝ E] in
private theorem restrictDerivative {D : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D]
    {u : ℝ → D →L[ℝ] E} {u' : D →L[ℝ] E} (hu : HasDerivAt u u' t)
    (L : E →L[ℝ] D) : HasDerivAt (fun s ↦ (u s).comp L) (u'.comp L) t := by
  have h := hu.clm_comp (hasDerivAt_const t L)
  rw [ContinuousLinearMap.comp_zero, add_zero] at h
  exact h

omit [FiniteDimensional ℝ E] in
private theorem mixedDerivative {D : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D]
    {J : D → E} {γ : ℝ → D} {v : D} (hf : ContDiffAt ℝ ∞ J (γ t))
    (hγ : HasDerivAt γ v t) (L : E →L[ℝ] D) :
    HasDerivAt (fun s ↦ (fderiv ℝ J (γ s)).comp L)
      (((fderiv ℝ (fderiv ℝ J) (γ t)).flip v).comp L) t := by
  have hsymm : (fderiv ℝ (fderiv ℝ J) (γ t)) v =
      (fderiv ℝ (fderiv ℝ J) (γ t)).flip v := by
    apply ContinuousLinearMap.ext
    intro w
    exact (hf.isSymmSndFDerivAt (by simp)).eq v w
  rw [← hsymm]
  exact restrictDerivative ((hf.hasFDerivAt_fderiv (by simp)).comp_hasDerivAt t hγ) L

omit [FiniteDimensional ℝ E] in
private theorem partialTime {J : ℝ × E → E} (hf : ContDiffAt ℝ ∞ J (t, x)) :
    let L := ContinuousLinearMap.inr ℝ ℝ E
    let v : ℝ × E := (1, 0)
    HasDerivAt (fun s ↦ (fderiv ℝ J (s, x)).comp L)
      (((fderiv ℝ (fderiv ℝ J) (t, x)).flip v).comp L) t := by
  intro L v
  have htime (s : ℝ) (z : E) : HasDerivAt (fun r ↦ (r, z)) v s :=
    ((hasFDerivAt_id (𝕜 := ℝ) s).prodMk (hasFDerivAt_const z s)).hasDerivAt
  exact mixedDerivative (J := J) (γ := fun s ↦ (s, x)) hf (htime t x) L

omit [FiniteDimensional ℝ E] in
private theorem forwardVariation
    (hf : ContDiffAt ℝ ∞ (Function.uncurry F) (t, x))
    (hode : ∀ᶠ z in 𝓝 x, HasDerivAt (fun s ↦ F s z) (X (F t z)) t)
    (hX : DifferentiableAt ℝ X (F t x)) :
    HasDerivAt (fun s ↦ fderiv ℝ (F s) x)
      ((fderiv ℝ X (F t x)).comp (fderiv ℝ (F t) x)) t := by
  let J := Function.uncurry F
  have hd : ∀ᶠ p in 𝓝 (t, x), DifferentiableAt ℝ J p :=
    (hf.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).eventually (by simp) |>.mono
      fun _ h ↦ h.differentiableAt (by simp)
  let L := ContinuousLinearMap.inr ℝ ℝ E
  have h := partialTime hf
  dsimp only at h
  rw [spaceDerivative hf hode hX] at h
  refine h.congr_of_eventuallyEq ?_
  filter_upwards [(continuousAt_id.prodMk continuousAt_const :
    ContinuousAt (fun s ↦ (s, x)) t).eventually hd] with s hs
  have hsx : HasFDerivAt (F s) ((fderiv ℝ J (s, x)).comp L) x :=
    hs.hasFDerivAt.comp x
      ((hasFDerivAt_const s x).prodMk (hasFDerivAt_id x))
  exact hsx.fderiv

private theorem pairingDerivative {A : ℝ → E →L[ℝ] E} {W : E → E}
    (hf : ContDiffAt ℝ ∞ (Function.uncurry F) (t, x))
    (hode : ∀ᶠ z in 𝓝 x, HasDerivAt (fun s ↦ F s z) (X (F t z)) t)
    (hX : DifferentiableAt ℝ X (F t x))
    (hA : DifferentiableAt ℝ A t)
    (hab : ∀ᶠ s in 𝓝 t, (A s).comp (fderiv ℝ (F s) x) = ContinuousLinearMap.id ℝ E)
    (hW : DifferentiableAt ℝ W (F t x)) (ξ : E →L[ℝ] ℝ) :
    HasDerivAt (fun s ↦ ξ (A s (W (F s x)))) (ξ (A t (lieBracket ℝ X W (F t x)))) t := by
  let B := fun s ↦ fderiv ℝ (F s) x
  have hinv : Function.LeftInverse (A t) (B t) :=
    fun w ↦ DFunLike.congr_fun hab.self_of_nhds w
  have hsurj := LinearMap.surjective_of_injective (f := (B t).toLinearMap) hinv.injective
  have h := hA.hasDerivAt.clm_comp (forwardVariation hf hode hX)
  have he := h.unique
    ((hasDerivAt_const t (ContinuousLinearMap.id ℝ E)).congr_of_eventuallyEq hab)
  have hder : deriv A t = -(A t).comp (fderiv ℝ X (F t x)) := by
    apply ContinuousLinearMap.ext
    intro w
    obtain ⟨v, rfl⟩ := hsurj w
    exact eq_neg_of_add_eq_zero_left (DFunLike.congr_fun he v)
  have ha := hA.hasDerivAt
  rw [hder] at ha
  have hd := ha.clm_apply (hW.hasFDerivAt.comp_hasDerivAt t hode.self_of_nhds)
  have hc := ξ.hasFDerivAt.comp_hasDerivAt t hd
  change HasDerivAt _ (ξ (-(A t (fderiv ℝ X (F t x) (W (F t x)))) +
    A t (fderiv ℝ W (F t x) (X (F t x))))) t at hc
  simp only [lieBracket, sub_eq_neg_add, map_add, map_neg] at hc ⊢
  exact hc

end Variation
open GrassmannianEquidistribution GrassmannianEquidistribution.Microlocal

private theorem chartCalculus
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨g.toRiemannianMetric⟩
    let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let q : ℝ → UnitSphere g := fun t ↦ geodesicFlow g t z
    ∀ (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
      (c : AngularFrame o ∞), z ∈ c.source →
        let x := c.chart e z
        let y := fun (a : AngularFrame o ∞) t ↦ a.chart e (q t)
        let F := fun (a : AngularFrame o ∞) (s : ℝ) w ↦
          a.chart e (geodesicFlow g s ((c.chart e).symm w))
        let G := fun (a : AngularFrame o ∞) (s : ℝ) w ↦
          c.chart e (geodesicFlow g (-s) ((a.chart e).symm w))
        let A := fun a s ↦ fderiv ℝ (G a s) (y a s)
        (∀ a t, q t ∈ AngularFrame.source a → HasFDerivAt (G a t) (A a t) (y a t)) ∧
        (∀ a t, q t ∈ AngularFrame.source a → ContDiffAt ℝ 2 (A a) t) ∧
        (∀ a t, q t ∈ AngularFrame.source a →
          (A a t).comp (fderiv ℝ (F a t) x) = ContinuousLinearMap.id ℝ (B × ℝ)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro e q o c hc x y F G A
  let φ := geodesicFlow g
  have hx : x ∈ (c.chart e).target := (c.chart e).map_source hc
  have hread : (c.chart e).symm x = z := (c.chart e).left_inv hc
  have hFx (a : AngularFrame o ∞) (s : ℝ) : F a s x = y a s := by
    simp only [F, hread, y, q]
  have hback (s : ℝ) : φ (-s) (q s) = z := by
    unfold q
    rw [← φ.map_add, neg_add_cancel, Flow.map_zero_apply]
  have hF (a : AngularFrame o ∞) (t : ℝ) (ha : q t ∈ a.source) :
      ContDiffAt ℝ ∞ (Function.uncurry (F a)) (t, x) :=
    c.joint_flow e a le_rfl (p := (t, x)) hx
      (show φ t ((c.chart e).symm x) ∈ a.source by rwa [hread])
  have hG (a : AngularFrame o ∞) (t : ℝ) (ha : q t ∈ a.source) :
      ContDiffAt ℝ ∞ (Function.uncurry (G a)) (t, y a t) := by
    have h := a.joint_flow e c le_rfl (p := (-t, y a t)) ((a.chart e).map_source ha)
      (show φ (-t) ((a.chart e).symm (a.chart e (q t))) ∈ c.source by
        rwa [(a.chart e).left_inv ha, hback])
    exact h.comp (t, y a t) (contDiffAt_fst.neg.prodMk contDiffAt_snd)
  have hGD (a : AngularFrame o ∞) (t : ℝ) (ha : q t ∈ a.source) :
      HasFDerivAt (G a t) (A a t) (y a t) :=
    (((hG a t ha).comp (y a t) (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt
      (by simp)).hasFDerivAt
  have hsmooth (a : AngularFrame o ∞) (t : ℝ) (ha : q t ∈ a.source) :
      ContDiffAt ℝ 2 (A a) t := by
    have hy : ContDiffAt ℝ 2 (y a) t := by
      rw [show y a = fun s ↦ F a s x from funext fun s ↦ (hFx a s).symm]
      exact ((hF a t ha).comp t (contDiffAt_id.prodMk contDiffAt_const)).of_le
        (show (2 : ℕ∞ω) ≤ ∞ by simp)
    exact ContDiffAt.fderiv (f := G a) (hG a t ha) hy (by simp)
  have hnear (a : AngularFrame o ∞) (t : ℝ) (ha : q t ∈ a.source) :
      ∀ᶠ w in 𝓝 x, φ t ((c.chart e).symm w) ∈ a.source :=
    ((φ.continuous_toFun t).continuousAt.comp ((c.chart e).continuousAt_symm hx)).eventually
      (a.open_source.eventually_mem (by rwa [Function.comp_apply, hread]))
  have hab (a : AngularFrame o ∞) (t : ℝ) (ha : q t ∈ a.source) :
      (A a t).comp (fderiv ℝ (F a t) x) = ContinuousLinearMap.id ℝ (B × ℝ) := by
    have hfd : DifferentiableAt ℝ (F a t) x :=
      ((hF a t ha).comp x (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt (by simp)
    have hg : HasFDerivAt (G a t) (A a t) (F a t x) := by rw [hFx]; exact hGD a t ha
    have h := hg.comp x hfd.hasFDerivAt
    apply h.unique
    refine (hasFDerivAt_id x).congr_of_eventuallyEq ?_
    filter_upwards [hnear a t ha, (c.chart e).open_target.eventually_mem hx] with w hw hw'
    change c.chart e (φ (-t) ((a.chart e).symm (a.chart e (φ t ((c.chart e).symm w))))) = w
    rw [(a.chart e).left_inv hw, ← φ.map_add, neg_add_cancel, Flow.map_zero_apply,
      (c.chart e).right_inv hw']
  exact ⟨hGD, hsmooth, hab⟩

private theorem fixedPairing
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨g.toRiemannianMetric⟩
    let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let q : ℝ → UnitSphere g := fun t ↦ geodesicFlow g t z
    ∀ (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
      (c : AngularFrame o ∞) (d : ℝ → AngularFrame o ∞),
      z ∈ c.source → (∀ (t : ℝ), q t ∈ (d t).source) →
      ∀ (ξ : (B × ℝ) →L[ℝ] ℝ),
        let y := fun (a : AngularFrame o ∞) t ↦ a.chart e (q t)
        let G := fun (a : AngularFrame o ∞) (s : ℝ) w ↦
          c.chart e (geodesicFlow g (-s) ((a.chart e).symm w))
        let A := fun a s ↦ fderiv ℝ (G a s) (y a s)
        let P := fun a s ↦ ξ.comp (A a s)
        ∀ (t : ℝ) (W : B × ℝ → B × ℝ), DifferentiableAt ℝ W (y (d t) t) →
          HasDerivAt (fun s ↦ P (d t) s (W (y (d t) s)))
            (P (d t) t (lieBracket ℝ ((d t).X e) W (y (d t) t))) t := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro e q o c d hc hd ξ y G A P
  let φ := geodesicFlow g
  let x := c.chart e z
  let F := fun (a : AngularFrame o ∞) (s : ℝ) w ↦ a.chart e (φ s ((c.chart e).symm w))
  obtain ⟨_, hsmooth, hab⟩ := chartCalculus g z o c hc
  have hq : Continuous q := φ.continuous continuous_id continuous_const
  have hx : x ∈ (c.chart e).target := (c.chart e).map_source hc
  have hread : (c.chart e).symm x = z := (c.chart e).left_inv hc
  have hFx (a : AngularFrame o ∞) (s : ℝ) : F a s x = y a s := by
    simp only [F, hread, y, q, φ]
  have hF (a : AngularFrame o ∞) (t : ℝ) (ha : q t ∈ a.source) :
      ContDiffAt ℝ ∞ (Function.uncurry (F a)) (t, x) :=
    c.joint_flow e a le_rfl (p := (t, x)) hx
      (show φ t ((c.chart e).symm x) ∈ a.source by rwa [hread])
  have hnear (a : AngularFrame o ∞) (t : ℝ) (ha : q t ∈ a.source) :
      ∀ᶠ w in 𝓝 x, φ t ((c.chart e).symm w) ∈ a.source :=
    ((φ.continuous_toFun t).continuousAt.comp ((c.chart e).continuousAt_symm hx)).eventually
      (a.open_source.eventually_mem (by rwa [Function.comp_apply, hread]))
  intro t W hw
  let a := d t
  have hf := a.frame_equations_of_le e le_rfl ((a.chart e).map_source (hd t))
  have hX : DifferentiableAt ℝ (a.X e) (y a t) :=
    differentiableAt_rotateFrame (angleCoord e)
      (hasFDerivAt_liftField e hf.da hf.dp).differentiableAt
      (hasFDerivAt_liftField e hf.db hf.dq).differentiableAt
  have hode : ∀ᶠ w in 𝓝 x, HasDerivAt (fun s ↦ F a s w) (a.X e (F a t w)) t := by
    filter_upwards [hnear a t (hd t)] with w hw'
    exact a.hasDerivAt_orbit_of_le e le_rfl (z := (c.chart e).symm w) hw'
  have hinv := (hq.continuousAt.eventually (a.open_source.eventually_mem (hd t))).mono
    (fun s hs ↦ hab a s hs)
  have h := pairingDerivative (hF a t (hd t)) hode (by rwa [hFx])
    ((hsmooth a t (hd t)).differentiableAt (by simp)) hinv (W := W) (by rwa [hFx]) ξ
  simp only [hFx] at h
  exact h

private theorem overlapPairings
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨g.toRiemannianMetric⟩
    let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let q : ℝ → UnitSphere g := fun t ↦ geodesicFlow g t z
    ∀ (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
      (c : AngularFrame o ∞) (d : ℝ → AngularFrame o ∞),
      z ∈ c.source → (∀ (t : ℝ), q t ∈ (d t).source) →
      ∀ (ξ : (B × ℝ) →L[ℝ] ℝ),
        let y := fun (a : AngularFrame o ∞) t ↦ a.chart e (q t)
        let G := fun (a : AngularFrame o ∞) (s : ℝ) w ↦
          c.chart e (geodesicFlow g (-s) ((a.chart e).symm w))
        let A := fun a s ↦ fderiv ℝ (G a s) (y a s)
        let P := fun a s ↦ ξ.comp (A a s)
        let j := fun t ↦ P (d t) t (0, 1)
        let k := fun t ↦ P (d t) t ((d t).H e (y (d t) t))
        ∀ t, ∀ᶠ s in 𝓝 t, j s = P (d t) s (0, 1) ∧
          k s = P (d t) s ((d t).H e (y (d t) s)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro e q o c d hc hd ξ y G A P j k
  let φ := geodesicFlow g
  obtain ⟨hGD, _, _⟩ := chartCalculus g z o c hc
  have hq : Continuous q := φ.continuous continuous_id continuous_const
  obtain ⟨_, _, transition⟩ := _root_.GrassmannianYangyang.orientedFrameBrackets g o
  intro t
  let a := d t
  filter_upwards [hq.continuousAt.eventually (a.open_source.eventually_mem (hd t))] with s hs
  let b := d s
  let w := y b s
  let τ := (b.chart e).symm.trans (a.chart e)
  have hw : (b.chart e).symm w = q s := (b.chart e).left_inv (hd s)
  have ht : w ∈ τ.source := ⟨(b.chart e).map_source (hd s), by
    change (b.chart e).symm w ∈ a.source
    rwa [hw]⟩
  have he : τ w = y a s := congrArg (a.chart e) hw
  have hg : HasFDerivAt (G a s) (A a s) (τ w) := by rw [he]; exact hGD a s hs
  have h := hg.comp w ((b.change_regular e a ht).differentiableAt (by simp)).hasFDerivAt
  have heq : G b s =ᶠ[𝓝 w] G a s ∘ τ := by
    filter_upwards [τ.open_source.eventually_mem ht] with v hv
    exact congrArg (fun u ↦ c.chart e (φ (-s) u)) ((a.chart e).left_inv hv.2).symm
  have hA : A b s = (A a s).comp (fderiv ℝ τ w) :=
    (h.congr_of_eventuallyEq heq).fderiv
  obtain ⟨_, hH, hV⟩ := transition b a w ht
  change fderiv ℝ τ w (b.H e w) = a.H e (τ w) at hH
  change fderiv ℝ τ w (0, 1) = (0, 1) at hV
  change ξ (A b s (0, 1)) = ξ (A a s (0, 1)) ∧
    ξ (A b s (b.H e w)) = ξ (A a s (a.H e (y a s)))
  rw [hA, ContinuousLinearMap.comp_apply, ContinuousLinearMap.comp_apply, hV, hH, he]
  exact ⟨rfl, rfl⟩

private theorem characteristic
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨g.toRiemannianMetric⟩
    let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let q : ℝ → UnitSphere g := fun t ↦ geodesicFlow g t z
    ∀ (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
      (c : AngularFrame o ∞) (d : ℝ → AngularFrame o ∞),
      z ∈ c.source → (∀ (t : ℝ), q t ∈ (d t).source) →
      ∀ (ξ : (B × ℝ) →L[ℝ] ℝ),
        let x := c.chart e z
        let y := fun (a : AngularFrame o ∞) t ↦ a.chart e (q t)
        let G := fun (a : AngularFrame o ∞) (s : ℝ) w ↦
          c.chart e (geodesicFlow g (-s) ((a.chart e).symm w))
        let A := fun a s ↦ fderiv ℝ (G a s) (y a s)
        let P := fun a s ↦ ξ.comp (A a s)
        let j := fun t ↦ P (d t) t (0, 1)
        let k := fun t ↦ P (d t) t ((d t).H e (y (d t) t))
        (∀ t, HasDerivAt j (-k t) t) → ξ ≠ 0 → ξ (c.X e x) = 0 →
          ∀ t, j t = 0 → deriv j t ≠ 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro e q o c d hc hd ξ x y G A P j k
  let φ := geodesicFlow g
  let F := fun (a : AngularFrame o ∞) (s : ℝ) w ↦ a.chart e (φ s ((c.chart e).symm w))
  obtain ⟨hGD, _, hab⟩ := chartCalculus g z o c hc
  have hq : Continuous q := φ.continuous continuous_id continuous_const
  obtain ⟨_, frame, _⟩ := _root_.GrassmannianYangyang.orientedFrameBrackets g o
  intro hj hξ hzero t hjt hdt
  apply hξ
  let a := d t
  have hcurve : HasDerivAt (fun s ↦ c.chart e (φ (-t + s) z)) (c.X e x) t := by
    have h := c.hasDerivAt_orbit_of_le e le_rfl (z := z) (t := -t + t)
      (by rw [neg_add_cancel, Flow.map_zero_apply]; exact hc)
    have hh := h.scomp t ((hasDerivAt_id' t).const_add (-t))
    simp only [neg_add_cancel, Flow.map_zero_apply, one_smul] at hh
    exact hh
  have hgen : A a t (a.X e (y a t)) = c.X e x := by
    have h := (hGD a t (hd t)).comp_hasDerivAt t
      (a.hasDerivAt_orbit_of_le e le_rfl (z := z) (t := t) (hd t))
    apply HasDerivAt.unique _ hcurve
    refine h.congr_of_eventuallyEq ?_
    filter_upwards [hq.continuousAt.eventually (a.open_source.eventually_mem (hd t))] with s hs
    change c.chart e (φ (-t + s) z) = c.chart e (φ (-t) ((a.chart e).symm (a.chart e (q s))))
    rw [(a.chart e).left_inv hs, φ.map_add]
  have hspan : Submodule.span ℝ ({a.X e (y a t), a.H e (y a t), (0, 1)} :
      Set (B × ℝ)) = ⊤ := (frame a (q t) (hd t)).2.2.1
  have hker : ⊤ ≤ LinearMap.ker (P a t).toLinearMap := by
    rw [← hspan, Submodule.span_le]
    rintro v (rfl | rfl | hv)
    · change ξ (A a t (a.X e (y a t))) = 0
      rwa [hgen]
    · exact neg_eq_zero.mp ((hj t).deriv.symm.trans hdt)
    · rw [Set.mem_singleton_iff.mp hv]
      exact hjt
  apply ContinuousLinearMap.ext
  intro v
  have h : ξ (A a t (fderiv ℝ (F a t) x v)) = 0 :=
    hker (show fderiv ℝ (F a t) x v ∈ (⊤ : Submodule ℝ (B × ℝ)) from Submodule.mem_top)
  have he : A a t (fderiv ℝ (F a t) x v) = v := DFunLike.congr_fun (hab a t (hd t)) v
  rw [he] at h
  exact h

/-- Covector pairing along the actual complete geodesic flow. The initial
covector is expressed in a chart at the starting direction. The target
charts may vary with time, and each local differentiation uses a fixed
chart at the time in question. -/
theorem covectorTransport
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨g.toRiemannianMetric⟩
    let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let orbit : ℝ → UnitSphere g := fun t ↦ geodesicFlow g t z
    ∀ (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
      (c : AngularFrame o ∞) (d : ℝ → AngularFrame o ∞),
      z ∈ c.source → (∀ (t : ℝ), orbit t ∈ (d t).source) →
      ∀ (ξ : (B × ℝ) →L[ℝ] ℝ),
        let pairing (a : AngularFrame o ∞) (t : ℝ) (v : B × ℝ) : ℝ :=
          ξ (fderiv ℝ (fun y ↦ c.chart e (geodesicFlow g (-t) ((a.chart e).symm y)))
            (a.chart e (orbit t)) v)
        let j : ℝ → ℝ := fun t ↦ pairing (d t) t (0, 1)
        (∀ (t : ℝ) (W : B × ℝ → B × ℝ),
          let a := d t
          let y := a.chart e (orbit t)
          ContDiffAt ℝ ∞ W y →
          HasDerivAt (fun s ↦ pairing a s (W (a.chart e (orbit s))))
            (pairing a t (lieBracket ℝ (a.X e) W y)) t) ∧
        (∀ (t : ℝ), HasDerivAt j
          (-pairing (d t) t ((d t).H e ((d t).chart e (orbit t)))) t) ∧
        ContDiff ℝ 2 j ∧
        (∀ (t : ℝ), deriv (deriv j) t =
          -gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj * j t) ∧
        (ξ ≠ 0 → ξ (c.X e (c.chart e z)) = 0 →
          ∀ (t : ℝ), j t = 0 → deriv j t ≠ 0) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  let φ := geodesicFlow g
  let q := fun t ↦ φ t z
  dsimp only
  intro o c d hc hd ξ
  let x := c.chart e z
  let y := fun (a : AngularFrame o ∞) t ↦ a.chart e (q t)
  let F := fun (a : AngularFrame o ∞) (s : ℝ) w ↦ a.chart e (φ s ((c.chart e).symm w))
  let G := fun (a : AngularFrame o ∞) (s : ℝ) w ↦ c.chart e (φ (-s) ((a.chart e).symm w))
  let A := fun a s ↦ fderiv ℝ (G a s) (y a s)
  let P := fun a s ↦ ξ.comp (A a s)
  let V : B × ℝ → B × ℝ := fun _ ↦ (0, 1)
  let j := fun t ↦ P (d t) t (0, 1)
  let k := fun t ↦ P (d t) t ((d t).H e (y (d t) t))
  obtain ⟨_, frame, _⟩ := _root_.GrassmannianYangyang.orientedFrameBrackets g o
  have hpair := fixedPairing g z o c d hc hd ξ
  have hover := overlapPairings g z o c d hc hd ξ
  obtain ⟨_, hsmooth, _⟩ := chartCalculus g z o c hc
  have hj (t : ℝ) : HasDerivAt j (-k t) t := by
    have hb : lieBracket ℝ V ((d t).X e) (y (d t) t) = (d t).H e (y (d t) t) :=
      (frame (d t) (q t) (hd t)).2.2.2.1
    have h := hpair t V (differentiableAt_const _)
    rw [lieBracket_swap, hb, map_neg] at h
    exact h.congr_of_eventuallyEq ((hover t).mono fun _ hs ↦ hs.1)
  refine ⟨fun t W hw ↦ hpair t W (hw.differentiableAt (by simp)), hj, ?_, ?_, ?_⟩
  · apply contDiff_iff_contDiffAt.mpr
    intro t
    have h := ξ.contDiff.contDiffAt.comp t
      ((hsmooth (d t) t (hd t)).clm_apply (contDiffAt_const (c := ((0, 1) : B × ℝ))))
    exact h.congr_of_eventuallyEq ((hover t).mono fun _ hs ↦ hs.1)
  · intro t
    let a := d t
    have hf := a.frame_equations_of_le e le_rfl ((a.chart e).map_source (hd t))
    have hH : DifferentiableAt ℝ (a.H e) (y a t) :=
      differentiableAt_rotateNormal (angleCoord e)
        (hasFDerivAt_liftField e hf.da hf.dp).differentiableAt
        (hasFDerivAt_liftField e hf.db hf.dq).differentiableAt
    have hb : lieBracket ℝ (a.X e) (a.H e) (y a t) =
        gaussianCurvature 𝓘(ℝ, B) (q t).val.proj • ((0, 1) : B × ℝ) :=
      (frame a (q t) (hd t)).2.2.2.2.1
    have h := hpair t (a.H e) hH
    rw [show d t = a from rfl, hb, map_smul, smul_eq_mul] at h
    have hk : HasDerivAt k (gaussianCurvature 𝓘(ℝ, B) (q t).val.proj * j t) t :=
      h.congr_of_eventuallyEq ((hover t).mono fun _ hs ↦ hs.2)
    change deriv (deriv j) t = -gaussianCurvature 𝓘(ℝ, B) (q t).val.proj * j t
    rw [show deriv j = fun s ↦ -k s from funext fun s ↦ (hj s).deriv, neg_mul]
    exact hk.neg.deriv
  · exact characteristic g z o c d hc hd ξ hj

end GrassmannianYangyang.Provider
