module

public import GrassmannianEquidistribution.Paper.Section03.HyperbolicCycles.Band
public import GrassmannianEquidistribution.Dynamics.Iteration.Action
public import GrassmannianEquidistribution.Dynamics.Iteration.TwistEstimate
import Mathlib.Tactic.Linarith

/-! # Local lemma (`lem:hyperbolic-cycles`). Hyperbolic cycles in every neighborhood

Work in the symplectic coordinates of the cubic normal form. The angle
need not satisfy any further arithmetic restriction once the jet is given.
All prefixes stay in the prescribed set, even though neither a disk nor
an annulus is assumed invariant.
-/

@[expose] public noncomputable section

open Filter Set Metric Function Complex
open scoped Topology ContDiff ComplexConjugate

namespace GrassmannianEquidistribution.Elliptic

variable {F : ℂ → ℂ} {ζ : ℂ} {b : ℝ}

theorem small_cycle (hζ : ‖ζ‖ = 1) (hb : b ≠ 0) (hj : FlatJetThree (F - twist ζ b))
    (hd : ∀ᶠ x in 𝓝 0, ContDiffAt ℝ 3 F x ∧ PreservesAreaAt F x)
    {U : Set ℂ} (hU : U ∈ 𝓝 0) :
    ∃ (n : ℕ) (x : ℂ), 0 < n ∧ x ≠ 0 ∧ F^[n] x = x ∧
      (∀ k < n, F^[k] x ∈ U) ∧ PreservesAreaAt (F^[n]) x ∧
      LinearMap.det (1-(fderiv ℝ (F^[n]) x).toLinearMap) ≤ 0 := by
  obtain ⟨w,hw,q,hq,ht⟩ := limiting_phase hζ
  obtain ⟨r,ε,hr,hε,htest⟩ := fixed_point_close hw hb
  obtain ⟨R,hR,hest⟩ := twist_estimate hζ hj (hd.mono fun _ h ↦ h.1) r hr
  have hball := eventually_on_shrinking_ball (hd.and (eventually_mem_set.mpr hU)) (R+1)
  obtain ⟨i,hpos,hbd,he,hw'⟩ := ((hq.eventually (eventually_gt_atTop 0)).and
    ((hq.eventually hball).and ((hq.eventually (hest (ε/2) (half_pos hε))).and
      (ht.eventually (ball_mem_nhds w hε))))).exists
  let n := q i
  let s := radialScale n
  let G := rescaled s F
  have hn : 0 < n := hpos
  have hs : s ≠ 0 := (radialScale_pos hn).ne'
  have hg (x : ℂ) (hx : x ∈ ball (0 : ℂ) (R+1)) :
      ContDiffAt ℝ 2 G x ∧ PreservesAreaAt G x := by
    have H := (hbd x (by simpa using (mem_ball.mp hx).le)).1
    exact area_rescaled hs (H.1.of_le (by norm_num)) H.2
  have hstay (x : ℂ) (hx : ‖x‖ ≤ r) (k : ℕ) (hk : k < n) :
      G^[k] x ∈ ball (0 : ℂ) (R+1) := by
    have hz : ‖(x,(0 : ℂ))‖ ≤ r := by simp [Prod.norm_def,hx]
    have he' : ‖(tangentStep G)^[k] (x,0)‖ ≤ R := (he (x,0) hz k hk.le).2
    rw [Prod.norm_def,tangentStep_fst] at he'
    rw [mem_ball,dist_zero_right]
    exact lt_of_le_of_lt (le_trans (le_max_left _ _) he') (lt_add_of_pos_right _ one_pos)
  obtain ⟨A,hA⟩ := action_iterate hg n
  have hc (p : ℂ × ℂ) (hp : ‖p‖ ≤ r) :
      dist (tangentStep (G^[n]) p) (tangentStep (twist (ζ^n) b) p) < ε := by
    have hp' : ‖p.1‖ ≤ r := by rw [Prod.norm_def] at hp; exact le_trans (le_max_left _ _) hp
    have ht := (tangentStep_iterate (m := n) (x := p.1)
      (fun k hk ↦ (hg _ (hstay _ hp' k hk)).1.differentiableAt (by norm_num)) p.2).2
    have e : (n : ℝ) * ((n : ℝ)⁻¹*b) = b := mul_inv_cancel_left₀ (by positivity) b
    have hh : dist ((tangentStep G)^[n] p)
        (tangentStep (twist (ζ^n) (n*((n : ℝ)⁻¹*b))) p) ≤ ε/2 := (he p hp n le_rfl).1
    rw [e] at hh
    rw [← show (tangentStep G)^[n] p = tangentStep (G^[n]) p from ht]
    exact hh.trans_lt (half_lt_self hε)
  obtain ⟨x,hx,hxr,hfix,hdet⟩ := htest (ζ^n) (G^[n]) A hw' (fun x hx ↦
    ⟨(hA x (hstay x hx)).1.of_le (by norm_num),(hA x (hstay x hx)).2.2⟩) hc
  have hscale (k : ℕ) : s • G^[k] x = F^[k] (s • x) := by
    dsimp only [G]
    rw [rescaled_iterate hs,rescaled,smul_inv_smul₀ hs]
  have hmem (k : ℕ) (hk : k < n) :
      (ContDiffAt ℝ 3 F (F^[k] (s • x)) ∧ PreservesAreaAt F (F^[k] (s • x))) ∧
        F^[k] (s • x) ∈ U := by
    rw [← hscale k]
    exact hbd _ (by simpa using (mem_ball.mp (hstay x hxr k hk)).le)
  have hdf := (tangentStep_iterate (m := n) (F := F) (x := s • x)
    (fun k hk ↦ (hmem k hk).1.1.differentiableAt (by norm_num)) 0).1
  have hder : fderiv ℝ (G^[n]) x = fderiv ℝ (F^[n]) (s • x) := by
    rw [show G^[n] = rescaled s (F^[n]) from funext fun y ↦ rescaled_iterate hs F y n]
    exact (rescaled_deriv hs hdf).fderiv
  refine ⟨n,s • x,hn,smul_ne_zero hs hx,by rw [← hscale,hfix],fun k hk ↦ (hmem k hk).2,
    ?_,by rw [← hder]; exact hdet⟩
  intro v w
  rw [← hder]
  exact (hA x (hstay x hxr)).2.1 v w

/-- The local hyperbolic cycle lemma, in normal form. Nondegeneracy is
required at the closing iterate, which may not be a least period. -/
theorem hyperbolic_cycles (hζ : ‖ζ‖ = 1) (hb : b ≠ 0) (hj : FlatJetThree (F - twist ζ b))
    (hd : ∀ᶠ x in 𝓝 0, ContDiffAt ℝ 3 F x ∧ PreservesAreaAt F x)
    {D : Set ℂ} (hD : D ∈ 𝓝 0)
    (hn : ∀ n : ℕ, 0 < n → ∀ x, F^[n] x = x → (∀ k < n, F^[k] x ∈ D) →
      ¬ Planar.Multiplier (planarDerivative (F^[n]) x) 1)
    {U : Set ℂ} (hU : U ∈ 𝓝 0) :
    ∃ (n : ℕ) (x : ℂ), 0 < n ∧ x ≠ 0 ∧ F^[n] x = x ∧
      (∀ k < n, F^[k] x ∈ U ∩ D) ∧
      ∀ z, Planar.Multiplier (planarDerivative (F^[n]) x) z → ‖z‖ ≠ 1 := by
  obtain ⟨n,x,hp,hx,hf,hk,ha,hdet⟩ := small_cycle hζ hb hj hd (inter_mem hU hD)
  exact ⟨n,x,hp,hx,hf,hk,derivative_hyperbolic ha
    (hn n hp x hf fun k h ↦ (hk k h).2) hdet⟩

end GrassmannianEquidistribution.Elliptic
