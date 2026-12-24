module

public import Grassmannian.Paper.Closing.BaireRays
public import Grassmannian.Paper.Closing.ConformalMove
public import Grassmannian.Paper.Closing.Equidistribution
public import Grassmannian.Paper.Closing.MetricTopology
public import Grassmannian.Paper.Closing.PeriodicDensity
public import Grassmannian.Paper.Closing.RayNeighborhood
import Mathlib.Topology.Baire.LocallyCompactRegular

/-! The two closing conclusions from equidistribution and the local conformal move. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
private theorem closing_in_conformalClass_of_closure
    (r g : G) (hg : g ∈ r.conformalClass) (z : g.Sphere)
    (hz : (⟨g, hg⟩ : r.conformalClass) ∈
      closure {h : r.conformalClass | g.radial r z ∈ periodicRays r h.val}) :
    ∃ (k : ℕ → G) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j, k j ∈ r.conformalClass ∧ 0 < T j ∧
        (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u := by
  have := smoothMetric_completelyMetrizable B M
  obtain ⟨h, hper, hlim⟩ := mem_closure_iff_seq_limit.mp hz
  obtain ⟨F, hF, hFg, hnormalize⟩ := g.exists_normalization z
  let k := fun j ↦ F (h j).val
  have hk : Tendsto k atTop (𝓝 g) :=
    (hF.tendsto' g g hFg).comp (continuous_subtypeVal.continuousAt.tendsto.comp hlim)
  have hex (j : ℕ) : ∃ t : ℝ, k j ∈ r.conformalClass ∧ 0 < t ∧
      (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
      ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow t u = u := by
    obtain ⟨hn, c, hc, heq⟩ := hnormalize (h j).val
    change (k j).inner z.val.proj z.val.snd z.val.snd = 1 at hn
    change k j = _ at heq
    have hclass : k j ∈ (h j).val.conformalClass := by
      let v : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯ := ⟨fun _ ↦ Real.log c / 2, contMDiff_const⟩
      refine ⟨v, ?_⟩
      change (h j).val.conformal v = k j
      rw [heq]
      apply ContMDiffRiemannianMetric.ext
      intro x v w
      rw [SmoothMetric.conformal_inner, ContMDiffRiemannianMetric.rescale_inner]
      change Real.exp (2 * (Real.log c / 2)) * _ = _
      rw [show 2 * (Real.log c / 2) = Real.log c by ring, Real.exp_log hc]
    rw [r.conformalClass_eq (h j).property] at hclass
    obtain ⟨t, ht, htper⟩ :=
      (radial_mem_periodicRays_iff g r (h j).val z).mp (hper j)
    let u := g.radial (k j) z
    have hu : u.val = z.val := by
      change (k j).normalizeVector z.val = z.val
      rw [SmoothMetric.normalizeVector, hn, Real.sqrt_one, inv_one, one_smul]
    have hret : (k j).flow (Real.sqrt c * t) u = u := by
      dsimp only [u]
      rw [← Surfaces.Alternative.radial_comp g (h j).val (k j) z]
      rw [heq]
      exact (h j).val.periodic_radial_rescale (g.radial (h j).val z) hc htper
    exact ⟨_, hclass, mul_pos (Real.sqrt_pos.mpr hc) ht, hn, u, hu, hret⟩
  choose T hT using hex
  exact ⟨k, T, hk, hT⟩

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- A countable basis of conformal metric windows gives a common dense Gδ
of closable rays if the local conformal move is available and every window
contains a metric with dense periodic rays. -/
theorem conformal_closing_of_dense_periodic_in_windows (r : G)
    (hmove : ConformalRayNeighborhood B M)
    (hperiodic : ∀ W : Set r.conformalClass, IsOpen W → W.Nonempty →
      ∃ h ∈ W, Dense {z : h.val.Sphere | ∃ T : ℝ, 0 < T ∧ h.val.flow T z = z}) :
    ∃ D : Set r.Sphere, Dense D ∧ IsGδ D ∧
      ∀ g ∈ r.conformalClass, ∀ z : g.Sphere, g.radial r z ∈ D →
        ∃ (k : ℕ → G) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
          ∀ j, k j ∈ r.conformalClass ∧ 0 < T j ∧
            (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
            ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u := by
  have := smoothMetric_secondCountable (B := B) (M := M)
  let per := fun h : r.conformalClass ↦ periodicRays r h.val
  have hdense (W : Set r.conformalClass) (hW : IsOpen W) (hne : W.Nonempty) :
      Dense {y | ∃ h ∈ W, y ∈ per h} := by
    obtain ⟨h, hhW, hhper⟩ := hperiodic W hW hne
    have hd : Dense (periodicRays r h.val) := by
      apply ((h.val.radial r).surjective.denseRange.dense_image
        (h.val.radial r).continuous hhper).mono
      rintro _ ⟨z, hz, rfl⟩
      exact (radial_mem_periodicRays_iff h.val r h.val z).mpr
        (by simpa [periodicRays, h.val.radial_self] using hz)
    exact hd.mono fun y hy ↦ ⟨h, hhW, hy⟩
  obtain ⟨D, hD, hGD, hclose⟩ :=
    exists_common_closable_rays per (isOpen_union_periodicRays hmove r) hdense
  exact ⟨D, hD, hGD, fun g hg z hz ↦
    closing_in_conformalClass_of_closure r g hg z (hclose _ hz ⟨g, hg⟩)⟩

/-- Derive both closing conclusions from equidistribution and the local conformal move. -/
theorem theorem12_of_theorem11_of_move (hmove : ConformalRayNeighborhood B M) :
    Target11 B M → Target12 B M := by
  intro h11
  refine ⟨unrestricted_closing_of_equidistribution h11, fun r ↦ ?_⟩
  obtain ⟨R, -, -, hrelative, hper⟩ := periodic_density_on_common_residual h11
  refine conformal_closing_of_dense_periodic_in_windows r hmove fun W hW hne ↦ ?_
  obtain ⟨h, hhW, hhR⟩ := (dense_iff_inter_open.mp (hrelative r).1) W hW hne
  exact ⟨h, hhW, hper h.val hhR⟩

/-- The equidistribution theorem implies both unrestricted closing and
residual conformal closing in every conformal class. -/
theorem theorem12_of_theorem11 : Target11 B M → Target12 B M :=
  theorem12_of_theorem11_of_move conformalRayNeighborhood

/-- Theorem 1.2. Unrestricted smooth closing at every direction and
conformal smooth closing at a residual set of rays in every conformal class. -/
theorem corollary12 : Target12 B M :=
  theorem12_of_theorem11 theorem11

end Grassmannian
