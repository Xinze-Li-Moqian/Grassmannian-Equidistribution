module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.Represents
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.LengthLift
import GrassmannianYangyang.Frozen.Paper.Displacement
import GrassmannianYangyang.Frozen.Paper.LiftedAxis
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance
import TauCeti.Geometry.Manifold.Topology

/-!
# Marked minimization (`GE-L5.1`)

Provider for `GrassmannianYangyang.minimizingPeriod`: lifts the marked geodesic and competitor via
`GE-S5-axis`, identifies the Riemannian distance on the universal cover with the projected
piecewise-`C¹` length infimum via local isometry, and applies `GE-S5-displacement` to the deck
isometry.
-/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open GrassmannianEquidistribution (HasMonodromy)
open scoped ContDiff ENNReal Manifold TauCeti TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [MeasurableSpace M] [BorelSpace M] in
private lemma edist_eq_projected_iInf
    (g : SmoothMetric B M) {o : M} (x y : UniversalCover o) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
    letI : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
    haveI := g.continuous_metric
    haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover o) IB
    letI : MetricSpace (UniversalCover o) := MetricSpace.ofRiemannianMetric IB (UniversalCover o)
    edist x y =
      (⨅ p : ℝ → UniversalCover o, ⨅ (_ : Continuous p ∧ p 0 = x ∧ p 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (UniversalCover.proj ∘ p) 0 1),
        g.loopLength (UniversalCover.proj ∘ p)) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
  have _ := g.continuous_metric
  have _ := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover o) IB
  let _ : MetricSpace (UniversalCover o) := MetricSpace.ofRiemannianMetric IB (UniversalCover o)
  have hloc : IsLocalRiemannianIsometry IB IB (UniversalCover.proj (x₀ := o)) :=
    UniversalCover.isLocalRiemannianIsometry_proj (I := IB) o
  apply le_antisymm
  · refine le_iInf fun p ↦ le_iInf fun ⟨hp, hp0, hp1, hsmooth⟩ ↦ ?_
    rw [← hp0, ← hp1]
    exact GrassmannianEquidistribution.lift_edist_le_length hloc hsmooth hp (fun _ _ ↦ rfl)
  · refine le_of_forall_gt_imp_ge_of_dense fun r hr ↦ ?_
    have hriem : Manifold.riemannianEDist IB x y < r := by
      rwa [← IsRiemannianManifold.out (I := IB)]
    obtain ⟨γ, hγ0, hγ1, hγ_smooth, hγ_len⟩ := Manifold.exists_lt_of_riemannianEDist_lt hriem
    let p : ℝ → UniversalCover o := fun t ↦ γ (projIcc (0 : ℝ) 1 zero_le_one t).val
    have hp_eq : EqOn p γ (Icc 0 1) := fun t ht ↦ by
      simp [p, Set.projIcc_of_mem zero_le_one ht]
    have hp_cont : Continuous p :=
      hγ_smooth.continuousOn.comp_continuous (continuous_subtypeVal.comp continuous_projIcc)
        fun t ↦ (projIcc (0 : ℝ) 1 zero_le_one t).property
    have hp_smooth : ContMDiffOn 𝓘(ℝ) IB 1 p (Icc 0 1) := hγ_smooth.congr hp_eq
    have hproj_smooth : ContMDiffOn 𝓘(ℝ) IB 1 (UniversalCover.proj ∘ p) (Icc 0 1) :=
      ((hloc.isLocalDiffeomorph (n := 1) (by norm_num) (by simp)).contMDiff.comp_contMDiffOn
        hp_smooth)
    have hadm : Continuous p ∧ p 0 = x ∧ p 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (UniversalCover.proj ∘ p) 0 1 :=
      ⟨hp_cont, by simpa [p] using hγ0, by simpa [p] using hγ1,
        IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one hproj_smooth⟩
    show (⨅ p' : ℝ → UniversalCover o, ⨅ (_ : Continuous p' ∧ p' 0 = x ∧ p' 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (UniversalCover.proj ∘ p') 0 1),
        g.loopLength (UniversalCover.proj ∘ p')) ≤ r
    refine iInf_le_of_le p (iInf_le_of_le hadm ?_)
    change Manifold.pathELength IB (UniversalCover.proj ∘ p) 0 1 ≤ r
    rw [hloc.pathELength_comp hp_smooth, Manifold.pathELength_congr hp_eq]
    exact hγ_len.le

/-- Every piecewise-`C¹` competitor loop in the marked monodromy class has length at least
the marked geodesic period (`GE-L5.1`). -/
theorem minimizingPeriod
    (g : SmoothMetric B M) {o : M} (δ : FundamentalGroup M o)
    (hg : NoConjugatePoints g) (γ : MarkedOrbit g) (hγ : g.represents δ γ)
    (c : ℝ → M) (hc : IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1 ∧
      HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ c t.val)) :
    ENNReal.ofReal γ.period ≤ g.loopLength c := by
  by_cases htop : g.loopLength c = ⊤
  · rw [htop]; exact le_top
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
  have _ := g.continuous_metric
  have _ := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover o) IB
  let _ : MetricSpace (UniversalCover o) := MetricSpace.ofRiemannianMetric IB (UniversalCover o)
  have hcov : IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o) :=
    UniversalCover.isQuotientCoveringMap
  have hloc : IsLocalRiemannianIsometry IB IB (UniversalCover.proj (x₀ := o)) :=
    UniversalCover.isLocalRiemannianIsometry_proj (I := IB) o
  obtain ⟨hAxisEx, hCompLift, hAxisProps⟩ := GrassmannianYangyang.liftedAxis g δ hg γ
  obtain ⟨α, hα⟩ := hAxisEx hγ
  obtain ⟨_, hInf⟩ := hAxisProps α hα
  obtain ⟨q, hq_cont, hq_eq, hq1⟩ := hCompLift c δ (Or.inl rfl) hc.1 hc.2
  let dIso : UniversalCover o ≃ᵢ UniversalCover o := (hcov.deckIsometry hloc δ : _)
  have hd_apply : ∀ z : UniversalCover o, dIso z = δ • z := fun z ↦ by
    change (hcov.deckIsometry hloc δ) z = δ • z
    rw [hcov.coe_deckIsometry]
  have hd_iter : ∀ (n : ℕ) (z : UniversalCover o), dIso^[n] z = δ ^ n • z := fun n z ↦ by
    induction n with
    | zero => simp
    | succ n ih => rw [Function.iterate_succ_apply', ih, hd_apply, pow_succ', mul_smul]
  have hx : ∀ n : ℕ, dist (α 0) (dIso^[n] (α 0)) = n * γ.period := fun n ↦ by
    rw [hd_iter]
    have hed : edist (α 0) (δ ^ n • α 0) = ENNReal.ofReal (n * γ.period) := by
      rw [edist_eq_projected_iInf g (α 0) (δ ^ n • α 0), hInf n]
    have hnn : 0 ≤ (n : ℝ) * γ.period := mul_nonneg (Nat.cast_nonneg n) γ.period_pos.le
    rw [← ENNReal.toReal_ofReal hnn, ← hed, dist_edist]
  let L : ℝ := (g.loopLength c).toReal
  have hy : dist (q 0) (dIso (q 0)) ≤ L := by
    rw [hd_apply, ← hq1, dist_edist]
    have hed : edist (q 0) (q 1) ≤ g.loopLength c :=
      GrassmannianEquidistribution.lift_edist_le_length hloc hc.1 hq_cont hq_eq
    exact ENNReal.toReal_mono htop hed
  have hTle : γ.period ≤ L :=
    (GrassmannianYangyang.displacement dIso (α 0) (q 0) γ.period L hx hy).2
  calc ENNReal.ofReal γ.period ≤ ENNReal.ofReal L := ENNReal.ofReal_le_ofReal hTle
    _ = g.loopLength c := ENNReal.ofReal_toReal htop

end GrassmannianYangyang.Provider
