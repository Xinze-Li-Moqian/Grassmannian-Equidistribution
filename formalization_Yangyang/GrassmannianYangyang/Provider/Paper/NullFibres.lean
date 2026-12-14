module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.LengthLift
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.AngularCoordinates
import GrassmannianYangyang.Frozen.Paper.ExternalGRCountable
import GrassmannianYangyang.Frozen.Paper.ExternalGRStrip
import GrassmannianYangyang.Frozen.Paper.StripQuotient
import GrassmannianYangyang.Library.Jacobi.ClosedGeodesics
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Order.MonotoneConvergence
import TauCeti.AlgebraicTopology.UniversalCover.Classification.Pointed.Basic
import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
import TauCeti.Geometry.Manifold.Topology
import TauCeti.Topology.Covering.Countable

/-!
# Nullity of nonsingleton quotient fibres
-/

public noncomputable section

open Bundle Filter Manifold MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped TauCeti
open scoped GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric
open GrassmannianEquidistribution (UnitTangent mixture measurable_conditional_law)

namespace GrassmannianYangyang.Provider

/-- Over a compact metric domain, the nonsingleton fibres form a countable union of compact sets. -/
private theorem measurableSet_nontrivialFibres {Y X : Type*} [MetricSpace Y] [CompactSpace Y]
    [TopologicalSpace X] [T2Space X] [MeasurableSpace X] [BorelSpace X] (q : C(Y, X)) :
    MeasurableSet {x : X | ¬(q ⁻¹' {x}).Subsingleton} := by
  let A (n : ℕ) : Set (Y × Y) := {z | q z.1 = q z.2 ∧ 1 / (n + 1 : ℝ) ≤ dist z.1 z.2}
  let K (n : ℕ) := (fun z : Y × Y ↦ q z.1) '' A n
  have hK (n : ℕ) : IsCompact (K n) := by
    have hA : IsClosed (A n) :=
      (isClosed_eq (q.continuous.comp continuous_fst) (q.continuous.comp continuous_snd)).inter
        (isClosed_le continuous_const (continuous_fst.dist continuous_snd))
    exact hA.isCompact.image (q.continuous.comp continuous_fst)
  have hN : {x : X | ¬(q ⁻¹' {x}).Subsingleton} = ⋃ n, K n := by
    ext x
    constructor
    · intro hx
      obtain ⟨u, hu, v, hv, hne⟩ := not_subsingleton_iff.mp hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
      exact mem_iUnion.mpr ⟨n, ⟨(u, v), ⟨hu.trans hv.symm, hn.le⟩, hu⟩⟩
    · intro hx hsub
      obtain ⟨n, ⟨⟨u, v⟩, ha, hq⟩⟩ := mem_iUnion.mp hx
      have heu : u ∈ q ⁻¹' {x} := hq
      have hev : v ∈ q ⁻¹' {x} := ha.1.symm.trans hq
      have hdist : 0 < dist u v := (by positivity : 0 < 1 / (n + 1 : ℝ)).trans_le ha.2
      exact (dist_pos.mp hdist) (hsub heu hev)
  rw [hN]
  exact MeasurableSet.iUnion fun n ↦ (hK n).isClosed.measurableSet

universe u_1 u_2 u_3

variable {B : Type u_1} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type u_2} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ, B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
local notation "m₀" => (liouville g : Measure S)
local notation "D" => Metric.ball (0 : ℂ) 1

/-- Countable direction sections have zero Liouville mass by the angular mixture formula. -/
private theorem liouville_null_of_countable_sections (A : Set S) (hA : MeasurableSet A)
    (hcount : ∀ x : M, (A ∩ (baseProjection g) ⁻¹' {x}).Countable) : m₀ A = 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hnull (x : M) : (g.angular x : Measure S) A = 0 := by
    let e : OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace IB x) ℂ :=
      ⟨x, UnitTangent.frameAtPoint (I := IB) x⟩
    let v := UnitTangent.framedDirection e
    change Measure.map v AddCircle.haarAddCircle A = 0
    rw [Measure.map_apply (UnitTangent.continuous_framedDirection_at e).measurable hA]
    have hv : v ⁻¹' A = v ⁻¹' (A ∩ (baseProjection g) ⁻¹' {x}) := by
      ext θ
      exact ⟨fun h ↦ ⟨h, rfl⟩, And.left⟩
    rw [hv]
    exact ((hcount x).preimage (UnitTangent.framedDirection_injective e)).measure_zero _
  change Measure.bind (g.areaProbability : Measure M) (fun x ↦ (g.angular x : Measure S)) A = 0
  rw [Measure.bind_apply hA (measurable_conditional_law g.angular).aemeasurable]
  simp only [hnull, lintegral_zero]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Projected path lengths compute the distance in any equivalent locally isometric cover. -/
private theorem projectedPathDistance_eq_dist
    {Y : Type*} [MetricSpace Y] [ChartedSpace B Y] [IsManifold IB ∞ Y]
    [RiemannianBundle (fun y : Y ↦ TangentSpace IB y)] [IsRiemannianManifold IB Y]
    (p : ℂ → M) (e : D ≃ₜ Y) (q : Y → M) (he : ∀ z : D, q (e z) = p z.val)
    (hi : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      IsLocalRiemannianIsometry IB IB q) (x y : D) :
    (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ D ∧ c 0 = x.val ∧ c 1 = y.val ∧
      IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal =
      dist (e x) (e y) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hlength : (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ D ∧ c 0 = x.val ∧
      c 1 = y.val ∧ IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)) =
      edist (e x) (e y) := by
    apply le_antisymm
    · refine le_of_forall_gt fun r hr ↦ ?_
      have hr' : riemannianEDist IB (e x) (e y) < r := by
        rwa [← IsRiemannianManifold.out (I := IB)]
      obtain ⟨γ, hγx, hγy, hγsmooth, hγshort, _, _⟩ :=
        exists_lt_locally_constant_of_riemannianEDist_lt hr' (zero_lt_one : (0 : ℝ) < 1)
      let c : ℝ → ℂ := fun t ↦ (e.symm (γ t)).val
      have hcomp : p ∘ c = q ∘ γ := by
        funext t
        exact (he (e.symm (γ t))).symm.trans (congrArg q (e.apply_symm_apply _))
      have hqγ : ContMDiff 𝓘(ℝ) IB 1 (q ∘ γ) :=
        (hi.contMDiff.of_le (by simp)).comp hγsmooth
      have hc : Continuous c ∧ range c ⊆ D ∧ c 0 = x.val ∧ c 1 = y.val ∧
          IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1 := by
        refine ⟨continuous_subtypeVal.comp (e.symm.continuous.comp hγsmooth.continuous),
          range_subset_iff.mpr fun t ↦ (e.symm (γ t)).property, ?_, ?_, ?_⟩
        · simp [c, hγx]
        · simp [c, hγy]
        · rw [hcomp]
          exact IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one hqγ.contMDiffOn
      have hle : (⨅ b : ℝ → ℂ, ⨅ (_ : Continuous b ∧ range b ⊆ D ∧ b 0 = x.val ∧
          b 1 = y.val ∧ IsPiecewiseContMDiffOn IB 1 (p ∘ b) 0 1), g.loopLength (p ∘ b)) ≤
          g.loopLength (p ∘ c) := iInf₂_le c hc
      refine hle.trans_lt ?_
      change pathELength IB (p ∘ c) 0 1 < r
      rwa [hcomp, hi.pathELength_comp hγsmooth.contMDiffOn]
    · refine le_iInf₂ fun c ⟨hc, hd, hcx, hcy, hs⟩ ↦ ?_
      let l : ℝ → Y := fun t ↦ e ⟨c t, hd (mem_range_self t)⟩
      have hl : Continuous l := e.continuous.comp (hc.subtype_mk _)
      have hx : l 0 = e x := congrArg e (Subtype.ext hcx)
      have hy : l 1 = e y := congrArg e (Subtype.ext hcy)
      rw [← hx, ← hy]
      exact GrassmannianEquidistribution.lift_edist_le_length hi hs hl
        (fun t _ ↦ he ⟨c t, hd (mem_range_self t)⟩)
  rw [hlength, edist_dist, ENNReal.toReal_ofReal dist_nonneg]

/-- A synchronously bounded curve crosses the zero level of the line's forward Busemann function. -/
private theorem exists_busemann_zero {Y : Type*} [MetricSpace Y] {c b : ℝ → Y}
    (hc : Isometry c) (hb : Continuous b) {C : ℝ} (hC : ∀ t, dist (c t) (b t) ≤ C) :
    ∃ s : ℝ, Tendsto (fun t ↦ dist (b s) (c t) - t) atTop (𝓝 0) := by
  let F (y : Y) (t : ℝ) := dist y (c t) - t
  let β (y : Y) := ⨅ t, F y t
  have hlim (y : Y) : Tendsto (F y) atTop (𝓝 (β y)) := by
    apply tendsto_atTop_ciInf
    · intro s t hst
      have htriangle := dist_triangle y (c s) (c t)
      rw [hc.dist_eq, Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr hst)] at htriangle
      change dist y (c t) - t ≤ dist y (c s) - s
      linarith
    · refine ⟨-dist (c 0) y, ?_⟩
      rintro _ ⟨t, rfl⟩
      have htriangle := dist_triangle (c 0) y (c t)
      rw [hc.dist_eq, Real.dist_eq, zero_sub, abs_neg] at htriangle
      change -dist (c 0) y ≤ dist y (c t) - t
      linarith [le_abs_self t]
  have hcompare (x y : Y) : β x ≤ β y + dist x y := by
    apply le_of_tendsto_of_tendsto (hlim x) ((hlim y).add tendsto_const_nhds)
    exact Eventually.of_forall fun t ↦ by
      change dist x (c t) - t ≤ dist y (c t) - t + dist x y
      linarith [dist_triangle x y (c t)]
  have hlip : LipschitzWith 1 β := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    rw [Real.dist_eq, NNReal.coe_one, one_mul, abs_le]
    constructor
    · linarith [hcompare y x, dist_comm y x]
    · linarith [hcompare x y]
  have hβc (s : ℝ) : β (c s) = -s := by
    refine tendsto_nhds_unique (hlim _) (tendsto_const_nhds.congr' ?_)
    filter_upwards [eventually_ge_atTop s] with t ht
    change -s = dist (c s) (c t) - t
    rw [hc.dist_eq, Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr ht)]
    ring
  have hupper (t : ℝ) : β (b t) ≤ -t + C := by
    calc
      _ ≤ β (c t) + dist (b t) (c t) := hcompare _ _
      _ ≤ _ := by rw [hβc, dist_comm]; exact add_le_add_right (hC t) _
  have hlower (t : ℝ) : -t - C ≤ β (b t) := by
    have h := hcompare (c t) (b t)
    rw [hβc] at h
    linarith [hC t]
  have hnonneg : 0 ≤ C := dist_nonneg.trans (hC 0)
  have hle : -(C + 1) ≤ C + 1 := by linarith
  obtain ⟨s, _, hs⟩ := intermediate_value_Icc' hle (hlip.continuous.comp hb).continuousOn
    (show 0 ∈ Icc (β (b (C + 1))) (β (b (-(C + 1)))) from
      ⟨by linarith [hupper (C + 1)], by linarith [hlower (-(C + 1))]⟩)
  change β (b s) = 0 at hs
  have ht := hlim (b s)
  rw [hs] at ht
  exact ⟨s, ht⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Equality of the based geodesics determines their initial unit vectors. -/
private theorem unitVector_eq_of_baseCurve_eq (v w : S)
    (h : ∀ t : ℝ, baseProjection g (Φ t v) = baseProjection g (Φ t w)) : v = w := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hlift (z : S) : z.val = TotalSpace.mk' B (baseProjection g (Φ 0 z))
      (curveVelocity IB (fun t ↦ baseProjection g (Φ t z)) 0) := by
    simpa only [Flow.map_zero_apply] using Library.Jacobi.flow_is_velocity g z 0
  apply Subtype.ext
  have hcurve := congrArg
    (fun c : ℝ → M ↦ TotalSpace.mk' B (c 0) (curveVelocity IB c 0)) (funext h)
  exact (hlift v).trans (hcurve.trans (hlift w).symm)

variable {P Y : Type*} [TopologicalSpace P] [TopologicalSpace Y]

/-- Initial vectors whose projected curves follow a strip in either direction. -/
private def stripDirections (p : C(Y, M)) (a : C(P × ℝ, Y)) : Set S :=
  {v | ∃ j : (P × ℝ) × Bool, ∀ t : ℝ, baseProjection g (Φ t v) =
    p (a (j.1.1, j.1.2 + (if j.2 then t else -t)))}

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Truncating strip time gives compact graphs with at most one vector for each datum. -/
private theorem measurableSet_stripDirections [CompactSpace P] (p : C(Y, M))
    (a : C(P × ℝ, Y)) : MeasurableSet (stripDirections g p a) := by
  let E : Set (S × (P × ℝ) × Bool) := ⋂ t : ℝ,
    {z | baseProjection g (Φ t z.1) = p (a (z.2.1.1, z.2.1.2 + (if z.2.2 then t else -t)))}
  let B (n : ℕ) : Set (S × (P × ℝ) × Bool) :=
    univ ×ˢ ((univ ×ˢ Icc (-(n : ℝ)) (n : ℝ)) ×ˢ univ)
  have hE : IsClosed E := by
    refine isClosed_iInter fun t ↦ isClosed_eq ?_ ?_
    · exact (baseProjection g).continuous.comp
        (((geodesicFlow g).continuous_toFun t).comp continuous_fst)
    · have hs : Continuous (fun ε : Bool ↦ if ε then t else -t) := continuous_of_discreteTopology
      have hpos : Continuous (fun z : S × (P × ℝ) × Bool ↦ z.2.1.1) :=
        (continuous_fst.comp continuous_fst).comp continuous_snd
      have htime : Continuous (fun z : S × (P × ℝ) × Bool ↦ z.2.1.2) :=
        (continuous_snd.comp continuous_fst).comp continuous_snd
      exact p.continuous.comp (a.continuous.comp
        (hpos.prodMk (htime.add (hs.comp (continuous_snd.comp continuous_snd)))))
  have hK (n : ℕ) : IsCompact (Prod.fst '' (B n ∩ E)) :=
    (((isCompact_univ.prod ((isCompact_univ.prod isCompact_Icc).prod isCompact_univ)) :
      IsCompact (B n)).inter_right hE).image continuous_fst
  have hmem (v : S) (j : (P × ℝ) × Bool) : (v, j) ∈ E ↔
      ∀ t : ℝ, baseProjection g (Φ t v) = p (a (j.1.1, j.1.2 + (if j.2 then t else -t))) :=
    mem_iInter
  have hset : stripDirections g p a = ⋃ n, Prod.fst '' (B n ∩ E) := by
    ext v
    constructor
    · rintro ⟨j, hj⟩
      obtain ⟨n, hn⟩ := exists_nat_ge |j.1.2|
      have hB : (v, j) ∈ B n := ⟨mem_univ _, ⟨⟨mem_univ _, abs_le.mp hn⟩, mem_univ _⟩⟩
      exact mem_iUnion.mpr ⟨n, ⟨(v, j), ⟨hB, (hmem v j).mpr hj⟩, rfl⟩⟩
    · intro hv
      obtain ⟨n, ⟨⟨v', j⟩, hz, rfl⟩⟩ := mem_iUnion.mp hv
      exact ⟨j, (hmem v' j).mp hz.2⟩
  rw [hset]
  exact MeasurableSet.iUnion fun n ↦ (hK n).isClosed.measurableSet

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- In a fixed base fibre, each lifted point and choice of sign gives at most one direction. -/
private theorem countable_stripDirections (p : C(Y, M)) (a : C(P × ℝ, Y))
    (ha : Function.Injective a) (hp : ∀ x : M, (p ⁻¹' {x}).Countable) (x : M) :
    (stripDirections g p a ∩ (baseProjection g) ⁻¹' {x}).Countable := by
  let J : Set ((P × ℝ) × Bool) := (a ⁻¹' (p ⁻¹' {x})) ×ˢ univ
  let V (j : (P × ℝ) × Bool) : Set S := {v | ∀ t : ℝ, baseProjection g (Φ t v) =
    p (a (j.1.1, j.1.2 + (if j.2 then t else -t)))}
  have hJ : J.Countable := ((hp x).preimage ha).prod (to_countable univ)
  have hV (j : (P × ℝ) × Bool) : (V j).Countable := by
    refine (show (V j).Subsingleton from ?_).countable
    intro v hv w hw
    exact unitVector_eq_of_baseCurve_eq g v w fun t ↦ (hv t).trans (hw t).symm
  apply (hJ.biUnion fun j _ ↦ hV j).mono
  rintro v ⟨⟨j, hj⟩, hx⟩
  have hzero := hj 0
  simp only [Flow.map_zero_apply, neg_zero, ite_self, add_zero, Prod.mk.eta] at hzero
  exact mem_iUnion₂.mpr ⟨j, ⟨hzero.symm.trans hx, mem_univ _⟩, hj⟩

/-- Two isometric parametrizations of the same line differ by translation and possibly reversal. -/
private theorem exists_line_phase {Y : Type*} [MetricSpace Y] {a b : ℝ → Y}
    (ha : Isometry a) (hb : Isometry b) (h : range b ⊆ range a) :
    ∃ t : ℝ, ∃ ε : Bool, ∀ u : ℝ, b u = a (t + (if ε then u else -u)) := by
  choose f hf using fun t ↦ h (mem_range_self t)
  have hd (s t : ℝ) : |f s - f t| = |s - t| := by
    rw [← Real.dist_eq, ← Real.dist_eq, ← ha.dist_eq, hf, hf, hb.dist_eq]
  have hsquare (s t : ℝ) : (f s - f t) ^ 2 = (s - t) ^ 2 := by
    have hsq : |f s - f t| ^ 2 = |s - t| ^ 2 := congrArg (fun x : ℝ ↦ x ^ 2) (hd s t)
    rwa [sq_abs, sq_abs] at hsq
  have hsign : f 1 - f 0 = 1 ∨ f 1 - f 0 = -1 :=
    sq_eq_sq_iff_eq_or_eq_neg.mp (by simpa only [sub_zero] using hsquare 1 0)
  rcases hsign with hplus | hminus
  · refine ⟨f 0, true, fun t ↦ (hf t).symm.trans (congrArg a ?_)⟩
    change f t = f 0 + t
    have hf1 : f 1 = f 0 + 1 := by linarith
    have h1 := hsquare t 1
    rw [hf1] at h1
    nlinarith [hsquare t 0]
  · refine ⟨f 0, false, fun t ↦ (hf t).symm.trans (congrArg a ?_)⟩
    change f t = f 0 + -t
    have hf1 : f 1 = f 0 - 1 := by linarith
    have h1 := hsquare t 1
    rw [hf1] at h1
    nlinarith [hsquare t 0]

/-- The two-time strip formula controls the topology and separates the parameters. -/
private theorem stripParam_properties {Y : Type*} [MetricSpace Y] {L : ℝ}
    (a : Icc (0 : ℝ) L × ℝ → Y) (h : ∀ z w,
      dist (a z) (a w) = Real.sqrt ((z.1.val - w.1.val) ^ 2 + (z.2 - w.2) ^ 2)) :
    Continuous a ∧ Function.Injective a := by
  constructor
  · refine (show LipschitzWith 2 a from LipschitzWith.of_dist_le_mul fun z w ↦ ?_).continuous
    have hfirst : |z.1.val - w.1.val| ≤ dist z w := by
      rw [Prod.dist_eq, Subtype.dist_eq, Real.dist_eq]
      exact le_max_left _ _
    have hsecond : |z.2 - w.2| ≤ dist z w := by
      rw [Prod.dist_eq]
      exact (Real.dist_eq z.2 w.2).symm.le.trans (le_max_right _ _)
    rw [h]
    calc
      _ ≤ |z.1.val - w.1.val| + |z.2 - w.2| := by
        apply (Real.sqrt_le_iff).mpr
        refine ⟨by positivity, ?_⟩
        nlinarith [sq_abs (z.1.val - w.1.val), sq_abs (z.2 - w.2),
          mul_nonneg (abs_nonneg (z.1.val - w.1.val)) (abs_nonneg (z.2 - w.2))]
      _ ≤ dist z w + dist z w := add_le_add hfirst hsecond
      _ = _ := by norm_num [two_mul]
  · intro z w heq
    have hzero := h z w
    rw [heq, dist_self] at hzero
    have hsq := Real.sq_sqrt (show 0 ≤ (z.1.val - w.1.val) ^ 2 + (z.2 - w.2) ^ 2 by positivity)
    rw [← hzero, zero_pow (by decide : (2 : ℕ) ≠ 0)] at hsq
    obtain ⟨hfirst, hsecond⟩ := (add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)).mp hsq.symm
    exact Prod.ext (Subtype.ext (sub_eq_zero.mp (sq_eq_zero_iff.mp hfirst)))
      (sub_eq_zero.mp (sq_eq_zero_iff.mp hsecond))

private def liftedLine (p : ℂ → M) (v : S) (c : ℝ → ℂ) : Prop :=
  Continuous c ∧ range c ⊆ D ∧ ∀ t, p (c t) = baseProjection g (Φ t v)

private def parallelRanges (p : ℂ → M) (d : ℂ → ℂ → ℝ) (c : ℝ → ℂ) : Set (Set ℂ) :=
  {L | ∃ (v : S) (b : ℝ → ℂ), liftedLine g p v b ∧
    (∃ C : ℝ, ∀ t, d (c t) (b t) ≤ C) ∧ L = range b}

private def sectionLines (p : ℂ → M) (d : ℂ → ℂ → ℝ) (c : ℝ → ℂ) : Set (ℝ → ℂ) :=
  {b | (∃ v : S, liftedLine g p v b) ∧ (∃ C : ℝ, ∀ t, d (c t) (b t) ≤ C) ∧
    Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)}

private def onCover {Y : Type*} [TopologicalSpace Y] (e : D ≃ₜ Y) (c : ℝ → ℂ)
    (hc : range c ⊆ D) (t : ℝ) : Y :=
  e ⟨c t, hc (mem_range_self t)⟩

/-- One horosphere section sweeps a measurable Liouville-null family of directions. -/
private theorem exists_null_cover_of_parallelRanges {Y : Type*} [MetricSpace Y]
    (p : ℂ → M) (hp : IsCoveringMap (fun x : D ↦ p x.val))
    (d : ℂ → ℂ → ℝ) (e : D ≃ₜ Y)
    (hd : ∀ x y : D, d x.val y.val = dist (e x) (e y))
    (c : ℝ → ℂ) (hcD : range c ⊆ D) (hc : Isometry (onCover e c hcD))
    (L : ℝ) (a : ℝ → ℝ → ℂ) (hsection : a '' Icc 0 L = sectionLines g p d c)
    (hadist : ∀ s ∈ Icc 0 L, ∀ r ∈ Icc 0 L, ∀ t u : ℝ,
      d (a s t) (a r u) = Real.sqrt ((s-r)^2+(t-u)^2)) :
    ∃ A : Set S, MeasurableSet A ∧ m₀ A = 0 ∧
      ∀ (v : S) (b : ℝ → ℂ) (hb : liftedLine g p v b),
        Isometry (onCover e b hb.2.1) → range b ∈ parallelRanges g p d c → v ∈ A := by
  let T := Icc (0 : ℝ) L
  let _ : CompactSpace T := isCompact_iff_compactSpace.mp isCompact_Icc
  let _ : PreconnectedSpace D :=
    isPreconnected_iff_preconnectedSpace.mp (convex_ball _ _).isPreconnected
  have haD (r : T) : range (a r.val) ⊆ D := by
    have hr := hsection ▸ mem_image_of_mem a r.property
    obtain ⟨⟨_, hr⟩, _⟩ := hr
    exact hr.2.1
  let A : T × ℝ → Y := fun z ↦ onCover e (a z.1.val) (haD z.1) z.2
  have hAdist (z w : T × ℝ) :
      dist (A z) (A w) = Real.sqrt ((z.1.val - w.1.val) ^ 2 + (z.2 - w.2) ^ 2) :=
    (hd _ _).symm.trans (hadist _ z.1.property _ w.1.property _ _)
  obtain ⟨hAcont, hAinj⟩ := stripParam_properties A hAdist
  let ac : C(T × ℝ, Y) := ⟨A, hAcont⟩
  let pc : C(Y, M) := ⟨(fun x : D ↦ p x.val) ∘ e.symm, hp.continuous.comp e.symm.continuous⟩
  have hcount (x : M) : (pc ⁻¹' {x}).Countable :=
    (Set.countable_coe_iff.mp (hp.countable_fiber x)).preimage e.symm.injective
  have hmeas := measurableSet_stripDirections g pc ac
  have hsections := countable_stripDirections g pc ac hAinj hcount
  refine ⟨stripDirections g pc ac, hmeas,
    liouville_null_of_countable_sections g _ hmeas hsections, ?_⟩
  intro v b hb hbIso hbrange
  obtain ⟨w, b', hb', ⟨C, hC⟩, heq⟩ := hbrange
  let bc := onCover e b' hb'.2.1
  have hbc : Continuous bc := e.continuous.comp (hb'.1.subtype_mk _)
  have hdc (t u : ℝ) : d (c t) (b' u) = dist (onCover e c hcD t) (bc u) := by
    simpa only [onCover, bc] using hd ⟨c t, hcD (mem_range_self t)⟩
      ⟨b' u, hb'.2.1 (mem_range_self u)⟩
  obtain ⟨s, hs⟩ := exists_busemann_zero hc hbc (fun t ↦ (hdc t t).symm.trans_le (hC t))
  let shifted : ℝ → ℂ := fun t ↦ b' (t + s)
  have hshift : liftedLine g p (Φ s w) shifted := by
    refine ⟨hb'.1.comp (continuous_id.add continuous_const), ?_, ?_⟩
    · rintro _ ⟨t, rfl⟩
      exact hb'.2.1 (mem_range_self (t + s))
    · intro t
      change p (b' (t + s)) = _
      rw [hb'.2.2, (geodesicFlow g).map_add]
  have hstable : shifted ∈ sectionLines g p d c := by
    refine ⟨⟨Φ s w, hshift⟩, ⟨|s| + C, fun t ↦ ?_⟩, ?_⟩
    · change d (c t) (b' (t + s)) ≤ _
      rw [hdc]
      refine (dist_triangle _ (onCover e c hcD (t + s)) _).trans (add_le_add ?_ ?_)
      · rw [hc.dist_eq, Real.dist_eq, show t - (t + s) = -s by ring, abs_neg]
      · exact (hdc (t + s) (t + s)).symm.trans_le (hC (t + s))
    · have hdist (t : ℝ) : d (shifted 0) (c t) = dist (bc s) (onCover e c hcD t) := by
        simpa only [shifted, zero_add, bc, onCover] using hd ⟨b' s, hb'.2.1 (mem_range_self s)⟩
          ⟨c t, hcD (mem_range_self t)⟩
      simpa only [hdist] using hs
  obtain ⟨r, hrT, hre⟩ := hsection.symm ▸ hstable
  let j : T := ⟨r, hrT⟩
  have haj : Isometry (fun t ↦ A (j, t)) := Isometry.of_dist_eq fun t u ↦ by
    rw [hAdist, sub_self, zero_pow (by decide : (2 : ℕ) ≠ 0), zero_add, Real.sqrt_sq_eq_abs,
      Real.dist_eq]
  have hrange : range (onCover e b hb.2.1) ⊆ range (fun t ↦ A (j, t)) := by
    rintro _ ⟨u, rfl⟩
    obtain ⟨t, ht⟩ : b u ∈ range b' := heq ▸ mem_range_self u
    refine ⟨t - s, congrArg e (Subtype.ext ?_)⟩
    change a r (t - s) = b u
    rw [hre]
    simpa only [shifted, sub_add_cancel] using ht
  obtain ⟨t, ε, hphase⟩ := exists_line_phase haj hbIso hrange
  refine ⟨((j, t), ε), fun u ↦ ?_⟩
  calc
    _ = p (b u) := (hb.2.2 u).symm
    _ = pc (onCover e b hb.2.1 u) := by simp [pc, onCover]
    _ = _ := congrArg pc (hphase u)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Each line in a positive-width geometric fibre belongs to a nonsingleton set of ranges. -/
private theorem parallelRanges_of_positive_strip {Y : Type*} [MetricSpace Y]
    (p : ℂ → M) (d : ℂ → ℂ → ℝ) (e : D ≃ₜ Y)
    (hd : ∀ x y : D, d x.val y.val = dist (e x) (e y))
    (L : ℝ) (hL : 0 < L) (v : ℝ → S) (c : ℝ → ℝ → ℂ)
    (hlift : ∀ s ∈ Icc 0 L, liftedLine g p (v s) (c s))
    (hstrip : ∀ s ∈ Icc 0 L, ∀ r ∈ Icc 0 L, ∀ t u : ℝ,
      d (c s t) (c r u) = Real.sqrt ((s-r)^2+(t-u)^2)) {s : ℝ} (hs : s ∈ Icc 0 L) :
    Isometry (onCover e (c s) (hlift s hs).2.1) ∧
      ¬(parallelRanges g p d (c s)).Subsingleton := by
  refine ⟨Isometry.of_dist_eq fun t u ↦ ?_, ?_⟩
  · have hdist : dist (onCover e (c s) (hlift s hs).2.1 t)
        (onCover e (c s) (hlift s hs).2.1 u) = d (c s t) (c s u) :=
      (hd ⟨c s t, (hlift s hs).2.1 (mem_range_self t)⟩
        ⟨c s u, (hlift s hs).2.1 (mem_range_self u)⟩).symm
    rw [hdist, hstrip s hs s hs, sub_self, zero_pow (by decide : (2 : ℕ) ≠ 0), zero_add,
      Real.sqrt_sq_eq_abs, Real.dist_eq]
  · classical
    let r := if s = 0 then L else 0
    have hr : r ∈ Icc 0 L := by
      by_cases h : s = 0
      · simp [r, h, hL.le]
      · simp [r, h, hL.le]
    have hsr : s ≠ r := by
      by_cases h : s = 0
      · simpa [r, h] using hL.ne
      · simp [r, h]
    have hmem (j : ℝ) (hj : j ∈ Icc 0 L) : range (c j) ∈ parallelRanges g p d (c s) := by
      refine ⟨v j, c j, hlift j hj, ⟨Real.sqrt ((s-j)^2), fun t ↦ ?_⟩, rfl⟩
      rw [hstrip s hs j hj, sub_self, zero_pow (by decide : (2 : ℕ) ≠ 0), add_zero]
    intro hsub
    have heq := hsub (hmem s hs) (hmem r hr)
    obtain ⟨u, hu⟩ : c s 0 ∈ range (c r) := heq ▸ mem_range_self (0 : ℝ)
    have hz : d (c s 0) (c r u) = 0 := by
      rw [hu, hstrip s hs s hs]
      simp
    rw [hstrip s hs r hr] at hz
    have hh := Real.sqrt_pos.2 (add_pos_of_pos_of_nonneg
      (sq_pos_of_ne_zero (sub_ne_zero.mpr hsr)) (sq_nonneg (0 - u)))
    exact hh.ne' hz

open Real ContMDiffRiemannianMetric

variable (p : ℂ → M) (hp : IsCoveringMap (fun z : D ↦ p z.val)) (hs : SurjOn p D univ)
variable {X : Type u_3} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X)
variable [MeasurableSpace X] [BorelSpace X]

include hp hs in
/-- The Borel set of nonsingleton fibres has zero mass under the projected Liouville law. -/
theorem nullFibres
    (hχ : surfaceEuler B M < 0) (ho : Orientable IB M)
    (hf : (∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
  (∀ t : ℝ, deriv (deriv j) t + g.scalarCurvature (baseProjection g (Φ t z))/2 * j t = 0) →
    ∀ t : ℝ, 0 < t → 0 < j t * deriv j t))
    (q : C(S,X)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ D ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ D ∧
      ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
    let related := fun v w : S ↦ ∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧
      (∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C) ∧
      Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)
    (Function.Surjective q ∧ (∀ (t : ℝ) (z : S), q (Φ t z) = ψ t (q z)) ∧
      (∀ v w : S, q v = q w ↔ related v w)) →
    let N := {y : X | ¬(q ⁻¹' {y}).Subsingleton}
    MeasurableSet N ∧ (m₀).map q N = 0 := by
  classical
  intro d lifts related hq N
  have hN : MeasurableSet N := by
    let _ : MetricSpace S := TopologicalSpace.metrizableSpaceMetric S
    exact measurableSet_nontrivialFibres q
  refine ⟨hN, ?_⟩
  rw [Measure.map_apply q.continuous.measurable hN]
  let _ : LocallyPathConnectedSpace M := (𝓘(ℝ, B)).locallyPathConnectedSpace_of_chartedSpace M
  let _ : SemilocallySimplyConnectedSpace M := (𝓘(ℝ, B)).semilocallySimplyConnectedSpace M
  have hzero : (0 : ℂ) ∈ D := by simp
  let x₀ : D := ⟨0, hzero⟩
  let o : M := p 0
  let _ : ContractibleSpace D := (convex_ball _ _).contractibleSpace ⟨0, hzero⟩
  let _ : LocallyPathConnectedSpace D :=
    Metric.isOpen_ball.isOpenEmbedding_subtypeVal.locallyPathConnectedSpace
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover o) IB
  let _ : MetricSpace (UniversalCover o) := TauCeti.MetricSpace.ofRiemannianMetric IB _
  let proj : UniversalCover o → M := UniversalCover.proj
  obtain ⟨e, _, he⟩ := hp.exists_homeomorph_comp_eq_of_simplyConnectedSpace
    (UniversalCover.isCoveringMap o) (show p x₀.val = o from rfl)
    (UniversalCover.proj_basepointLift o)
  have hd (x y : D) : d x.val y.val = dist (e x) (e y) :=
    projectedPathDistance_eq_dist g p e proj (congrFun he)
      (UniversalCover.isLocalRiemannianIsometry_proj (I := IB) o) x y
  let Families : Set (Set (Set ℂ)) := {F | ∃ (v : S) (c : ℝ → ℂ) (hc : liftedLine g p v c),
    Isometry (onCover e c hc.2.1) ∧ F = parallelRanges g p d c ∧ ¬ F.Subsingleton}
  have hFamilies : Families.Countable := by
    apply (externalGRCountable g p hp hs hχ ho hf).mono
    rintro F ⟨v, c, hc, _, hF, hn⟩
    exact ⟨v, c, hc, hF, hn⟩
  let _ : Countable Families := hFamilies.to_subtype
  obtain ⟨Q, _, hstrips⟩ := externalGRStrip g p hp hs hχ ho hf
  have hcover (F : Families) : ∃ A : Set S, MeasurableSet A ∧ m₀ A = 0 ∧
      ∀ (v : S) (b : ℝ → ℂ) (hb : liftedLine g p v b),
        Isometry (onCover e b hb.2.1) → range b ∈ F.val → v ∈ A := by
    obtain ⟨v, c, hc, hIso, hF, _⟩ := F.property
    obtain ⟨L, _, _, a, ha, hsep, _⟩ := hstrips v c hc
    rw [hF]
    exact exists_null_cover_of_parallelRanges g p hp d e hd c hc.2.1 hIso L a ha hsep
  choose A _ hAnull hA using hcover
  apply measure_mono_null (t := ⋃ F : Families, A F) ?_ (measure_iUnion_null hAnull)
  obtain ⟨X₀, mX₀, cX₀, ψ₀, q₀, _, _, hrel₀, _, _, _, _, hfib⟩ :=
    stripQuotient g p hp hs hχ ho hf
  let _ : MetricSpace X₀ := mX₀
  let _ : CompactSpace X₀ := cX₀
  intro z hz
  have hqfib : q₀ ⁻¹' {q₀ z} = q ⁻¹' {q z} := by
    ext w
    exact (hrel₀ w z).trans (hq.2.2 w z).symm
  rcases hfib (q₀ z) with hsub | ⟨L, hL, v, c, hl, himg, hsep⟩
  · exact False.elim (hz (hqfib ▸ hsub))
  · have hz' : z ∈ v '' Icc 0 L := by rw [himg]; exact rfl
    obtain ⟨s, hs, rfl⟩ := hz'
    obtain ⟨hIso, hn⟩ := parallelRanges_of_positive_strip g p d e hd L hL v c hl hsep hs
    let F : Families := ⟨parallelRanges g p d (c s), ⟨v s, c s, hl s hs, hIso, rfl, hn⟩⟩
    have hself : range (c s) ∈ F.val := by
      refine ⟨v s, c s, hl s hs, ⟨0, fun t ↦ ?_⟩, rfl⟩
      simpa using (hsep s hs s hs t t).le
    exact mem_iUnion.mpr ⟨F, hA F (v s) (c s) (hl s hs) hIso hself⟩

end GrassmannianYangyang.Provider
