module

public import GrassmannianEquidistribution.Dynamics.Flow.AsymptoticPhase
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Oriented
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.ExternalHomoclinics
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Library.Dynamics.HyperbolicBranch
public import GrassmannianYangyang.Library.Dynamics.SurfaceFlowBox

/-!
# Provider for GE-T2.14 (Theorem 2.14 · Homoclinic point)

Constructs a smooth surface flow box via `SurfaceFlowBox`, extracts a nontrivial
weak stable or unstable point via `HyperbolicBranch`, applies the frozen
Contreras–Oliveira external stub (`GE-X-contrerasOliveira`), and converts
strong asymptotic phase convergence into weak approach to the closed orbit.
-/

@[expose] public noncomputable section

open Filter Module Set
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution
open GrassmannianYangyang.Library.Dynamics

private abbrev P := ℝ × ℝ

section FlowReversal

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}

/-- Reversing the time coordinate of a flow box yields a flow box for `φ.reverse`. -/
private def reverseFlowCoordinates (e₀ : FlowCoordinates φ p P) :
    FlowCoordinates φ.reverse p P where
  toOpenPartialHomeomorph :=
    e₀.toOpenPartialHomeomorph.trans
      (Homeomorph.prodCongr (Homeomorph.neg ℝ) (Homeomorph.refl P)).toOpenPartialHomeomorph
  mem := by simp [e₀.mem]
  center := by
    change Prod.map Neg.neg id (e₀.toOpenPartialHomeomorph p) = 0
    rw [e₀.center_eq]
    exact Prod.ext neg_zero rfl
  time := by
    have ht : Tendsto (fun w : ℝ × P ↦ (-w.1, w.2)) (𝓝 (0 : ℝ × P)) (𝓝 (0 : ℝ × P)) := by
      have hc : Continuous (fun w : ℝ × P ↦ (-w.1, w.2)) :=
        continuous_fst.neg.prodMk continuous_snd
      have h := (hc.continuousAt (x := (0 : ℝ × P))).tendsto
      rw [show (-((0 : ℝ × P).1), (0 : ℝ × P).2) = (0 : ℝ × P) from Prod.ext neg_zero rfl] at h
      exact h
    filter_upwards [ht.eventually e₀.time] with w hw
    change e₀.invFun (-w.1, w.2) = φ (-w.1) (e₀.invFun (-(0 : ℝ), w.2))
    rw [neg_zero]
    exact hw

private theorem reverseFlowCoordinates_poincare (e₀ : FlowCoordinates φ p P) (T : ℝ) :
    (reverseFlowCoordinates e₀).poincare T = e₀.poincare (-T) := by
  ext y <;>
    simp [FlowCoordinates.poincare, FlowCoordinates.project, FlowCoordinates.slice,
      reverseFlowCoordinates, Flow.reverse_apply]

private theorem reverseFlowCoordinates_returnTime (e₀ : FlowCoordinates φ p P) (T : ℝ) :
    (reverseFlowCoordinates e₀).returnTime T = fun y ↦ -e₀.returnTime (-T) y := by
  ext y
  simp [FlowCoordinates.returnTime, FlowCoordinates.clock, FlowCoordinates.slice,
    reverseFlowCoordinates, Flow.reverse_apply]
  ring

