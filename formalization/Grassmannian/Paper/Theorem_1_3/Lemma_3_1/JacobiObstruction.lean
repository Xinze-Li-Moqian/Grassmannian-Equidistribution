module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.Probability.Borel
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Regularity
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Gap
import Grassmannian.Analysis.Distribution.Representative

/-! # Comparing representatives of the smooth completion on the orbit -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open Grassmannian Surface Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : Grassmannian.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)

/-- The supplied representative has a positive scalar Jacobi derivative on the entire orbit. -/
theorem positiveJacobi (μ : ProbabilityMeasure S) (F : S → ℂ) (h : μ ∈ admissible g)
    (z : S) (hz : HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z)))
    (hs : z ∉ μ.toMeasure.support) (W : Set S) (hW : IsOpen W)
    (hOrbit : ∀ t : ℝ, geodesicFlow g t z ∈ W) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let recOn := fun (F : S → ℂ) (W : Set S) ↦
      ∃ u : (S → ℂ) → ℂ, IsDistribution o u ∧
        (∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
            ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ) + 1) f))
            atTop (𝓝 (u f))) ∧ RepresentsOn o (liouville g) u F W
    recOn F W →
    let j : ℝ → ℝ := fun t ↦ -(verticalDerivative o F (geodesicFlow g t z)).im
    ContDiff ℝ ∞ j ∧ ∀ t : ℝ, 1 / 2 ≤ j t ∧ deriv (deriv j) t +
      g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro recOn hrec j
  obtain ⟨u, hu, hlimit, hrep⟩ := hrec
  obtain ⟨W₀, F₀, hW₀, hOrbit₀, hDisjoint, ⟨u₀, -, hlimit₀, hrep₀⟩, hX₀⟩ :=
    Grassmannian.Surfaces.regular g o μ h z hz hs
  have hsame : RepresentsOn o (liouville g) u F₀ W₀ := by
    refine ⟨hrep₀.1, fun f hf hfs ↦ ?_⟩
    exact (tendsto_nhds_unique (hlimit f hf) (hlimit₀ f hf)).trans (hrep₀.2 f hf hfs)
  let _ : (liouville g).toMeasure.IsOpenPosMeasure := g.liouville_open_pos
  let N := W ∩ W₀
  have hN : IsOpen N := hW.inter hW₀
  have hAlong (t : ℝ) : geodesicFlow g t z ∈ N := ⟨hOrbit t, hOrbit₀ t⟩
  have hEq (w : S) (hw : w ∈ N) : F w = F₀ w := hrep.eq_on hsame hW hW₀ hw.1 hw.2
  have hSmooth (w : S) (hw : w ∈ N) : SmoothAtDirection o F w := hrep.1 w hw.1
  have hX (w : S) (hw : w ∈ N) : flowDerivative F w = 0 := by
    have hflow : Continuous (fun s : ℝ ↦ geodesicFlow g s w) :=
      (g.flow).continuous continuous_id continuous_const
    have hzero : geodesicFlow g 0 w ∈ N := by simpa only [Flow.map_zero_apply] using hw
    have hmem : ∀ᶠ s : ℝ in 𝓝 0, geodesicFlow g s w ∈ N :=
      hflow.continuousAt.eventually (hN.eventually_mem hzero)
    have he : (fun s : ℝ ↦ F (geodesicFlow g s w)) =ᶠ[𝓝 0]
        (fun s : ℝ ↦ F₀ (geodesicFlow g s w)) := hmem.mono fun _ hs ↦ hEq _ hs
    exact he.deriv_eq.trans (hX₀ w hw.2)
  refine positiveJacobi_in_gap g o μ F h z N hN
    (hDisjoint.mono_left inter_subset_right) hX hAlong ⟨u, hu, hlimit, hSmooth, ?_⟩
  exact fun f hf hfs ↦ hrep.2 f hf (hfs.trans inter_subset_left)

end Grassmannian.Surfaces
