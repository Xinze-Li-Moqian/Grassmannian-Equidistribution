module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.ConformalFamily
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.ParallelNormal
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Geodesic
import Mathlib.Algebra.Order.ToIntervalMod
import TauCeti.Geometry.Manifold.ContMDiffMap.Extension
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Injective
import TauCeti.Geometry.Manifold.LocalDiffeomorph.MFDeriv
import TauCeti.Geometry.Manifold.PartitionOfUnity.Compact
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Conformal.Basic

/-! # Signed curvature controls along an isolated geodesic arc -/

@[expose] public noncomputable section

open MeasureTheory

open Bundle Filter Function Manifold Module Set TopologicalSpace
open TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "IP" => 𝓘(ℝ, ℝ × ℝ)
local notation "Tests" => C^∞⟮IB, M; IR, ℝ⟯

private theorem exists_normalFlow (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    let c := fun t : ℝ ↦ (g.flow t γ.point).val.proj
    ∃ F : ℝ × ℝ → M,
      ContMDiff IP IB ∞ F ∧
      (∀ s, F (s, 0) = c s) ∧
      (∀ s, ∃ z : g.Sphere, ∀ r, F (s, r) = (g.flow r z).val.proj) ∧
      (∀ s, let L := mfderiv IP IB F (s, 0)
        g.inner _ (L (1, 0)) (L (1, 0)) = 1 ∧
        g.inner _ (L (0, 1)) (L (0, 1)) = 1 ∧ g.inner _ (L (1, 0)) (L (0, 1)) = 0) ∧
      ∀ s, IsLocalDiffeomorphAt IP IB ∞ F (s, 0) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro c
  have hgeo : IsGeodesicCurveOnFrom IB c univ γ.point.val.proj γ.point.val.snd :=
    GrassmannianEquidistribution.UnitTangent.geodesic γ.point
  have hc : IsGeodesicCurve IB c := isGeodesicCurveOn_univ.mp hgeo.isGeodesicCurveOn
  have hv : ‖curveVelocity IB c 0‖ = 1 := by
    have hv := hgeo.3
    rw [curveVelocityWithin_univ] at hv
    exact (congrArg (fun w : TangentBundle IB M ↦ ‖w.snd‖) hv).trans γ.point.property
  obtain ⟨N, hN₀, hNs, hNo⟩ := GrassmannianEquidistribution.parallel_tangent_frame hc
    hv (Fact.out : finrank ℝ B = 2)
  let z (s : ℝ) : g.Sphere := ⟨⟨c s, N 1 s⟩, (hNo s).norm_eq_one 1⟩
  let F (p : ℝ × ℝ) : M := (g.flow p.2 (z p.1)).val.proj
  have hZ : ContMDiff IR (IB).tangent ∞ (fun s ↦ (z s).val) := fun s ↦ (hNs 1 s).1
  have hF : ContMDiff IP IB ∞ F := by
    have hl := GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow (I := IB) (M := M)
    have hpair : ContMDiff IP ((IR).prod (IB).tangent) ∞ (fun p : ℝ × ℝ ↦ (p.2, (z p.1).val)) :=
      (contMDiff_iff_contDiff.mpr contDiff_snd).prodMk
        (hZ.comp (contMDiff_iff_contDiff.mpr contDiff_fst))
    have hproj : ContMDiff (IB).tangent IB ∞ (fun w : TangentBundle IB M ↦ w.proj) :=
      contMDiff_proj (fun x : M ↦ TangentSpace IB x)
    exact hproj.comp (hl.comp hpair)
  have hzero (s : ℝ) : F (s, 0) = c s := by simp [F, z]
  have hfirst (s : ℝ) :
      mfderiv IP IB F (s, 0) (1, 0) = curveVelocity IB c s := by
    have hv := curveVelocity_eq_mfderiv_fst (f := fun a b ↦ F (a, b))
      (hF.mdifferentiable (by simp) (s, 0))
    symm
    rwa [show (fun a ↦ F (a, (0 : ℝ))) = c from funext hzero] at hv
  have hsecond (s : ℝ) :
      mfderiv IP IB F (s, 0) (0, 1) = N 1 s := by
    have hv := curveVelocity_eq_mfderiv_snd (f := fun a b ↦ F (a, b))
      (hF.mdifferentiable (by simp) (s, 0))
    have hn := (GrassmannianEquidistribution.UnitTangent.geodesic (z s)).3
    rw [curveVelocityWithin_univ] at hn
    exact hv.symm.trans (congrArg (fun w : TangentBundle IB M ↦ (show B from w.snd)) hn)
  have hb (s : ℝ) : let L := mfderiv IP IB F (s, 0)
      g.inner _ (L (1, 0)) (L (1, 0)) = 1 ∧
      g.inner _ (L (0, 1)) (L (0, 1)) = 1 ∧ g.inner _ (L (1, 0)) (L (0, 1)) = 0 := by
    intro L
    change g.inner _ (mfderiv IP IB F (s, 0) (1, 0)) _ = _ ∧ _
    simp only [L, hfirst, hsecond, ← hN₀]
    rw [hzero]
    have ho := orthonormal_iff_ite.mp (hNo s)
    exact ⟨by rw [← g.inner_eq]; simpa only [ite_true] using ho (0 : Fin 2) 0,
      by rw [← g.inner_eq]; simpa only [ite_true] using ho (1 : Fin 2) 1,
      by rw [← g.inner_eq]; simpa using ho (0 : Fin 2) 1⟩
  refine ⟨F, hF, hzero, fun s ↦ ⟨z s, fun _ ↦ rfl⟩, hb, fun s ↦ ?_⟩
  have hl : Function.Injective (mfderiv IP IB F (s, 0)) := by
    apply (injective_iff_map_eq_zero _).mpr
    intro p hp
    change ℝ × ℝ at p
    let L : (ℝ × ℝ) →L[ℝ] B := mfderiv IP IB F (s, 0)
    change L p = 0 at hp
    have hsplit : p.1 • ((1, 0) : ℝ × ℝ) + p.2 • ((0, 1) : ℝ × ℝ) = p := by
      ext <;> simp
    have hsum : p.1 • (show B from N 0 s) + p.2 • (show B from N 1 s) = 0 := by
      have he := congrArg L hsplit
      rwa [map_add, map_smul, map_smul, hp,
        show L (1, 0) = N 0 s from (hfirst s).trans (hN₀ s).symm,
        show L (0, 1) = N 1 s from hsecond s] at he
    have hu := (hNo s).linearIndependent
    have hcoeff := Fintype.linearIndependent_iff.mp hu (fun i : Fin 2 ↦ ![p.1, p.2] i)
      (by
        simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one]
        change (p.1 • (show B from N 0 s) + p.2 • (show B from N 1 s) : B) = 0
        exact hsum)
    exact Prod.ext (hcoeff 0) (hcoeff 1)
  apply isLocalDiffeomorphAt_of_injective_mfderiv hF.contMDiffOn isOpen_univ (mem_univ _)
    BoundarylessManifold.isInteriorPoint (by simp) hl
  simp [Module.finrank_prod, (Fact.out : finrank ℝ B = 2)]