/-- On a small neighborhood of `0` in a flow box, the forward and backward Poincaré
return maps are local inverses. -/
private theorem poincare_comp_neg (e₀ : FlowCoordinates φ p P) {T : ℝ}
    (hT : φ T p = p) :
    ∀ᶠ y in 𝓝 (0 : P), e₀.poincare T (e₀.poincare (-T) y) = y := by
  have hTn : φ (-T) p = p := by
    have h := congrArg (φ (-T)) hT
    simpa [← φ.map_add] using h.symm
  let w : P → ℝ × P := fun y ↦ (-e₀.clock (φ (-T) (e₀.slice y)), y)
  have hw_lim : Tendsto w (𝓝 (0 : P)) (𝓝 (0 : ℝ × P)) := by
    have hc : Tendsto (fun y ↦ -e₀.clock (φ (-T) (e₀.slice y))) (𝓝 0) (𝓝 0) := by
      have h1 : Tendsto e₀.clock (𝓝 p) (𝓝 0) := by
        simpa using e₀.continuousAt_clock.tendsto
      simpa using (h1.comp (e₀.end_tendsto hTn)).neg
    exact hc.prodMk_nhds tendsto_id
  filter_upwards [e₀.poincare_flow hTn, hw_lim.eventually e₀.time,
    hw_lim (e₀.toOpenPartialHomeomorph.open_target.mem_nhds e₀.target_zero)] with y hpf htime hmem
  have h1 : φ T (e₀.slice (e₀.poincare (-T) y)) = e₀.toOpenPartialHomeomorph.symm (w y) := by
    rw [hpf, ← φ.map_add]
    have hadd : T + e₀.returnTime (-T) y = (w y).1 := by
      dsimp [FlowCoordinates.returnTime, w]; ring
    rw [hadd]
    exact htime.symm
  change e₀.project (φ T (e₀.slice (e₀.poincare (-T) y))) = y
  rw [h1]
  unfold FlowCoordinates.project
  rw [e₀.toOpenPartialHomeomorph.right_inv hmem]

/-- Strong asymptotic phase convergence to a closed periodic orbit implies weak
approach (`Approaches`). -/
private theorem approaches_of_weak_phase [T2Space N]
    (γ : φ.PeriodicTrajectory) {q : N} {l : Filter ℝ}
    (h : ∃ s : ℝ, ∀ U : Set (N × N), IsOpen U → (∀ x : N, (x, x) ∈ U) →
      ∀ᶠ t in l, (φ t q, φ (t + s) γ.point) ∈ U) :
    Approaches φ γ.point q l := by
  obtain ⟨s, hs⟩ := h
  intro V hV
  obtain ⟨W, hW_open, hW_orb, hW_sub⟩ := mem_nhdsSet_iff_exists.mp hV
  have hclosed : IsClosed (φ.orbit γ.point) := (compact_periodic_orbit γ).isClosed
  let U : Set (N × N) := (W ×ˢ univ) ∪ (univ ×ˢ (φ.orbit γ.point)ᶜ)
  have hU_open : IsOpen U :=
    (IsOpen.prod hW_open isOpen_univ).union (IsOpen.prod isOpen_univ hclosed.isOpen_compl)
  have hU_diag : ∀ x : N, (x, x) ∈ U := by
    intro x
    by_cases hx : x ∈ φ.orbit γ.point
    · exact Or.inl ⟨hW_orb hx, trivial⟩
    · exact Or.inr ⟨trivial, hx⟩
  change ∀ᶠ t in l, φ t q ∈ V
  filter_upwards [hs U hU_open hU_diag] with t ht
  rcases ht with ⟨hW, _⟩ | ⟨_, hnot⟩
  · exact hW_sub hW
  · exact (hnot ⟨t + s, rfl⟩).elim

end FlowReversal

universe u v

