module

public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
import Mathlib.Topology.PartitionOfUnity

/-! # Local lift convergence under radial weak convergence

Transports lifted measures along the radial identification to the common reference
unit sphere, splits fixed compactly supported tests with a finite partition of unity
subordinate to open injective covering sheets, bounds compact masses uniformly from
total downstairs mass convergence, and passes to uniformly varying tests on a common
compact support.
-/

public noncomputable section

open Filter MeasureTheory Set
open scoped ContDiff Manifold Topology GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Pushing a local lift forward by the radial identification on the sphere coordinate
preserves incidence and transports the open injective sheet identity to the reference sphere. -/
private theorem localLiftTransport
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (k g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    (νk : FiniteMeasure (UnitSphere k))
    (μk : Measure (Metric.ball (0 : ℂ) 1 × UnitSphere k))
    (hlift : (endpointCurrent k p hp).1 νk μk) :
    (endpointCurrent g p hp).1 (νk.map (radial k g))
      (μk.map (fun z ↦ (z.1, radial k g z.2))) := by
  let disk : Set ℂ := Metric.ball 0 1
  let φ : disk × UnitSphere k → disk × UnitSphere g := fun z ↦ (z.1, radial k g z.2)
  have hφ : Continuous φ := continuous_fst.prodMk ((radial k g).continuous.comp continuous_snd)
  refine ⟨?_, ?_⟩
  · have hmeas : MeasurableSet {y : disk × UnitSphere g | p y.1 = baseProjection g y.2} :=
      (isClosed_eq (p.continuous.comp continuous_fst)
        ((baseProjection g).continuous.comp continuous_snd)).measurableSet
    rw [ae_map_iff hφ.measurable.aemeasurable hmeas]
    exact hlift.1.mono fun z hz ↦ by
      simpa [φ, k.radial_base g z.2] using hz
  · intro W hW hinj
    have hpre : φ ⁻¹' (W ×ˢ univ) = W ×ˢ univ := rfl
    have hcomp : Prod.snd ∘ φ = (radial k g) ∘ Prod.snd := rfl
    have hopen : IsOpen (baseProjection g ⁻¹' (p '' W)) :=
      (hp.isOpenMap W hW).preimage (baseProjection g).continuous
    have hpre2 : (radial k g) ⁻¹' (baseProjection g ⁻¹' (p '' W)) =
        baseProjection k ⁻¹' (p '' W) := by
      ext v
      simp [k.radial_base g v]
    rw [Measure.restrict_map hφ.measurable (hW.prod isOpen_univ).measurableSet, hpre,
      Measure.map_map continuous_snd.measurable hφ.measurable, hcomp,
      ← Measure.map_map (radial k g).continuous.measurable continuous_snd.measurable,
      hlift.2 W hW hinj, FiniteMeasure.toMeasure_map,
      Measure.restrict_map (radial k g).continuous.measurable hopen.measurableSet, hpre2]

/-- Every compact subset of the disk is covered by finitely many open partial homeomorphisms
on which the covering map agrees with the chart. -/
private lemma exists_finite_sheet_cover
    {M : Type v} [TopologicalSpace M]
    (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    {K : Set (Metric.ball (0 : ℂ) 1)} (hK : IsCompact K) :
    ∃ (n : ℕ) (e : Fin n → OpenPartialHomeomorph (Metric.ball (0 : ℂ) 1) M),
      (∀ i, EqOn p (e i) (e i).source) ∧ K ⊆ ⋃ i, (e i).source := by
  choose e₀ he₀_mem he₀_eq using fun x ↦ hp.isLocalHomeomorph x
  have hcov : K ⊆ ⋃ x, (e₀ x).source := fun x _ ↦ mem_iUnion.mpr ⟨x, he₀_mem x⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x ↦ (e₀ x).source)
    (fun x ↦ (e₀ x).open_source) hcov
  let idx : Fin t.card ≃ {x // x ∈ t} := t.equivFin.symm
  refine ⟨t.card, fun i ↦ e₀ (idx i).1, fun i x _ ↦ congrFun (he₀_eq (idx i).1) x, ?_⟩
  intro x hx
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (ht hx)
  exact mem_iUnion.mpr ⟨idx.symm ⟨y, hy⟩, by simpa using hxy⟩

/-- Descend a test supported inside one covering chart to the reference unit sphere,
extending by zero off the chart image. -/
private def sheetDescend
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M)
    (e : OpenPartialHomeomorph (Metric.ball (0 : ℂ) 1) M)
    (h : Metric.ball (0 : ℂ) 1 × UnitSphere g → ℝ)
    (v : UnitSphere g) : ℝ := by
  classical
  exact if baseProjection g v ∈ e.target then h (e.symm (baseProjection g v), v) else 0

/-- The sheetwise descended test is continuous on the reference unit sphere when the
compact support lies inside the chart. -/
private lemma continuous_sheetDescend
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [T2Space M]
    (g : SmoothMetric B M)
    (e : OpenPartialHomeomorph (Metric.ball (0 : ℂ) 1) M)
    {h : Metric.ball (0 : ℂ) 1 × UnitSphere g → ℝ}
    (hh : Continuous h) (hcomp : HasCompactSupport h)
    (hsupp : tsupport h ⊆ e.source ×ˢ univ) :
    Continuous (sheetDescend g e h) := by
  classical
  let Kdisk : Set (Metric.ball (0 : ℂ) 1) := Prod.fst '' tsupport h
  have hKdisk_sub : Kdisk ⊆ e.source := by
    rintro x ⟨z, hz, rfl⟩
    exact (hsupp hz).1
  have hKdisk_comp : IsCompact Kdisk := hcomp.image continuous_fst
  let C : Set M := e '' Kdisk
  have hC_comp : IsCompact C := hKdisk_comp.image_of_continuousOn (e.continuousOn.mono hKdisk_sub)
  have hC_closed : IsClosed C := hC_comp.isClosed
  have hC_sub : C ⊆ e.target := by
    rintro y ⟨x, hx, rfl⟩
    exact e.map_source (hKdisk_sub hx)
  rw [continuous_iff_continuousAt]
  intro v
  by_cases hv : baseProjection g v ∈ e.target
  · let U : Set (UnitSphere g) := baseProjection g ⁻¹' e.target
    have hU_open : IsOpen U := e.open_target.preimage (baseProjection g).continuous
    have hcont_on : ContinuousOn (fun w ↦ h (e.symm (baseProjection g w), w)) U := by
      refine hh.comp_continuousOn (ContinuousOn.prodMk ?_ continuousOn_id)
      exact e.continuousOn_invFun.comp (baseProjection g).continuous.continuousOn
        (fun w hw ↦ hw)
    have heq : EqOn (sheetDescend g e h) (fun w ↦ h (e.symm (baseProjection g w), w)) U := by
      intro w hw
      simp only [sheetDescend]
      exact ite_eq_left hw
    exact (hcont_on.congr heq).continuousAt (hU_open.mem_nhds hv)
  · have hvC : baseProjection g v ∉ C := fun hmem ↦ hv (hC_sub hmem)
    let U : Set (UnitSphere g) := baseProjection g ⁻¹' Cᶜ
    have hU_open : IsOpen U := hC_closed.isOpen_compl.preimage (baseProjection g).continuous
    have hzero : EqOn (sheetDescend g e h) (fun _ ↦ 0) U := by
      intro w hw
      by_cases hwt : baseProjection g w ∈ e.target
      · have hnot : (e.symm (baseProjection g w), w) ∉ tsupport h := by
          intro hmem
          have hx : e.symm (baseProjection g w) ∈ Kdisk := ⟨_, hmem, rfl⟩
          have hy : baseProjection g w ∈ C := by
            refine ⟨e.symm (baseProjection g w), hx, ?_⟩
            exact e.right_inv hwt
          exact hw hy
        have hval : h (e.symm (baseProjection g w), w) = 0 :=
          image_eq_zero_of_notMem_tsupport hnot
        simp [sheetDescend, hwt, hval]
      · simp [sheetDescend, hwt]
    exact (continuousOn_const.congr hzero).continuousAt (hU_open.mem_nhds hvC)

/-- A compactly supported continuous test inside a single covering chart is integrable
against any local lift, and its integral equals the downstairs integral of its descent. -/
private lemma integrable_and_integral_sheetDescend
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    (ν : FiniteMeasure (UnitSphere g)) (μup : Measure (Metric.ball (0 : ℂ) 1 × UnitSphere g))
    (hlift : (endpointCurrent g p hp).1 ν μup)
    (e : OpenPartialHomeomorph (Metric.ball (0 : ℂ) 1) M)
    (he : EqOn p e e.source)
    {h : Metric.ball (0 : ℂ) 1 × UnitSphere g → ℝ}
    (hh : Continuous h) (hcomp : HasCompactSupport h)
    (hsupp : tsupport h ⊆ e.source ×ˢ univ) :
    Integrable h μup ∧
      ∫ z, h z ∂μup = ∫ v, sheetDescend g e h v ∂(ν : Measure (UnitSphere g)) := by
  classical
  have himg : p '' e.source = e.target := by
    rw [image_congr he, e.image_source_eq_target]
  have hinj : InjOn p e.source := by
    intro x hx y hy hxy
    exact e.injOn hx hy (by rw [← he hx, ← he hy, hxy])
  have hsheet : (μup.restrict (e.source ×ˢ univ)).map Prod.snd =
      (ν : Measure (UnitSphere g)).restrict (baseProjection g ⁻¹' e.target) := by
    simpa [himg] using hlift.2 e.source e.open_source hinj
  have hae : h =ᵐ[μup.restrict (e.source ×ˢ univ)] fun z ↦ sheetDescend g e h z.2 := by
    filter_upwards [ae_restrict_mem (e.open_source.prod isOpen_univ).measurableSet,
      ae_restrict_of_ae hlift.1] with z hz1 hinc
    have htgt : baseProjection g z.2 ∈ e.target := by
      rw [← hinc, he hz1.1]
      exact e.map_source hz1.1
    have hinv : e.symm (baseProjection g z.2) = z.1 := by
      rw [← hinc, he hz1.1]
      exact e.left_inv hz1.1
    simp [sheetDescend, htgt, hinv]
  have hcont_down : Continuous (sheetDescend g e h) :=
    continuous_sheetDescend g e hh hcomp hsupp
  have hint_down : Integrable (sheetDescend g e h) (ν : Measure (UnitSphere g)) :=
    hcont_down.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hint_res : Integrable (sheetDescend g e h)
      ((μup.restrict (e.source ×ˢ univ)).map Prod.snd) := by
    rw [hsheet]
    exact hint_down.integrableOn
  have hint_comp : Integrable (fun z ↦ sheetDescend g e h z.2)
      (μup.restrict (e.source ×ˢ univ)) :=
    (integrable_map_measure hcont_down.aestronglyMeasurable
      continuous_snd.measurable.aemeasurable).mp hint_res
  have hint_on : IntegrableOn h (e.source ×ˢ univ) μup := hint_comp.congr hae.symm
  have hsupp_fun : Function.support h ⊆ e.source ×ˢ univ :=
    (subset_tsupport h).trans hsupp
  have hint : Integrable h μup :=
    (integrableOn_iff_integrable_of_support_subset hsupp_fun).mp hint_on
  refine ⟨hint, ?_⟩
  have h1 : ∫ z in e.source ×ˢ univ, h z ∂μup = ∫ z, h z ∂μup :=
    setIntegral_eq_integral_of_forall_compl_eq_zero fun z hz ↦
      image_eq_zero_of_notMem_tsupport fun hmem ↦ hz (hsupp hmem)
  have h2 : ∫ v in baseProjection g ⁻¹' e.target, sheetDescend g e h v
      ∂(ν : Measure (UnitSphere g)) =
      ∫ v, sheetDescend g e h v ∂(ν : Measure (UnitSphere g)) :=
    setIntegral_eq_integral_of_forall_compl_eq_zero fun v hv ↦ by
      simp [sheetDescend, show baseProjection g v ∉ e.target from hv]
  rw [← h1, integral_congr_ae hae,
    ← integral_map continuous_snd.measurable.aemeasurable hcont_down.aestronglyMeasurable,
    hsheet, h2]

/-- A local lift over a finite downstairs measure assigns finite mass bounded by the
number of covering sheets times the downstairs total mass to every compact set. -/
private lemma compact_mass_le_sheet_mul_mass
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    (ν : FiniteMeasure (UnitSphere g)) (μup : Measure (Metric.ball (0 : ℂ) 1 × UnitSphere g))
    (hlift : (endpointCurrent g p hp).1 ν μup)
    {n : ℕ} (e : Fin n → OpenPartialHomeomorph (Metric.ball (0 : ℂ) 1) M)
    (he : ∀ i, EqOn p (e i) (e i).source)
    {K : Set (Metric.ball (0 : ℂ) 1 × UnitSphere g)}
    (hKcov : Prod.fst '' K ⊆ ⋃ i, (e i).source) :
    μup K ≤ (n : ENNReal) * (ν.mass : ENNReal) := by
  have hsub : K ⊆ ⋃ i, (e i).source ×ˢ univ := by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hKcov ⟨z, hz, rfl⟩)
    exact mem_iUnion.mpr ⟨i, hi, trivial⟩
  have hsheet_le (i : Fin n) : μup ((e i).source ×ˢ univ) ≤ (ν.mass : ENNReal) := by
    have hinj : InjOn p (e i).source := by
      intro x hx y hy hxy
      exact (e i).injOn hx hy (by rw [← he i hx, ← he i hy, hxy])
    have h1 : μup ((e i).source ×ˢ univ) =
        ((μup.restrict ((e i).source ×ˢ univ)).map Prod.snd) univ := by
      rw [Measure.map_apply continuous_snd.measurable MeasurableSet.univ,
        preimage_univ, Measure.restrict_apply MeasurableSet.univ, univ_inter]
    rw [h1, hlift.2 (e i).source (e i).open_source hinj,
      Measure.restrict_apply MeasurableSet.univ, univ_inter]
    calc
      (ν : Measure (UnitSphere g)) (baseProjection g ⁻¹' (p '' (e i).source))
          ≤ (ν : Measure (UnitSphere g)) univ := measure_mono (subset_univ _)
      _ = (ν.mass : ENNReal) := by simp [FiniteMeasure.mass]
  calc
    μup K ≤ μup (⋃ i, (e i).source ×ˢ univ) := measure_mono hsub
    _ ≤ ∑ i : Fin n, μup ((e i).source ×ˢ univ) := measure_iUnion_fintype_le _ _
    _ ≤ ∑ _i : Fin n, (ν.mass : ENNReal) := Finset.sum_le_sum fun i _ ↦ hsheet_le i
    _ = (n : ENNReal) * (ν.mass : ENNReal) := by simp

/-- Step 2: Fixed compactly supported continuous tests converge against local lifts
over weakly convergent reference finite measures. -/
private lemma localLift_tendsto_fixed
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    (μref : ℕ → FiniteMeasure (UnitSphere g)) (ν : FiniteMeasure (UnitSphere g))
    (hweak : Tendsto μref atTop (𝓝 ν))
    (transport : ℕ → Measure (Metric.ball (0 : ℂ) 1 × UnitSphere g))
    (limitLift : Measure (Metric.ball (0 : ℂ) 1 × UnitSphere g))
    (htrans : ∀ j : ℕ, (endpointCurrent g p hp).1 (μref j) (transport j))
    (hlimitLift : (endpointCurrent g p hp).1 ν limitLift)
    {f : Metric.ball (0 : ℂ) 1 × UnitSphere g → ℝ}
    (hf : Continuous f) (hcomp : HasCompactSupport f) :
    Tendsto (fun j : ℕ ↦ ∫ z, f z ∂transport j) atTop (𝓝 (∫ z, f z ∂limitLift)) := by
  let disk : Set ℂ := Metric.ball 0 1
  let X := disk × UnitSphere g
  have hKdisk : IsCompact (Prod.fst '' tsupport f) := hcomp.image continuous_fst
  obtain ⟨n, e, he, hcov⟩ := exists_finite_sheet_cover p hp hKdisk
  have : LocallyCompactSpace disk := Metric.isOpen_ball.locallyCompactSpace
  obtain ⟨χ, hχsupp, hχsum, _, _⟩ :=
    exists_continuous_sum_one_of_isOpen_isCompact (fun i ↦ (e i).open_source) hKdisk hcov
  let piece (i : Fin n) : X → ℝ := fun z ↦ χ i z.1 * f z
  have hpiece_cont (i : Fin n) : Continuous (piece i) :=
    ((χ i).continuous.comp continuous_fst).mul hf
  have hpiece_supp (i : Fin n) : tsupport (piece i) ⊆ (e i).source ×ˢ univ := by
    have hsub : tsupport (piece i) ⊆ tsupport (fun z : X ↦ χ i z.1) := tsupport_mul_subset_left
    refine hsub.trans ?_
    have hpre : tsupport (fun z : X ↦ χ i z.1) ⊆ Prod.fst ⁻¹' tsupport (χ i) :=
      tsupport_comp_subset_preimage (χ i) continuous_fst
    exact hpre.trans fun z hz ↦ ⟨hχsupp i hz, trivial⟩
  have hpiece_comp (i : Fin n) : HasCompactSupport (piece i) := hcomp.mul_left
  have hsum_eq (z : X) : (∑ i : Fin n, piece i z) = f z := by
    by_cases hz : z ∈ tsupport f
    · have h1 : (∑ i : Fin n, χ i z.1) = 1 := by
        simpa [Finset.sum_apply] using hχsum ⟨z, hz, rfl⟩
      calc
        (∑ i : Fin n, χ i z.1 * f z) = (∑ i : Fin n, χ i z.1) * f z := (Finset.sum_mul _ _ _).symm
        _ = 1 * f z := by rw [h1]
        _ = f z := one_mul _
    · simp [piece, image_eq_zero_of_notMem_tsupport hz]
  have hpiece_tendsto (i : Fin n) :
      Tendsto (fun j : ℕ ↦ ∫ z, piece i z ∂transport j) atTop (𝓝 (∫ z, piece i z ∂limitLift)) := by
    let down : BoundedContinuousFunction (UnitSphere g) ℝ :=
      BoundedContinuousFunction.mkOfCompact
        ⟨sheetDescend g (e i) (piece i),
          continuous_sheetDescend g (e i) (hpiece_cont i) (hpiece_comp i) (hpiece_supp i)⟩
    have hdown_lim := (FiniteMeasure.tendsto_iff_forall_integral_tendsto.mp hweak) down
    have hlim_eq : ∫ z, piece i z ∂limitLift = ∫ v, down v ∂(ν : Measure (UnitSphere g)) :=
      (integrable_and_integral_sheetDescend g p hp ν limitLift hlimitLift (e i) (he i)
        (hpiece_cont i) (hpiece_comp i) (hpiece_supp i)).2
    rw [hlim_eq]
    exact hdown_lim.congr fun j ↦
      (integrable_and_integral_sheetDescend g p hp (μref j) (transport j) (htrans j)
        (e i) (he i) (hpiece_cont i) (hpiece_comp i) (hpiece_supp i)).2.symm
  have hsum_tendsto := tendsto_finsetSum Finset.univ fun i _ ↦ hpiece_tendsto i
  have hlim_sum : (∑ i : Fin n, ∫ z, piece i z ∂limitLift) = ∫ z, f z ∂limitLift := by
    rw [← integral_finsetSum Finset.univ fun i _ ↦
      (integrable_and_integral_sheetDescend g p hp ν limitLift hlimitLift (e i) (he i)
        (hpiece_cont i) (hpiece_comp i) (hpiece_supp i)).1]
    exact integral_congr_ae (Eventually.of_forall hsum_eq)
  rw [hlim_sum] at hsum_tendsto
  refine hsum_tendsto.congr fun j ↦ ?_
  rw [← integral_finsetSum Finset.univ fun i _ ↦
    (integrable_and_integral_sheetDescend g p hp (μref j) (transport j) (htrans j)
      (e i) (he i) (hpiece_cont i) (hpiece_comp i) (hpiece_supp i)).1]
  exact integral_congr_ae (Eventually.of_forall hsum_eq)

/-- Step 3: Weak convergence of reference finite measures yields a common finite mass bound
for all transported local lifts and the limit lift on any compact set. -/
private lemma localLift_compact_bound
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    (μref : ℕ → FiniteMeasure (UnitSphere g)) (ν : FiniteMeasure (UnitSphere g))
    (hweak : Tendsto μref atTop (𝓝 ν))
    (transport : ℕ → Measure (Metric.ball (0 : ℂ) 1 × UnitSphere g))
    (limitLift : Measure (Metric.ball (0 : ℂ) 1 × UnitSphere g))
    (htrans : ∀ j : ℕ, (endpointCurrent g p hp).1 (μref j) (transport j))
    (hlimitLift : (endpointCurrent g p hp).1 ν limitLift)
    {K : Set (Metric.ball (0 : ℂ) 1 × UnitSphere g)} (hK : IsCompact K) :
    ∃ bound : NNReal, (∀ j : ℕ, transport j K ≤ bound) ∧ limitLift K ≤ bound := by
  obtain ⟨n, e, he, hcov⟩ := exists_finite_sheet_cover p hp (hK.image continuous_fst)
  have hmass_lim : Tendsto (fun j : ℕ ↦ (μref j).mass) atTop (𝓝 ν.mass) :=
    (FiniteMeasure.continuous_mass.tendsto ν).comp hweak
  obtain ⟨M, hM⟩ := hmass_lim.isBoundedUnder_le
  rw [eventually_map, eventually_atTop] at hM
  obtain ⟨N, hN⟩ := hM
  let M' : NNReal := max (max M ν.mass) ((Finset.range N).sup fun j ↦ (μref j).mass)
  refine ⟨n * M', ?_, ?_⟩
  · intro j
    have hle : (μref j).mass ≤ M' := by
      by_cases hj : N ≤ j
      · exact (hN j hj).trans ((le_max_left M ν.mass).trans (le_max_left _ _))
      · exact (Finset.le_sup (f := fun k ↦ (μref k).mass)
          (Finset.mem_range.mpr (Nat.lt_of_not_ge hj))).trans (le_max_right _ _)
    calc
      transport j K ≤ (n : ENNReal) * ((μref j).mass : ENNReal) :=
        compact_mass_le_sheet_mul_mass g p hp (μref j) (transport j) (htrans j) e he hcov
      _ ≤ (n : ENNReal) * (M' : ENNReal) := by gcongr
      _ = ((n * M' : NNReal) : ENNReal) := by simp
  · calc
      limitLift K ≤ (n : ENNReal) * (ν.mass : ENNReal) :=
        compact_mass_le_sheet_mul_mass g p hp ν limitLift hlimitLift e he hcov
      _ ≤ (n : ENNReal) * (M' : ENNReal) := by
        gcongr
        exact (le_max_right M ν.mass).trans (le_max_left _ _)
      _ = ((n * M' : NNReal) : ENNReal) := by simp

/-- Step 4: Convergence on fixed tests and uniform compact mass bounds give convergence
for uniformly converging tests supported in a common compact set. -/
private lemma localLift_tendsto_uniform
    {X : Type*} [TopologicalSpace X] [T2Space X] [MeasurableSpace X] [BorelSpace X]
    (transport : ℕ → Measure X) (limitLift : Measure X)
    (hfixed : ∀ (f : X → ℝ), Continuous f → HasCompactSupport f →
      Tendsto (fun j : ℕ ↦ ∫ z, f z ∂transport j) atTop (𝓝 (∫ z, f z ∂limitLift)))
    (hbound : ∀ K : Set X, IsCompact K →
      ∃ bound : NNReal, (∀ j : ℕ, transport j K ≤ bound) ∧ limitLift K ≤ bound)
    {K : Set X} {fSeq : ℕ → X → ℝ} {f : X → ℝ}
    (hK : IsCompact K) (hf : Continuous f) (htsupp_f : tsupport f ⊆ K)
    (hfSeq : ∀ j : ℕ, Continuous (fSeq j) ∧ tsupport (fSeq j) ⊆ K)
    (hunif : TendstoUniformlyOn fSeq f atTop K) :
    Tendsto (fun j : ℕ ↦ ∫ z, fSeq j z ∂transport j) atTop (𝓝 (∫ z, f z ∂limitLift)) := by
  have hcomp_f : HasCompactSupport f := hK.of_isClosed_subset (isClosed_tsupport f) htsupp_f
  have hlim_f := hfixed f hf hcomp_f
  obtain ⟨bound, hbound_seq, _⟩ := hbound K hK
  have hdiff : Tendsto (fun j : ℕ ↦ (∫ z, fSeq j z ∂transport j) - (∫ z, f z ∂transport j))
      atTop (𝓝 0) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    let δ : ℝ := ε / ((bound : ℝ) + 1)
    have hδ : 0 < δ := div_pos hε (by positivity)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (Metric.tendstoUniformlyOn_iff.mp hunif δ hδ)
    refine ⟨N, fun j hj ↦ ?_⟩
    have hfin : IsFiniteMeasure ((transport j).restrict K) :=
      isFiniteMeasure_restrict.mpr (lt_of_le_of_lt (hbound_seq j) ENNReal.coe_lt_top).ne
    have : IsFiniteMeasureOnCompacts (transport j) :=
      ⟨fun K' hK' ↦ by
        obtain ⟨b, hb, _⟩ := hbound K' hK'
        exact lt_of_le_of_lt (hb j) ENNReal.coe_lt_top⟩
    have hf_int : IntegrableOn f K (transport j) :=
      hf.continuousOn.integrableOn_compact' hK hK.measurableSet
    have hfSeq_int : IntegrableOn (fSeq j) K (transport j) :=
      (hfSeq j).1.continuousOn.integrableOn_compact' hK hK.measurableSet
    have hset_f : ∫ z in K, f z ∂transport j = ∫ z, f z ∂transport j :=
      setIntegral_eq_integral_of_forall_compl_eq_zero fun z hz ↦
        image_eq_zero_of_notMem_tsupport fun hmem ↦ hz (htsupp_f hmem)
    have hset_fSeq : ∫ z in K, fSeq j z ∂transport j = ∫ z, fSeq j z ∂transport j :=
      setIntegral_eq_integral_of_forall_compl_eq_zero fun z hz ↦
        image_eq_zero_of_notMem_tsupport fun hmem ↦ hz ((hfSeq j).2 hmem)
    rw [dist_zero_right, ← hset_fSeq, ← hset_f, ← integral_sub hfSeq_int hf_int]
    have hae_le : ∀ᵐ z ∂((transport j).restrict K), ‖fSeq j z - f z‖ ≤ δ := by
      filter_upwards [ae_restrict_mem hK.measurableSet] with z hz
      have hdist := hN j hj z hz
      rw [Real.dist_eq, abs_sub_comm] at hdist
      exact le_of_lt hdist
    have hreal_le : ((transport j).restrict K).real univ ≤ (bound : ℝ) := by
      rw [measureReal_def, Measure.restrict_apply MeasurableSet.univ, univ_inter]
      exact (ENNReal.toReal_le_toReal
        (lt_of_le_of_lt (hbound_seq j) ENNReal.coe_lt_top).ne ENNReal.coe_ne_top).mpr
        (hbound_seq j)
    calc
      ‖∫ z in K, (fSeq j z - f z) ∂transport j‖
          ≤ δ * ((transport j).restrict K).real univ := norm_integral_le_of_norm_le_const hae_le
      _ ≤ δ * (bound : ℝ) := mul_le_mul_of_nonneg_left hreal_le hδ.le
      _ < δ * ((bound : ℝ) + 1) := mul_lt_mul_of_pos_left (lt_add_one _) hδ
      _ = ε := div_mul_cancel₀ ε (by positivity)
  have hadd := hdiff.add hlim_f
  simp only [sub_add_cancel, zero_add] at hadd
  exact hadd

/-- Radial weak convergence below the cover gives convergence of the full local lifts
on compactly supported tests, including varying tests uniformly converging on a
common compact support. -/
theorem localLiftConvergence
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M) :
    let disk : Set ℂ := Metric.ball 0 1
    let X := disk × UnitSphere g
    ∀ (p : C(disk, M)) (hp : IsCoveringMap p)
      (μ : ∀ j : ℕ, FiniteMeasure (UnitSphere (gSeq j))) (ν : FiniteMeasure (UnitSphere g)),
      Tendsto (fun j : ℕ ↦ (μ j).map (radial (gSeq j) g)) atTop (𝓝 ν) →
      ∀ (lift : ∀ j : ℕ, Measure (disk × UnitSphere (gSeq j))) (limitLift : Measure X),
        (∀ j : ℕ, (endpointCurrent (gSeq j) p hp).1 (μ j) (lift j)) →
        (endpointCurrent g p hp).1 ν limitLift →
        let transport : ℕ → Measure X := fun j ↦
          (lift j).map (fun z ↦ (z.1, radial (gSeq j) g z.2))
        (∀ (f : X → ℝ), Continuous f → HasCompactSupport f →
          Tendsto (fun j : ℕ ↦ ∫ z, f z ∂transport j) atTop (𝓝 (∫ z, f z ∂limitLift))) ∧
        (∀ K : Set X, IsCompact K →
          ∃ bound : NNReal, (∀ j : ℕ, transport j K ≤ bound) ∧ limitLift K ≤ bound) ∧
        (∀ (K : Set X) (fSeq : ℕ → X → ℝ) (f : X → ℝ),
          IsCompact K → Continuous f → tsupport f ⊆ K →
          (∀ j : ℕ, Continuous (fSeq j) ∧ tsupport (fSeq j) ⊆ K) →
          TendstoUniformlyOn fSeq f atTop K →
          Tendsto (fun j : ℕ ↦ ∫ z, fSeq j z ∂transport j) atTop (𝓝 (∫ z, f z ∂limitLift))) := by
  dsimp only
  intro p hp μ ν hweak lift limitLift hlift hlimitLift
  let μref : ℕ → FiniteMeasure (UnitSphere g) := fun j ↦ (μ j).map (radial (gSeq j) g)
  let transport : ℕ → Measure (Metric.ball (0 : ℂ) 1 × UnitSphere g) :=
    fun j ↦ (lift j).map (fun z ↦ (z.1, radial (gSeq j) g z.2))
  have htrans (j : ℕ) : (endpointCurrent g p hp).1 (μref j) (transport j) :=
    localLiftTransport (gSeq j) g p hp (μ j) (lift j) (hlift j)
  have hfixed : ∀ (f : Metric.ball (0 : ℂ) 1 × UnitSphere g → ℝ), Continuous f →
      HasCompactSupport f →
      Tendsto (fun j : ℕ ↦ ∫ z, f z ∂transport j) atTop (𝓝 (∫ z, f z ∂limitLift)) :=
    fun _ hf hcomp ↦
      localLift_tendsto_fixed g p hp μref ν hweak transport limitLift htrans hlimitLift hf hcomp
  have hbound : ∀ K : Set (Metric.ball (0 : ℂ) 1 × UnitSphere g), IsCompact K →
      ∃ bound : NNReal, (∀ j : ℕ, transport j K ≤ bound) ∧ limitLift K ≤ bound :=
    fun _ hK ↦
      localLift_compact_bound g p hp μref ν hweak transport limitLift htrans hlimitLift hK
  exact ⟨hfixed, hbound, fun _ _ _ hK hf htsupp_f hfSeq hunif ↦
    localLift_tendsto_uniform transport limitLift hfixed hbound hK hf htsupp_f hfSeq hunif⟩

end GrassmannianYangyang.Provider
