module

public import Grassmannian.Geometry.GaussBonnet.Euler
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
import Grassmannian.Geometry.GeodesicCurrents.AuxiliaryHyperbolicModel
import Grassmannian.Geometry.GeodesicCurrents.IntersectionFundamentalDomain
import Grassmannian.Paper.Theorem_1_4.Currents.EndpointCurrentRadon
import Grassmannian.Paper.Theorem_1_4.Proposition_6_2.FixedCurveCurrentSequence
import Grassmannian.Paper.Theorem_1_4.Proposition_6_2.DiagonalSelection
import Grassmannian.Paper.Theorem_1_4.Proposition_6_2.DiagonalMeasureLimit
import Grassmannian.Paper.Preliminaries.NormalizeOrbits

/-!
# Proposition 6.2. Selection for nearby metrics

Wires the Section 5 pipeline (`GE-S4-hyp`, `GE-S4-domain`, `GE-S4-radon`, `GE-S2-liouville`,
`GE-S5-current`, `GE-S5-diagonal`, `GE-S5-limit`, `GE-S5-normalize`) into
`Grassmannian.Surfaces.nearbyOrbitApproximation`.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TopologicalSpace
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Proof of `GE-P5.3` (`Grassmannian.Surfaces.nearbyOrbitApproximation`). -/
theorem nearbyOrbitApproximation
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (hχ : surfaceEuler B M < 0) (r : SmoothMetric B M) :
    ∀ g : interior {g : SmoothMetric B M | NoConjugatePoints g},
      ∃ (h : ℕ → interior {g : SmoothMetric B M | NoConjugatePoints g})
        (a : ∀ n : ℕ, MarkedOrbit (h n).val),
        Tendsto h atTop (𝓝 g) ∧
        Tendsto (fun n : ℕ ↦ referenceOrbit r (h n).val (a n)) atTop
          (𝓝 ((liouville g.val).map (radial g.val r))) := by
  intro g
  let o : M := Classical.arbitrary M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  obtain ⟨hAux, _, e, deck, boundary, hdist, hdeckE, hdeckB, _, _, _, _⟩ :=
    Grassmannian.Surfaces.auxiliaryHyperbolicModel o hχ
  let p : C(Metric.ball (0 : ℂ) 1, M) :=
    ⟨fun z ↦ UniversalCover.proj (e.symm z),
      (UniversalCover.isCoveringMap o).continuous.comp e.symm.continuous⟩
  have hp : IsCoveringMap p := (UniversalCover.isCoveringMap o).comp_homeomorph e.symm
  have hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x := fun x ↦ by
    simp [p]
  obtain ⟨action, hact⟩ := exists_endpoint_action boundary
  obtain ⟨⟨D⟩, _⟩ := Grassmannian.Surfaces.intersectionFundamentalDomain hAux o e hdist
    deck boundary action hdeckE hdeckB hact
  have hInv := unnormalizedLiouville_invariance g.val
  obtain ⟨⟨Cg_val, hCg⟩, hCg_rad⟩ := (Grassmannian.Surfaces.endpointCurrentRadon g.val hAux
    (interior_subset g.property) o e p hp hpe hdist deck boundary action hdeckE hdeckB hact).2
    (unnormalizedLiouville g.val) hInv.1 hInv.2
  let Cg : (geodesicCurrents action).1 := ⟨Cg_val, hCg_rad Cg_val hCg⟩
  obtain ⟨w, δ, c, hw, hδ, hVag, hLim⟩ := Grassmannian.Surfaces.fixedCurveCurrentSequence g.val hAux
    o g.property e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg
  obtain ⟨i, h, a, _, hh_int, hh_lim, hEnd, hArea, hCur⟩ :=
    Grassmannian.Surfaces.diagonalSelection g.val hAux o g.property e p hp hpe hdist deck boundary
      action hdeckE hdeckB hact D Cg hCg w δ c hw hδ hVag hLim
  have hWeak := Grassmannian.Surfaces.diagonalMeasureLimit r g.val hAux o g.property h hh_int hh_lim
    e p hp hpe hdist action (fun m ↦ Real.toNNReal (w (i m) * (a m).period) •
      (symmetrizedOrbit (reversal (h m)) (a m)).toFiniteMeasure)
    (fun m ↦ ENNReal.ofReal (w (i m)) • (c (i m)).val) Cg.val hEnd hArea hCg hCur
  refine ⟨fun m ↦ ⟨h m, hh_int m⟩, a, tendsto_subtype_rng.mpr hh_lim, ?_⟩
  exact Grassmannian.Surfaces.normalizeWeightedOrbits r g.val h a (fun m ↦ w (i m))
    (fun m ↦ hw (i m)) hWeak

end Grassmannian.Surfaces
