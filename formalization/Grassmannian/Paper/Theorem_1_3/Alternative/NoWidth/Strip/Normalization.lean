module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Levels
public import TauCeti.Geometry.Manifold.VectorField.Regularity

@[expose] public noncomputable section
open Bundle Filter MeasureTheory Module Set TopologicalSpace TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth
open Grassmannian.Surfaces.Dynamics

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  {g : SmoothMetric B M}

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "P" => Plane

/-! Choose disk coordinates (s,c) with first integral c and pullback s dc. -/

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem SmoothAt.form {σ : P → g.Sphere} {x : P} (h : SmoothAt g σ x) (w : P) :
    ContDiffAt ℝ ∞ (fun z => contactOneForm g σ z w) x := by
  let _ : RiemannianBundle (fun y : M => TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
  let b := fun z : P => (σ z).val.proj
  have hb : ContMDiffAt 𝓘(ℝ,P) IB ∞ b x := (Bundle.contMDiffAt_proj _).comp x h
  let V := fun z : P => (TotalSpace.mk' P z w : TangentBundle 𝓘(ℝ,P) P)
  have hv : ContMDiffAt 𝓘(ℝ,P) (𝓘(ℝ,P)).tangent ∞ V x := by
    exact contMDiffAt_tangentBundle_mk_modelSpace contMDiffAt_id contMDiffAt_const
  have hT : ContMDiffAt (𝓘(ℝ,P)).tangent (IB).tangent ∞
      (tangentMap 𝓘(ℝ,P) IB b) (V x) :=
    hb.contMDiffAt_tangentMap (m := ∞) (by simp)
  apply contMDiffAt_iff_contDiffAt.mp
  exact ContMDiffAt.inner_bundle (E := fun y : M => TangentSpace IB y) (b := b)
    (v := fun y => (σ y).val.snd) (w := fun y => mfderiv 𝓘(ℝ,P) IB b y w)
    h (hT.comp x hv)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
/-- Two coordinate evaluations recover all values of the pulled-back form. -/
theorem contact_decompose (σ : P → g.Sphere) (x w : P) :
    contactOneForm g σ x w =
      w.1 * contactOneForm g σ x (1,0) + w.2 * contactOneForm g σ x (0,1) := by
  let _ : RiemannianBundle (fun y : M => TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
  have hw : w = w.1 • ((1,0):P) + w.2 • ((0,1):P) := by ext <;> simp
  let L : P →L[ℝ] TangentSpace IB (σ x).val.proj :=
    mfderiv 𝓘(ℝ,P) IB (fun y => (σ y).val.proj) x
  change inner ℝ (σ x).val.snd (L w) = _
  conv_lhs => rw [hw]
  rw [map_add, map_smul, map_smul, inner_add_right, inner_smul_right, inner_smul_right]
  rfl

theorem Disk.form_smooth (d : Disk g) (w : P) :
    ∀ᶠ z in 𝓝 0, ContDiffAt ℝ ∞ (fun x => contactOneForm g d.σ x w) z :=
  d.sl.mono fun _ h => h.form w

def Disk.gauge (d : Disk g) {K : P → ℝ} (h0 : K 0 = 0)
    (hs : ∀ᶠ z in 𝓝 0, ContDiffAt ℝ ∞ K z) : Disk g :=
  d.change fixed (a := fun z => -K z) (by simp [h0]) (hs.mono fun _ h => h.neg)

theorem Disk.gauge_form (d : Disk g) {K : P → ℝ} (h0 : K 0 = 0)
    (hs : ∀ᶠ z in 𝓝 0, ContDiffAt ℝ ∞ K z) :
    ∀ᶠ z in 𝓝 (0:P), ∀ w,
      contactOneForm g (d.gauge h0 hs).σ z w =
        -fderiv ℝ K z w + contactOneForm g d.σ z w := by
  filter_upwards [hs, d.sl] with z hk hd
  intro w
  have hp := contactOneForm_pullback g d.σ (d.gauge h0 hs).σ id (-K) z
    (ContMDiffAt.of_le hd (by norm_num)) contDiffAt_id (hk.neg.of_le (by norm_num))
    (.of_forall fun _ => rfl) w
  rw [fderiv_neg, fderiv_id] at hp
  exact hp

/-- Horizontalize the section along level curves by a point-dependent time shift. -/
theorem Disk.horizontal (d : Disk g) (hv : Valid d Prod.snd) :
    ∃ d' : Disk g, d'.σ 0 = d.σ 0 ∧ Valid d' Prod.snd ∧
      (∀ᶠ z in 𝓝 (0:P), contactOneForm g d'.σ z (1,0) = 0) ∧
      contactOneForm g d'.σ 0 (0,1) = 0 := by
  obtain ⟨K, h0, hs, hA, hB⟩ := gauge_exists (d.form_smooth (1,0))
    (contactOneForm g d.σ 0 (0,1))
  let a := fun z => -K z
  have hz : a 0 = 0 := by simp [a,h0]
  have hd : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ a z := hs.mono fun _ h => h.neg
  refine ⟨d.gauge h0 hs, d.change_zero fixed hz hd,
    hv.change fixed hz hd (.of_forall fun _ => rfl), ?_, ?_⟩
  · filter_upwards [hA, d.gauge_form h0 hs] with x hx h
    rw [h,hx,neg_add_cancel]
  · rw [(d.gauge_form h0 hs).self_of_nhds, hB, neg_add_cancel]

/-- A disk with a regular invariant coordinate and normalized contact form. -/
structure Normal (d : Disk g) : Prop extends Valid d Prod.snd where
  form : ∀ᶠ z in 𝓝 (0:P), ∀ w : P, contactOneForm g d.σ z w = z.1 * w.2

theorem second_deriv {b : P → P} {z : P}
    (hb : ContDiffAt ℝ ∞ b z) (he : ∀ᶠ x in 𝓝 z, (b x).2 = x.2) (w : P) :
    (fderiv ℝ b z w).2 = w.2 := by
  have h₁ := hasFDerivAt_snd.comp z (hb.differentiableAt (by simp)).hasFDerivAt
  have he' : Prod.snd =ᶠ[𝓝 z] Prod.snd ∘ b := (show Prod.snd ∘ b =ᶠ[𝓝 z] Prod.snd from he).symm
  have hh := (h₁.congr_of_eventuallyEq he').unique hasFDerivAt_snd
  exact congrArg (fun L : P →L[ℝ] ℝ => L w) hh

/-- On a horizontalized disk the second contact coefficient is a coordinate,
because its first derivative in the horizontal direction is the area density. -/
theorem Disk.normalize [Fact (finrank ℝ B = 2)] (d : Disk g)
    (hv : Valid d Prod.snd) :
    ∃ e : Disk g, e.σ 0 = d.σ 0 ∧ Normal e := by
  obtain ⟨D, hD, hV, ha, hb⟩ := d.horizontal hv
  let b := fun x => contactOneForm g D.σ x (0,1)
  have hA : (fun t => contactOneForm g D.σ (0,t) (1,0)) =ᶠ[𝓝 (0:ℝ)] (fun _ => 0) :=
    (show ContinuousAt (fun t : ℝ => ((0,t):P)) 0 from
      continuousAt_const.prodMk_nhds continuousAt_id).tendsto.eventually ha
  have hneq : deriv (fun t => b (t,0)) 0 ≠ 0 := by
    have h := D.area_ne
    change deriv (fun t => b (t,0)) 0 - deriv
      (fun t => contactOneForm g D.σ (0,t) (1,0)) 0 ≠ 0 at h
    simpa only [hA.deriv_eq, deriv_const', sub_zero] using h
  obtain ⟨k,hk⟩ := momentum_coordinates hb (D.form_smooth (0,1)) hneq
  have hke : ∀ᶠ x in 𝓝 (0:P), (k x).2 = x.2 :=
    hk.right.mono fun _ h => by
      have he := congrArg Prod.snd h
      exact he
  have hkb : ∀ᶠ x in 𝓝 (0:P), b (k x) = x.1 :=
    hk.right.mono fun _ h => congrArg Prod.fst h
  refine ⟨D.rechart hk, (D.rechart_zero hk).trans hD,
    hV.change hk (a := fun _ => 0) rfl (.of_forall fun _ => contDiffAt_const) hke, ?_⟩
  filter_upwards [hk.symm.limit.eventually ha, hk.symm.limit.eventually D.sl,
    hk.symm_smooth, hke.eventually_nhds, hkb] with z hz hs hks he hβ
  intro w
  have hp := contactOneForm_pullback g D.σ (D.rechart hk).σ k (fun _ => 0) z
    (ContMDiffAt.of_le hs (by norm_num)) (hks.of_le (by norm_num)) contDiffAt_const
    (.of_forall fun _ => rfl) w
  rw [hp, fderiv_const_apply]
  change (0:ℝ) + contactOneForm g D.σ (k z) (fderiv ℝ k z w) = _
  rw [zero_add, contact_decompose D.σ (k z), hz, mul_zero, zero_add, second_deriv hks he w]
  change w.2 * b (k z) = _
  rw [hβ, mul_comm]

theorem Seed.normal [Fact (finrank ℝ B = 2)] (s : Seed g) :
    ∃ d : Disk g, d.σ 0 = s.p ∧ Normal d := by
  obtain ⟨f,b,hb,h⟩ := level_coordinates s.zero s.smooth s.reg
  have hv : Valid (s.disk.rechart hb) Prod.snd :=
    (initial_valid s).change hb (a := fun _ => 0) rfl (.of_forall fun _ => contDiffAt_const) h
  obtain ⟨d,hd,hN⟩ := (s.disk.rechart hb).normalize hv
  exact ⟨d, hd.trans ((s.disk.rechart_zero hb).trans s.e.slice_zero), hN⟩

end Grassmannian.NoWidth
