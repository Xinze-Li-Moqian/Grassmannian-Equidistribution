module

public import Grassmannian.Paper.Theorem_1_3.Alternative.PeriodicLift
import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnReversal
import Grassmannian.Dynamics.Flow.IteratedReturn
import Grassmannian.Dynamics.Flow.LiftReturn
import Grassmannian.Dynamics.Flow.ReturnCovector
import Grassmannian.Geometry.OrientationCover.Equivariance
import Grassmannian.Geometry.Jacobi.CotangentTransport
import Grassmannian.Geometry.Surface.JointAction

/-! # A scalar Jacobi obstruction to nondegeneracy

The normal bundle of a closed geodesic may be nontrivial. We keep the
original geodesic and pass to the doubled period on the orientation
cover. The obstruction obtained this way is only necessary for
degeneracy at the original period. This suffices for avoiding degeneracy
by a perturbation of the curvature along the closed geodesic.
-/

@[expose] public noncomputable section

open Bundle Filter Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surfaces.Alternative

open Grassmannian.Surface Grassmannian.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]
  (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)
local notation "ε" => ContinuousLinearEquiv.refl ℝ (B × ℝ)

/-- A fixed vector of a return derivative remains fixed by its square. -/
theorem degenerateReturn_double {z : g.Sphere} {T : ℝ}
    (hfix : g.flow T z = z) (hdeg : ¬ g.NondegenerateReturn z T) :
    ¬ g.NondegenerateReturn z (2 * T) := by
  have hm : g.HasMultiplier z T 1 := not_not.mp hdeg
  obtain ⟨e, he, hm⟩ := hm
  have hp := e.return_power hfix he.2 2
  rw [Nat.cast_ofNat] at hp
  intro hn
  apply hn
  refine ⟨e, ⟨he.1, hp.1⟩, ?_⟩
  rw [hp.2]
  rw [← Complex.ofReal_one, Planar.multiplier_ofReal] at hm ⊢
  obtain ⟨v, hv, hne⟩ := hm.exists_hasEigenvector
  rw [Module.End.mem_eigenspace_iff, one_smul] at hv
  refine Module.End.hasEigenvalue_of_hasEigenvector ⟨?_, hne⟩
  rw [Module.End.mem_eigenspace_iff, pow_two, mul_apply_eq_comp, hv, hv, one_smul]

/-- Degeneracy at a time which closes upstairs transfers along the
unchanged return germ. -/
theorem degenerateReturn_lift {w : (metric g).Sphere} {T : ℝ}
    (hfix : (metric g).flow T w = w)
    (hdeg : ¬ g.NondegenerateReturn (sphereProjection g w) T) :
    ¬ (metric g).NondegenerateReturn w T := by
  have hm : g.HasMultiplier (sphereProjection g w) T 1 := not_not.mp hdeg
  obtain ⟨e, he, hm⟩ := hm
  obtain ⟨Q, hQ, hinv⟩ := Dynamics.ambient_inverse g w
  obtain ⟨d, hd, hret⟩ := FlowCoordinates.liftReturn
    (j := fun x : (metric g).Sphere ↦ x.val) (k := fun x : g.Sphere ↦ x.val)
    (Dynamics.local_sphereProjection g) (sphereProjection_flow g)
    (Dynamics.tangent_projection B M w.val) (fun _ ↦ rfl) hQ hinv e he.1
  intro hn
  apply hn
  refine ⟨d, returnChart_of_regular _ hfix hd, ?_⟩
  rwa [(hret T).fderiv_eq]