private theorem supported_period_in_arc {χ : ℝ → ℝ} {T : ℝ} {I : Set ℝ}
    (hχT : T ∉ tsupport χ) (hsupp : tsupport χ ∩ Ico 0 T ⊆ I) :
    tsupport χ ∩ Icc 0 T ⊆ I := by
  rintro t ⟨ht, htT⟩
  refine hsupp ⟨ht, htT.1, htT.2.lt_of_ne ?_⟩
  rintro rfl
  exact hχT ht

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
private theorem exists_fermiBump {c : ℝ → M} {F : ℝ × ℝ → M}
    (hF : ContMDiff IP IB ∞ F) (hzero : ∀ s, F (s, 0) = c s)
    (hlocal : ∀ s, IsLocalDiffeomorphAt IP IB ∞ F (s, 0))
    {T : ℝ} (hT : 0 < T) (hseam : c T = c 0) {I : Set ℝ} (hI : IsOpen I)
    (hIT : I ⊆ Ioo 0 T) (hisol : ∀ s ∈ I, ∀ t ∈ Ico 0 T, c s = c t → s = t)
    {χ : ℝ → ℝ} (hχ : ContDiff ℝ ∞ χ) (hχT : T ∉ tsupport χ)
    (hsupp : tsupport χ ∩ Ico 0 T ⊆ I) :
    ∃ f : Tests, ∀ t ∈ Ico 0 T,
      (t ∉ tsupport χ → f =ᶠ[𝓝 (c t)] 0) ∧
      (t ∈ tsupport χ → ∀ᶠ p in 𝓝 (t, 0), f (F p) = -(p.2 ^ 2) * χ p.1 / 2) := by
  let S := tsupport χ ∩ Icc 0 T
  have hS : IsCompact S := isCompact_Icc.inter_left (isClosed_tsupport χ)
  have hSI : S ⊆ I := supported_period_in_arc hχT hsupp
  obtain ⟨V, hV, hSV, hVI⟩ := hS.exists_isOpen_closure_subset (hI.mem_nhdsSet.mpr hSI)
  have hK : IsCompact (closure V) :=
    isCompact_Icc.of_isClosed_subset isClosed_closure
      (hVI.trans (hIT.trans Ioo_subset_Icc_self))
  have hKzero : IsCompact (closure V ×ˢ ({0} : Set ℝ)) := hK.prod isCompact_singleton
  have hVK : V ⊆ closure V := subset_closure
  have hc : Continuous c := by
    rw [← show (F ∘ fun t : ℝ ↦ (t, (0 : ℝ))) = c from funext hzero]
    exact hF.continuous.comp (continuous_id.prodMk continuous_const)
  have hinj : InjOn F (closure V ×ˢ ({0} : Set ℝ)) := by
    rintro ⟨s, a⟩ ⟨hs, ha⟩ ⟨t, b⟩ ⟨ht, hb⟩ he
    change a = 0 at ha
    change b = 0 at hb
    subst a b
    exact congrArg (fun u : ℝ ↦ (u, (0 : ℝ)))
      (hisol s (hVI hs) t (Ioo_subset_Ico_self (hIT (hVI ht))) (by simpa only [hzero] using he))
  obtain ⟨U, hU, hKU, hUinj, hUloc⟩ := hinj.exists_isOpen_superset_isLocalDiffeomorphOn hKzero
    (I := IP) (J := IB) (n := ∞) (by
      rintro ⟨s, a⟩ ⟨_, ha⟩
      change a = 0 at ha
      subst a
      exact hlocal s)
  let e := hUloc.partialDiffeomorphOfInjOn hU hUinj
  let A := c '' (Icc 0 T \ V)
  have hA : IsClosed A :=
    ((isCompact_Icc.diff hV).image hc).isClosed
  have hne (s : ℝ) (hs : s ∈ S) : c s ∉ A := by
    rintro ⟨t, ⟨ht, htV⟩, hst⟩
    rcases ht.2.lt_or_eq with htT | rfl
    · exact htV ((hisol s (hSI hs) t ⟨ht.1, htT⟩ hst.symm) ▸ hSV hs)
    · have he := hisol s (hSI hs) 0 ⟨le_rfl, hT⟩ (hst.symm.trans hseam)
      exact (hIT (hSI hs)).1.ne' he
  have heF (p : ℝ × ℝ) : e p = F p := by
    simp [e]
  have heV (s : ℝ) (hs : s ∈ V) : (s, 0) ∈ e.source := by
    simpa [e] using hKU (show (s, 0) ∈ closure V ×ˢ ({0} : Set ℝ) from
      ⟨hVK hs, mem_singleton _⟩)
  have hsc : c '' S ⊆ e.target \ A := by
    rintro _ ⟨s, hs, rfl⟩
    exact ⟨by simpa only [heF, hzero] using e.map_source (heV s (hSV hs)), hne s hs⟩
  obtain ⟨σ, hσ, hσone, _, hσsupp, _⟩ := (hS.image hc).exists_contMDiff_one_nhds_tsupport_subset
    IB (IsOpen.sdiff e.open_target hA) hsc
  let φ (p : ℝ × ℝ) : ℝ := -(p.2 ^ 2) * χ p.1 / 2
  let inv : M → ℝ × ℝ := e.symm.toPartialEquiv
  let q : M → ℝ := φ ∘ inv
  have hφ : ContMDiff IP IR ∞ φ := contMDiff_iff_contDiff.mpr
    (((contDiff_snd.pow 2).neg.mul (hχ.comp contDiff_fst)).div_const 2)
  have hq : ContMDiffOn IB IR ∞ q e.target :=
    hφ.comp_contMDiffOn e.symm.contMDiffOn
  let f : Tests := ⟨fun x ↦ σ x • q x, hq.contMDiff_smul_of_tsupport_subset e.open_target
    hσ.contMDiffOn (hσsupp.trans sdiff_subset)⟩
  refine ⟨f, fun t ht ↦ ⟨fun htχ ↦ ?_, fun htχ ↦ ?_⟩⟩
  · by_cases htV : t ∈ V
    · have hqzero : q =ᶠ[𝓝 (c t)] 0 := by
        have hec : c t ∈ e.target := by
          simpa only [heF, hzero] using e.map_source (heV t htV)
        have hei : inv (c t) = (t, 0) := by
          have he : inv (e (t, 0)) = (t, 0) := e.left_inv (heV t htV)
          rwa [heF, hzero] at he
        have hproj : Tendsto (fun x ↦ (inv x).1) (𝓝 (c t)) (𝓝 t) := by
          have heA : ContinuousAt inv (c t) :=
            (e.symm.contMDiffOn.contMDiffAt (e.open_target.mem_nhds hec)).continuousAt
          have h := (continuous_fst.tendsto (inv (c t))).comp heA.tendsto
          change Tendsto (Prod.fst ∘ inv) (𝓝 (c t)) (𝓝 t)
          simpa only [hei] using h
        filter_upwards [hproj.eventually (notMem_tsupport_iff_eventuallyEq.mp htχ)] with x hx
        dsimp only [q, Function.comp_apply, φ]
        rw [show χ (inv x).1 = 0 from hx, mul_zero, zero_div, Pi.zero_apply]
      filter_upwards [hqzero] with x hx
      change σ x • q x = 0
      rw [hx, Pi.zero_apply, smul_zero]
    · have hz : σ =ᶠ[𝓝 (c t)] 0 := notMem_tsupport_iff_eventuallyEq.mp fun hz ↦
        (hσsupp hz).2 ⟨t, ⟨Ico_subset_Icc_self ht, htV⟩, rfl⟩
      filter_upwards [hz] with x hx
      change σ x • q x = 0
      rw [hx, Pi.zero_apply, zero_smul]
  · have htS : t ∈ S := ⟨htχ, Ico_subset_Icc_self ht⟩
    have hσt : ∀ᶠ x in 𝓝 (c t), σ x = 1 :=
      (nhds_le_nhdsSet (mem_image_of_mem c htS)) hσone
    have hσF : ∀ᶠ p in 𝓝 (t, 0), σ (F p) = 1 :=
      hF.continuous.tendsto (t, 0) (hzero t ▸ hσt)
    filter_upwards [hσF, e.open_source.mem_nhds (heV t (hSV htS))] with p hpσ hp
    change σ (F p) • φ (inv (F p)) = φ p
    rw [hpσ, one_smul, ← heF p]
    exact congrArg φ (show inv (e p) = p from e.left_inv hp)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [FiniteDimensional ℝ B]
  [IsManifold IB ∞ M] in
