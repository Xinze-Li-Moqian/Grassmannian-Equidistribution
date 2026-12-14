module

public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent
import GrassmannianYangyang.Library.Angular.TangentFrames
import GrassmannianYangyang.Library.Measures.LiouvilleChart
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
import Mathlib.MeasureTheory.Function.Jacobian
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Basic
import TauCeti.Geometry.Manifold.VectorBundle.GramSchmidt
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Regularity
import TauCeti.LinearAlgebra.Determinant.Prod

/-!
# Native proof of `GE-S4-densityBox` (`liouvilleCrossingFlowBox`)

Constructs the crossing phase section from a smooth unit-speed arc and continuous normal,
upgrades the normal to smooth in a local Gram–Schmidt frame without assuming an orientation,
evaluates the time-zero flow-box Jacobian against the Riemannian chart volume density, applies
the inverse function theorem and change of variables, and transports the continuous pullback
density along the invariant flow.
-/

public noncomputable section

open Bundle Classical Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal Manifold RealInnerProductSpace Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open GrassmannianEquidistribution.Surface
open GrassmannianYangyang.Library.Angular
open GrassmannianYangyang.Library.Measures

namespace GrassmannianYangyang.Provider

universe u v

section FlowBoxHelpers

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [Nonempty M]

/-- Coordinate identification `(ℝ × ℝ) ≃L[ℝ] B` via `finTwoProd` and `finBasis`. -/
private def coordEquivB (B : Type u) [NormedAddCommGroup B] [NormedSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] : (ℝ × ℝ) ≃L[ℝ] B :=
  ((Module.Basis.finTwoProd ℝ).equiv
    ((Module.finBasis ℝ B).reindex (finCongr Fact.out)) (Equiv.refl _)).toContinuousLinearEquiv

/-- Coordinate identification `((ℝ × ℝ) × ℝ) ≃L[ℝ] (B × ℝ)`. -/
private def coordEquivTot (B : Type u) [NormedAddCommGroup B] [NormedSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] : ((ℝ × ℝ) × ℝ) ≃L[ℝ] (B × ℝ) :=
  (coordEquivB B).prodCongr (ContinuousLinearEquiv.refl ℝ ℝ)

/-- Involutive coordinate swap `(s, θ, u) ↦ (s, u, θ)` on `(ℝ × ℝ) × ℝ`. -/
private def swap23 : ((ℝ × ℝ) × ℝ) ≃L[ℝ] ((ℝ × ℝ) × ℝ) where
  toFun z := ((z.1.1, z.2), z.1.2)
  invFun z := ((z.1.1, z.2), z.1.2)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := ((continuous_fst.comp continuous_fst).prodMk continuous_snd).prodMk
    (continuous_snd.comp continuous_fst)
  continuous_invFun := ((continuous_fst.comp continuous_fst).prodMk continuous_snd).prodMk
    (continuous_snd.comp continuous_fst)

private lemma swap23_abs_det : |swap23.toLinearMap.det| = 1 := by
  have hsq : swap23.toLinearMap.det * swap23.toLinearMap.det = 1 := by
    rw [← LinearMap.det_comp]
    have hid : swap23.toLinearMap.comp swap23.toLinearMap = LinearMap.id :=
      LinearMap.ext fun _ ↦ rfl
    rw [hid, LinearMap.det_id]
  have hpm : swap23.toLinearMap.det = 1 ∨ swap23.toLinearMap.det = -1 :=
    sq_eq_one_iff.mp (by rw [sq]; exact hsq)
  rcases hpm with h | h <;> simp [h]

