module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Returns
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Branches
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Iteration

/-! # Lemma 2.13 (`lem:lifted-kupka-smale`)

All statements concern the one metric obtained by pullback. The two
possible prime periods are treated in `prime_period` and the return germs
in `lifted_return`. No genericity of metrics on the covering surface is used.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M

variable [CompactSpace M] [T2Space M]

variable (g : SmoothMetric B M)

local notation "gu" => metric g
local notation "πg" => sphereProjection g
local notation "TP" => tangentMap IB IB (projection B M)

/-- The full Kupka–Smale property ascends, including for two orbits
with the same projection. -/
theorem lemma213 (hs : External.SymplecticReturn B M)
    (h : g.KupkaSmale) : (gu).KupkaSmale := by
  constructor
  · intro γ z hz
    have hm := (multiplier_iff g hs γ).mp hz
    obtain ⟨δ,hp,ht⟩ := projected_trajectory g γ
    rw [← hp,← ht] at hm
    exact h.1 δ z hm
  · intro γ δ hγ hδ z ha hb
    apply transverse_lift g δ hb
    have hx := (hyperbolic_iff g hs γ).mp hγ
    have hy := (hyperbolic_iff g hs δ).mp hδ
    have ha' := ha.project (πg).continuous (sphereProjection_flow g)
    have hb' := hb.project (πg).continuous (sphereProjection_flow g)
    obtain ⟨γ',h₁,h₂⟩ := projected_trajectory g γ
    obtain ⟨δ',h₃,h₄⟩ := projected_trajectory g δ
    rw [← h₁,← h₂] at hx
    rw [← h₃,← h₄] at hy
    rw [← h₁] at ha'
    rw [← h₃] at hb'
    rw [← h₁,← h₃]
    exact h.2 γ' δ' hx hy (πg z) ha' hb'

/-- Mark the chosen lift and use a common positive period 2T, whether
or not the prime period doubled. -/
theorem hyperbolic_lift (hs : External.SymplecticReturn B M)
    (γ : g.flow.PeriodicTrajectory) (hh : g.HyperbolicReturn γ.point γ.period)
    (p : (gu).Sphere) (hp : πg p = γ.point) :
    ∃ δ : (gu).flow.PeriodicTrajectory, δ.point = p ∧ δ.period = 2*γ.period ∧
      (gu).HyperbolicReturn δ.point δ.period := by
  have hret : g.flow γ.period (πg p) = πg p := by rw [hp,γ.apply_period]
  let δ : (gu).flow.PeriodicTrajectory :=
    ⟨p,2*γ.period,mul_pos (by norm_num) γ.period_pos,
      double_period g p hret,(gu).exists_flow_ne _⟩
  refine ⟨δ,rfl,rfl,(hyperbolic_iff g hs δ).mpr ?_⟩
  change g.HyperbolicReturn (πg p) (2*γ.period)
  rw [hp]
  have hd := (g.hyperbolic_iterate_iff hs γ 2).mpr hh
  simpa only [Flow.PeriodicTrajectory.point_iterate,
    Flow.PeriodicTrajectory.period_iterate,show ((2 : ℕ+) : ℕ) = 2 from rfl,
    Nat.cast_ofNat] using hd

end GrassmannianEquidistribution.OrientationLift

