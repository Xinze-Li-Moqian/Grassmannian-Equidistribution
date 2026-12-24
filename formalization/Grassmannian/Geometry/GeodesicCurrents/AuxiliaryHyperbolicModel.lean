module

public import Grassmannian.Geometry.GaussBonnet.TotalCurvature
public import Grassmannian.Geometry.GeodesicCurrents.HyperbolicDiskModel
public import Grassmannian.Geometry.GeodesicCurrents.PoincareDiskBoundary
public import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.ClosedSurface
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Existence
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.HopfRinow
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.WithMetric

public noncomputable section

open Bundle CovariantDerivative Manifold MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal Manifold

namespace Grassmannian.Surfaces

universe u v

/-- An open surjection from a locally compact space to a compact space has
a compact subset that surjects. -/
theorem exists_compact_surjecting {X Y : Type*}
    [TopologicalSpace X] [LocallyCompactSpace X] [TopologicalSpace Y] [CompactSpace Y]
    (p : X → Y) (hp : IsOpenMap p) (hs : Function.Surjective p) :
    ∃ K : Set X, IsCompact K ∧ p '' K = univ := by
  classical
  choose x hx using hs
  choose K hK hxK using fun y : Y ↦ exists_compact_mem_nhds (x y)
  have hcover : (univ : Set Y) ⊆ ⋃ y : Y, p '' interior (K y) := by
    intro y _
    exact mem_iUnion.mpr ⟨y, x y, mem_interior_iff_mem_nhds.mpr (hxK y), hx y⟩
  obtain ⟨s, hscover⟩ := isCompact_univ.elim_finite_subcover
    (fun y : Y ↦ p '' interior (K y)) (fun _ ↦ hp _ isOpen_interior) hcover
  refine ⟨⋃ y ∈ s, K y, s.finite_toSet.isCompact_biUnion (fun y _ ↦ hK y), ?_⟩
  apply eq_univ_of_forall
  intro y
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hscover (mem_univ y))
  obtain ⟨has, b, hb, rfl⟩ := mem_iUnion.mp ha
  exact ⟨b, mem_iUnion.mpr ⟨a, mem_iUnion.mpr ⟨has, interior_subset hb⟩⟩, rfl⟩

private theorem finite_deck_translates {X Y Γ : Type*}
    [MetricSpace X] [ProperSpace X] [TopologicalSpace Y] [T1Space Y]
    [Group Γ] [MulAction Γ X] [IsCancelSMul Γ X]
    (p : X → Y) (hp : IsCoveringMap p) (hproj : ∀ (a : Γ) (x : X), p (a • x) = p x)
    (hiso : ∀ a : Γ, Isometry (a • · : X → X)) (o : X) {K : Set X} (hK : IsCompact K) :
    {a : Γ | ∃ x : X, x ∈ K ∧ a • x ∈ K}.Finite := by
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall o
  let fiber := p ⁻¹' {p o}
  have : DiscreteTopology fiber := (hp (p o)).discreteTopology_fiber
  have hfiber : IsDiscrete fiber := DiscreteTopology.isDiscrete
  have hclosed : IsClosed fiber := isClosed_singleton.preimage hp.continuous
  have hfinite : (Metric.closedBall o (R + R) ∩ fiber).Finite :=
    ((isCompact_closedBall _ _).inter_right hclosed).finite (hfiber.mono inter_subset_right)
  have hinj : Function.Injective (fun a : Γ ↦ a • o) := fun a b h ↦
    IsCancelSMul.right_cancel a b o h
  apply (hfinite.preimage hinj.injOn).subset
  rintro a ⟨x, hx, hax⟩
  refine ⟨?_, hproj a o⟩
  apply Metric.mem_closedBall.mpr
  calc
    dist (a • o) o ≤ dist (a • o) (a • x) + dist (a • x) o := dist_triangle _ _ _
    _ = dist o x + dist (a • x) o := by rw [(hiso a).dist_eq]
    _ ≤ R + R := add_le_add (dist_comm o x ▸ Metric.mem_closedBall.mp (hR hx))
      (Metric.mem_closedBall.mp (hR hax))