/-- Bundled crossing-arc data and crossing section `σ`. -/
private structure CrossingArcData (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) where
  a : ℝ
  b : ℝ
  arc : C(ℝ, Metric.ball (0 : ℂ) 1)
  tangent : ℝ → UnitSphere g
  normal : ℝ → UnitSphere g
  hγ : ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) (Ioo a b)
  hN_cont : ContinuousOn normal (Ioo a b)
  hTN : ∀ s ∈ Ioo a b,
    (tangent s).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨s, 1⟩ ∧
    ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
      (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
        g.inner (p (arc s)) u n = 0
  σ : (ℝ × ℝ) → {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}
  hσ : ∀ s ∈ Ioo a b, ∀ θ : ℝ,
    (σ (s, θ)).val.1 = arc s ∧
    ∀ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
      (tangent s).val = ⟨p (arc s), u⟩ →
      (normal s).val = ⟨p (arc s), n⟩ →
      (σ (s, θ)).val.2.val = ⟨p (arc s), Real.cos θ • u + Real.sin θ • n⟩

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma CrossingArcData.t_proj {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (C : CrossingArcData g p) {s : ℝ} (hs : s ∈ Ioo C.a C.b) :
    (C.tangent s).val.proj = p (C.arc s) := by
  obtain ⟨u, _, hu, _⟩ := (C.hTN s hs).2
  rw [hu]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma CrossingArcData.n_proj {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (C : CrossingArcData g p) {s : ℝ} (hs : s ∈ Ioo C.a C.b) :
    (C.normal s).val.proj = p (C.arc s) := by
  obtain ⟨_, n, _, hn, _⟩ := (C.hTN s hs).2
  rw [hn]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma CrossingArcData.t_smooth {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (C : CrossingArcData g p) :
    ContMDiffOn 𝓘(ℝ) (𝓘(ℝ, B)).tangent ∞ (fun s ↦ (C.tangent s).val) (Ioo C.a C.b) := by
  intro s hs
  have h1 : ContMDiffAt 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ C.arc) s := C.hγ.contMDiffAt (isOpen_Ioo.mem_nhds hs)
  have h2 : ContMDiffAt (𝓘(ℝ)).tangent (𝓘(ℝ, B)).tangent ∞
      (tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ C.arc)) (TotalSpace.mk' ℝ s (1 : ℝ)) :=
    h1.contMDiffAt_tangentMap (m := ∞) (by simp)
  have h3 := h2.comp s (contMDiff_real_unit_tangent s)
  exact h3.contMDiffWithinAt.congr (fun t ht ↦ (C.hTN t ht).1) (C.hTN s hs).1

/-- Local orthonormal frame around `p (C.arc q₀.1)` and open interval `I₀ ∋ q₀.1`. -/
private structure LocalFrameData {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (C : CrossingArcData g p) (q₀ : ℝ × ℝ) where
  U₀ : Set M
  e : Fin 2 → Π x : M, TangentSpace 𝓘(ℝ, B) x
  r₁ : ℝ
  hU₀_open : IsOpen U₀
  hx₀_U₀ : p (C.arc q₀.1) ∈ U₀
  hU₀_sub : U₀ ⊆ (chartAt B (p (C.arc q₀.1))).source
  he_frame : IsLocalFrameOn 𝓘(ℝ, B) B ∞ e U₀
  he_orth : ∀ x ∈ U₀,
    (letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩;
      Orthonormal ℝ (fun i ↦ e i x))
  hr₁_pos : 0 < r₁
  hI₀_sub : Ioo (q₀.1 - r₁) (q₀.1 + r₁) ⊆ Ioo C.a C.b ∩ (p ∘ C.arc) ⁻¹' U₀

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [Nonempty M] in
private lemma exists_local_frame_data {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (C : CrossingArcData g p) {q₀ : ℝ × ℝ}
    (hq₀ : q₀ ∈ Ioo C.a C.b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})) :
    Nonempty (LocalFrameData C q₀) := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let x₀ : M := p (C.arc q₀.1)
  obtain ⟨U₁, hU₁_open, hx₀_U₁, e₁, he₁_frame, he₁_orth⟩ :=
    TauCeti.exists_isLocalFrameOn_orthonormal (I := I) (n := ∞) (F := B)
      (V := fun x : M ↦ TangentSpace I x) x₀
  let idx : Fin 2 ≃ Fin (finrank ℝ B) := (finCongr Fact.out).symm
  let U₀ : Set M := U₁ ∩ (chartAt B x₀).source
  have hU₀_open : IsOpen U₀ := hU₁_open.inter (chartAt B x₀).open_source
  have hx₀_U₀ : x₀ ∈ U₀ := ⟨hx₀_U₁, mem_chart_source B x₀⟩
  let e : Fin 2 → Π x : M, TangentSpace I x := fun i x ↦ e₁ (idx i) x
  have he_orth : ∀ x ∈ U₀, Orthonormal ℝ (fun i ↦ e i x) := fun x hx ↦
    (he₁_orth x hx.1).comp idx idx.injective
  have he_frame : IsLocalFrameOn I B ∞ e U₀ := by
    refine ⟨fun hx ↦ (he_orth _ hx).linearIndependent, fun {x} hx ↦ ?_, fun i x hx ↦ ?_⟩
    · have hrg : Set.range (fun i : Fin 2 ↦ e i x) = Set.range (fun j ↦ e₁ j x) := by
        ext v; constructor
        · rintro ⟨i, rfl⟩; exact ⟨idx i, rfl⟩
        · rintro ⟨j, rfl⟩; exact ⟨idx.symm j, by simp [e]⟩
      rw [hrg]; exact he₁_frame.generating hx.1
    · exact (he₁_frame.contMDiffOn (idx i) x hx.1).mono inter_subset_left
  have hI_open : IsOpen (Ioo C.a C.b ∩ (p ∘ C.arc) ⁻¹' U₀) :=
    isOpen_Ioo.inter (hU₀_open.preimage (p.continuous.comp C.arc.continuous))
  obtain ⟨r₁, hr₁_pos, hr₁_sub⟩ := Metric.isOpen_iff.mp hI_open q₀.1 ⟨hq₀.1, hx₀_U₀⟩
  exact ⟨⟨U₀, e, r₁, hU₀_open, hx₀_U₀, inter_subset_right, he_frame, he_orth, hr₁_pos,
    fun s hs ↦ hr₁_sub (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [hs.1, hs.2])⟩⟩

/-- Quarter-turn of `C.tangent` in the local frame `F.e`. -/
private def rotVec {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (F : LocalFrameData C q₀) (s : ℝ) :
    TangentBundle 𝓘(ℝ, B) M :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  TotalSpace.mk' B (C.tangent s).val.proj
    ((-inner ℝ (F.e 1 (C.tangent s).val.proj) (C.tangent s).val.snd) •
        F.e 0 (C.tangent s).val.proj +
      (inner ℝ (F.e 0 (C.tangent s).val.proj) (C.tangent s).val.snd) •
        F.e 1 (C.tangent s).val.proj)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma rotVec_smooth_on {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (F : LocalFrameData C q₀) :
    ContMDiffOn 𝓘(ℝ) (𝓘(ℝ, B)).tangent ∞ (rotVec F) (Ioo (q₀.1 - F.r₁) (q₀.1 + F.r₁)) := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  intro s hs
  have hsU : (C.tangent s).val.proj ∈ F.U₀ := by
    rw [C.t_proj (F.hI₀_sub hs).1]; exact (F.hI₀_sub hs).2
  have hTs : ContMDiffAt 𝓘(ℝ) I.tangent ∞ (fun t ↦ (C.tangent t).val) s :=
    C.t_smooth.contMDiffAt (isOpen_Ioo.mem_nhds (F.hI₀_sub hs).1)
  have hc0 : ContMDiffAt 𝓘(ℝ) 𝓘(ℝ) ∞
      (fun t ↦ inner ℝ (F.e 0 (C.tangent t).val.proj) (C.tangent t).val.snd) s :=
    (contMDiffAt_metric_component (hv := F.he_frame.contMDiffAt F.hU₀_open hsU 0)).comp s hTs
  have hc1 : ContMDiffAt 𝓘(ℝ) 𝓘(ℝ) ∞
      (fun t ↦ inner ℝ (F.e 1 (C.tangent t).val.proj) (C.tangent t).val.snd) s :=
    (contMDiffAt_metric_component (hv := F.he_frame.contMDiffAt F.hU₀_open hsU 1)).comp s hTs
  have he0 : ContMDiffAt 𝓘(ℝ) I.tangent ∞
      (fun t ↦ TotalSpace.mk' B (C.tangent t).val.proj (F.e 0 (C.tangent t).val.proj)) s :=
    (F.he_frame.contMDiffAt F.hU₀_open hsU 0).comp s ((Bundle.contMDiffAt_proj _).comp s hTs)
  have he1 : ContMDiffAt 𝓘(ℝ) I.tangent ∞
      (fun t ↦ TotalSpace.mk' B (C.tangent t).val.proj (F.e 1 (C.tangent t).val.proj)) s :=
    (F.he_frame.contMDiffAt F.hU₀_open hsU 1).comp s ((Bundle.contMDiffAt_proj _).comp s hTs)
  exact (ContMDiffAt.add_sectionAlong
    (b := fun t ↦ (C.tangent t).val.proj)
    (s := fun t ↦ (-inner ℝ (F.e 1 (C.tangent t).val.proj) (C.tangent t).val.snd) •
      F.e 0 (C.tangent t).val.proj)
    (t := fun t ↦ (inner ℝ (F.e 0 (C.tangent t).val.proj) (C.tangent t).val.snd) •
      F.e 1 (C.tangent t).val.proj)
    (hc1.neg.smul_totalSpace he0) (hc0.smul_totalSpace he1)).contMDiffWithinAt

/-- Connectedness of `I₀` forces `normal = sgn • rotVec` with constant `sgn ∈ {1, -1}`,
upgrading `normal` to smooth on `I₀`. -/
private lemma normal_const_sign_smooth {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (F : LocalFrameData C q₀) :
    ∃ sgn : ℝ, (sgn = 1 ∨ sgn = -1) ∧
      (∀ s ∈ Ioo (q₀.1 - F.r₁) (q₀.1 + F.r₁), (C.normal s).val =
        TotalSpace.mk' B (C.tangent s).val.proj (sgn • (rotVec F s).snd)) ∧
      ContMDiffOn 𝓘(ℝ) (𝓘(ℝ, B)).tangent ∞ (fun s ↦ (C.normal s).val)
        (Ioo (q₀.1 - F.r₁) (q₀.1 + F.r₁)) := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let I₀ : Set ℝ := Ioo (q₀.1 - F.r₁) (q₀.1 + F.r₁)
  have hq₀_I₀ : q₀.1 ∈ I₀ := ⟨by linarith [F.hr₁_pos], by linarith [F.hr₁_pos]⟩
  let sgnFn : ℝ → ℝ := fun s ↦ lbDot g (rotUnit g F.U₀ F.e F.he_orth (C.tangent s)) (C.normal s)
  have hsgn_vals : ∀ s ∈ I₀, (sgnFn s = 1 ∨ sgnFn s = -1) ∧
      (C.normal s).val = TotalSpace.mk' B (C.tangent s).val.proj (sgnFn s • (rotVec F s).snd) := by
    intro s hs
    have hsU : (C.tangent s).val.proj ∈ F.U₀ := by
      rw [C.t_proj (F.hI₀_sub hs).1]; exact (F.hI₀_sub hs).2
    have hrp := rotUnit_props g F.U₀ F.e F.he_orth (C.tangent s) hsU
    have hTN_orth : lbDot g (C.tangent s) (C.normal s) = 0 := by
      obtain ⟨u, n, hu, hn, hor⟩ := (C.hTN s (F.hI₀_sub hs).1).2
      rw [lbDot_eq_inner_of_mk g hu hn, hor]
    have h1 : (C.tangent s).val.proj = (rotUnit g F.U₀ F.e F.he_orth (C.tangent s)).val.proj :=
      hrp.1.symm
    have h2 : (C.tangent s).val.proj = (C.normal s).val.proj := by
      rw [C.t_proj (F.hI₀_sub hs).1, C.n_proj (F.hI₀_sub hs).1]
    obtain ⟨hpm, hvec⟩ := orth_unit_2d_sign g h1 h2 hrp.2 hTN_orth
    refine ⟨hpm, ?_⟩
    have hcast := totalSpace_eq_of_proj
      (u₁ := (rotUnit g F.U₀ F.e F.he_orth (C.tangent s)).val) (u₂ := (C.normal s).val)
      (h1.symm.trans h2)
    have hrot : rotVec F s = (rotUnit g F.U₀ F.e F.he_orth (C.tangent s)).val := by
      simp only [rotVec, rotUnit, hsU, ↓reduceDIte, real_inner_comm]
    rw [← hcast, hvec, hrp.1, ← hrot]
    rfl
  have hsgn_cont : ContinuousOn sgnFn I₀ := by
    intro s hs
    have hsU : (C.tangent s).val.proj ∈ F.U₀ := by
      rw [C.t_proj (F.hI₀_sub hs).1]; exact (F.hI₀_sub hs).2
    have hTc : ContinuousAt C.tangent s := (continuousAt_unitSphere_iff g).mpr
      (C.t_smooth.contMDiffAt (isOpen_Ioo.mem_nhds (F.hI₀_sub hs).1)).continuousAt
    have hRc := (continuousAt_rotUnit g F.U₀ F.hU₀_open F.e F.he_frame F.he_orth hsU).comp hTc
    have hNc : ContinuousAt C.normal s :=
      C.hN_cont.continuousAt (isOpen_Ioo.mem_nhds (F.hI₀_sub hs).1)
    let r2 : ℝ → UnitSphere g := fun t ↦
      if t ∈ I₀ then rotUnit g F.U₀ F.e F.he_orth (C.tangent t) else C.normal t
    have hr2_proj : ∀ t, (r2 t).val.proj = (C.normal t).val.proj := fun t ↦ by
      by_cases ht : t ∈ I₀
      · have htU : (C.tangent t).val.proj ∈ F.U₀ := by
          rw [C.t_proj (F.hI₀_sub ht).1]; exact (F.hI₀_sub ht).2
        simp only [r2, ht, ↓reduceIte]
        rw [(rotUnit_props g F.U₀ F.e F.he_orth (C.tangent t) htU).1,
          C.t_proj (F.hI₀_sub ht).1, C.n_proj (F.hI₀_sub ht).1]
      · simp only [r2, ht, ↓reduceIte]
    have hr2_cont : ContinuousAt r2 s := by
      refine hRc.congr ?_
      filter_upwards [isOpen_Ioo.mem_nhds hs] with t ht
      have ht' : t ∈ I₀ := ht
      simp [r2, ht']
    refine ((continuousAt_lbDot g hr2_proj hr2_cont hNc).congr ?_).continuousWithinAt
    filter_upwards [isOpen_Ioo.mem_nhds hs] with t ht
    have ht' : t ∈ I₀ := ht
    simp [sgnFn, r2, ht']
  let sgn : ℝ := sgnFn q₀.1
  have hsgn_pm : sgn = 1 ∨ sgn = -1 := (hsgn_vals q₀.1 hq₀_I₀).1
  have hsgn_const : ∀ s ∈ I₀, sgnFn s = sgn := by
    intro s hs; by_contra hne
    have hcov : I₀ ⊆ (I₀ ∩ sgnFn ⁻¹' Ioi 0) ∪ (I₀ ∩ sgnFn ⁻¹' Iio 0) := fun t ht ↦ by
      rcases (hsgn_vals t ht).1 with h1 | h1
      · exact Or.inl ⟨ht, by simp [h1]⟩
      · exact Or.inr ⟨ht, by simp [h1]⟩
    have h1 : (I₀ ∩ (I₀ ∩ sgnFn ⁻¹' Ioi 0)).Nonempty := by
      rcases hsgn_pm with h0 | h0
      · exact ⟨q₀.1, hq₀_I₀, hq₀_I₀, show (0 : ℝ) < sgn by linarith⟩
      · rcases (hsgn_vals s hs).1 with h1 | h1
        · exact ⟨s, hs, hs, by simp [h1]⟩
        · exact (hne (h1.trans h0.symm)).elim
    have h2 : (I₀ ∩ (I₀ ∩ sgnFn ⁻¹' Iio 0)).Nonempty := by
      rcases hsgn_pm with h0 | h0
      · rcases (hsgn_vals s hs).1 with h1 | h1
        · exact (hne (h1.trans h0.symm)).elim
        · exact ⟨s, hs, hs, by simp [h1]⟩
      · exact ⟨q₀.1, hq₀_I₀, hq₀_I₀, show sgn < (0 : ℝ) by linarith⟩
    obtain ⟨t, -, ⟨-, ht1⟩, ⟨-, ht2⟩⟩ := isPreconnected_Ioo _ _
      (hsgn_cont.isOpen_inter_preimage isOpen_Ioo isOpen_Ioi)
      (hsgn_cont.isOpen_inter_preimage isOpen_Ioo isOpen_Iio) hcov h1 h2
    exact lt_asymm ht1 ht2
  have hN_eq : ∀ s ∈ I₀,
      (C.normal s).val = TotalSpace.mk' B (C.tangent s).val.proj (sgn • (rotVec F s).snd) :=
    fun s hs ↦ by rw [(hsgn_vals s hs).2, hsgn_const s hs]
  refine ⟨sgn, hsgn_pm, hN_eq, fun s hs ↦ ?_⟩
  have hsm : ContMDiffWithinAt 𝓘(ℝ) I.tangent ∞
      (fun t ↦ TotalSpace.mk' B (rotVec F t).proj (sgn • (rotVec F t).snd)) I₀ s :=
    ((contMDiffAt_const (c := sgn)).smul_totalSpace
      ((rotVec_smooth_on F).contMDiffAt (isOpen_Ioo.mem_nhds hs))).contMDiffWithinAt
  exact hsm.congr (fun t ht ↦ hN_eq t ht) (hN_eq s hs)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
/-- Smoothness of `q ↦ (C.σ q).val.2.val` on any open set `V₀` projecting into `I₀ ⊆ Ioo a b`. -/
private lemma crossing_section_smooth_on {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (C : CrossingArcData g p) {I₀ : Set ℝ} (hI₀_open : IsOpen I₀) (hI₀_sub : I₀ ⊆ Ioo C.a C.b)
    (hN_smooth : ContMDiffOn 𝓘(ℝ) (𝓘(ℝ, B)).tangent ∞ (fun s ↦ (C.normal s).val) I₀)
    {V₀ : Set (ℝ × ℝ)} (hV₀_I₀ : ∀ q ∈ V₀, q.1 ∈ I₀) :
    ContMDiffOn 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ∞ (fun q ↦ (C.σ q).val.2.val) V₀ := by
  let I := 𝓘(ℝ, B)
  have hσ_eq : ∀ q (hq : q ∈ V₀), (C.σ q).val.2.val = TotalSpace.mk' B (p (C.arc q.1))
      (Real.cos q.2 • ((C.t_proj (hI₀_sub (hV₀_I₀ q hq))).symm ▸ (C.tangent q.1).val.snd) +
        Real.sin q.2 • ((C.n_proj (hI₀_sub (hV₀_I₀ q hq))).symm ▸ (C.normal q.1).val.snd)) := by
    intro q hq
    have hqab := hI₀_sub (hV₀_I₀ q hq)
    obtain ⟨u, n, hu, hn, _⟩ := (C.hTN q.1 hqab).2
    rw [(C.hσ q.1 hqab q.2).2 u n hu hn]
    have hu' : ((C.t_proj hqab).symm ▸ (C.tangent q.1).val.snd : TangentSpace I (p (C.arc q.1))) =
        u := TotalSpace.mk_inj.mp
      ((totalSpace_eq_of_proj (u₁ := TotalSpace.mk' B (p (C.arc q.1)) u)
        (u₂ := (C.tangent q.1).val) (C.t_proj hqab).symm).trans hu)
    have hn' : ((C.n_proj hqab).symm ▸ (C.normal q.1).val.snd : TangentSpace I (p (C.arc q.1))) =
        n := TotalSpace.mk_inj.mp
      ((totalSpace_eq_of_proj (u₁ := TotalSpace.mk' B (p (C.arc q.1)) n)
        (u₂ := (C.normal q.1).val) (C.n_proj hqab).symm).trans hn)
    rw [hu', hn']
  intro q hq
  have hqI := hV₀_I₀ q hq
  have hqab := hI₀_sub hqI
  have hfst : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ) ∞ Prod.fst q := contDiff_fst.contDiffAt.contMDiffAt
  have hsnd : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ) ∞ Prod.snd q := contDiff_snd.contDiffAt.contMDiffAt
  have hT_q := (C.t_smooth.contMDiffAt (isOpen_Ioo.mem_nhds hqab)).comp q hfst
  have hN_q := (hN_smooth.contMDiffAt (hI₀_open.mem_nhds hqI)).comp q hfst
  have hcos := (Real.contDiff_cos.contDiffAt.contMDiffAt).comp q hsnd
  have hsin := (Real.contDiff_sin.contDiffAt.contMDiffAt).comp q hsnd
  have hnhds : {r : ℝ × ℝ | r.1 ∈ Ioo C.a C.b} ∈ 𝓝 q :=
    continuous_fst.continuousAt.preimage_mem_nhds (isOpen_Ioo.mem_nhds hqab)
  have h1 : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) I.tangent ∞
      (fun r : ℝ × ℝ ↦ TotalSpace.mk' B (p (C.arc r.1))
        (if hr : r.1 ∈ Ioo C.a C.b then
          (C.t_proj hr).symm ▸ (C.tangent r.1).val.snd else 0)) q := by
    refine hT_q.congr_of_eventuallyEq ?_
    filter_upwards [hnhds] with r hr
    rw [dite_eq_left_of_eq_true (eq_true hr)]
    exact totalSpace_eq_of_proj (u₁ := TotalSpace.mk' B (p (C.arc r.1)) 0)
      (u₂ := (C.tangent r.1).val) (C.t_proj hr).symm
  have h2 : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) I.tangent ∞
      (fun r : ℝ × ℝ ↦ TotalSpace.mk' B (p (C.arc r.1))
        (if hr : r.1 ∈ Ioo C.a C.b then (C.n_proj hr).symm ▸ (C.normal r.1).val.snd else 0)) q := by
    refine hN_q.congr_of_eventuallyEq ?_
    filter_upwards [hnhds] with r hr
    rw [dite_eq_left_of_eq_true (eq_true hr)]
    exact totalSpace_eq_of_proj (u₁ := TotalSpace.mk' B (p (C.arc r.1)) 0)
      (u₂ := (C.normal r.1).val) (C.n_proj hr).symm
  have hcomb : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) I.tangent ∞
      (fun r : ℝ × ℝ ↦ TotalSpace.mk' B (p (C.arc r.1))
        (if hr : r.1 ∈ Ioo C.a C.b then
          Real.cos r.2 • ((C.t_proj hr).symm ▸ (C.tangent r.1).val.snd) +
          Real.sin r.2 • ((C.n_proj hr).symm ▸ (C.normal r.1).val.snd) else 0)) q := by
    refine (ContMDiffAt.add_sectionAlong (b := fun r : ℝ × ℝ ↦ p (C.arc r.1))
      (hcos.smul_totalSpace h1) (hsin.smul_totalSpace h2)).congr_of_eventuallyEq ?_
    filter_upwards [hnhds] with r hr; simp [hr]
  refine hcomb.contMDiffWithinAt.congr (fun r hr ↦ ?_) ?_
  · rw [hσ_eq r hr]; simp [hI₀_sub (hV₀_I₀ r hr)]
  · rw [hσ_eq q hq]; simp [hqab]

/-- Local frame, smooth crossing section, and exact polar-angle readout near `q₀`. -/
private structure PolarBoxData {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (C : CrossingArcData g p) (q₀ : ℝ × ℝ) where
  F : LocalFrameData C q₀
  V₀ : Set (ℝ × ℝ)
  φ : ℝ → ℝ
  sgn : ℝ
  δ₀ : ℝ
  hV₀_open : IsOpen V₀
  hq₀_V₀ : q₀ ∈ V₀
  hV₀_sub : V₀ ⊆ Ioo C.a C.b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})
  hsgn : sgn = 1 ∨ sgn = -1
  hσ_smooth : ContMDiffOn 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ∞ (fun q ↦ (C.σ q).val.2.val) V₀
  hV₀_prop : ∀ q ∈ V₀, p (C.arc q.1) ∈ F.U₀ ∧
    (letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩;
      0 < inner ℝ (direction F.e (p (C.arc q.1)) δ₀) (C.σ q).val.2.val.snd ∧
      polarAngle F.e (p (C.arc q.1)) δ₀ (C.σ q).val.2.val.snd = φ q.1 + sgn * q.2)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma polar_angle_of_const_sign {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (F : LocalFrameData C q₀)
    {sgn φ₀ δ₀ : ℝ} (hsgn : sgn = 1 ∨ sgn = -1)
    {q : ℝ × ℝ} (hqI : q.1 ∈ Ioo (q₀.1 - F.r₁) (q₀.1 + F.r₁))
    (hN_eq : (C.normal q.1).val =
      TotalSpace.mk' B (C.tangent q.1).val.proj (sgn • (rotVec F q.1).snd))
    (hposT : letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
      0 < inner ℝ (direction F.e (C.tangent q.1).val.proj φ₀) (C.tangent q.1).val.snd)
    (hdiff : letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
      (polarAngle F.e (C.tangent q.1).val.proj φ₀ (C.tangent q.1).val.snd + sgn * q.2) - δ₀ ∈
        Ioo (-(Real.pi / 2)) (Real.pi / 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    0 < inner ℝ (direction F.e (p (C.arc q.1)) δ₀) (C.σ q).val.2.val.snd ∧
    polarAngle F.e (p (C.arc q.1)) δ₀ (C.σ q).val.2.val.snd =
      polarAngle F.e (C.tangent q.1).val.proj φ₀ (C.tangent q.1).val.snd + sgn * q.2 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hqab : q.1 ∈ Ioo C.a C.b := (F.hI₀_sub hqI).1
  have hxU : p (C.arc q.1) ∈ F.U₀ := (F.hI₀_sub hqI).2
  let φs := polarAngle F.e (C.tangent q.1).val.proj φ₀ (C.tangent q.1).val.snd
  obtain ⟨u, n, hu, hn, _⟩ := (C.hTN q.1 hqab).2
  have hu_norm : ‖u‖ = 1 := by
    have h := (C.tangent q.1).property; change ‖(C.tangent q.1).val.snd‖ = 1 at h
    rw [hu] at h; exact h
  have hu_dir : u = direction F.e (p (C.arc q.1)) φs := by
    have h1 := direction_polarAngle F.he_frame hxU (F.he_orth _ hxU) hu_norm
      (by rw [hu] at hposT; exact hposT)
    have hφ : φs = polarAngle F.e (p (C.arc q.1)) φ₀ u := by dsimp only [φs]; rw [hu]
    rw [hφ]; exact h1.symm
  have hn_dir : n = sgn • GrassmannianEquidistribution.Surface.normal F.e (p (C.arc q.1)) φs := by
    rw [hn] at hN_eq
    have h2 : n = sgn • ((-inner ℝ (F.e 1 (p (C.arc q.1))) u) • F.e 0 (p (C.arc q.1)) +
        (inner ℝ (F.e 0 (p (C.arc q.1))) u) • F.e 1 (p (C.arc q.1))) :=
      TotalSpace.mk_inj.mp (by dsimp only [rotVec] at hN_eq; rw [hu] at hN_eq; exact hN_eq)
    have hrot : (-inner ℝ (F.e 1 (p (C.arc q.1))) u) • F.e 0 (p (C.arc q.1)) +
        (inner ℝ (F.e 0 (p (C.arc q.1))) u) • F.e 1 (p (C.arc q.1)) =
        GrassmannianEquidistribution.Surface.normal F.e (p (C.arc q.1)) φs := by
      rw [hu_dir]
      have ho := orthonormal_iff_ite.mp (F.he_orth _ hxU)
      simp only [direction, GrassmannianEquidistribution.Surface.normal, inner_add_right,
        real_inner_smul_right, ho]; norm_num
    rw [h2, hrot]
  have hσ_dir : (C.σ q).val.2.val =
      TotalSpace.mk' B (p (C.arc q.1)) (direction F.e (p (C.arc q.1)) (φs + sgn * q.2)) := by
    rw [(C.hσ q.1 hqab q.2).2 u n hu hn, hu_dir, hn_dir, direction_add]
    have hcos : Real.cos (sgn * q.2) = Real.cos q.2 := by rcases hsgn with rfl | rfl <;> simp
    have hsin : Real.sin (sgn * q.2) = sgn * Real.sin q.2 := by rcases hsgn with rfl | rfl <;> simp
    rw [hcos, hsin, smul_smul, mul_comm (Real.sin q.2) sgn]
  cases hsq : (C.σ q).val.2.val with | mk sx sv =>
  rw [hsq] at hσ_dir
  have hsx : sx = p (C.arc q.1) := congrArg TotalSpace.proj hσ_dir
  subst hsx
  have hsv : sv = direction F.e (p (C.arc q.1)) (φs + sgn * q.2) := TotalSpace.mk_inj.mp hσ_dir
  rw [hsv]
  exact ⟨by rw [(inner_direction (F.he_orth _ hxU) δ₀ _).1]; exact Real.cos_pos_of_mem_Ioo hdiff,
    polarAngle_direction (F.he_orth _ hxU) hdiff⟩

private lemma exists_polar_box_data {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (C : CrossingArcData g p) {q₀ : ℝ × ℝ}
    (hq₀ : q₀ ∈ Ioo C.a C.b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})) :
    Nonempty (PolarBoxData C q₀) := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  obtain ⟨F⟩ := exists_local_frame_data C hq₀
  let I₀ : Set ℝ := Ioo (q₀.1 - F.r₁) (q₀.1 + F.r₁)
  have hq₀_I₀ : q₀.1 ∈ I₀ := ⟨by linarith [F.hr₁_pos], by linarith [F.hr₁_pos]⟩
  obtain ⟨sgn, hsgn_pm, hN_eq, hN_smooth⟩ := normal_const_sign_smooth F
  obtain ⟨u₀, _, hu₀_eq, _⟩ := (C.hTN q₀.1 hq₀.1).2
  have hu₀_norm : ‖u₀‖ = 1 := by
    have h := (C.tangent q₀.1).property; change ‖(C.tangent q₀.1).val.snd‖ = 1 at h
    rw [hu₀_eq] at h; exact h
  obtain ⟨φ₀, hφ₀⟩ := exists_direction F.he_frame F.hx₀_U₀ (F.he_orth _ F.hx₀_U₀) hu₀_norm
  let φ : ℝ → ℝ := fun s ↦ polarAngle F.e (C.tangent s).val.proj φ₀ (C.tangent s).val.snd
  have hpos_T0 : 0 < inner ℝ (direction F.e (C.tangent q₀.1).val.proj φ₀)
      (C.tangent q₀.1).val.snd := by
    rw [hu₀_eq]; dsimp only; rw [hφ₀, real_inner_self_eq_norm_sq, hu₀_norm, one_pow]
    exact zero_lt_one
  have hpos_T_cont : ContinuousAt
      (fun s ↦ inner ℝ (direction F.e (C.tangent s).val.proj φ₀) (C.tangent s).val.snd) q₀.1 := by
    have hxU : (C.tangent q₀.1).val.proj ∈ F.U₀ := by rw [hu₀_eq]; exact F.hx₀_U₀
    exact ((contMDiffAt_metric_component (z := (C.tangent q₀.1).val)
      (v := fun x ↦ direction F.e x φ₀)
      (((F.he_frame.contMDiffAt F.hU₀_open hxU 0).const_smul_section (a := Real.cos φ₀)).add_section
        ((F.he_frame.contMDiffAt F.hU₀_open hxU 1).const_smul_section
          (a := Real.sin φ₀)))).comp q₀.1
      (C.t_smooth.contMDiffAt (isOpen_Ioo.mem_nhds hq₀.1))).continuousAt
  have hφ_cont : ContinuousAt φ q₀.1 := by
    have hread := contMDiffAt_local_polar_read F.hU₀_open F.hU₀_sub F.he_frame
      (z := (C.tangent q₀.1).val) (by rw [hu₀_eq]; exact F.hx₀_U₀) hpos_T0
    exact continuous_snd.continuousAt.comp
      (hread.comp q₀.1 (C.t_smooth.contMDiffAt (isOpen_Ioo.mem_nhds hq₀.1))).continuousAt
  let δ₀ : ℝ := φ q₀.1 + sgn * q₀.2
  have hV_nhds : {q : ℝ × ℝ | q.1 ∈ I₀ ∧
      q ∈ Ioo C.a C.b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi}) ∧
      0 < inner ℝ (direction F.e (C.tangent q.1).val.proj φ₀) (C.tangent q.1).val.snd ∧
      (φ q.1 + sgn * q.2) - δ₀ ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2)} ∈ 𝓝 q₀ := by
    have h1 := continuous_fst.continuousAt.preimage_mem_nhds (isOpen_Ioo.mem_nhds hq₀_I₀)
    have h2 := (isOpen_Ioo.prod (isOpen_Ioo.sdiff isClosed_singleton)).mem_nhds hq₀
    have h3 := (hpos_T_cont.comp continuous_fst.continuousAt).preimage_mem_nhds
      (isOpen_Ioi.mem_nhds hpos_T0)
    have h4 : (fun q : ℝ × ℝ ↦ (φ q.1 + sgn * q.2) - δ₀) ⁻¹'
        Ioo (-(Real.pi / 2)) (Real.pi / 2) ∈ 𝓝 q₀ :=
      (((hφ_cont.comp continuous_fst.continuousAt).add
        (continuousAt_const.mul continuous_snd.continuousAt)).sub
        continuousAt_const).preimage_mem_nhds (isOpen_Ioo.mem_nhds (by simp [Real.pi_pos]))
    filter_upwards [h1, h2, h3, h4] with q hq1 hq2 hq3 hq4
    exact ⟨hq1, hq2, hq3, hq4⟩
  obtain ⟨V₀, hV₀_sub, hV₀_open, hq₀_V₀⟩ := mem_nhds_iff.mp hV_nhds
  have hσ_smooth := crossing_section_smooth_on C isOpen_Ioo (fun s hs ↦ (F.hI₀_sub hs).1)
    hN_smooth (fun q hq ↦ (hV₀_sub hq).1)
  refine ⟨⟨F, V₀, φ, sgn, δ₀, hV₀_open, hq₀_V₀, fun q hq ↦ (hV₀_sub hq).2.1, hsgn_pm,
    hσ_smooth, fun q hq ↦ ⟨(F.hI₀_sub (hV₀_sub hq).1).2, ?_⟩⟩⟩
  exact polar_angle_of_const_sign F hsgn_pm (hV₀_sub hq).1 (hN_eq q.1 (hV₀_sub hq).1)
    (hV₀_sub hq).2.2.1 (hV₀_sub hq).2.2.2

/-- Local coordinate readout `TangentBundle → B × ℝ`. -/
private def readTM {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀)
    (w : TangentBundle 𝓘(ℝ, B) M) : B × ℝ :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  (chartAt B (p (C.arc q₀.1)) w.proj, polarAngle P.F.e w.proj P.δ₀ w.snd)

/-- Coordinate flow-box map `G : (ℝ × ℝ) × ℝ → (ℝ × ℝ) × ℝ`. -/
private def flowBoxMap {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀)
    (z : (ℝ × ℝ) × ℝ) : (ℝ × ℝ) × ℝ :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  (coordEquivTot B).symm (readTM P
    (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M z.2 (C.σ z.1).val.2.val))

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma flowBoxMap_contDiffAt {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀)
    {z : (ℝ × ℝ) × ℝ} (hz1 : z.1 ∈ P.V₀) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M z.2
      (C.σ z.1).val.2.val).proj ∈ P.F.U₀ →
    0 < inner ℝ (direction P.F.e
      (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M z.2 (C.σ z.1).val.2.val).proj
      P.δ₀)
      (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M z.2 (C.σ z.1).val.2.val).snd →
    ContDiffAt ℝ ∞ (flowBoxMap P) z := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  intro hzU hzpos
  have hfl : ContMDiffAt 𝓘(ℝ, (ℝ × ℝ) × ℝ) I.tangent ∞
      (fun w : (ℝ × ℝ) × ℝ ↦
        GrassmannianEquidistribution.UnitTangent.sprayFlow I M w.2 (C.σ w.1).val.2.val) z := by
    have h1 := GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow (I := I) (M := M)
      (z.2, (C.σ z.1).val.2.val)
    have hfst : ContMDiffAt 𝓘(ℝ, (ℝ × ℝ) × ℝ) 𝓘(ℝ, ℝ × ℝ) ∞ Prod.fst z :=
      contDiff_fst.contDiffAt.contMDiffAt
    have hsnd : ContMDiffAt 𝓘(ℝ, (ℝ × ℝ) × ℝ) 𝓘(ℝ) ∞ Prod.snd z :=
      contDiff_snd.contDiffAt.contMDiffAt
    exact h1.comp z (hsnd.prodMk
      (ContMDiffAt.comp (g := fun r : ℝ × ℝ ↦ (C.σ r).val.2.val) (f := Prod.fst) z
        (P.hσ_smooth.contMDiffAt (P.hV₀_open.mem_nhds hz1)) hfst))
  have hread := contMDiffAt_local_polar_read P.F.hU₀_open P.F.hU₀_sub P.F.he_frame hzU hzpos
  have hF : ContDiffAt ℝ ∞ (fun w : (ℝ × ℝ) × ℝ ↦ readTM P
      (GrassmannianEquidistribution.UnitTangent.sprayFlow I M w.2 (C.σ w.1).val.2.val)) z :=
    contMDiffAt_iff_contDiffAt.mp (hread.comp z hfl)
  exact (coordEquivTot B).symm.contDiff.contDiffAt.comp z hF

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma flowBoxMap_fderiv_s {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀)
    {q : ℝ × ℝ} (hq : q ∈ P.V₀) (hG_diff : DifferentiableAt ℝ (flowBoxMap P) (q, (0 : ℝ)))
    {u : TangentSpace 𝓘(ℝ, B) (p (C.arc q.1))} (hu : (C.tangent q.1).val = ⟨p (C.arc q.1), u⟩) :
    (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)) ((1, 0), 0)).1 =
      (coordEquivB B).symm (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (extChartAt 𝓘(ℝ, B) (p (C.arc q₀.1)))
        (p (C.arc q.1)) u) := by
  let I := 𝓘(ℝ, B)
  let x₀ := p (C.arc q₀.1)
  have hqab : q.1 ∈ Ioo C.a C.b := (P.hV₀_sub hq).1
  have hchart_mdiff : MDifferentiableAt I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1)) :=
    (contMDiffAt_extChartAt' (n := ∞)
      (by simpa [extChartAt_source] using P.F.hU₀_sub (P.hV₀_prop q hq).1)).mdifferentiableAt
      (by simp)
  have h1 : HasDerivAt (fun t : ℝ ↦ (flowBoxMap P ((q.1 + t, q.2), (0 : ℝ))).1)
      (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)) ((1, 0), 0)).1 (0 : ℝ) := by
    have hlin : HasDerivAt (fun t : ℝ ↦ ((q.1 + t, q.2), (0 : ℝ)))
        (((1, 0), 0) : (ℝ × ℝ) × ℝ) (0 : ℝ) :=
      (((hasDerivAt_id (0 : ℝ)).const_add q.1).prodMk (hasDerivAt_const (0 : ℝ) q.2)).prodMk
        (hasDerivAt_const (0 : ℝ) (0 : ℝ))
    have hcomp : HasFDerivAt (fun z : (ℝ × ℝ) × ℝ ↦ (flowBoxMap P z).1)
        ((ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ).comp (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ))))
        ((q.1 + (0 : ℝ), q.2), (0 : ℝ)) := by
      have hpt : ((q.1 + (0 : ℝ), q.2), (0 : ℝ)) = (q, (0 : ℝ)) := by simp
      rw [hpt]
      exact (ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ).hasFDerivAt.comp (q, (0 : ℝ)) hG_diff.hasFDerivAt
    simpa [Function.comp_def] using
      HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ ↦ ((q.1 + t, q.2), (0 : ℝ))) (0 : ℝ) hcomp hlin
  have h2 : HasDerivAt (fun t : ℝ ↦ (coordEquivB B).symm (extChartAt I x₀ (p (C.arc (q.1 + t)))))
      ((coordEquivB B).symm (mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1)) u)) (0 : ℝ) := by
    have hγ_at : MDifferentiableAt 𝓘(ℝ) I (p ∘ C.arc) q.1 :=
      (C.hγ.contMDiffAt (isOpen_Ioo.mem_nhds hqab)).mdifferentiableAt (by simp)
    have hγ_u : mfderiv 𝓘(ℝ) I (p ∘ C.arc) q.1 (1 : ℝ) = u := by
      have ht1 := (C.hTN q.1 hqab).1; rw [hu] at ht1; exact TotalSpace.mk_inj.mp ht1.symm
    have hm2 := hchart_mdiff.hasMFDerivAt.comp q.1 hγ_at.hasMFDerivAt
    have hf : HasFDerivAt (fun t : ℝ ↦ (coordEquivB B).symm (extChartAt I x₀ (p (C.arc t))))
        ((coordEquivB B).symm.toContinuousLinearMap.comp
          ((mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1))).comp
            (mfderiv 𝓘(ℝ) I (p ∘ C.arc) q.1))) (q.1 + (0 : ℝ)) := by
      have hpt : q.1 + (0 : ℝ) = q.1 := add_zero q.1
      rw [hpt]
      exact (coordEquivB B).symm.hasFDerivAt.comp q.1 (hasMFDerivAt_iff_hasFDerivAt.mp hm2)
    have hcomp2 := HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ ↦ q.1 + t) (0 : ℝ) hf
      ((hasDerivAt_id (0 : ℝ)).const_add q.1)
    have heval : ((coordEquivB B).symm.toContinuousLinearMap.comp
        ((mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1))).comp
          (mfderiv 𝓘(ℝ) I (p ∘ C.arc) q.1))) (1 : ℝ) =
        (coordEquivB B).symm (mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1)) u) := by
      change (coordEquivB B).symm (mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1))
        (mfderiv 𝓘(ℝ) I (p ∘ C.arc) q.1 (1 : ℝ))) = _
      rw [hγ_u]
    exact heval ▸ hcomp2
  have hev : (fun t : ℝ ↦ (flowBoxMap P ((q.1 + t, q.2), (0 : ℝ))).1) =ᶠ[𝓝 (0 : ℝ)]
      (fun t : ℝ ↦ (coordEquivB B).symm (extChartAt I x₀ (p (C.arc (q.1 + t))))) := by
    have hnhds : {t : ℝ | q.1 + t ∈ Ioo C.a C.b} ∈ 𝓝 (0 : ℝ) :=
      (continuous_const.add continuous_id).continuousAt.preimage_mem_nhds
        (by simpa using isOpen_Ioo.mem_nhds hqab)
    filter_upwards [hnhds] with t ht
    dsimp only [flowBoxMap, coordEquivTot, readTM]
    rw [Flow.map_zero_apply]
    obtain ⟨u', n', hu', hn', _⟩ := (C.hTN (q.1 + t) ht).2
    have hproj : (C.σ (q.1 + t, q.2)).val.2.val.proj = p (C.arc (q.1 + t)) := by
      rw [(C.hσ (q.1 + t) ht q.2).2 u' n' hu' hn']
    simp [hproj]; rfl
  exact h1.unique (h2.congr_of_eventuallyEq hev)

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma flowBoxMap_fderiv_theta {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀)
    {q : ℝ × ℝ} (hq : q ∈ P.V₀) (hG_diff : DifferentiableAt ℝ (flowBoxMap P) (q, (0 : ℝ))) :
    fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)) ((0, 1), 0) = (0, P.sgn) := by
  let x₀ := p (C.arc q₀.1)
  have hqab : q.1 ∈ Ioo C.a C.b := (P.hV₀_sub hq).1
  have h1 : HasDerivAt (fun t : ℝ ↦ flowBoxMap P ((q.1, q.2 + t), (0 : ℝ)))
      (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)) ((0, 1), 0)) (0 : ℝ) := by
    have hlin : HasDerivAt (fun t : ℝ ↦ ((q.1, q.2 + t), (0 : ℝ)))
        (((0, 1), 0) : (ℝ × ℝ) × ℝ) (0 : ℝ) :=
      ((hasDerivAt_const (0 : ℝ) q.1).prodMk ((hasDerivAt_id (0 : ℝ)).const_add q.2)).prodMk
        (hasDerivAt_const (0 : ℝ) (0 : ℝ))
    have hG_at : HasFDerivAt (flowBoxMap P) (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)))
        ((q.1, q.2 + (0 : ℝ)), (0 : ℝ)) := by
      have hpt : ((q.1, q.2 + (0 : ℝ)), (0 : ℝ)) = (q, (0 : ℝ)) := by simp
      rw [hpt]; exact hG_diff.hasFDerivAt
    simpa [Function.comp_def] using
      HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ ↦ ((q.1, q.2 + t), (0 : ℝ))) (0 : ℝ) hG_at hlin
  have h2 : HasDerivAt (fun t : ℝ ↦ ((coordEquivB B).symm (chartAt B x₀ (p (C.arc q.1))),
      P.φ q.1 + P.sgn * (q.2 + t))) ((0, P.sgn) : (ℝ × ℝ) × ℝ) (0 : ℝ) := by
    have ha : HasDerivAt (fun t : ℝ ↦ P.φ q.1 + P.sgn * (q.2 + t)) P.sgn (0 : ℝ) := by
      simpa using (((hasDerivAt_id (0 : ℝ)).const_add q.2).const_mul P.sgn).const_add (P.φ q.1)
    exact (hasDerivAt_const (0 : ℝ) _).prodMk ha
  have hev : (fun t : ℝ ↦ flowBoxMap P ((q.1, q.2 + t), (0 : ℝ))) =ᶠ[𝓝 (0 : ℝ)]
      (fun t : ℝ ↦ ((coordEquivB B).symm (chartAt B x₀ (p (C.arc q.1))),
        P.φ q.1 + P.sgn * (q.2 + t))) := by
    have hnhds : {t : ℝ | (q.1, q.2 + t) ∈ P.V₀} ∈ 𝓝 (0 : ℝ) :=
      (continuous_const.prodMk (continuous_const.add continuous_id)).continuousAt.preimage_mem_nhds
        (by simpa using P.hV₀_open.mem_nhds hq)
    filter_upwards [hnhds] with t ht
    dsimp only [flowBoxMap, coordEquivTot, readTM]
    rw [Flow.map_zero_apply]
    obtain ⟨u', n', hu', hn', _⟩ := (C.hTN q.1 hqab).2
    have hval_t := (C.hσ q.1 hqab (q.2 + t)).2 u' n' hu' hn'
    have hang := (P.hV₀_prop (q.1, q.2 + t) ht).2.2
    simp only [ContinuousLinearEquiv.prodCongr_symm, ContinuousLinearEquiv.prodCongr_apply,
      ContinuousLinearEquiv.refl_symm, ContinuousLinearEquiv.refl_apply]
    refine Prod.ext (by dsimp only [Prod.map]; rw [hval_t]) ?_
    dsimp only [Prod.map]; rw [hval_t] at hang ⊢; exact hang
  exact h1.unique (h2.congr_of_eventuallyEq hev)

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma flowBoxMap_fderiv_u {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀)
    {q : ℝ × ℝ} (hq : q ∈ P.V₀) (hG_diff : DifferentiableAt ℝ (flowBoxMap P) (q, (0 : ℝ)))
    {u n : TangentSpace 𝓘(ℝ, B) (p (C.arc q.1))}
    (hu : (C.tangent q.1).val = ⟨p (C.arc q.1), u⟩)
    (hn : (C.normal q.1).val = ⟨p (C.arc q.1), n⟩) :
    (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)) ((0, 0), 1)).1 =
      (coordEquivB B).symm (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (extChartAt 𝓘(ℝ, B) (p (C.arc q₀.1)))
        (p (C.arc q.1)) (Real.cos q.2 • u + Real.sin q.2 • n)) := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let x₀ := p (C.arc q₀.1)
  have hσ_val : (C.σ q).val.2.val =
      TotalSpace.mk' B (p (C.arc q.1)) (Real.cos q.2 • u + Real.sin q.2 • n) :=
    (C.hσ q.1 (P.hV₀_sub hq).1 q.2).2 u n hu hn
  have hσ_proj : (C.σ q).val.2.val.proj = p (C.arc q.1) := by rw [hσ_val]
  have hchart_mdiff : MDifferentiableAt I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1)) :=
    (contMDiffAt_extChartAt' (n := ∞)
      (by simpa [extChartAt_source] using P.F.hU₀_sub (P.hV₀_prop q hq).1)).mdifferentiableAt
      (by simp)
  have h1 : HasDerivAt (fun t : ℝ ↦ (flowBoxMap P (q, t)).1)
      (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)) ((0, 0), 1)).1 (0 : ℝ) := by
    have hlin : HasDerivAt (fun t : ℝ ↦ (q, t)) (((0, 0), 1) : (ℝ × ℝ) × ℝ) (0 : ℝ) :=
      (hasDerivAt_const (0 : ℝ) q).prodMk (hasDerivAt_id (0 : ℝ))
    exact ((ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ).hasFDerivAt.comp (q, (0 : ℝ))
      hG_diff.hasFDerivAt).comp_hasDerivAt (0 : ℝ) hlin
  have hm0 := (GrassmannianEquidistribution.UnitTangent.geodesic (I := I) (M := M)
    (C.σ q).val.2).hasMFDerivAt_zero univ_mem
  have h0proj : (GrassmannianEquidistribution.UnitTangent.flow I M 0 (C.σ q).val.2).val.proj =
      (C.σ q).val.2.val.proj := by rw [Flow.map_zero_apply]
  have hchart_at0 : HasMFDerivAt I 𝓘(ℝ, B) (extChartAt I x₀)
      ((GrassmannianEquidistribution.UnitTangent.flow I M 0 (C.σ q).val.2).val.proj)
      (mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (C.σ q).val.2.val.proj) := by
    rw [h0proj, hσ_proj]; exact hchart_mdiff.hasMFDerivAt
  have hm_chart : HasMFDerivAt 𝓘(ℝ) 𝓘(ℝ, B)
      (extChartAt I x₀ ∘
        fun t : ℝ ↦ (GrassmannianEquidistribution.UnitTangent.flow I M t (C.σ q).val.2).val.proj)
      (0 : ℝ)
      ((mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (C.σ q).val.2.val.proj).comp
        ((1 : ℝ →L[ℝ] ℝ).smulRight (C.σ q).val.2.val.snd)) :=
    hchart_at0.comp (0 : ℝ) hm0
  have h2 : HasDerivAt (fun t : ℝ ↦ (coordEquivB B).symm (extChartAt I x₀
      ((GrassmannianEquidistribution.UnitTangent.flow I M t (C.σ q).val.2).val.proj)))
      ((coordEquivB B).symm (mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1))
        (Real.cos q.2 • u + Real.sin q.2 • n))) (0 : ℝ) := by
    have hf := (coordEquivB B).symm.hasFDerivAt.comp (0 : ℝ)
      (hasMFDerivAt_iff_hasFDerivAt.mp hm_chart)
    have hd := hf.hasDerivAt
    have heval : ((coordEquivB B).symm.toContinuousLinearMap.comp
        ((mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (C.σ q).val.2.val.proj).comp
          ((1 : ℝ →L[ℝ] ℝ).smulRight (C.σ q).val.2.val.snd))) (1 : ℝ) =
        (coordEquivB B).symm (mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1))
          (Real.cos q.2 • u + Real.sin q.2 • n)) := by
      change (coordEquivB B).symm (mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (C.σ q).val.2.val.proj
        ((1 : ℝ) • (C.σ q).val.2.val.snd)) = _
      rw [one_smul, hσ_val]
    exact heval ▸ hd
  have heq : (fun t : ℝ ↦ (flowBoxMap P (q, t)).1) =
      fun t : ℝ ↦ (coordEquivB B).symm (extChartAt I x₀
        ((GrassmannianEquidistribution.UnitTangent.flow I M t (C.σ q).val.2).val.proj)) :=
    funext fun _ ↦ rfl
  rw [heq] at h1
  exact h1.unique h2

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
/-- Exact time-zero Jacobian determinant `|det DG(q, 0)| * chartVolumeDensity = |sin θ|`. -/
private lemma time_zero_fderiv_det_eq {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀) {q : ℝ × ℝ} (hq : q ∈ P.V₀) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ContDiffAt ℝ ∞ (flowBoxMap P) (q, 0) ∧
    |(fderiv ℝ (flowBoxMap P) (q, 0)).det| *
      chartVolumeDensity (I := 𝓘(ℝ, B)) (p (C.arc q₀.1)) (p (C.arc q.1)) = |Real.sin q.2| := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let x₀ := p (C.arc q₀.1)
  have hqab : q.1 ∈ Ioo C.a C.b := (P.hV₀_sub hq).1
  obtain ⟨u, n, hu, hn, hor⟩ := (C.hTN q.1 hqab).2
  have hσ_val : (C.σ q).val.2.val =
      TotalSpace.mk' B (p (C.arc q.1)) (Real.cos q.2 • u + Real.sin q.2 • n) :=
    (C.hσ q.1 hqab q.2).2 u n hu hn
  have hG_smooth : ContDiffAt ℝ ∞ (flowBoxMap P) (q, 0) :=
    flowBoxMap_contDiffAt P hq (by rw [Flow.map_zero_apply, hσ_val]; exact (P.hV₀_prop q hq).1)
      (by
        rw [Flow.map_zero_apply]
        have hpos := (P.hV₀_prop q hq).2.1
        rw [hσ_val] at hpos ⊢; exact hpos)
  refine ⟨hG_smooth, ?_⟩
  have hG_diff := hG_smooth.differentiableAt (by simp)
  have hds := flowBoxMap_fderiv_s P hq hG_diff hu
  have hdθ := flowBoxMap_fderiv_theta P hq hG_diff
  have hdu := flowBoxMap_fderiv_u P hq hG_diff hu hn
  let L : ((ℝ × ℝ) × ℝ) →ₗ[ℝ] ((ℝ × ℝ) × ℝ) :=
    (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ))).toLinearMap.comp swap23.toLinearMap
  have hL_inr : ∀ r : ℝ, L (0, r) = (0, P.sgn * r) := fun r ↦ by
    have h0 : swap23 (0, r) = r • (((0, 1), 0) : (ℝ × ℝ) × ℝ) := by ext <;> simp [swap23]
    change fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)) (swap23 (0, r)) = (0, P.sgn * r)
    rw [h0, map_smul, hdθ]; ext <;> simp [mul_comm]
  have hL_det : L.det =
      LinearMap.det (LinearMap.fst ℝ (ℝ × ℝ) ℝ ∘ₗ L ∘ₗ LinearMap.inl ℝ (ℝ × ℝ) ℝ) * P.sgn := by
    rw [LinearMap.det_eq_det_mul_det_of_fst_apply_inr (g := L) (fun r ↦ by rw [hL_inr r])]
    congr 1
    have hsm : (LinearMap.snd ℝ (ℝ × ℝ) ℝ ∘ₗ L ∘ₗ LinearMap.inr ℝ (ℝ × ℝ) ℝ) =
        P.sgn • LinearMap.id := LinearMap.ext fun r ↦ by simp [hL_inr r]
    rw [hsm, LinearMap.det_smul, LinearMap.det_id, mul_one, Module.finrank_self, pow_one]
  let D : (ℝ × ℝ) →L[ℝ] TangentSpace I (p (C.arc q.1)) :=
    (ContinuousLinearMap.fst ℝ ℝ ℝ).smulRight u +
    (ContinuousLinearMap.snd ℝ ℝ ℝ).smulRight (Real.cos q.2 • u + Real.sin q.2 • n)
  have hD0 : D (1, 0) = u := by simp [D]
  have hD1 : D (0, 1) = Real.cos q.2 • u + Real.sin q.2 • n := by simp [D]
  have hblock : LinearMap.fst ℝ (ℝ × ℝ) ℝ ∘ₗ L ∘ₗ LinearMap.inl ℝ (ℝ × ℝ) ℝ =
      ((coordEquivB B).symm.toContinuousLinearMap ∘L
        mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1)) ∘L D).toLinearMap := by
    apply (Module.Basis.finTwoProd ℝ).ext
    intro i; fin_cases i
    · simp only [Fin.zero_eta, Fin.isValue, Module.Basis.finTwoProd_zero]
      change (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)) ((1, 0), 0)).1 =
        (coordEquivB B).symm (mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1)) (D (1, 0)))
      rw [hD0, hds]
    · simp only [Fin.mk_one, Fin.isValue, Module.Basis.finTwoProd_one]
      change (fderiv ℝ (flowBoxMap P) (q, (0 : ℝ)) ((0, 0), 1)).1 =
        (coordEquivB B).symm (mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1)) (D (0, 1)))
      rw [hD1, hdu]
  have hgram_val : Real.sqrt
      (Matrix.gram ℝ (fun i : Fin 2 ↦ D (Module.Basis.finTwoProd ℝ i))).det = |Real.sin q.2| := by
    have hu_n : ‖u‖ = 1 := by
      have h := (C.tangent q.1).property; change ‖(C.tangent q.1).val.snd‖ = 1 at h
      rw [hu] at h; exact h
    have hn_n : ‖n‖ = 1 := by
      have h := (C.normal q.1).property; change ‖(C.normal q.1).val.snd‖ = 1 at h
      rw [hn] at h; exact h
    have h00 : ⟪u, u⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hu_n, one_pow]
    have h11 : ⟪n, n⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hn_n, one_pow]
    have h10 : ⟪n, u⟫ = 0 := by rw [real_inner_comm]; exact hor
    have hdet2 : (Matrix.gram ℝ (fun i : Fin 2 ↦ D (Module.Basis.finTwoProd ℝ i))).det =
        Real.sin q.2 ^ 2 := by
      rw [Matrix.det_fin_two]
      simp only [Matrix.gram_apply, Module.Basis.finTwoProd_zero, Module.Basis.finTwoProd_one,
        hD0, hD1, inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
        h00, h11, h10]
      nlinarith [Real.sin_sq_add_cos_sq q.2]
    rw [hdet2, Real.sqrt_sq_eq_abs]
  have hbase_eq := sqrt_det_gram_finTwoProd_eq_abs_det_mul_chartVolumeDensity
    (α := x₀) (x := p (C.arc q.1)) (P.F.hU₀_sub (P.hV₀_prop q hq).1) D
  have habs_sgn : |P.sgn| = 1 := by rcases P.hsgn with h | h <;> simp [h]
  have hdet_abs : |(fderiv ℝ (flowBoxMap P) (q, (0 : ℝ))).det| =
      |((coordEquivB B).symm.toContinuousLinearMap ∘L
        mfderiv I 𝓘(ℝ, B) (extChartAt I x₀) (p (C.arc q.1)) ∘L D).det| := by
    have h1 : |L.det| = |(fderiv ℝ (flowBoxMap P) (q, (0 : ℝ))).det| := by
      change |((fderiv ℝ (flowBoxMap P) (q, (0 : ℝ))).toLinearMap.comp swap23.toLinearMap).det| = _
      rw [LinearMap.det_comp, abs_mul, swap23_abs_det, mul_one]
    rw [← h1, hL_det, hblock, abs_mul, habs_sgn, mul_one]
  rw [hdet_abs]; dsimp only [coordEquivB, x₀] at hbase_eq ⊢; rw [← hbase_eq, hgram_val]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