private theorem normal_inverse_derivative {F : ℝ × ℝ → M} {t : ℝ}
    (hloc : IsLocalDiffeomorphAt IP IB ∞ F (t, 0)) (p : TangentSpace IP (t, 0)) :
    let x := F (t, 0)
    let inv : M → ℝ × ℝ := hloc.localInverse.toPartialEquiv
    mvfderiv IB (Prod.snd ∘ inv) x (mfderiv IP IB F (t, 0) p) = p.2 := by
  intro x inv
  have hi := hloc.localInverse.contMDiffOn.contMDiffAt
    (hloc.localInverse.open_source.mem_nhds hloc.localInverse_mem_source)
  have hsnd : HasMFDerivAt IP IR (Prod.snd : ℝ × ℝ → ℝ) (inv x)
      (ContinuousLinearMap.snd ℝ ℝ ℝ) :=
    (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.hasMFDerivAt
  have he : mfderiv IB IP inv x (mfderiv IP IB F (t, 0) p) = p :=
    hloc.mfderiv_localInverse_apply_mfderiv_apply (by simp) hloc.localInverse_mem_target p
  rw [mvfderiv_apply_eq_mfderiv_apply,
    mfderiv_comp x hsnd.mdifferentiableAt (hi.mdifferentiableAt (by simp)),
    ContinuousLinearMap.comp_apply, he, hsnd.mfderiv]
  rfl

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
private theorem bump_jet (g : SmoothMetric B M) {f : Tests} {χ : ℝ → ℝ}
    (hχ : ContDiff ℝ ∞ χ) {F : ℝ × ℝ → M} {t : ℝ}
    (hloc : IsLocalDiffeomorphAt IP IB ∞ F (t, 0))
    (hgerm : ∀ᶠ p in 𝓝 (t, 0), f (F p) = -(p.2 ^ 2) * χ p.1 / 2)
    (hunit : let L := mfderiv IP IB F (t, 0)
      g.inner _ (L (0, 1)) (L (0, 1)) = 1)
    (horth : let L := mfderiv IP IB F (t, 0)
      g.inner _ (L (1, 0)) (L (0, 1)) = 0) :
    let x := F (t, 0)
    letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
    f x = 0 ∧ mfderiv IB IR f x = 0 ∧ laplaceBeltrami IB f x = -χ t := by
  intro x
  let : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
  let e := hloc.localInverse
  let inv : M → ℝ × ℝ := e.toPartialEquiv
  let r : M → ℝ := fun y ↦ (inv y).2
  let a : M → ℝ := fun y ↦ -χ (inv y).1 / 2
  let Q : M → ℝ := r * r
  have hx : x ∈ e.source := hloc.localInverse_mem_source
  have hix : inv x = (t, 0) := hloc.localInverse_left_inv hloc.localInverse_mem_target
  have hi : ContMDiffAt IB IP ∞ inv x := e.contMDiffOn.contMDiffAt (e.open_source.mem_nhds hx)
  have hr : ContMDiffAt IB IR ∞ r x :=
    (contMDiff_iff_contDiff.mpr contDiff_snd).contMDiffAt.comp x hi
  have ha : ContMDiffAt IB IR ∞ a x :=
    ((contMDiff_iff_contDiff.mpr hχ).contMDiffAt.comp x
      ((contMDiff_iff_contDiff.mpr contDiff_fst).contMDiffAt.comp x hi)).neg.div_const 2
  have hQ : ContMDiffAt IB IR ∞ Q x := hr.mul hr
  have hrx : r x = 0 := congrArg Prod.snd hix
  have hax : a x = -χ t / 2 := congrArg (fun p ↦ -χ p.1 / 2) hix
  have hQx : Q x = 0 := by simp [Q, hrx]
  have hfg : f =ᶠ[𝓝 x] a * Q := by
    have hg := hi.continuousAt.tendsto (hix ▸ hgerm)
    filter_upwards [hg, e.open_source.mem_nhds hx] with y hy hy'
    have he : F (inv y) = y := hloc.localInverse_right_inv hy'
    change f (F (inv y)) = -((inv y).2 ^ 2) * χ (inv y).1 / 2 at hy
    rw [he] at hy
    change f y = a y * Q y
    rw [hy]
    dsimp [a, Q, r]
    ring
  have hQr : HasMFDerivAt IB IR Q x 0 := by
    have hdr := (hr.mdifferentiableAt (by simp)).hasMFDerivAt
    have hd := hdr.mul hdr
    refine hd.congr_mfderiv ?_
    ext v
    change r x * (show ℝ from mfderiv IB IR r x v) +
      r x * (show ℝ from mfderiv IB IR r x v) = (0 : ℝ)
    rw [hrx, zero_mul, add_zero]
  have hfd : mfderiv IB IR f x = 0 := by
    have hd : mfderiv IB IR (a * Q) x = 0 := by
      have hd := ((ha.mdifferentiableAt (by simp)).hasMFDerivAt.mul hQr).mfderiv
      rw [hd]
      ext v
      change a x * (0 : ℝ) + Q x * (show ℝ from mfderiv IB IR a x v) = 0
      rw [hQx, mul_zero, zero_mul, add_zero]
    rw [hfg.mfderiv_eq, hd, ContinuousLinearMap.comp_zero]
  let L := mfderiv IP IB F (t, 0)
  have hL : Function.Surjective L :=
    (hloc.mfderivToContinuousLinearEquiv (by simp)).surjective
  have hgrad : mgradient IB r x = L (0, 1) := by
    symm
    refine eq_mgradient_iff.mpr ?_
    rintro v
    obtain ⟨p, rfl⟩ := hL v
    have hderiv : mvfderiv IB r x (L p) = p.2 := normal_inverse_derivative hloc p
    rw [hderiv, g.inner_eq]
    change ℝ × ℝ at p
    have hs : p.1 • ((1, 0) : ℝ × ℝ) + p.2 • ((0, 1) : ℝ × ℝ) = p := by
      ext <;> simp
    let L₀ : (ℝ × ℝ) →L[ℝ] B := L
    have he : L₀ p = p.1 • L₀ (1, 0) + p.2 • L₀ (0, 1) := by
      rw [← map_smul, ← map_smul, ← map_add, hs]
    have he' : L p = p.1 • L (1, 0) + p.2 • L (0, 1) := he
    rw [he', ← g.inner_eq, inner_add_right, inner_smul_right, inner_smul_right,
      show inner ℝ (L (0, 1)) (L (1, 0)) = 0 by rw [real_inner_comm, g.inner_eq]; exact horth,
      show inner ℝ (L (0, 1)) (L (0, 1)) = 1 by rw [g.inner_eq]; exact hunit]
    ring
  have hQr₀ : mgradient IB Q x = 0 := by
    rw [mgradient_eq_zero_iff]
    ext v
    rw [mvfderiv_apply_eq_mfderiv_apply, hQr.mfderiv]
    rfl
  have hQΔ : laplaceBeltrami IB Q x = 2 := by
    rw [show Q = r * r from rfl, laplaceBeltrami_mul_of_contMDiffAt IB
      (hr.of_le (by simp)) (hr.of_le (by simp)), hrx, hgrad, g.inner_eq, hunit]
    ring
  refine ⟨by simpa [hQx] using hfg.self_of_nhds, hfd, ?_⟩
  rw [laplaceBeltrami_congr_of_eventuallyEq IB (f.contMDiff.contMDiffAt.of_le (by simp)) hfg,
    laplaceBeltrami_mul_of_contMDiffAt IB (ha.of_le (by simp)) (hQ.of_le (by simp)), hQx,
    hQr₀, inner_zero_right, hQΔ, hax]
  ring

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [FiniteDimensional ℝ B] in
private theorem conformal_chart_jet (g : SmoothMetric B M) (u : Tests) (x : M)
    (hzero : u x = 0) (hcrit : mfderiv IB IR u x = 0) :
    let G := fun k : SmoothMetric B M ↦ k.toNondegenerateMetric.chartMetric x
    G (g.conformal u) (chartAt B x x) = G g (chartAt B x x) ∧
    fderiv ℝ (G (g.conformal u)) (chartAt B x x) = fderiv ℝ (G g) (chartAt B x x) := by
  intro G
  let e := extChartAt IB x
  let y := e x
  let v := (u : M → ℝ) ∘ e.symm
  let E : B → ℝ := fun z ↦ Real.exp (2 * v z)
  have hx : x ∈ e.source := mem_extChartAt_source x
  have hy : y ∈ e.target := e.map_source hx
  have hev : G (g.conformal u) =ᶠ[𝓝 y] fun z ↦ E z • G g z := by
    filter_upwards [(isOpen_extChartAt_target x).mem_nhds hy] with z hz
    ext w q
    simp only [G, smul_apply, smul_eq_mul, ContMDiffNondegenerateMetric.chartMetric_apply _ hz,
      ContMDiffRiemannianMetric.toNondegenerateMetric_apply]
    exact g.conformal_inner u _ _ _
  have hv : v y = 0 := by
    change u (e.symm (e x)) = 0
    rwa [e.left_inv hx]
  have hE : E y = 1 := by simp [E, hv]
  have hvc : ContDiffAt ℝ ∞ v y :=
    u.contMDiff.contMDiffAt.contDiffAt_comp_extChartAt_symm
  have hdz : fderiv ℝ v y = 0 :=
    (mfderiv_eq_zero_iff_fderiv_comp_extChartAt_symm_eq_zero hx
      (hvc.differentiableAt (by simp))).mp hcrit
  have hDE : HasFDerivAt E (0 : B →L[ℝ] ℝ) y := by
    have hd : HasFDerivAt v (0 : B →L[ℝ] ℝ) y := hdz ▸ (hvc.differentiableAt (by simp)).hasFDerivAt
    simpa [E] using (hd.const_mul (2 : ℝ)).exp
  have hG : DifferentiableAt ℝ (G g) y :=
    (g.toNondegenerateMetric.contDiffAt_chartMetric hx (by simp)).differentiableAt (by simp)
  let : NormedAddCommGroup (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let : IsBoundedSMul ℝ (B →L[ℝ] B →L[ℝ] ℝ) := NormedSpace.toIsBoundedSMul
  have hdf := fderiv_fun_smul (F := B →L[ℝ] B →L[ℝ] ℝ) hDE.differentiableAt hG
  rw [hE, hDE.fderiv, one_smul, ContinuousLinearMap.zero_smulRight, add_zero] at hdf
  have hy' : y = chartAt B x x := extChartAt_model_apply_eq_chartAt_apply x
  rw [← hy']
  exact ⟨by simpa only [hE, one_smul] using hev.self_of_nhds,
    hev.fderiv_eq.trans hdf⟩

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [FiniteDimensional ℝ B]
  [IsManifold IB ∞ M] in
private theorem sum_bump_derivative {m : ℕ} (f : Fin m → Tests)
    (ε : Fin m → ℝ) (x : M) (hf : ∀ i, mfderiv IB IR (f i) x = 0) :
    mfderiv IB IR (∑ i, ε i • f i : Tests) x = 0 := by
  classical
  have hs (s : Finset (Fin m)) : HasMFDerivAt IB IR (∑ i ∈ s, ε i • f i : Tests) x 0 := by
    induction s using Finset.induction_on with
    | empty =>
      rw [Finset.sum_empty]
      exact hasMFDerivAt_const (0 : ℝ) x
    | @insert i s hi ih =>
      have hdi : HasMFDerivAt IB IR (f i) x 0 :=
        hf i ▸ ((f i).contMDiff.mdifferentiable (by simp) x).hasMFDerivAt
      have hdi' : HasMFDerivAt IB IR (ε i • f i : Tests) x 0 := by
        have hd := hdi.const_smul (ε i)
        refine hd.congr_mfderiv ?_
        ext v
        change ε i * (0 : ℝ) = 0
        exact mul_zero _
      rw [Finset.sum_insert hi]
      have hd := hdi'.add ih
      refine hd.congr_mfderiv ?_
      ext v
      change (0 : ℝ) + 0 = 0
      exact zero_add 0
  exact (hs Finset.univ).mfderiv

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
private theorem notMem_tsupport_period {χ : ℝ → ℝ} {T : ℝ}
    (hχ : Periodic χ T) (hχ₀ : 0 ∉ tsupport χ) : T ∉ tsupport χ := by
  rw [notMem_tsupport_iff_eventuallyEq] at hχ₀ ⊢
  have hsub : Tendsto (fun t : ℝ ↦ t - T) (𝓝 T) (𝓝 0) := by
    have hc : Continuous (fun t : ℝ ↦ t - T) := continuous_id.sub continuous_const
    simpa only [sub_self] using hc.tendsto T
  filter_upwards [hsub.eventually hχ₀] with t ht
  have he := hχ (t - T)
  rw [sub_add_cancel] at he
  exact he.trans ht

omit [Fact (finrank ℝ B = 2)] in
private theorem shifted_fermi_germ (g : SmoothMetric B M) {c : ℝ → M} {F : ℝ × ℝ → M}
    {χ : ℝ → ℝ} {T : ℝ} (hcT : Periodic c T) (hχT : Periodic χ T)
    (hF : ContMDiff IP IB ∞ F) (hzero : ∀ s, F (s, 0) = c s)
    (hnormal : ∀ s, ∃ z : g.Sphere, ∀ r, F (s, r) = (g.flow r z).val.proj)
    (hframe : ∀ s, let L := mfderiv IP IB F (s, 0)
      g.inner _ (L (0, 1)) (L (0, 1)) = 1 ∧ g.inner _ (L (1, 0)) (L (0, 1)) = 0)
    {f : Tests} {t : ℝ} (n : ℤ)
    (hcut : ∀ᶠ p in 𝓝 (t - n • T, 0), f (F p) = -(p.2 ^ 2) * χ p.1 / 2) :
    ∃ F' : ℝ × ℝ → M, (∀ᶠ p in 𝓝 (t, 0), ContMDiffAt IP IB ∞ F' p) ∧
      (∀ᶠ s in 𝓝 t, F' (s, 0) = c s ∧ ∃ z : g.Sphere,
        ∀ᶠ r in 𝓝 (0 : ℝ), F' (s, r) = (g.flow r z).val.proj) ∧
      (∀ᶠ p in 𝓝 (t, 0), f (F' p) = -(p.2 ^ 2) * χ p.1 / 2) ∧
      ∀ᶠ s in 𝓝 t, let L := mfderiv IP IB F' (s, 0)
        g.inner _ (L (0, 1)) (L (0, 1)) = 1 ∧ g.inner _ (L (1, 0)) (L (0, 1)) = 0 := by
  let shift : ℝ × ℝ → ℝ × ℝ := fun p ↦ p - (n • T, 0)
  have hs : ∀ (a b : ℝ), shift (a, b) = (a - n • T, b) := fun a b ↦ by simp [shift]
  have hsmooth : ContMDiff IP IP ∞ shift :=
    contMDiff_iff_contDiff.mpr (contDiff_id.sub contDiff_const)
  have hderiv (p : ℝ × ℝ) : mfderiv IP IP shift p = ContinuousLinearMap.id ℝ (ℝ × ℝ) := by
    have hd : HasFDerivAt shift (ContinuousLinearMap.id ℝ (ℝ × ℝ)) p :=
      (hasFDerivAt_id p).sub_const (n • T, (0 : ℝ))
    exact hd.hasMFDerivAt.mfderiv
  refine ⟨F ∘ shift, Filter.Eventually.of_forall (hF.comp hsmooth), ?_, ?_, ?_⟩
  · apply Filter.Eventually.of_forall
    intro s
    obtain ⟨z, hz⟩ := hnormal (s - n • T)
    exact ⟨by simp only [Function.comp_apply, hs, hzero, hcT.sub_zsmul_eq n],
      ⟨z, Filter.Eventually.of_forall fun r ↦ by simpa only [Function.comp_apply, hs] using hz r⟩⟩
  · have h := hsmooth.continuous.tendsto (t, 0)
    rw [hs] at h
    filter_upwards [h.eventually hcut] with p hp
    change f (F (shift p)) = -((shift p).2 ^ 2) * χ (shift p).1 / 2 at hp
    rcases p with ⟨a, b⟩
    simpa only [Function.comp_apply, hs, hχT.sub_zsmul_eq n] using hp
  · apply Filter.Eventually.of_forall
    intro s
    have hd : mfderiv IP IB (F ∘ shift) (s, 0) = mfderiv IP IB F (shift (s, 0)) := by
      rw [mfderiv_comp (s, 0) (hF.mdifferentiable (by simp) _)
        (hsmooth.mdifferentiable (by simp) _)]
      ext v
      rw [ContinuousLinearMap.comp_apply, hderiv]
      rfl
    dsimp only
    rw [hd]
    change
      (let L := mfderiv IP IB F (shift (s, 0))
       g.inner (F (shift (s, 0))) (L (0, 1)) (L (0, 1)) = 1 ∧
       g.inner (F (shift (s, 0))) (L (1, 0)) (L (0, 1)) = 0)
    rw [hs]
    exact hframe (s - n • T)

omit [CompactSpace M] in
private theorem conformal_family_jet (g : SmoothMetric B M)
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    {m : ℕ} [NeZero m] (f : Fin m → Tests) (ε : Fin m → ℝ) (x : M) (K : Fin m → ℝ)
    (hb : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ∀ i, f i x = 0 ∧ mfderiv IB IR (f i) x = 0 ∧ laplaceBeltrami IB (f i) x = -K i) :
    let u := ∑ i, ε i • f i
    let h := conformalFamily g f ε
    let G := fun k : SmoothMetric B M ↦ k.toNondegenerateMetric.chartMetric x
    u x = 0 ∧ mfderiv IB IR u x = 0 ∧
      G h (chartAt B x x) = G g (chartAt B x x) ∧
      fderiv ℝ (G h) (chartAt B x x) = fderiv ℝ (G g) (chartAt B x x) ∧
      h.scalarCurvature x / 2 = g.scalarCurvature x / 2 + ∑ i, ε i * K i := by
  let : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
  intro u h G
  have hu : u x = 0 := by simp [u, fun i ↦ (hb i).1]
  have hud := sum_bump_derivative f ε x (fun i ↦ (hb i).2.1)
  have hc := conformal_chart_jet g u x hu hud
  let Δ : Tests →ₗ[ℝ] ℝ :=
    { toFun := fun f ↦ laplaceBeltrami IB f x
      map_add' := fun f k ↦ laplaceBeltrami_add IB
        (f.contMDiff.of_le (by simp)) (k.contMDiff.of_le (by simp)) x
      map_smul' := fun c f ↦ laplaceBeltrami_smul IB c (f.contMDiff.of_le (by simp)) x }
  have huΔ : laplaceBeltrami IB u x = -(∑ i, ε i * K i) := by
    change Δ (∑ i, ε i • f i) = _
    rw [map_sum, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [map_smul]
    change ε i * laplaceBeltrami IB (f i) x = _
    rw [(hb i).2.2, mul_neg]
  refine ⟨hu, hud, hc.1, hc.2, ?_⟩
  have hs : h.scalarCurvature x = (Real.exp (2 * u x))⁻¹ *
      (g.scalarCurvature x - 2 * laplaceBeltrami IB u x) := by
    exact g.scalarCurvature_rescale_of_finrank_eq_two (Fact.out : finrank ℝ B = 2)
      (Real.contDiff_exp.comp_contMDiff (contMDiff_const.mul u.contMDiff))
      (fun _ ↦ Real.exp_pos _) (φ := u) (fun _ ↦ rfl) x
  rw [hs, hu, huΔ]
  simp only [mul_zero, Real.exp_zero, inv_one, one_mul]
  ring

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- Signed conformal controls on an isolated arclength arc, chosen before
the coefficients. The normal coordinate follows a unit normal geodesic. -/
theorem fermiControls (g : SmoothMetric B M) (γ : MarkedOrbit g) {m : ℕ} [NeZero m]
    (I : Set ℝ) (hi : IsOpen I) (hi' : I ⊆ Ioo 0 γ.period)
    (χ : Fin m → ℝ → ℝ)
    (hb : ∀ i : Fin m, Function.Periodic (χ i) γ.period ∧ ContDiff ℝ ∞ (χ i) ∧
      (∀ t : ℝ, 0 ≤ χ i t) ∧ tsupport (χ i) ∩ Ico 0 γ.period ⊆ I) :
    let c := fun t : ℝ ↦ (g.flow t γ.point).val.proj
    (∀ s ∈ I, ∀ t ∈ Ico 0 γ.period, c s = c t → s = t) →
    ∃ f : Fin m → Tests,
      (∀ (i : Fin m) (t : ℝ), (χ i t = 0 ∧ ∀ᶠ x in 𝓝 (c t), f i x = 0) ∨
        ∃ F : ℝ × ℝ → M, (∀ᶠ p in 𝓝 (t, 0), ContMDiffAt 𝓘(ℝ, ℝ × ℝ) IB ∞ F p) ∧
          (∀ᶠ s in 𝓝 t, F (s, 0) = c s ∧ ∃ z : g.Sphere,
            (∀ᶠ r in 𝓝 (0 : ℝ), F (s, r) = (g.flow r z).val.proj)) ∧
          (∀ᶠ p in 𝓝 (t, 0), f i (F p) = -(p.2 ^ 2) * χ i p.1 / 2) ∧
          ∀ᶠ s in 𝓝 t, let L := mfderiv 𝓘(ℝ, ℝ × ℝ) IB F (s, 0);
          g.inner _ (L (0, 1)) (L (0, 1)) = 1 ∧ g.inner _ (L (1, 0)) (L (0, 1)) = 0) ∧
      ∀ (ε : Fin m → ℝ) (t : ℝ),
        let x := c t
        let u := ∑ i, ε i • f i
        let h := conformalFamily g f ε
        let G := fun k : SmoothMetric B M ↦ k.toNondegenerateMetric.chartMetric x
        u x = 0 ∧ mfderiv IB 𝓘(ℝ) u x = 0 ∧
        G h (chartAt B x x) = G g (chartAt B x x) ∧
        fderiv ℝ (G h) (chartAt B x x) = fderiv ℝ (G g) (chartAt B x x) ∧
        h.scalarCurvature x / 2 = g.scalarCurvature x / 2 + ∑ i, ε i * χ i t := by
  classical
  intro c hisol
  have hcT : Periodic c γ.period := by
    intro t
    change (g.flow (t + γ.period) γ.point).val.proj = (g.flow t γ.point).val.proj
    rw [g.flow.map_add, γ.apply_period]
  have hχ₀ (i : Fin m) : 0 ∉ tsupport (χ i) := fun h ↦
    (hi' ((hb i).2.2.2 ⟨h, le_rfl, γ.period_pos⟩)).1.false
  obtain ⟨F, hF, hzero, hnormal, hframe, hlocal⟩ := exists_normalFlow g γ
  choose f hf using fun i ↦ exists_fermiBump hF hzero hlocal γ.period_pos
    (by simpa only [zero_add] using hcT 0) hi hi' hisol (hb i).2.1
    (notMem_tsupport_period (hb i).1 (hχ₀ i)) (hb i).2.2.2
  refine ⟨f, ?_, ?_⟩
  · intro i t
    let n := toIcoDiv γ.period_pos 0 t
    let s := t - n • γ.period
    have hs : s ∈ Ico 0 γ.period := toIcoMod_mem_Ico' γ.period_pos t
    by_cases hχ : s ∈ tsupport (χ i)
    · exact Or.inr (shifted_fermi_germ g hcT (hb i).1 hF hzero hnormal
        (fun a ↦ (hframe a).2) n ((hf i s hs).2 hχ))
    · exact Or.inl ⟨((hb i).1.sub_zsmul_eq n).symm.trans (image_eq_zero_of_notMem_tsupport hχ),
        hcT.sub_zsmul_eq n ▸ (hf i s hs).1 hχ⟩
  · intro ε t
    let : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
    apply conformal_family_jet g f ε (c t) (fun i ↦ χ i t)
    intro i
    let n := toIcoDiv γ.period_pos 0 t
    let s := t - n • γ.period
    have hs : s ∈ Ico 0 γ.period := toIcoMod_mem_Ico' γ.period_pos t
    have hct : c s = c t := hcT.sub_zsmul_eq n
    have hχt : χ i s = χ i t := (hb i).1.sub_zsmul_eq n
    rw [← hct, ← hχt]
    by_cases hχ : s ∈ tsupport (χ i)
    · have he : F (s, 0) = c s := hzero s
      rw [← he]
      exact bump_jet g (hb i).2.1 (hlocal s) ((hf i s hs).2 hχ)
        (hframe s).2.1 (hframe s).2.2
    · have hz := (hf i s hs).1 hχ
      refine ⟨hz.self_of_nhds, ?_, ?_⟩
      · have hz' : (f i : M → ℝ) =ᶠ[𝓝 (c s)] fun _ ↦ (0 : ℝ) := hz
        rw [hz'.mfderiv_eq, mfderiv_const, ContinuousLinearMap.comp_zero]
      · rw [laplaceBeltrami_congr_of_eventuallyEq IB
          ((f i).contMDiff.contMDiffAt.of_le (by simp)) hz,
          laplaceBeltrami_zero, image_eq_zero_of_notMem_tsupport hχ, neg_zero]

end GrassmannianYangyang.Provider