private theorem auxiliarySurfaceMetric
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (hχ : surfaceEuler B M < 0) : Nonempty (HyperbolicMetric (I := 𝓘(ℝ, B)) (M := M)) := by
  obtain ⟨g⟩ := nonempty_contMDiffRiemannianMetric (IB := 𝓘(ℝ, B)) (n := ⊤) (F := B)
    (E := fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
  have hχr : (surfaceEuler B M : ℝ) < 0 := by exact_mod_cast hχ
  have hneg : ∫ x, g.scalarCurvature x.ofWithMetric
      ∂riemannianVolume 𝓘(ℝ, B) (WithMetric g) < 0 := by
    rw [WithMetric.integral_comp_ofWithMetric g g.scalarCurvature]
    let : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨g.toRiemannianMetric⟩
    let : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      instIsContinuousRiemannianBundle g.toContinuousRiemannianMetric
    have hGB : (∫ x : M, g.scalarCurvature x / 2 ∂riemannianVolume 𝓘(ℝ, B) M) =
        2 * Real.pi * (surfaceEuler B M : ℝ) := gaussBonnet g
    rw [integral_div] at hGB
    have hneg' : 2 * Real.pi * (surfaceEuler B M : ℝ) < 0 :=
      mul_neg_of_pos_of_neg (by positivity) hχr
    linarith only [hGB, hneg']
  obtain ⟨G, _, _, _, _⟩ := g.exists_hyperbolicMetric_metric_eq_rescale Fact.out hneg
  exact ⟨G⟩

private theorem hyperbolicCoverCurvature
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [T3Space M] [PreconnectedSpace M] [LocallyPathConnectedSpace M]
    [SemilocallySimplyConnectedSpace M]
    (G : HyperbolicMetric (I := 𝓘(ℝ, B)) (M := M)) (o : M) :
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(G.metric.universalCover o).toRiemannianMetric⟩
    letI : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B
        (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      Bundle.instIsContMDiffRiemannianBundle (G.metric.universalCover o)
    (leviCivitaConnection 𝓘(ℝ, B) (UniversalCover o)).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection 𝓘(ℝ, B)) (-1) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨G.metric.toRiemannianMetric⟩
  let : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    Bundle.instIsContMDiffRiemannianBundle G.metric
  let lift := G.metric.universalCover o
  let : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨lift.toRiemannianMetric⟩
  let : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B
      (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    Bundle.instIsContMDiffRiemannianBundle lift
  change (leviCivitaConnection 𝓘(ℝ, B) (UniversalCover o)).HasConstantSectionalCurvature
    (isMetricCompatible_leviCivitaConnection 𝓘(ℝ, B)) (-1)
  rw [hasConstantSectionalCurvature_iff]
  simp only [hasSectionalCurvatureAt_iff]
  intro x v w hvw
  rw [G.metric.sectionalCurvature_universalCover x v w]
  let L := mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (UniversalCover.proj : UniversalCover o → M) x
  have hL : Function.Injective L :=
    (UniversalCover.isInvertible_mfderiv_proj (I := 𝓘(ℝ, B)) x).injective
  have hpair : L ∘ ![v, w] = ![L v, L w] := by
    funext i
    fin_cases i <;> rfl
  have hli := hvw.map' L.toLinearMap (LinearMap.ker_eq_bot.mpr hL)
  change LinearIndependent ℝ (L ∘ ![v, w]) at hli
  exact (G.hasConstantSectionalCurvature.hasSectionalCurvatureAt
    (UniversalCover.proj x)).sectionalCurvature_eq (L v) (L w) (hpair ▸ hli)

local notation "Disk" => Metric.ball (0 : ℂ) 1
local notation "ClosedDisk" => Metric.closedBall (0 : ℂ) 1
local notation "Circle" => Metric.sphere (0 : ℂ) 1

private def diskDistance (z w : Disk) : ℝ :=
  2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))

private theorem extendDiskDeckAction {X Γ : Type*} [TopologicalSpace X]
    [Group Γ] [MulAction Γ X] [ContinuousConstSMul Γ X]
    (r : X → X → ℝ≥0∞) (e : X ≃ₜ Disk)
    (he : ∀ x y : X, r x y = ENNReal.ofReal (diskDistance (e x) (e y)))
    (hdist : ∀ (a : Γ) (x y : X), r (a • x) (a • y) = r x y) :
    ∃ (closed : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
      (boundary : Γ →* (Circle ≃ₜ Circle)),
      (∀ (a : Γ) (x : X),
        (closed a ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
          (e (a • x)).val) ∧
      ∀ (a : Γ) (z : Circle),
        (closed a ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
          (boundary a z).val := by
  let perm (a : Γ) : Equiv.Perm Disk :=
    (e.symm.toEquiv.trans (Homeomorph.smul a).toEquiv).trans e.toEquiv
  have hperm (a : Γ) (z : Disk) : perm a z = e (a • e.symm z) := rfl
  let action : Γ →* Equiv.Perm Disk :=
    { toFun := perm
      map_one' := by
        apply Equiv.ext
        intro z
        simp [hperm]
      map_mul' := fun a b ↦ by
        apply Equiv.ext
        intro z
        simp [Equiv.Perm.mul_apply, hperm, mul_smul] }
  have hnneg (z w : Disk) : 0 ≤ diskDistance z w :=
    mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr (by positivity))
  have haction (a : Γ) (z w : Disk) :
      diskDistance (action a z) (action a w) = diskDistance z w := by
    apply (ENNReal.ofReal_eq_ofReal_iff (hnneg _ _) (hnneg _ _)).mp
    change ENNReal.ofReal (diskDistance (perm a z) (perm a w)) = _
    rw [hperm, hperm]
    calc
      _ = r (a • e.symm z) (a • e.symm w) := (he _ _).symm
      _ = r (e.symm z) (e.symm w) := hdist a _ _
      _ = _ := by simpa only [Homeomorph.apply_symm_apply] using he (e.symm z) (e.symm w)
  obtain ⟨⟨closed, boundary⟩, ⟨hclosed, hboundary⟩, _⟩ :=
    (poincareDiskBoundary (Γ := Γ)).2 action haction
  refine ⟨closed, boundary, ?_, hboundary⟩
  intro a x
  simpa only [action, MonoidHom.coe_mk, OneHom.coe_mk, hperm, Homeomorph.symm_apply_apply]
    using (hclosed a).1 (e x)

/-- The fixed auxiliary hyperbolic disk model, with the extended deck action and
compactness properties of the based universal covering. -/
theorem auxiliaryHyperbolicModel
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (x₀ : M) (hχ : surfaceEuler B M < 0) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let openDisk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let unitCircle : Set ℂ := Metric.sphere 0 1
    ∃ h : SmoothMetric B M, (∀ x : M, h.scalarCurvature x = -2) ∧
      letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover x₀).toRiemannianMetric⟩
      let diskDistance : ℂ → ℂ → ℝ := fun z w ↦
        2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))
      ∃ (e : UniversalCover x₀ ≃ₜ openDisk)
        (action : FundamentalGroup M x₀ →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M x₀ →* (unitCircle ≃ₜ unitCircle)),
        (∀ x y : UniversalCover x₀,
          Manifold.riemannianEDist 𝓘(ℝ, B) x y =
            ENNReal.ofReal (diskDistance (e x).val (e y).val)) ∧
        (∀ a : FundamentalGroup M x₀, ∀ x : UniversalCover x₀,
          (action a ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (a • x)).val) ∧
        (∀ a : FundamentalGroup M x₀, ∀ z : unitCircle,
          (action a ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary a z).val) ∧
        (∀ a : FundamentalGroup M x₀, ∀ x y : UniversalCover x₀,
          Manifold.riemannianEDist 𝓘(ℝ, B) (a • x) (a • y) =
            Manifold.riemannianEDist 𝓘(ℝ, B) x y) ∧
        (∀ a : FundamentalGroup M x₀, ∀ x : UniversalCover x₀, a • x = x → a = 1) ∧
        (∀ K : Set (UniversalCover x₀), IsCompact K →
          {a : FundamentalGroup M x₀ |
            ∃ x : UniversalCover x₀, x ∈ K ∧ a • x ∈ K}.Finite) ∧
        ∃ K : Set (UniversalCover x₀), IsCompact K ∧
          ∀ x : UniversalCover x₀, ∃ a : FundamentalGroup M x₀, a • x ∈ K := by
  classical
  let I := 𝓘(ℝ, B)
  let := I.locallyPathConnectedSpace_of_chartedSpace M
  let := I.semilocallySimplyConnectedSpace M
  let : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let U := UniversalCover x₀
  let Γ := FundamentalGroup M x₀
  let p : U → M := UniversalCover.proj
  let o : U := UniversalCover.basepointLift x₀
  have hn : finrank ℝ B = 2 := Fact.out
  obtain ⟨G⟩ := auxiliarySurfaceMetric hχ
  let h : SmoothMetric B M := G.metric
  refine ⟨h, G.scalarCurvature_metric_of_finrank_eq_two hn, ?_⟩
  let : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨h.toRiemannianMetric⟩
  let : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    Bundle.instIsContMDiffRiemannianBundle h
  let : LocallyCompactSpace U := Manifold.locallyCompact_of_finiteDimensional I
  let lift := h.universalCover x₀
  let : RiemannianBundle (fun x : U ↦ TangentSpace I x) := ⟨lift.toRiemannianMetric⟩
  let : IsContMDiffRiemannianBundle I ∞ B (fun x : U ↦ TangentSpace I x) :=
    Bundle.instIsContMDiffRiemannianBundle lift
  let : IsContinuousRiemannianBundle B (fun x : U ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := I) (n := ∞) (F := B) (V := fun x : U ↦ TangentSpace I x)
  let : MetricSpace U := TauCeti.MetricSpace.ofRiemannianMetric I U
  have hcomplete : IsGeodesicallyCompleteAt I M x₀ := by
    let : LocallyCompactSpace M := Manifold.locallyCompact_of_finiteDimensional I
    let : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace I x) :=
      IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
        (IB := I) (n := ∞) (F := B) (V := fun x : M ↦ TangentSpace I x)
    let : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric I M
    exact (completeSpace_iff_isGeodesicallyCompleteAt (I := I) x₀).mp G.complete
  let : CompleteSpace U := h.completeSpace_universalCover x₀ hcomplete
  obtain ⟨e, he⟩ := hyperbolicDiskModel (B := B) (hyperbolicCoverCurvature G x₀)
  let hp : IsQuotientCoveringMap p Γ := UniversalCover.isQuotientCoveringMap
  have hlocal : IsLocalRiemannianIsometry I I p :=
    h.isLocalRiemannianIsometry_universalCoverProj x₀
  have hdist (a : Γ) (x y : U) :
      riemannianEDist I (a • x) (a • y) = riemannianEDist I x y := by
    simpa using (hp.deckIsometry hlocal a).riemannianEDist_eq x y
  obtain ⟨closed, boundary, hclosed, hboundary⟩ :=
    extendDiskDeckAction (Γ := Γ) (riemannianEDist I) e he hdist
  refine ⟨e, closed, boundary, he, hclosed, hboundary, hdist, ?_, ?_, ?_⟩
  · intro a x hx
    exact IsCancelSMul.right_cancel a 1 x (hx.trans (one_smul _ x).symm)
  · let : ProperSpace U :=
      ((tfae_expDomain_eq_univ (I := I) o).out 3 2).mp (inferInstance : CompleteSpace U)
    have hiso (a : Γ) : Isometry (a • · : U → U) := by
      simpa using (IsometryClass.isometry (hp.deckIsometry hlocal a))
    intro K hK
    exact finite_deck_translates p (UniversalCover.isCoveringMap x₀) UniversalCover.proj_smul
      hiso o hK
  · obtain ⟨K, hK, himage⟩ := exists_compact_surjecting p
      (UniversalCover.isCoveringMap x₀).isOpenMap
      (UniversalCover.proj_surjective_of_preconnectedSpace x₀)
    refine ⟨K, hK, fun x ↦ ?_⟩
    have hx : p x ∈ p '' K := by rw [himage]; exact mem_univ _
    obtain ⟨y, hy, hyx⟩ := hx
    obtain ⟨a, ha⟩ := UniversalCover.proj_eq_iff_mem_orbit.mp hyx
    refine ⟨a, ?_⟩
    change (fun δ : Γ ↦ δ • x) a ∈ K
    rwa [ha]

end Grassmannian.Surfaces