/-- Non-vanishing sine on `Ioo 0 (2π) \ {π}` gives a local `OpenPartialHomeomorph` `H` for `G`. -/
private lemma exists_ift_homeo {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀)
    (hq₀ : q₀ ∈ Ioo C.a C.b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})) :
    ∃ H : OpenPartialHomeomorph ((ℝ × ℝ) × ℝ) ((ℝ × ℝ) × ℝ),
      (q₀, (0 : ℝ)) ∈ H.source ∧ ∀ z, H z = flowBoxMap P z := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hdet0 := time_zero_fderiv_det_eq P P.hq₀_V₀
  have hsin0 : Real.sin q₀.2 ≠ 0 := by
    intro hs
    rcases Real.sin_eq_zero_iff.mp hs with ⟨k, hk⟩
    have h1 : (0 : ℤ) < k := by exact_mod_cast (by nlinarith [hq₀.2.1.1, Real.pi_pos] : (0 : ℝ) < k)
    have h2 : k < (2 : ℤ) := by exact_mod_cast (by nlinarith [hq₀.2.1.2, Real.pi_pos] : (k : ℝ) < 2)
    have hk1 : k = 1 := by omega
    subst hk1; exact hq₀.2.2 (by simp [← hk])
  have hdet_ne : (fderiv ℝ (flowBoxMap P) (q₀, 0)).det ≠ 0 := fun h0 ↦ by
    have h1 := hdet0.2
    rw [h0, abs_zero, zero_mul] at h1
    exact hsin0 (abs_eq_zero.mp h1.symm)
  let b3 := Module.finBasis ℝ ((ℝ × ℝ) × ℝ)
  have hunit3 : IsUnit (LinearMap.toMatrix b3 b3
      (fderiv ℝ (flowBoxMap P) (q₀, 0)).toLinearMap).det := by
    rw [LinearMap.det_toMatrix]; exact isUnit_iff_ne_zero.mpr hdet_ne
  let f'₀ : ((ℝ × ℝ) × ℝ) ≃L[ℝ] ((ℝ × ℝ) × ℝ) :=
    (LinearEquiv.ofIsUnitDet hunit3).toContinuousLinearEquiv
  have hstrict : HasStrictFDerivAt (flowBoxMap P)
      (f'₀ : ((ℝ × ℝ) × ℝ) →L[ℝ] ((ℝ × ℝ) × ℝ)) (q₀, (0 : ℝ)) := by
    have hcoe : (f'₀ : ((ℝ × ℝ) × ℝ) →L[ℝ] ((ℝ × ℝ) × ℝ)) = fderiv ℝ (flowBoxMap P) (q₀, 0) :=
      ContinuousLinearMap.ext fun _ ↦ rfl
    rw [hcoe]
    exact hdet0.1.hasStrictFDerivAt (hdet0.1.differentiableAt (by simp)).hasFDerivAt (by simp)
  exact ⟨hstrict.toOpenPartialHomeomorph (flowBoxMap P),
    hstrict.mem_toOpenPartialHomeomorph_source, fun _ ↦ rfl⟩

/-- Local flow-box chart data `V × (-ε, ε)` inside covering sheet `W` and half-chart `Ω_s`. -/
private structure FlowBoxEnv {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (Φ : Flow ℝ {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2})
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀) where
  V : Set (ℝ × ℝ)
  ε : ℝ
  H : OpenPartialHomeomorph ((ℝ × ℝ) × ℝ) ((ℝ × ℝ) × ℝ)
  W : Set (Metric.ball (0 : ℂ) 1)
  hV_open : IsOpen V
  hq₀_V : q₀ ∈ V
  hV_sub_V₀ : V ⊆ P.V₀
  hε_pos : 0 < ε
  hH_eq : ∀ z, H z = flowBoxMap P z
  hB_H : V ×ˢ Ioo (-ε) ε ⊆ H.source
  hW_open : IsOpen W
  hW_inj : InjOn p W
  hB_W : ∀ z ∈ V ×ˢ Ioo (-ε) ε, (Φ z.2 (C.σ z.1)).val.1 ∈ W
  hB_U : ∀ z ∈ V ×ˢ Ioo (-ε) ε, (Φ z.2 (C.σ z.1)).val.2.val.proj ∈ P.F.U₀
  hB_pos : ∀ z ∈ V ×ˢ Ioo (-ε) ε,
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    0 < inner ℝ (direction P.F.e (Φ z.2 (C.σ z.1)).val.2.val.proj P.δ₀)
      (Φ z.2 (C.σ z.1)).val.2.val.snd
  hΨ_cont : ContinuousOn (fun z : (ℝ × ℝ) × ℝ ↦ Φ z.2 (C.σ z.1)) (V ×ˢ Ioo (-ε) ε)
  hG_smooth : ContDiffOn ℝ ∞ (flowBoxMap P) (V ×ˢ Ioo (-ε) ε)

/-- Open polar half-chart `Ω_s ⊆ UnitSphere g` centered at `P.δ₀`. -/
private def polarHalfChart {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀) : Set (UnitSphere g) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  {v : UnitSphere g | v.val.proj ∈ P.F.U₀ ∧
    0 < inner ℝ (direction P.F.e v.val.proj P.δ₀) v.val.snd}

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma isOpen_polarHalfChart {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀) :
    IsOpen (polarHalfChart P) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  refine isOpen_iff_mem_nhds.mpr fun v hv ↦ ?_
  have h2 : ContinuousAt (fun w : UnitSphere g ↦
      inner ℝ (direction P.F.e w.val.proj P.δ₀) w.val.snd) v :=
    ((contMDiffAt_metric_component (z := v.val) (v := fun x ↦ direction P.F.e x P.δ₀)
      (((P.F.he_frame.contMDiffAt P.F.hU₀_open hv.1 0).const_smul_section
          (a := Real.cos P.δ₀)).add_section
        ((P.F.he_frame.contMDiffAt P.F.hU₀_open hv.1 1).const_smul_section
          (a := Real.sin P.δ₀)))).continuousAt).comp continuous_subtypeVal.continuousAt
  exact inter_mem ((baseProjection g).continuous.continuousAt.preimage_mem_nhds
    (P.F.hU₀_open.mem_nhds hv.1)) (h2.preimage_mem_nhds (isOpen_Ioi.mem_nhds hv.2))

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma readS_injOn_polarHalfChart {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀) :
    InjOn (fun v : UnitSphere g ↦ readTM P v.val) (polarHalfChart P) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro v₁ hv₁ v₂ hv₂ hEq
  have hbase := (chartAt B (p (C.arc q₀.1))).injOn (P.F.hU₀_sub hv₁.1) (P.F.hU₀_sub hv₂.1)
    (congrArg Prod.fst hEq)
  have hang : polarAngle P.F.e v₁.val.proj P.δ₀ v₁.val.snd =
      polarAngle P.F.e v₂.val.proj P.δ₀ v₂.val.snd := congrArg Prod.snd hEq
  apply Subtype.ext; cases v₁ with | mk w₁ p₁ => cases v₂ with | mk w₂ p₂ =>
  cases w₁ with | mk x₁ s₁ => cases w₂ with | mk x₂ s₂ =>
  dsimp only at hbase hang hv₁ hv₂ ⊢; subst hbase; apply TotalSpace.mk_inj.mpr
  have hp1 : ‖s₁‖ = 1 := p₁
  have hp2 : ‖s₂‖ = 1 := p₂
  rw [← direction_polarAngle P.F.he_frame hv₁.1 (P.F.he_orth _ hv₁.1) hp1 hv₁.2,
    ← direction_polarAngle P.F.he_frame hv₂.1 (P.F.he_orth _ hv₂.1) hp2 hv₂.2, hang]

private lemma coordEquivTot_measurePreserving :
    letI : MeasurableSpace B := borel B
    letI : BorelSpace B := ⟨rfl⟩
    MeasurePreserving (coordEquivTot B)
      (volume : Measure ((ℝ × ℝ) × ℝ))
      ((Module.finBasis ℝ B).addHaar.prod (volume : Measure ℝ)) := by
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  have heB_mp : MeasurePreserving (coordEquivB B)
      (volume : Measure (ℝ × ℝ)) (Module.finBasis ℝ B).addHaar := by
    have h1 := Module.Basis.measurePreserving_equiv (Module.Basis.finTwoProd ℝ)
      ((Module.finBasis ℝ B).reindex (finCongr (Fact.out : finrank ℝ B = 2))) (Equiv.refl _)
    rw [Module.Basis.addHaar_finTwoProd, Module.Basis.addHaar_reindex] at h1; exact h1
  rw [Measure.volume_eq_prod]; exact heB_mp.prod (MeasurePreserving.id _)

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma build_flow_box_env {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (hp : IsCoveringMap p)
    (Φ : Flow ℝ {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2})
    (hΦ_proj : ∀ (t : ℝ) (z : {z : Metric.ball (0 : ℂ) 1 × UnitSphere g //
      p z.1 = baseProjection g z.2}), (Φ t z).val.2 = geodesicFlow g t z.val.2)
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} (P : PolarBoxData C q₀)
    (hq₀ : q₀ ∈ Ioo C.a C.b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})) :
    Nonempty (FlowBoxEnv Φ P) := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let Psp := {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}
  let Ψ : (ℝ × ℝ) × ℝ → Psp := fun z ↦ Φ z.2 (C.σ z.1)
  obtain ⟨H, hH_mem, hH_eq⟩ := exists_ift_homeo P hq₀
  obtain ⟨eCov, hcov_mem, hcov_eq⟩ := hp.isLocalHomeomorph (C.arc q₀.1)
  let W : Set (Metric.ball (0 : ℂ) 1) := eCov.source ∩ p ⁻¹' P.F.U₀
  have hW_open : IsOpen W := eCov.open_source.inter (P.F.hU₀_open.preimage p.continuous)
  have hW_inj : InjOn p W := fun a₁ ha₁ a₂ ha₂ hEq ↦
    eCov.injOn ha₁.1 ha₂.1 (by rw [← congrFun hcov_eq a₁, ← congrFun hcov_eq a₂, hEq])
  have hσ_cont : ContinuousOn C.σ P.V₀ := by
    have hind : Topology.IsInducing (Subtype.val : Psp → Metric.ball (0 : ℂ) 1 × UnitSphere g) :=
      ⟨rfl⟩
    rw [hind.continuousOn_iff]
    refine ContinuousOn.prodMk ((C.arc.continuous.comp continuous_fst).continuousOn.congr
      fun q hq ↦ (C.hσ q.1 (P.hV₀_sub hq).1 q.2).1) ?_
    have hind2 : Topology.IsInducing (Subtype.val : UnitSphere g → TangentBundle I M) := ⟨rfl⟩
    rw [hind2.continuousOn_iff]; exact P.hσ_smooth.continuousOn
  have hΨ_cont_V₀ : ContinuousOn Ψ (P.V₀ ×ˢ (univ : Set ℝ)) := by
    have h1 : ContinuousOn (fun z : (ℝ × ℝ) × ℝ ↦ (z.2, C.σ z.1)) (P.V₀ ×ˢ univ) :=
      continuous_snd.continuousOn.prodMk
        (hσ_cont.comp continuous_fst.continuousOn (fun _ h ↦ h.1))
    exact Φ.cont'.comp_continuousOn h1
  let Ω_s : Set (UnitSphere g) := polarHalfChart P
  have hΩ_open : IsOpen Ω_s := isOpen_polarHalfChart P
  let O_P : Set Psp := {z : Psp | z.val.1 ∈ W ∧ z.val.2 ∈ Ω_s}
  have hOP_open : IsOpen O_P :=
    (hW_open.preimage (continuous_fst.comp continuous_subtypeVal)).inter
      (hΩ_open.preimage (continuous_snd.comp continuous_subtypeVal))
  have hΨ_q0 : Ψ (q₀, 0) ∈ O_P := by
    have h0 : Ψ (q₀, 0) = C.σ q₀ := Flow.map_zero_apply _ _
    rw [h0]
    obtain ⟨u, n, hu, hn, _⟩ := (C.hTN q₀.1 hq₀.1).2
    have hval := (C.hσ q₀.1 hq₀.1 q₀.2).2 u n hu hn
    have hpos := (P.hV₀_prop q₀ P.hq₀_V₀).2.1
    exact ⟨⟨by rw [(C.hσ q₀.1 hq₀.1 q₀.2).1]; exact hcov_mem,
      by rw [(C.hσ q₀.1 hq₀.1 q₀.2).1]; exact P.F.hx₀_U₀⟩,
      by rw [hval]; exact P.F.hx₀_U₀, by rw [hval] at hpos ⊢; exact hpos⟩
  have hBox_nhds : (H.source ∩ (P.V₀ ×ˢ (univ : Set ℝ)) ∩ Ψ ⁻¹' O_P) ∈ 𝓝 (q₀, (0 : ℝ)) :=
    inter_mem (inter_mem (H.open_source.mem_nhds hH_mem)
      ((P.hV₀_open.prod isOpen_univ).mem_nhds ⟨P.hq₀_V₀, trivial⟩))
      ((hΨ_cont_V₀.continuousAt ((P.hV₀_open.prod isOpen_univ).mem_nhds
        ⟨P.hq₀_V₀, trivial⟩)).preimage_mem_nhds (hOP_open.mem_nhds hΨ_q0))
  rw [nhds_prod_eq] at hBox_nhds
  obtain ⟨V₁, hV₁_nhds, J₁, hJ₁_nhds, hVJ_sub⟩ := Filter.mem_prod_iff.mp hBox_nhds
  obtain ⟨V, hV_sub₁, hV_open, hq₀_V⟩ := mem_nhds_iff.mp hV₁_nhds
  obtain ⟨ε, hε_pos, hε_sub⟩ := Metric.mem_nhds_iff.mp hJ₁_nhds
  have hB_sub : V ×ˢ Ioo (-ε) ε ⊆ H.source ∩ (P.V₀ ×ˢ (univ : Set ℝ)) ∩ Ψ ⁻¹' O_P :=
    (Set.prod_mono hV_sub₁ fun u hu ↦ hε_sub (by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]; exact hu)).trans hVJ_sub
  have hV_sub_V₀ : V ⊆ P.V₀ := fun q hq ↦
    have h0 : (q, (0 : ℝ)) ∈ V ×ˢ Ioo (-ε) ε := ⟨hq, by linarith, hε_pos⟩
    (hB_sub h0).1.2.1
  refine ⟨⟨V, ε, H, W, hV_open, hq₀_V, hV_sub_V₀, hε_pos, hH_eq, fun z hz ↦ (hB_sub hz).1.1,
    hW_open, hW_inj, fun z hz ↦ (hB_sub hz).2.1, fun z hz ↦ (hB_sub hz).2.2.1,
    fun z hz ↦ (hB_sub hz).2.2.2, hΨ_cont_V₀.mono fun z hz ↦ (hB_sub hz).1.2, fun z hz ↦ ?_⟩⟩
  have hval_eq : GrassmannianEquidistribution.UnitTangent.sprayFlow I M z.2 (C.σ z.1).val.2.val =
      (Ψ z).val.2.val := by dsimp only [Ψ]; rw [hΦ_proj]; rfl
  exact (flowBoxMap_contDiffAt P (hV_sub_V₀ hz.1)
    (by rw [hval_eq]; exact (hB_sub hz).2.2.1)
    (by rw [hval_eq]; exact (hB_sub hz).2.2.2)).contDiffWithinAt

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private lemma flowBoxMap_measurable_image {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {Φ : Flow ℝ {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}}
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} {P : PolarBoxData C q₀} (E : FlowBoxEnv Φ P)
    {D : Set ((ℝ × ℝ) × ℝ)} (hD : MeasurableSet D) (hDB : D ⊆ E.V ×ˢ Ioo (-E.ε) E.ε) :
    MeasurableSet (flowBoxMap P '' D) := by
  let B_box := E.V ×ˢ Ioo (-E.ε) E.ε
  have hG_img_open : IsOpen (flowBoxMap P '' B_box) := by
    have : flowBoxMap P '' B_box = E.H '' B_box := by ext w; simp [E.hH_eq]
    rw [this]; exact E.H.isOpen_image_of_subset_source (E.hV_open.prod isOpen_Ioo) E.hB_H
  have hG_img_sub : flowBoxMap P '' B_box ⊆ E.H.target := by
    rintro _ ⟨z, hz, rfl⟩; rw [← E.hH_eq]; exact E.H.map_source (E.hB_H hz)
  have hGD_eq : flowBoxMap P '' D = (flowBoxMap P '' B_box) ∩ E.H.symm ⁻¹' D := by
    ext w; constructor
    · rintro ⟨z, hzD, rfl⟩
      refine ⟨⟨z, hDB hzD, rfl⟩, ?_⟩
      show E.H.symm (flowBoxMap P z) ∈ D
      rw [← E.hH_eq, E.H.left_inv (E.hB_H (hDB hzD))]; exact hzD
    · rintro ⟨⟨z, hzB, rfl⟩, hmem⟩
      have hmem' : E.H.symm (E.H z) ∈ D := by rw [E.hH_eq]; exact hmem
      rw [E.H.left_inv (E.hB_H hzB)] at hmem'; exact ⟨z, hmem', rfl⟩
  rw [hGD_eq]
  exact measurableSet_inter_preimage_of_continuousOn hG_img_open
    (E.H.continuousOn_symm.mono hG_img_sub) hD

