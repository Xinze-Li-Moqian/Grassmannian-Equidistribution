module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Liouville.lean.

public import GrassmannianYangyang.Library.Measures.AngularFrame
public import GrassmannianYangyang.Library.Measures.Area
import GrassmannianYangyang.Library.Measures.Orthogonal
import GrassmannianEquidistribution.MeasureTheory.Measure.MixtureContinuity
import TauCeti.Topology.VectorBundle.Section

/-!
# Weak continuity of Liouville probabilities in `lem:closed-graph`

Pull back to the orthonormal frames of a single reference metric. The
product of their proper projection with the identity is a quotient map.
Re-orthogonalize for the variable metric, integrate the resulting circles
and descend. No choice of an orientation is involved.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Measures

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open MeasureTheory Module Real

local notation "Θ" => AddCircle (2 * π)
variable [Fact (finrank ℝ B = 2)] (r : SmoothMetric B M)

theorem continuous_angular_of_fields {P : Type*} [TopologicalSpace P]
    {x : P → M} {g : P → SmoothMetric B M} {v w : ∀ p, TangentSpace IB (x p)}
    (hg : Continuous g)
    (hv : Continuous (fun p ↦ TotalSpace.mk' B (x p) (v p)))
    (hw : Continuous (fun p ↦ TotalSpace.mk' B (x p) (w p)))
    (hn : ∀ p, v p ≠ 0) (hi : ∀ p (a : ℝ), w p ≠ a • v p) :
    Continuous (fun p ↦ ((g p).angular (x p)).map ((g p).radial r)) := by
  obtain ⟨u,b,hu,hb,ho⟩ := continuous_orthogonalization hg hv hw hn hi
  choose f hf h using fun p ↦ (angular_frame_on_reference r) (g p) (x p) (u p) (b p)
    (ho p).1 (ho p).2.1 (ho p).2.2
  let Z : P × Θ → TangentBundle IB M := fun q ↦ TotalSpace.mk' B (x q.1)
    ((angularVector q.2).re • u q.1 + (angularVector q.2).im • b q.1)
  have hc : Continuous Z := by
    have ha := angularVector.continuous.comp (continuous_snd (X := P))
    exact (ha.re.smul_totalSpace (hu.comp continuous_fst)).add_totalSpace ℝ
      (ha.im.smul_totalSpace (hb.comp continuous_fst))
  have hZ : Continuous (fun q ↦ r.normalizeVector (Z q)) :=
    continuous_iff_continuousAt.mpr fun q ↦
      (r.continuousAt_normalizeVector ⊤ (Z q) (h q.1 q.2).1).comp' (x := q)
        (f := fun p ↦ (r, Z p)) (continuous_const.prodMk hc).continuousAt
  have hcf : Continuous (Function.uncurry f) :=
    continuous_induced_rng.mpr (hZ.congr fun q ↦ (h q.1 q.2).2.symm)
  simp_rw [hf]
  exact (continuous_probability_map_compact hcf).comp
    (continuous_id.prodMk continuous_const)

theorem continuous_angular_reference :
    Continuous (fun q : SmoothMetric B M × M ↦ (q.1.angular q.2).map (q.1.radial r)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨r.toRiemannianMetric⟩
  have := r.continuous_metric
  let E := OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace IB x) ℂ
  let p : E → M := OrthonormalFrameBundle.proj
  have hp : IsProperMap p := OrthonormalFrameBundle.isProperMap_proj
  have hs : Function.Surjective p := fun x ↦ ⟨⟨x, UnitTangent.frameAtPoint x⟩, rfl⟩
  have h := (isProperMap_id (X := SmoothMetric B M)).prodMap hp
  apply (h.isClosedMap.isQuotientMap h.continuous
    (Function.surjective_id.prodMap hs)).continuous_iff.mpr
  apply continuous_angular_of_fields r (x := fun q : SmoothMetric B M × E ↦ p q.2)
    (v := fun q ↦ q.2.frame 1) (w := fun q ↦ q.2.frame Complex.I) (g := Prod.fst)
    continuous_fst
  · exact OrthonormalFrameBundle.continuous_totalSpaceMk_frame_apply.comp
      (continuous_snd.prodMk continuous_const)
  · exact OrthonormalFrameBundle.continuous_totalSpaceMk_frame_apply.comp
      (continuous_snd.prodMk continuous_const)
  · intro q
    exact fun he ↦ one_ne_zero (q.2.frame.injective (he.trans (map_zero _).symm))
  · intro q a he
    rw [← map_smul] at he
    have him := congrArg Complex.im (q.2.frame.injective he)
    simp at him

variable [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]

theorem continuous_liouville_reference :
    Continuous (fun g : SmoothMetric B M ↦ g.liouville.map (g.radial r)) := by
  let K : SmoothMetric B M → C(M, ProbabilityMeasure r.Sphere) := fun g ↦
    ⟨fun x ↦ (g.angular x).map (g.radial r),
      (continuous_angular_reference r).comp (f := fun x : M ↦ (g,x))
        (continuous_const.prodMk continuous_id)⟩
  apply (continuous_mixture (K := K) (continuous_areaProbability B M)
    (continuous_angular_reference r)).congr
  intro g
  exact ProbabilityMeasure.toMeasure_injective
    (map_mixture g.areaProbability g.angular (g.radial r).continuous.measurable).symm

end GrassmannianYangyang.Library.Measures
