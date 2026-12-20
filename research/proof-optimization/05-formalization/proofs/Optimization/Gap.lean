module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.Geometry.Jacobi.Index
import all Grassmannian.Paper.Theorem_1_3.Alternative.SupportBridge
import Grassmannian.Analysis.Fourier.StrongTransport
import Grassmannian.Geometry.Liouville.FlowInvariance
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Paper.Theorem_1_3.Alternative.SmoothRegularity
import Optimization.Wronskian
import Optimization.Cone

/-!
# Support from Wronskians
The local Poisson inequality and the regularity theorem are reused from
the alternative proof. The final contradiction is applied to the intrinsic
geometric conjugate pair without a sign computation at a first return.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian.Optimization

open Grassmannian.Surface Grassmannian.Surfaces Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "K" => Set.ofPred (Grassmannian.SmoothMetric.conjugateDirection g)

include o in
theorem support_wronskian (μ : ProbabilityMeasure S) (h : μ ∈ g.admissible) :
    K ⊆ μ.toMeasure.support := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨F, ⟨hd, hs⟩, -, hX, -⟩ :=
    (positiveModes g o).1 (pairing μ.toMeasure) ((positiveModes g o).2 μ h)
  obtain ⟨f, hf⟩ := smooth_completion_wr g o μ F hd hX hs
  intro z hz
  by_contra hgap
  obtain ⟨hK, hflow⟩ := (indexCriterion (B := B) (M := M)).2.2.1 g
  have horbit (t : ℝ) : g.flow t z ∈ K := (hflow z t).mpr hz
  have hsign := derivative_on_gap g o μ h F hd hs f hf hK
  let j : ℝ → ℝ := fun t ↦ -(verticalDerivative o f (g.flow t z)).im
  have hpos (t : ℝ) : 0 < j t :=
    lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1 / 2)
      (hsign _ (horbit t) (fun hm ↦ hgap ((g.support_flow_iff h t z).mp hm)))
  let ℓ : Measure S := liouville g
  let _ : ℓ.IsOpenPosMeasure := g.liouville_open_pos
  have hl := g.liouville_admissible_oriented (liouvilleInvariance B M) o
  have hinv (t : ℝ) : ℓ.map (g.flow t) = ℓ :=
    congrArg ProbabilityMeasure.toMeasure (hl.flowInvariant t)
  obtain ⟨hj, heq⟩ := jacobi_on_regular_locus (z := z) (f := f) hX hinv
    (fun t ↦ ⟨K, hK, horbit t, hf⟩)
  refine no_conjugate_of_nonvanishing g z j ?_ (fun t ↦ (hpos t).ne') hz
  obtain ⟨h₁, -, h₂⟩ := (contDiff_succ_iff_deriv (n := 1)).mp hj
  intro t
  refine ⟨h₁ t, ?_⟩
  have H : HasDerivAt (deriv j) (deriv (deriv j) t) t :=
    (h₂.differentiable one_ne_zero t).hasDerivAt
  dsimp only
  rw [ContMDiffRiemannianMetric.scalarCurvature_def]
  convert H using 1
  exact (heq t).symm

end Grassmannian.Optimization