omit [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
/-- Borel measurability of images under `Ψ`, `π₂ ∘ Ψ`, and `readS ∘ π₂ ∘ Ψ` inside `B_box`. -/
private lemma flow_box_measurable_images {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    {Φ : Flow ℝ {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}}
    (hΦ_proj : ∀ (t : ℝ) (z : {z : Metric.ball (0 : ℂ) 1 × UnitSphere g //
      p z.1 = baseProjection g z.2}), (Φ t z).val.2 = geodesicFlow g t z.val.2)
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} {P : PolarBoxData C q₀} (E : FlowBoxEnv Φ P) :
    letI : MeasurableSpace B := borel B
    letI : BorelSpace B := ⟨rfl⟩
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    letI : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) :=
      g.sphereMeasurable
    letI : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
    ∀ D : Set ((ℝ × ℝ) × ℝ), MeasurableSet D → D ⊆ E.V ×ˢ Ioo (-E.ε) E.ε →
      MeasurableSet ((fun z : (ℝ × ℝ) × ℝ ↦ Φ z.2 (C.σ z.1)) '' D) ∧
      MeasurableSet ((fun z : {z : Metric.ball (0 : ℂ) 1 × UnitSphere g //
        p z.1 = baseProjection g z.2} ↦ z.val.2) ''
        ((fun z : (ℝ × ℝ) × ℝ ↦ Φ z.2 (C.σ z.1)) '' D)) ∧
      MeasurableSet ((fun v : UnitSphere g ↦ readTM P v.val) ''
        ((fun z : {z : Metric.ball (0 : ℂ) 1 × UnitSphere g //
          p z.1 = baseProjection g z.2} ↦ z.val.2) ''
          ((fun z : (ℝ × ℝ) × ℝ ↦ Φ z.2 (C.σ z.1)) '' D))) := by
  let I := 𝓘(ℝ, B)
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent I M) := g.sphereMeasurable
  let _ : BorelSpace (GrassmannianEquidistribution.UnitTangent I M) := g.sphereBorel
  let Psp := {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}
  let Ψ : (ℝ × ℝ) × ℝ → Psp := fun z ↦ Φ z.2 (C.σ z.1)
  let readS : UnitSphere g → B × ℝ := fun v ↦ readTM P v.val
  let Ω_s : Set (UnitSphere g) := polarHalfChart P
  have hΩ_open : IsOpen Ω_s := isOpen_polarHalfChart P
  let O_P : Set Psp := {z : Psp | z.val.1 ∈ E.W ∧ z.val.2 ∈ Ω_s}
  have hOP_open : IsOpen O_P :=
    (E.hW_open.preimage (continuous_fst.comp continuous_subtypeVal)).inter
      (hΩ_open.preimage (continuous_snd.comp continuous_subtypeVal))
  have hG_eq : ∀ z, flowBoxMap P z = (coordEquivTot B).symm (readS (Ψ z).val.2) := fun z ↦ by
    dsimp only [flowBoxMap, readS, Ψ]; rw [hΦ_proj]; rfl
  have hread_cont : ContinuousOn readS Ω_s := fun v hv ↦
    ((contMDiffAt_local_polar_read P.F.hU₀_open P.F.hU₀_sub P.F.he_frame hv.1 hv.2).continuousAt
      |>.comp continuous_subtypeVal.continuousAt).continuousWithinAt
  have hread_inj : InjOn readS Ω_s := readS_injOn_polarHalfChart P
  intro D hD hDB
  have hGD_meas : MeasurableSet (flowBoxMap P '' D) := flowBoxMap_measurable_image E hD hDB
  have hread_eq : readS '' ((fun z : Psp ↦ z.val.2) '' (Ψ '' D)) =
      (coordEquivTot B) '' (flowBoxMap P '' D) := by
    ext y; constructor
    · rintro ⟨_, ⟨_, ⟨z, hzD, rfl⟩, rfl⟩, rfl⟩
      exact ⟨flowBoxMap P z, ⟨z, hzD, rfl⟩, by rw [hG_eq, (coordEquivTot B).apply_symm_apply]⟩
    · rintro ⟨_, ⟨z, hzD, rfl⟩, rfl⟩
      exact ⟨(Ψ z).val.2, ⟨Ψ z, ⟨z, hzD, rfl⟩, rfl⟩,
        by rw [hG_eq, (coordEquivTot B).apply_symm_apply]⟩
  have hread_meas : MeasurableSet (readS '' ((fun z : Psp ↦ z.val.2) '' (Ψ '' D))) := by
    rw [hread_eq]
    exact (coordEquivTot B).toHomeomorph.measurableEmbedding.measurableSet_image.mpr hGD_meas
  have hS_eq : (fun z : Psp ↦ z.val.2) '' (Ψ '' D) =
      Ω_s ∩ readS ⁻¹' ((coordEquivTot B) '' (flowBoxMap P '' D)) := by
    ext v; constructor
    · rintro ⟨_, ⟨z, hzD, rfl⟩, rfl⟩
      exact ⟨⟨E.hB_U z (hDB hzD), E.hB_pos z (hDB hzD)⟩,
        by rw [← hread_eq]; exact ⟨(Ψ z).val.2, ⟨Ψ z, ⟨z, hzD, rfl⟩, rfl⟩, rfl⟩⟩
    · rintro ⟨hvΩ, ⟨_, ⟨z, hzD, rfl⟩, hEq⟩⟩
      have hv_eq := hread_inj hvΩ ⟨E.hB_U z (hDB hzD), E.hB_pos z (hDB hzD)⟩
        (by rw [← hEq, hG_eq, (coordEquivTot B).apply_symm_apply])
      exact ⟨Ψ z, ⟨z, hzD, rfl⟩, hv_eq.symm⟩
  have hS_meas : MeasurableSet ((fun z : Psp ↦ z.val.2) '' (Ψ '' D)) := by
    rw [hS_eq]
    exact measurableSet_inter_preimage_of_continuousOn hΩ_open hread_cont
      ((coordEquivTot B).toHomeomorph.measurableEmbedding.measurableSet_image.mpr hGD_meas)
  have hP_eq : Ψ '' D =
      O_P ∩ (fun z : Psp ↦ z.val.2) ⁻¹' ((fun z : Psp ↦ z.val.2) '' (Ψ '' D)) := by
    ext y; constructor
    · rintro ⟨z, hzD, rfl⟩
      exact ⟨⟨E.hB_W z (hDB hzD), E.hB_U z (hDB hzD), E.hB_pos z (hDB hzD)⟩,
        ⟨Ψ z, ⟨z, hzD, rfl⟩, rfl⟩⟩
    · rintro ⟨hyOP, ⟨_, ⟨z, hzD, rfl⟩, hEq⟩⟩
      have hEq' : (Ψ z).val.2 = y.val.2 := hEq
      have hx := E.hW_inj hyOP.1 (E.hB_W z (hDB hzD)) (by rw [y.property, (Ψ z).property, hEq'])
      exact ⟨z, hzD, (Subtype.ext (Prod.ext hx hEq'.symm)).symm⟩
  have hP_meas : MeasurableSet (Ψ '' D) := by
    rw [hP_eq]
    exact hOP_open.measurableSet.inter
      ((continuous_snd.comp continuous_subtypeVal).measurable hS_meas)
  exact ⟨hP_meas, hS_meas, hread_meas⟩

/-- Pullback density `ρ_raw` on `B_box`, extended by `0` outside, gives the volume formula on all
Borel subsets `D ⊆ B_box`. -/
private lemma flow_box_pullback_vol {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (hp : IsCoveringMap p)
    {Φ : Flow ℝ {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}}
    (ν : Measure {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2})
    (hΦ_proj : ∀ (t : ℝ) (z : {z : Metric.ball (0 : ℂ) 1 × UnitSphere g //
      p z.1 = baseProjection g z.2}), (Φ t z).val.2 = geodesicFlow g t z.val.2)
    (hLift : (endpointCurrent g p hp).1 (unnormalizedLiouville g) (ν.map Subtype.val))
    {C : CrossingArcData g p} {q₀ : ℝ × ℝ} {P : PolarBoxData C q₀} (E : FlowBoxEnv Φ P) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    let B_box := E.V ×ˢ Ioo (-E.ε) E.ε
    let ρ : ((ℝ × ℝ) × ℝ) → ℝ≥0∞ := fun z ↦
      ENNReal.ofReal (|(fderiv ℝ (flowBoxMap P) z).det| *
        (chartVolumeDensity (I := 𝓘(ℝ, B)) (p (C.arc q₀.1))
          ((extChartAt 𝓘(ℝ, B) (p (C.arc q₀.1))).symm (coordEquivB B (flowBoxMap P z).1)) /
          (2 * Real.pi)))
    let f : ((ℝ × ℝ) × ℝ) → ℝ≥0∞ := B_box.piecewise ρ 0
    Measurable f ∧ ContinuousOn f B_box ∧
    ∀ D : Set ((ℝ × ℝ) × ℝ), MeasurableSet D → D ⊆ B_box →
      ν ((fun z : (ℝ × ℝ) × ℝ ↦ Φ z.2 (C.σ z.1)) '' D) =
        ∫⁻ z in D, f z ∂(volume : Measure ((ℝ × ℝ) × ℝ)) := by
  let I := 𝓘(ℝ, B)
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent I M) := g.sphereMeasurable
  let _ : BorelSpace (GrassmannianEquidistribution.UnitTangent I M) := g.sphereBorel
  let Psp := {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}
  let x₀ := p (C.arc q₀.1)
  let B_box := E.V ×ˢ Ioo (-E.ε) E.ε
  have hB_open : IsOpen B_box := E.hV_open.prod isOpen_Ioo
  let Ψ : (ℝ × ℝ) × ℝ → Psp := fun z ↦ Φ z.2 (C.σ z.1)
  let readS : UnitSphere g → B × ℝ := fun v ↦ readTM P v.val
  have hG_eq : ∀ z, flowBoxMap P z = (coordEquivTot B).symm (readS (Ψ z).val.2) := fun z ↦ by
    dsimp only [flowBoxMap, readS, Ψ]; rw [hΦ_proj]; rfl
  let ρ : ((ℝ × ℝ) × ℝ) → ℝ≥0∞ := fun z ↦
    ENNReal.ofReal (|(fderiv ℝ (flowBoxMap P) z).det| *
      (chartVolumeDensity (I := I) x₀ ((extChartAt I x₀).symm (coordEquivB B (flowBoxMap P z).1)) /
        (2 * Real.pi)))
  let f : ((ℝ × ℝ) × ℝ) → ℝ≥0∞ := B_box.piecewise ρ 0
  have hf_cont_raw : ContinuousOn ρ B_box := by
    have hdet_cont : ContinuousOn (fun z ↦ |(fderiv ℝ (flowBoxMap P) z).det|) B_box :=
      continuous_abs.comp_continuousOn ((ContinuousLinearMap.continuous_det (𝕜 := ℝ)
        (E := (ℝ × ℝ) × ℝ)).comp_continuousOn (E.hG_smooth.continuousOn_fderiv_of_isOpen hB_open
          (by simp)))
    have hG1_sub : ∀ z ∈ B_box, coordEquivB B (flowBoxMap P z).1 ∈ (extChartAt I x₀).target :=
      fun z hz ↦ by
        have h1 : coordEquivB B (flowBoxMap P z).1 = chartAt B x₀ (Ψ z).val.2.val.proj := by
          rw [hG_eq]; simp [coordEquivTot, readS, readTM, x₀]
        rw [h1]
        exact (extChartAt I x₀).map_source
          (by simpa [extChartAt_source] using P.F.hU₀_sub (E.hB_U z hz))
    have hG1_cont := (coordEquivB B).continuous.comp_continuousOn
      (continuous_fst.comp_continuousOn E.hG_smooth.continuousOn)
    exact ENNReal.continuous_ofReal.comp_continuousOn (hdet_cont.mul
      (((continuousOn_chartVolumeDensity_extChartAt_symm (I := I) x₀).comp
        hG1_cont hG1_sub).div_const _))
  have heTot_mp := coordEquivTot_measurePreserving (B := B)
  refine ⟨hf_cont_raw.measurable_piecewise continuousOn_const hB_open.measurableSet,
    hf_cont_raw.congr fun z hz ↦ Set.piecewise_eq_of_mem _ _ _ hz, fun D hD hDB ↦ ?_⟩
  obtain ⟨_, hS_meas, hread_meas⟩ := flow_box_measurable_images hΦ_proj E D hD hDB
  have hsheet := sheet_lift_measure_eq g p hp hLift E.hW_open E.hW_inj (S := Ψ '' D)
    (by rintro _ ⟨z, hzD, rfl⟩; exact E.hB_W z (hDB hzD)) hS_meas
  have hliouv := local_liouville_polar_apply g P.F.hU₀_open P.F.hU₀_sub P.F.e P.F.he_frame
    P.F.he_orth P.δ₀ ((fun z : Psp ↦ z.val.2) '' (Ψ '' D)) hS_meas
    (by rintro _ ⟨_, ⟨z, hzD, rfl⟩, rfl⟩; exact ⟨E.hB_U z (hDB hzD), E.hB_pos z (hDB hzD)⟩)
    hread_meas
  have hread_eq : readS '' ((fun z : Psp ↦ z.val.2) '' (Ψ '' D)) =
      (coordEquivTot B) '' (flowBoxMap P '' D) := by
    ext y; constructor
    · rintro ⟨_, ⟨_, ⟨z, hzD, rfl⟩, rfl⟩, rfl⟩
      exact ⟨flowBoxMap P z, ⟨z, hzD, rfl⟩, by rw [hG_eq, (coordEquivTot B).apply_symm_apply]⟩
    · rintro ⟨_, ⟨z, hzD, rfl⟩, rfl⟩
      exact ⟨(Ψ z).val.2, ⟨Ψ z, ⟨z, hzD, rfl⟩, rfl⟩,
        by rw [hG_eq, (coordEquivTot B).apply_symm_apply]⟩
  have hG_inj : InjOn (flowBoxMap P) B_box := fun z₁ hz₁ z₂ hz₂ hEq ↦
    E.H.injOn (E.hB_H hz₁) (E.hB_H hz₂) (by rw [E.hH_eq, E.hH_eq, hEq])
  have hderiv : ∀ z ∈ D, HasFDerivWithinAt (flowBoxMap P) (fderiv ℝ (flowBoxMap P) z) D z :=
    fun z hz ↦ ((E.hG_smooth z (hDB hz)).contDiffAt (hB_open.mem_nhds (hDB hz))).differentiableAt
      (by simp) |>.hasFDerivAt.hasFDerivWithinAt
  let _ : (volume : Measure ((ℝ × ℝ) × ℝ)).IsAddHaarMeasure := by
    rw [Measure.volume_eq_prod, Measure.volume_eq_prod ℝ ℝ]; infer_instance
  rw [hsheet, hliouv]
  change ∫⁻ q in readS '' ((fun z : Psp ↦ z.val.2) '' (Ψ '' D)),
      ENNReal.ofReal (chartVolumeDensity (I := I) x₀ ((extChartAt I x₀).symm q.1) / (2 * Real.pi))
      ∂((Module.finBasis ℝ B).addHaar.prod (volume : Measure ℝ)) = _
  rw [hread_eq, ← heTot_mp.setLIntegral_comp_emb (coordEquivTot B).toHomeomorph.measurableEmbedding,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hD hderiv (hG_inj.mono hDB)]
  refine setLIntegral_congr_fun hD fun z hz ↦ ?_
  change ENNReal.ofReal |(fderiv ℝ (flowBoxMap P) z).det| *
      ENNReal.ofReal (chartVolumeDensity (I := I) x₀
        ((extChartAt I x₀).symm (coordEquivB B (flowBoxMap P z).1)) / (2 * Real.pi)) = f z
  rw [← ENNReal.ofReal_mul (abs_nonneg _)]
  exact (Set.piecewise_eq_of_mem B_box ρ 0 (hDB hz)).symm

/-- Local flow-box volume formula at a single point `q₀ ∈ Q` (Steps 3–6). -/
private lemma local_flow_box_volume {g : SmoothMetric B M} {p : C(Metric.ball (0 : ℂ) 1, M)}
    (hp : IsCoveringMap p)
    (Φ : Flow ℝ {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2})
    (ν : Measure {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2})
    (hΦ_proj : ∀ (t : ℝ) (z : {z : Metric.ball (0 : ℂ) 1 × UnitSphere g //
      p z.1 = baseProjection g z.2}), (Φ t z).val.2 = geodesicFlow g t z.val.2)
    (hΦ_inv : ∀ t : ℝ, ν.map (Φ t) = ν)
    (hLift : (endpointCurrent g p hp).1 (unnormalizedLiouville g) (ν.map Subtype.val))
    (C : CrossingArcData g p) {q₀ : ℝ × ℝ}
    (hq₀ : q₀ ∈ Ioo C.a C.b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})) :
    ∃ (V : Set (ℝ × ℝ)) (ε : ℝ),
      IsOpen V ∧ q₀ ∈ V ∧ V ⊆ Ioo C.a C.b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi}) ∧ 0 < ε ∧
      let Ψ : (ℝ × ℝ) × ℝ →
          {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2} :=
        fun z ↦ Φ z.2 (C.σ z.1)
      ContinuousOn Ψ (V ×ˢ Ioo (-ε) ε) ∧ InjOn Ψ (V ×ˢ Ioo (-ε) ε) ∧
      ∀ (A : Set (ℝ × ℝ)) (J : Set ℝ),
        MeasurableSet A → A ⊆ V → MeasurableSet J → J ⊆ Ioo (-ε) ε →
        MeasurableSet (Ψ '' (A ×ˢ J)) ∧
        ν (Ψ '' (A ×ˢ J)) = (volume : Measure ℝ) J *
          ∫⁻ z in A, ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi))
            ∂(volume : Measure (ℝ × ℝ)) := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let x₀ := p (C.arc q₀.1)
  obtain ⟨P⟩ := exists_polar_box_data C hq₀
  obtain ⟨E⟩ := build_flow_box_env hp Φ hΦ_proj P hq₀
  let B_box := E.V ×ˢ Ioo (-E.ε) E.ε
  let Ψ : (ℝ × ℝ) × ℝ →
      {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2} :=
    fun z ↦ Φ z.2 (C.σ z.1)
  have hG_eq : ∀ z, flowBoxMap P z = (coordEquivTot B).symm (readTM P (Ψ z).val.2.val) :=
    fun z ↦ by dsimp only [flowBoxMap, Ψ]; rw [hΦ_proj]; rfl
  have hΨ_inj : InjOn Ψ B_box := fun z₁ hz₁ z₂ hz₂ hEq ↦
    E.H.injOn (E.hB_H hz₁) (E.hB_H hz₂) (by rw [E.hH_eq, E.hH_eq, hG_eq, hG_eq, hEq])
  obtain ⟨hf_meas, hf_cont, hvol⟩ := flow_box_pullback_vol hp ν hΦ_proj hLift E
  let ρ : ((ℝ × ℝ) × ℝ) → ℝ≥0∞ := fun z ↦
    ENNReal.ofReal (|(fderiv ℝ (flowBoxMap P) z).det| *
      (chartVolumeDensity (I := I) x₀ ((extChartAt I x₀).symm (coordEquivB B (flowBoxMap P z).1)) /
        (2 * Real.pi)))
  let f : ((ℝ × ℝ) × ℝ) → ℝ≥0∞ := B_box.piecewise ρ 0
  have hstat := flow_box_density_stationary Φ ν
    (fun t ↦ ⟨(Φ.toHomeomorph t).continuous.measurable, hΦ_inv t⟩)
    (E.hV_open.prod isOpen_Ioo) Ψ f hf_meas hf_cont
    (fun v u _ _ ↦ by
      dsimp only [Ψ]; change Φ (v.2 + u) (C.σ (v.1 + 0)) = Φ u (Φ v.2 (C.σ v.1))
      rw [add_zero, add_comm, Flow.map_add])
    hvol
  have hf_zero : ∀ q ∈ E.V, f (q, 0) = ENNReal.ofReal (|Real.sin q.2| / (2 * Real.pi)) := by
    intro q hqV
    have hqV₀ := E.hV_sub_V₀ hqV
    have hqB : (q, (0 : ℝ)) ∈ B_box := ⟨hqV, ⟨by linarith [E.hε_pos], E.hε_pos⟩⟩
    dsimp only [f]; rw [Set.piecewise_eq_of_mem _ _ _ hqB]; dsimp only [ρ]
    have hGq : (extChartAt I x₀).symm (coordEquivB B (flowBoxMap P (q, 0)).1) = p (C.arc q.1) := by
      have h1 : coordEquivB B (flowBoxMap P (q, 0)).1 = extChartAt I x₀ (p (C.arc q.1)) := by
        rw [hG_eq]; dsimp only [coordEquivTot, readTM, Ψ]; rw [Flow.map_zero_apply]
        obtain ⟨u, n, hu, hn, _⟩ := (C.hTN q.1 (P.hV₀_sub hqV₀).1).2
        have hpr : (C.σ q).val.2.val.proj = p (C.arc q.1) := by
          rw [(C.hσ q.1 (P.hV₀_sub hqV₀).1 q.2).2 u n hu hn]
        simp [hpr, extChartAt]; rfl
      rw [h1, (extChartAt I x₀).left_inv
        (by simpa [extChartAt_source] using P.F.hU₀_sub (P.hV₀_prop q hqV₀).1)]
    rw [hGq, ← mul_div_assoc, (time_zero_fderiv_det_eq P hqV₀).2]
  refine ⟨E.V, E.ε, E.hV_open, E.hq₀_V, E.hV_sub_V₀.trans P.hV₀_sub, E.hε_pos,
    E.hΨ_cont, hΨ_inj, fun A J hA hAV hJ hJε ↦ ?_⟩
  have hAJ_sub : A ×ˢ J ⊆ B_box := prod_mono hAV hJε
  refine ⟨(flow_box_measurable_images hΦ_proj E (A ×ˢ J) (hA.prod hJ) hAJ_sub).1, ?_⟩
  rw [hvol (A ×ˢ J) (hA.prod hJ) hAJ_sub]
  have hcongr : ∫⁻ z in A ×ˢ J, f z ∂(volume : Measure ((ℝ × ℝ) × ℝ)) =
      ∫⁻ z in A ×ˢ J, ENNReal.ofReal (|Real.sin z.1.2| / (2 * Real.pi)) * 1
        ∂((volume : Measure (ℝ × ℝ)).prod (volume : Measure ℝ)) := by
    rw [← Measure.volume_eq_prod]
    refine setLIntegral_congr_fun (hA.prod hJ) fun z hz ↦ ?_
    rw [mul_one, hstat z.1 z.2 ⟨hAV hz.1, ⟨by linarith [E.hε_pos], E.hε_pos⟩⟩ (hAJ_sub hz),
      hf_zero z.1 (hAV hz.1)]
  rw [hcongr, ← Measure.prod_restrict]
  have hmul := lintegral_prod_mul
    (μ := (volume : Measure (ℝ × ℝ)).restrict A) (ν := (volume : Measure ℝ).restrict J)
    (f := fun q : ℝ × ℝ ↦ ENNReal.ofReal (|Real.sin q.2| / (2 * Real.pi)))
    (g := fun _ : ℝ ↦ (1 : ℝ≥0∞))
    ((ENNReal.continuous_ofReal.comp ((continuous_abs.comp
      (Real.continuous_sin.comp continuous_snd)).div_const _)).measurable.aemeasurable)
    measurable_const.aemeasurable
  rw [hmul, setLIntegral_one, mul_comm]

