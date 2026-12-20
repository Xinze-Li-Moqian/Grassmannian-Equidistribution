module

public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnGeometry
import Grassmannian.Dynamics.Flow.LiftReturn
import TauCeti.Geometry.Manifold.VectorBundle.Scalar

/-! # Nondegenerate marked orbits and reversal

A reversed trajectory need not be given in the chosen family of oriented
orbits. Its inverse return has the same fixed vectors. This allows the
symmetrized orbital measures to be supported on nondegenerate directions.
-/

@[expose] public noncomputable section

open Bundle Filter TauCeti
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surfaces.Alternative

local notation "P" => ℝ × ℝ

/-- Reverse only the clock of a flow box. -/
private def forwardChart {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
    (d : FlowCoordinates φ.reverse p P) : FlowCoordinates φ p P where
  toOpenPartialHomeomorph := d.toOpenPartialHomeomorph.trans
    (Homeomorph.prodCongr (Homeomorph.neg ℝ) (Homeomorph.refl P)).toOpenPartialHomeomorph
  mem := by simp [d.mem]
  center := by
    change Prod.map Neg.neg id (d.toOpenPartialHomeomorph p) = 0
    rw [d.center_eq]
    exact Prod.ext neg_zero rfl
  time := by
    have ht : Tendsto (fun w : ℝ × P ↦ (-w.1, w.2)) (𝓝 0) (𝓝 (0 : ℝ × P)) := by
      have hc : Continuous (fun w : ℝ × P ↦ (-w.1, w.2)) :=
        continuous_fst.neg.prodMk continuous_snd
      have hz := hc.tendsto (0 : ℝ × P)
      rw [show (-((0 : ℝ × P).1), (0 : ℝ × P).2) = (0 : ℝ × P) from Prod.ext neg_zero rfl] at hz
      exact hz
    filter_upwards [ht.eventually d.time] with w hw
    change d.invFun (-w.1, w.2) = φ w.1 (d.invFun (-(0 : ℝ), w.2))
    rw [neg_zero]
    simpa only [Flow.reverse_apply, neg_neg] using hw

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M

private theorem fixed_neg (g : SmoothMetric B M) {p : g.Sphere} {T : ℝ}
    (h : g.flow T p = p) : g.flow (-T) p = p := by
  simpa only [← g.flow.map_add, neg_add_cancel, g.flow.map_zero_apply] using
    (congrArg (g.flow (-T)) h).symm

/-- The derivatives of the two opposite returns in the same chart are
inverse to one another. Hence they have the same fixed vectors. -/
theorem nondegenerateReturn_neg (g : SmoothMetric B M) {p : g.Sphere} {T : ℝ}
    (h : g.flow T p = p) (hnd : g.NondegenerateReturn p T) :
    g.NondegenerateReturn p (-T) := by
  rintro ⟨e, hn, hm⟩
  have hpos := returnChart_of_regular g h hn.1
  have hneg := fixed_neg g h
  have hc : e.poincare T ∘ e.poincare (-T) =ᶠ[𝓝 0] id := by
    filter_upwards [e.poincare_add hneg h, e.project_slice] with y hy hz
    rw [add_neg_cancel, FlowCoordinates.poincare, g.flow.map_zero_apply, hz] at hy
    exact hy.symm
  have hh := hc.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp 0 (by rw [e.poincare_zero hneg]; exact hpos.2) hn.2,
    e.poincare_zero hneg, fderiv_id] at hh
  apply hnd
  refine ⟨e, hpos, ?_⟩
  rw [← Complex.ofReal_one, Planar.multiplier_ofReal] at hm ⊢
  obtain ⟨v, hv, hv₀⟩ := hm.exists_hasEigenvector
  rw [Module.End.mem_eigenspace_iff, one_smul] at hv
  change fderiv ℝ (e.poincare (-T)) 0 v = v at hv
  refine Module.End.hasEigenvalue_of_hasEigenvector ⟨?_, hv₀⟩
  rw [Module.End.mem_eigenspace_iff, one_smul]
  have hv' := DFunLike.congr_fun hh v
  rw [ContinuousLinearMap.comp_apply, hv] at hv'
  exact hv'

/-- The fiber involution conjugates the geodesic flow to the reversed
flow, including the germs of marked returns. -/
theorem nondegenerateReturn_reverse (g : SmoothMetric B M) {p : g.Sphere} {T : ℝ}
    (h : g.flow T p = p) (hnd : g.NondegenerateReturn p T) :
    g.NondegenerateReturn (g.reverse p) T := by
  let i : g.Sphere ≃ₜ g.Sphere :=
    { toFun := g.reverse, invFun := g.reverse
      left_inv := g.reverse_involutive, right_inv := g.reverse_involutive
      continuous_toFun := g.reverse.continuous, continuous_invFun := g.reverse.continuous }
  let r : TM → TM := fun z ↦ ⟨z.proj, -z.snd⟩
  have hr : MDifferentiable (IB).tangent (IB).tangent r := by
    have hc : ContMDiff (IB).tangent (IB).tangent 1 (id : TM → TM) := contMDiff_id
    have ha : ContMDiff (IB).tangent 𝓘(ℝ) 1 (fun _ : TM ↦ (-1 : ℝ)) := contMDiff_const
    have hs : ContMDiff (IB).tangent (IB).tangent 1 r := by
      simpa only [r, id, neg_one_smul] using ha.smul_totalSpace hc
    exact hs.mdifferentiable (by simp)
  have hinv (x : g.Sphere) : r (r x.val) = x.val :=
    congrArg Subtype.val (g.reverse_involutive x)
  rintro ⟨e, he, hm⟩
  obtain ⟨d, hd, hret⟩ := FlowCoordinates.liftReturn (φ := g.flow.reverse) (ψ := g.flow)
    (p := p) (j := fun x : g.Sphere ↦ x.val) (k := fun x : g.Sphere ↦ x.val)
    i.isLocalHomeomorph (fun t x ↦ (g.flow_reverse t x).symm) (hr p.val) (fun _ ↦ rfl)
    (hr (g.reverse p).val) (Eventually.of_forall hinv) e he.1
  have hs : (forwardChart d).slice = d.slice := by
    funext y
    change d.invFun (-(0 : ℝ), y) = d.invFun (0, y)
    rw [neg_zero]
  have hw : (forwardChart d).Regular (IB).tangent (fun x ↦ (x.val : TM)) := by
    refine ⟨?_, hd.2⟩
    rw [hs]
    exact hd.1
  have hh : (forwardChart d).poincare (-T) =ᶠ[𝓝 0] e.poincare T := by
    unfold FlowCoordinates.poincare
    rw [hs]
    exact hret T
  apply nondegenerateReturn_neg g h hnd
  refine ⟨forwardChart d, returnChart_of_regular g (fixed_neg g h) hw, ?_⟩
  rwa [hh.fderiv_eq]

theorem nondegenerateVectors_reverse (g : SmoothMetric B M) {p : g.Sphere}
    (hp : p ∈ NondegenerateVectors g) : g.reverse p ∈ NondegenerateVectors g := by
  obtain ⟨T, hT, hfix, hnd⟩ := hp
  refine ⟨T, hT, ?_, nondegenerateReturn_reverse g hfix hnd⟩
  rw [g.flow_reverse, fixed_neg g hfix]

end Grassmannian.Surfaces.Alternative