/-- Express the invariant covector in a smooth angular frame, using
the same ambient regularity as in the definition of a return chart. -/
private theorem fixed_angular_covector (z : g.Sphere) {T : ℝ}
    (hfix : g.flow T z = z) (hdeg : ¬ g.NondegenerateReturn z T) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (o : Orientation IB M (Fin 2)) (c : AngularFrame o ∞), z ∈ c.source →
      ∃ ξ : (B × ℝ) →L[ℝ] ℝ, ξ ≠ 0 ∧ ξ (c.X ε (c.chart ε z)) = 0 ∧
        ∀ v, ξ (fderiv ℝ (fun y ↦ c.chart ε (g.flow T ((c.chart ε).symm y)))
          (c.chart ε z) v) = ξ v := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro o c hc
  have hm : g.HasMultiplier z T 1 := not_not.mp hdeg
  obtain ⟨e, he, hm⟩ := hm
  rw [← Complex.ofReal_one, Planar.multiplier_ofReal] at hm
  obtain ⟨v, hv, hn⟩ := hm.exists_hasEigenvector
  rw [Module.End.mem_eigenspace_iff, one_smul] at hv
  let p := c.chart ε
  have hx : p z ∈ p.target := p.map_source hc
  have hp : DifferentiableAt ℝ (e.project ∘ p.symm) (p z) := by
    obtain ⟨F, hF, heq⟩ := he.1.2
    have hd : MDifferentiableAt 𝓘(ℝ, B × ℝ) (IB).tangent
        (fun y ↦ (p.symm y).val) (p z) := by
      apply ((c.analytic_decode ε hx).mdifferentiableAt (by simp)).congr_of_eventuallyEq
      filter_upwards [p.open_target.mem_nhds hx] with y hy
      exact c.chart_symm_val ε hy
    have ht : Tendsto p.symm (𝓝 (p z)) (𝓝 z) := by
      simpa only [p.left_inv hc] using (p.symm.continuousAt hx).tendsto
    apply mdifferentiableAt_iff_differentiableAt.mp
    apply (hF.comp_of_eq (p z) hd (by rw [p.left_inv hc])).congr_of_eventuallyEq
    exact ht.eventually heq
  have hs : DifferentiableAt ℝ (p ∘ e.slice) 0 := by
    apply mdifferentiableAt_iff_differentiableAt.mp
    exact ((c.analytic_read ε hc).mdifferentiableAt (by simp)).comp_of_eq 0 he.1.1
      (by rw [e.slice_zero])
  have ht : DifferentiableAt ℝ (fun y ↦ p (g.flow T (p.symm y))) (p z) := by
    have hj := c.joint_flow ε c le_rfl (p := (T, p z)) hx
      (show g.flow T (p.symm (p z)) ∈ c.source by rwa [p.left_inv hc, hfix])
    exact (hj.comp (p z) (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt (by simp)
  have hvel : HasDerivAt (fun t ↦ p (g.flow t z)) (c.X ε (p z)) 0 := by
    have h := c.hasDerivAt_orbit_of_le ε le_rfl (z := z) (t := 0)
      (show g.flow 0 z ∈ c.source by rwa [g.flow.map_zero_apply])
    rw [Flow.map_zero_apply] at h
    exact h
  exact e.invariant_covector p hc hfix hp hs ht hvel he.2 ⟨v, hn, hv⟩

variable [Fact (finrank ℝ B = 2)]

/-- On the oriented surface, take the same angular frame whenever the
orbit visits the same point. The vertical and horizontal pairings of
the fixed covector give the two endpoint conditions. -/
theorem jacobi_of_degenerate_oriented (o : Orientation IB M (Fin 2))
    (z : g.Sphere) {T : ℝ} (hfix : g.flow T z = z) (hdeg : ¬ g.NondegenerateReturn z T) :
    ∃ j : ℝ → ℝ, ContDiff ℝ 2 j ∧
      (∀ t, deriv (deriv j) t = -(g.scalarCurvature (g.base (g.flow t z)) / 2) * j t) ∧
      (j 0 ≠ 0 ∨ deriv j 0 ≠ 0) ∧ j T = j 0 ∧ deriv j T = deriv j 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  have hback : g.flow (-T) z = z := by
    simpa only [← g.flow.map_add, neg_add_cancel, g.flow.map_zero_apply] using
      (congrArg (g.flow (-T)) hfix).symm
  have hn : ¬ g.NondegenerateReturn z (-T) := by
    intro h
    apply hdeg
    simpa only [neg_neg] using nondegenerateReturn_neg g hback h
  choose a ha _ using fun p : g.Sphere ↦ AngularFrame.exists_centered_of_order (n := ∞) o p
  let c := a z
  let d := fun t ↦ a (g.flow t z)
  obtain ⟨ξ, hξ, hX, hfixed⟩ := fixed_angular_covector g z hback hn o c (ha z)
  let G := fun t y ↦ c.chart ε (g.flow (-t) (((d t).chart ε).symm y))
  let w := fun t ↦ (d t).chart ε (g.flow t z)
  let pair := fun t v ↦ ξ (fderiv ℝ (G t) (w t) v)
  let j := fun t ↦ pair t (0, 1)
  obtain ⟨hd, hs, hj, hsimple⟩ :=
    (jacobiCotangentTransport g z o c d (ha z) (fun t ↦ ha (g.flow t z))).1 ξ
  have hder (t : ℝ) : deriv j t = -pair t ((d t).H ε (w t)) := (hd t).deriv
  have hT (v : B × ℝ) : pair T v = ξ v := by
    unfold pair G w d
    rw [hfix]
    exact hfixed v
  have h₀ (v : B × ℝ) : pair 0 v = ξ v := by
    have hw : w 0 = c.chart ε z := by unfold w d; rw [g.flow.map_zero_apply]
    have hG : G 0 =ᶠ[𝓝 (w 0)] id := by
      rw [hw]
      filter_upwards [(c.chart ε).open_target.mem_nhds ((c.chart ε).map_source (ha z))] with y hy
      unfold G d
      rw [neg_zero, g.flow.map_zero_apply, g.flow.map_zero_apply]
      exact (c.chart ε).right_inv hy
    unfold pair
    rw [hG.fderiv_eq, fderiv_id]
    rfl
  refine ⟨j, hs, ?_, or_iff_not_imp_left.mpr ?_, (hT _).trans (h₀ _).symm, ?_⟩
  · intro t
    rw [ContMDiffRiemannianMetric.scalarCurvature_def]
    exact hj t
  · intro h
    exact hsimple hξ hX 0 (not_not.mp h)
  · rw [hder, hder, hT, h₀]
    unfold w d
    rw [hfix, g.flow.map_zero_apply]

/-- A degenerate marked return on an arbitrary closed surface yields a
nonzero scalar solution with matching value and derivative at 0 and 2T.
No periodicity of the normal frame downstairs is assumed. -/
theorem jacobi_of_degenerate_return (z : g.Sphere) {T : ℝ}
    (hfix : g.flow T z = z) (hdeg : ¬ g.NondegenerateReturn z T) :
    ∃ j : ℝ → ℝ, ContDiff ℝ 2 j ∧
      (∀ t, deriv (deriv j) t = -(g.scalarCurvature (g.base (g.flow t z)) / 2) * j t) ∧
      (j 0 ≠ 0 ∨ deriv j 0 ≠ 0) ∧ j (2 * T) = j 0 ∧ deriv j (2 * T) = deriv j 0 := by
  obtain ⟨w, rfl⟩ := (sphereTwoSheeted g).surjective z
  have h2 : (metric g).flow (2 * T) w = w := by
    rcases periodic_lift_alternative g hfix with h | ⟨_, _, h⟩
    · rw [two_mul, (metric g).flow.map_add, h, h]
    · exact h
  have hd := degenerateReturn_lift g h2 (degenerateReturn_double g hfix hdeg)
  obtain ⟨j, hs, hj, hn, hv, hd'⟩ :=
    jacobi_of_degenerate_oriented (metric g) (canonical B M) w h2 hd
  refine ⟨j, hs, ?_, hn, hv, hd'⟩
  intro t
  have hsc (x : OrientationCover IB M) :
      (metric g).scalarCurvature x = g.scalarCurvature (projection B M x) :=
    g.scalarCurvature_pullback_of_isInvertible OrientationCover.contMDiff_proj (invertible B M) x
  rw [hj t, hsc, ← sphereProjection_flow]
  rfl

end Grassmannian.Surfaces.Alternative
