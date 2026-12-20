import Grassmannian.Paper.Preliminaries.ClosedGeodesics
import Grassmannian.Paper.Theorem_1_3.Alternative.SequenceProof
import Grassmannian.Paper.Theorem_1_3.Alternative.MixtureTests
import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnCriterion

/-! An independent audit of the two source interfaces.
The existence of equidistributed curves, and the identification of contact
and Riemannian data in Liu–Liu, are not assumed as axioms here. The latter
data enter as explicit hypotheses on the base and the transverse section.
-/

noncomputable section

open Bundle Filter MeasureTheory Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric TauCeti.MetricCInfty

namespace Grassmannian.Surfaces.Alternative.SourceAudit

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)
local notation "P" => ℝ × ℝ

variable [MeasurableSpace M] [BorelSpace M]

/-- Equivalence at each metric. The source uses arclength coordinates on
the periodic curves. The other side is exactly the integrand and sequence
quantifier of the project's GE-X-liStaffa interface. -/
theorem li_staffa_at_metric [Nonempty M] :
    (∃ (c : ℕ → ℝ → M) (T : ℕ → ℝ), (∀ i, g.IsClosedGeodesic (c i) (T i)) ∧
      ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f →
        Tendsto (fun n : ℕ ↦
          (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..T j, f (c j t)) /
            (∑ j ∈ Finset.range (n+1), T j)) atTop
          (𝓝 (∫ x, f x ∂(areaProbability g : Measure M)))) ↔
    (∃ a : ℕ → MarkedOrbit g,
      ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f →
        Tendsto (fun n : ℕ ↦
          (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..(a j).period,
            f (baseProjection g (geodesicFlow g t (a j).point))) /
            (∑ j ∈ Finset.range (n+1), (a j).period)) atTop
          (𝓝 (∫ x, f x ∂(areaProbability g : Measure M)))) := by
  constructor
  · rintro ⟨c, T, hc, he⟩
    choose a hper hbase using fun i ↦ g.exists_trajectory_of_closed (hc i)
    refine ⟨a, fun f hf ↦ ?_⟩
    simpa only [baseProjection, geodesicFlow, hper, hbase] using he f hf
  · rintro ⟨a, he⟩
    exact ⟨fun i t ↦ g.base (g.flow t (a i).point), fun i ↦ (a i).period,
      fun i ↦ g.trajectory_isClosedGeodesic (a i), he⟩

/-- Once the contact volume and the transverse linearized return have been
expressed on the base and on a local section, the finite sums in Theorem 1.2
give precisely the independent input used by the alternative branch. -/
theorem liu_liu_at_metric
    (N : ℕ → ℕ) (c : ∀ n, Fin (N n + 1) → ℝ → M)
    (T w : ∀ n, Fin (N n + 1) → ℝ)
    (hw : ∀ n i, 0 < w n i)
    (hc : ∀ n i, g.IsClosedGeodesic (c n i) (T n i))
    (hnd : ∀ n i, ∃ e : FlowCoordinates g.flow ((hc n i).lift 0) P,
      g.ReturnChart (T n i) e ∧
      LinearMap.det ((fderiv ℝ (e.poincare (T n i)) 0).toLinearMap - LinearMap.id) ≠ 0)
    (he : ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f →
      Tendsto (fun n ↦ ∑ i, w n i * ∫ t in (0 : ℝ)..T n i, f (c n i t))
        atTop (𝓝 (2 * Real.pi * ∫ x, f x ∂(g.area : Measure M)))) :
    SmoothPositiveOrbitSums g := by
  choose a hper hbase using fun n i ↦ g.exists_trajectory_of_closed (hc n i)
  refine ⟨N, a, w, hw, ?_, ?_⟩
  · intro n i
    obtain ⟨e, hr, hd⟩ := hnd n i
    have hx : (a n i).point = (hc n i).lift 0 := by
      apply Subtype.ext
      have ht := g.flow_is_velocity (a n i).point 0
      have hb : (fun s ↦ g.base (g.flow s (a n i).point)) = c n i := funext (hbase n i)
      rw [hb, hbase, Flow.map_zero_apply] at ht
      exact ht
    have hclose := (a n i).apply_period
    rw [hx, hper] at hclose ⊢
    exact (nondegenerateReturn_iff_det g hclose hr).mpr hd
  · intro f hf
    simpa only [hper, hbase] using he f hf

section Targets

open TopologicalSpace

variable [Fact (Module.finrank ℝ B = 2)] [SecondCountableTopology M] [ConnectedSpace M]

/-- The source statement uses only smooth real tests on the surface. -/
theorem target_of_closed_geodesics
    (hs : ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M),
      ∃ (c : ℕ → ℝ → M) (T : ℕ → ℝ), (∀ i, h.IsClosedGeodesic (c i) (T i)) ∧
      ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f →
        Tendsto (fun n : ℕ ↦
          (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..T j, f (c j t)) /
            (∑ j ∈ Finset.range (n+1), T j)) atTop
          (𝓝 (∫ x, f x ∂(areaProbability h : Measure M)))) : Target13 B M :=
  theorem13_of_liStaffa (hs.mono fun h hh ↦ (li_staffa_at_metric h).mp hh)

/-- This begins after the Riemannian interpretation of the Reeb data. -/
theorem target_of_positive_arclength
    (hs : ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M),
      ∃ (N : ℕ → ℕ) (c : ∀ n, Fin (N n + 1) → ℝ → M)
        (T w : ∀ n, Fin (N n + 1) → ℝ),
      (∀ n i, 0 < w n i) ∧
      ∃ hc : ∀ n i, h.IsClosedGeodesic (c n i) (T n i),
      (∀ n i, ∃ e : FlowCoordinates h.flow ((hc n i).lift 0) P,
        h.ReturnChart (T n i) e ∧
        LinearMap.det ((fderiv ℝ (e.poincare (T n i)) 0).toLinearMap - LinearMap.id) ≠ 0) ∧
      ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f →
        Tendsto (fun n ↦ ∑ i, w n i * ∫ t in (0 : ℝ)..T n i, f (c n i t))
          atTop (𝓝 (2 * Real.pi * ∫ x, f x ∂(h.area : Measure M)))) :
    Target13 B M := by
  apply target_of_smooth_positive_sums
  filter_upwards [hs] with h hh
  obtain ⟨N, c, T, w, hw, hc, hnd, he⟩ := hh
  exact liu_liu_at_metric h N c T w hw hc hnd he

end Targets

#print axioms li_staffa_at_metric
#print axioms liu_liu_at_metric
#print axioms target_of_closed_geodesics
#print axioms target_of_positive_arclength

end Grassmannian.Surfaces.Alternative.SourceAudit