end FlowBoxHelpers

/-- The lifted Liouville measure of an oriented transverse flow-box strip is the
time length times the arclength-angle integral with density `|sin θ| / (2π)`. -/
theorem liouvilleCrossingFlowBox
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [ConnectedSpace M] [Nonempty M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p) :
    let disk : Set ℂ := Metric.ball 0 1
    let P := {z : disk × UnitSphere g // p z.1 = baseProjection g z.2}
    ∀ (Φ : Flow ℝ P) (ν : Measure P),
      (∀ (t : ℝ) (z : P), (Φ t z).val.2 = geodesicFlow g t z.val.2) →
      (∀ t : ℝ, ν.map (Φ t) = ν) →
      (endpointCurrent g p hp).1 (unnormalizedLiouville g) (ν.map Subtype.val) →
      ∀ (a b : ℝ) (arc : C(ℝ, disk)) (tangent normal : ℝ → UnitSphere g),
        a < b →
        ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) (Ioo a b) →
        ContinuousOn tangent (Ioo a b) → ContinuousOn normal (Ioo a b) →
        (∀ s ∈ Ioo a b,
          (tangent s).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨s, 1⟩ ∧
          ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
            (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
              g.inner (p (arc s)) u n = 0) →
        let Q : Set (ℝ × ℝ) := Ioo a b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})
        ∃ σ : (ℝ × ℝ) → P,
          (∀ q ∈ Q, (σ q).val.1 = arc q.1 ∧
            ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc q.1)),
              (tangent q.1).val = ⟨p (arc q.1), u⟩ ∧
              (normal q.1).val = ⟨p (arc q.1), n⟩ ∧
              (σ q).val.2.val = ⟨p (arc q.1), Real.cos q.2 • u + Real.sin q.2 • n⟩) ∧
          ∀ q₀ ∈ Q, ∃ (V : Set (ℝ × ℝ)) (ε : ℝ),
            IsOpen V ∧ q₀ ∈ V ∧ V ⊆ Q ∧ 0 < ε ∧
            let Ψ : (ℝ × ℝ) × ℝ → P := fun z ↦ Φ z.2 (σ z.1)
            ContinuousOn Ψ (V ×ˢ Ioo (-ε) ε) ∧ InjOn Ψ (V ×ˢ Ioo (-ε) ε) ∧
            ∀ (A : Set (ℝ × ℝ)) (J : Set ℝ),
              MeasurableSet A → A ⊆ V → MeasurableSet J → J ⊆ Ioo (-ε) ε →
              MeasurableSet (Ψ '' (A ×ˢ J)) ∧
              ν (Ψ '' (A ×ˢ J)) = (volume : Measure ℝ) J *
                ∫⁻ z in A, ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi))
                  ∂(volume : Measure (ℝ × ℝ)) := by
  have _ : ConnectedSpace M := inferInstance
  intro disk P Φ ν hΦ_proj hΦ_inv hLift a b arc tangent normal hab hγ _hT_cont hN_cont hTN Q
  obtain ⟨σ, hσ⟩ := build_crossing_section g p hab arc tangent normal hTN
  let C : CrossingArcData g p := ⟨a, b, arc, tangent, normal, hγ, hN_cont, hTN, σ, hσ⟩
  refine ⟨σ, fun q hq ↦ ?_, fun q₀ hq₀ ↦
    local_flow_box_volume hp Φ ν hΦ_proj hΦ_inv hLift C hq₀⟩
  obtain ⟨u, n, hu, hn, _⟩ := (hTN q.1 hq.1).2
  exact ⟨(hσ q.1 hq.1 q.2).1, u, n, hu, hn, (hσ q.1 hq.1 q.2).2 u n hu hn⟩

end GrassmannianYangyang.Provider