/-- Native proof of Theorem 2.14 (`GE-T2.14`), conditional only on
`GE-X-contrerasOliveira`. -/
theorem homoclinicPoint
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
    (g : SmoothMetric B M) (hk : KupkaSmale g)
    (γ : MarkedOrbit g) (hh : g.HyperbolicReturn γ.point γ.period) :
    ∃ (q : UnitSphere g),
      q ∉ (geodesicFlow g).orbit γ.point ∧
      Approaches (geodesicFlow g) γ.point q atTop ∧
      Approaches (geodesicFlow g) γ.point q atBot := by
  let : MeasurableSpace M := borel M
  have : BorelSpace M := ⟨rfl⟩
  let S := UnitSphere g
  let Φ := geodesicFlow g
  obtain ⟨e₀, hrc, hp_pos, hr_pos, hp_neg, hr_neg⟩ := exists_oriented_surface_flowBox o g γ
  have hTn : g.flow (-γ.period) γ.point = γ.point := by
    have h := congrArg (g.flow (-γ.period)) γ.apply_period
    simpa [← g.flow.map_add] using h.symm
  have hh_e₀ : ∀ z : ℂ, Planar.Multiplier (fderiv ℝ (e₀.poincare γ.period) 0).toLinearMap z →
      ‖z‖ ≠ 1 := fun z hz ↦ hh z ⟨e₀, hrc, hz⟩
  have hbranch := exists_hyperbolic_contracted_point
    (e₀.poincare_zero γ.apply_period) (hp_pos.of_le (by simp))
    (e₀.poincare_zero hTn) (hp_neg.of_le (by simp))
    (poincare_comp_neg e₀ γ.apply_period) hh_e₀
  let W : Filter ℝ → Set S := fun l ↦ {q : S | ∃ s : ℝ,
    ∀ U : Set (S × S), IsOpen U → (∀ x : S, (x, x) ∈ U) →
      ∀ᶠ t in l, (Φ t q, Φ (t + s) γ.point) ∈ U}
  have hex_branch :
      ∃ l : Filter ℝ, (l = atTop ∨ l = atBot) ∧ ∃ x : S, x ∈ W l \ Φ.orbit γ.point := by
    rcases hbranch with ⟨θ, hθ0, hθ1, hdec⟩ | ⟨θ, hθ0, hθ1, hdec⟩
    · obtain ⟨x, hx_not, s, hs⟩ := exists_weak_forward_of_exp_contracted γ e₀
        (hr_pos.differentiableAt (by simp)) hθ0 hθ1 hdec
      exact ⟨atTop, Or.inl rfl, x, ⟨s, hs⟩, hx_not⟩
    · let γ_rev : Φ.reverse.PeriodicTrajectory :=
        { point := γ.point
          period := γ.period
          period_pos := γ.period_pos
          apply_period := by simpa [Flow.reverse_apply] using hTn
          exists_apply_ne := by
            obtain ⟨t, ht⟩ := γ.exists_apply_ne
            exact ⟨-t, by simpa [Flow.reverse_apply] using ht⟩ }
      let e_rev := reverseFlowCoordinates e₀
      have hτ_rev : DifferentiableAt ℝ (e_rev.returnTime γ_rev.period) 0 := by
        rw [reverseFlowCoordinates_returnTime]
        exact (hr_neg.differentiableAt (by simp)).neg
      have hdec_rev : ∀ ε : ℝ, 0 < ε → ∃ y : P, y ≠ 0 ∧
          ∀ n : ℕ, ‖(e_rev.poincare γ_rev.period)^[n] y‖ ≤ ε * θ ^ n := by
        simpa [e_rev, γ_rev, reverseFlowCoordinates_poincare] using hdec
      obtain ⟨x, hx_not_rev, s, hs_rev⟩ :=
        exists_weak_forward_of_exp_contracted γ_rev e_rev hτ_rev hθ0 hθ1 hdec_rev
      have hx_not : x ∉ Φ.orbit γ.point := by
        intro hx
        obtain ⟨t, rfl⟩ := Φ.mem_orbit_iff.mp hx
        exact hx_not_rev (Φ.reverse.mem_orbit_iff.mpr ⟨-t, by simp [γ_rev, Flow.reverse_apply]⟩)
      refine ⟨atBot, Or.inr rfl, x, ⟨-s, fun U hU hdiag ↦ ?_⟩, hx_not⟩
      have hpull := tendsto_neg_atBot_atTop.eventually (hs_rev U hU hdiag)
      filter_upwards [hpull] with t ht
      simpa [γ_rev, Flow.reverse_apply, sub_eq_add_neg, neg_add_rev, add_comm] using ht
  obtain ⟨l, hl, x, hx⟩ := hex_branch
  have hCO := (_root_.GrassmannianYangyang.externalHomoclinics g hk γ hh).2 l hl x hx
  obtain ⟨y, ⟨⟨hy_top, hy_bot⟩, hy_not⟩, _⟩ := hCO
  exact ⟨y, hy_not, approaches_of_weak_phase γ hy_top, approaches_of_weak_phase γ hy_bot⟩

end GrassmannianYangyang.Provider
