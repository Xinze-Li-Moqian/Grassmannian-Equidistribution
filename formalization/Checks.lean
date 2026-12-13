module

import GrassmannianEquidistribution
import Mathlib.MeasureTheory.Measure.Prokhorov
import TauCeti.Analysis.Bochner.Herglotz
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Compact
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Flow.Basic
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Conjugate.Shortening
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.TwoDim
import TauCeti.MeasureTheory.Measure.Portmanteau
import TauCeti.Topology.Grassmannian.Unoriented

/-!
# Regression checks

Run `lake test` for the probability and geometry interfaces, the two wave front
models and axiom reports for every handwritten public declaration. The import of
the project root is intentional. It tests that these names remain available to
readers of that module. The standalone audit also covers private declarations.
-/

open Filter GrassmannianEquidistribution MeasureTheory
open scoped Topology

section Probabilities

variable {Y M : Type*} [MetricSpace Y] [CompactSpace Y] [TopologicalSpace M] [CompactSpace M]
  [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace M] [BorelSpace M]
  (φ : Flow ℝ Y) (R : C(Y, Y)) (π : C(Y, M))
  (area : ProbabilityMeasure M) (μ : ProbabilityMeasure Y)
  (h : IsAdmissible φ R π area μ) (t : ℝ)

#check (h.flowInvariant t : μ.map (φ t) = μ)
#check (h.reversalInvariant : μ.map R = μ)
#check (h.areaProjection : μ.map π = area)
#check (admissibleProbabilities φ R π area : Set (ProbabilityMeasure Y))
#synth CompactSpace (ProbabilityMeasure Y)
#check ProbabilityMeasure.continuous_map π.continuous
#check FiniteMeasure.tendsto_map_of_tendsto_of_continuous

variable (η : ℕ → ProbabilityMeasure Y) (ℓ : ℕ → ℝ)
  (hη : Tendsto η atTop (𝓝 μ)) (x : Y) (hx : x ∈ (μ : Measure Y).support)
  (U : Set Y) (hU : U ∈ 𝓝 x)

#check LengthEquidistributed ℓ (fun j ↦ (η j).map π) area
#check (ProbabilityMeasure.eventually_measure_pos_of_tendsto_of_mem_support hη hx hU :
  ∀ᶠ j in atTop, 0 < (η j : Measure Y) U)

end Probabilities

open TauCeti.Manifold

#check HasConjugatePoints
#check contMDiffOn_maximalGeodesic
#check isGeodesicallyCompleteAt_of_compactSpace
#check IsJacobiFieldOn.deriv_deriv_norm_add_sectionalCurvature_mul
#check IsConjugateOn.exists_isPiecewiseContMDiffOn_indexForm_neg
#check Measure.ext_of_forall_integral_circle_pow_eq
#check TauCeti.VectorBundleOrientationCover.isQuotientCoveringMap_proj
#check TauCeti.finiteGrassmannian.orientationCoverQuotientHomeomorph 1 2

#print axioms IsAdmissible
#print axioms admissibleProbabilities
#print axioms LengthEquidistributed
#print axioms HasConjugatePoints

#print axioms ProbabilityMeasure.eventually_measure_pos_of_tendsto_of_mem_support
#print axioms contMDiffOn_maximalGeodesic
#print axioms isGeodesicallyCompleteAt_of_compactSpace
#print axioms IsJacobiFieldOn.deriv_deriv_norm_add_sectionalCurvature_mul
#print axioms IsConjugateOn.exists_isPiecewiseContMDiffOn_indexForm_neg
#print axioms Measure.ext_of_forall_integral_circle_pow_eq
#print axioms TauCeti.VectorBundleOrientationCover.isQuotientCoveringMap_proj
#print axioms TauCeti.finiteGrassmannian.orientationCoverQuotientHomeomorph

-- Microlocal analysis in Euclidean coordinates (smooth wave front set only).
#check Distribution.isMicrolocallySmoothAt_iff
#check Distribution.localFourier_lineDerivOp
#check Distribution.exists_forall_norm_localFourier_le
#check Distribution.waveFrontSet_subset_waveFrontSet_sum_smul_smulLeftCLM_iteratedLineDerivOp_union
#check Distribution.fst_image_waveFrontSet
#check waveFrontSet_horizontal
#check rapidDecay_of_lineDeriv_eq_zero

#print axioms localFourier_cutoff_derivatives
#print axioms localFourier_uniform_order
#print axioms inner_eq_zero_of_transport
#print axioms inner_eq_zero_of_lineDeriv_eq_zero
#print axioms waveFrontSet_horizontal
#print axioms rapidDecay_of_lineDeriv_eq_zero
#print axioms mem_waveFrontSet_add_conj
#print axioms notMem_singularSupport_of_oneSided

section MicrolocalAnalysis

open GrassmannianEquidistribution.Microlocal
open scoped Distributions

-- Keep the hypotheses of the main interfaces visible in the test log.
#check @SolvesSmoothTransport.differentiableAt
#check @localize_transport
#check @TimeMap.ofGerm
#check @HasPositiveAngularExpansion.nonneg_of_mem_chartAnalyticWaveFrontSet
#check @MotionAtlas.analytic_waveFront
#check @OrbitCharts.smooth_of_constant_real_part
#check @angularSeries_expansion
#check @FlatModel.motion
#check @FlatModel.solves
#check @FlatModel.surface_frame
#check @FlatModel.boundarySeries_origin

-- The two normal rays occur. The tangent ray, the zero section and points
-- off the line are excluded, even with the analytic criterion.
local notation "Plane" => EuclideanSpace ℝ (Fin 2)

example : ((0, EuclideanSpace.single 1 (1 : ℝ)) : Plane × Plane) ∈
    chartAnalyticWaveFrontSet horizontalLength := by
  simp [mem_chartAnalyticWaveFrontSet_horizontalLength]

example : ((0, EuclideanSpace.single 1 (-1 : ℝ)) : Plane × Plane) ∈
    chartAnalyticWaveFrontSet horizontalLength := by
  simp [mem_chartAnalyticWaveFrontSet_horizontalLength]

example : ((0, EuclideanSpace.single 0 (1 : ℝ)) : Plane × Plane) ∉
    chartAnalyticWaveFrontSet horizontalLength := by
  simp [mem_chartAnalyticWaveFrontSet_horizontalLength]

example (x : Plane) : (x, 0) ∉ chartAnalyticWaveFrontSet horizontalLength := by
  simp [mem_chartAnalyticWaveFrontSet_horizontalLength]

example {x : Plane} (hx : x 1 ≠ 0) : HasAnalyticRepresentative horizontalLength x := by
  apply hasAnalyticRepresentative_of_no_waveFront (Set.mem_univ _)
  intro ξ
  simp [mem_chartAnalyticWaveFrontSet_horizontalLength, hx]

-- For the boundary series only the positive angular ray occurs.
example : (0, FlatModel.coordinates (0, 1)) ∈
    chartAnalyticWaveFrontSet FlatModel.boundarySeries :=
  (FlatModel.boundarySeries_origin 0 1).1.mpr ⟨rfl, zero_lt_one⟩

example : (0, FlatModel.coordinates (0, -1)) ∉
    chartAnalyticWaveFrontSet FlatModel.boundarySeries := by
  rw [(FlatModel.boundarySeries_origin 0 (-1)).1]
  simp

example {w : Plane} (hw : w ≠ 0) (s : ℝ) :
    (0, FlatModel.coordinates (w, s)) ∉ FlatModel.boundarySeries.waveFrontSet :=
  fun h ↦ hw ((FlatModel.boundarySeries_origin w s).2.mp h).1

#check Distribution.hasSum_localFourier_compCLMOfOpenPartialHomeomorph
#check HasPositiveAngularExpansion.negative_frequency
#check mem_chartAnalyticWaveFrontSet_iff_of_pullback
#check fst_image_chartAnalyticWaveFrontSet
#check OrbitCharts.waveFront_bound
#check OrbitCharts.analytic_of_negative_index

-- Local coordinates and test functions.
#print axioms baseCoord
#print axioms angleCoord
#print axioms SolvesSmoothTransport
#print axioms SolvesAnalyticTransport
#print axioms AgreeNear
#print axioms timeSlice
#print axioms timeVelocity
#print axioms Mollification.repeated
#print axioms CutoffSequence
#print axioms CutoffSequence.Weighted

-- Fourier modes and distributional series.
#print axioms angularFourier
#print axioms HasPositiveAngularExpansion
#print axioms mode
#print axioms primitiveWeight
#print axioms seriesPrimitive
#print axioms modeDistribution
#print axioms angularTerm
#print axioms angularSeries
#print axioms hardySeries

-- Wave front sets and analytic estimates.
#print axioms cutoffFourier
#print axioms subspaceMeasure
#print axioms horizontalLength
#print axioms HasAnalyticCutoffs
#print axioms CutoffSequence.localized
#print axioms UniformlySupported
#print axioms IsAnalyticDirection
#print axioms chartAnalyticWaveFrontSet
#print axioms HasPhaseDirection
#print axioms phaseSlope
#print axioms phaseIntegral
#print axioms transportStep
#print axioms HasAnalyticRepresentative
#print axioms chartAnalyticSingularSupport

-- ODEs, motions and surface geometry.
#print axioms picardIntegral
#print axioms SmoothMotion
#print axioms SmoothMotion.push
#print axioms SmoothMotion.pull
#print axioms SmoothMotion.back
#print axioms JacobiTransport
#print axioms rotateFrame
#print axioms rotateNormal
#print axioms liftField
#print axioms SurfaceFrameAt
#print axioms geodesicField
#print axioms normalField

-- Angular data along a complete orbit.
#print axioms AngularData
#print axioms AngularData.V
#print axioms TimeMap
#print axioms TimeMap.back
#print axioms OrbitCharts
#print axioms OrbitCharts.covector
#print axioms OrbitCharts.HasAnalyticDynamics
#print axioms MotionAtlas
#print axioms FlowAtlas
#print axioms FlowAtlas.AnalyticDynamics
#print axioms AngularData.HasSurfaceFrame
#print axioms MotionAtlas.AnalyticOverlaps

-- Unwrapped flat example.
#print axioms FlatModel.X
#print axioms FlatModel.translation
#print axioms FlatModel.chart
#print axioms FlatModel.Plane
#print axioms FlatModel.Phase
#print axioms FlatModel.coordinates
#print axioms FlatModel.boundarySeries

-- Fourier conventions and the line model.
#print axioms cutoffFourier_eq
#print axioms notMem_waveFrontSet_iff_cutoff
#print axioms exists_cutoffFourier_bound
#print axioms lineDeriv_subspaceMeasure
#print axioms cutoffFourier_subspaceMeasure_add
#print axioms lineDeriv_horizontalLength
#print axioms mem_waveFrontSet_horizontalLength
#print axioms mem_singularSupport_horizontalLength
#print axioms chartAnalyticWaveFrontSet_subset_dsupport
#print axioms chartAnalyticWaveFrontSet_subspaceMeasure
#print axioms mem_chartAnalyticWaveFrontSet_horizontalLength
#print axioms hasAnalyticRepresentative_ofFun_iff
#print axioms smooth_but_analytic_waveFront_nonempty

-- Angular modes and the bounded witnesses.
#print axioms Mollification.plateau
#print axioms angularFourier_decay
#print axioms exists_angular_cutoffs
#print axioms exists_negative_cone
#print axioms norm_sum_positive_modes
#print axioms analytic_estimate_of_positive_modes
#print axioms angularFourier_eq_integral
#print axioms HasPositiveAngularExpansion.negative_frequency
#print axioms HasPositiveAngularExpansion.nonneg_of_mem_waveFrontSet
#print axioms CutoffSequence.pairing
#print axioms CutoffSequence.dsupport_subset
#print axioms CutoffSequence.agree
#print axioms CutoffSequence.uniform_order
#print axioms CutoffSequence.fourier_eq
#print axioms CutoffSequence.uniformlySupported
#print axioms cutoffFourier_independent
#print axioms isOpen_setOf_isAnalyticDirection
#print axioms IsAnalyticDirection.smul
#print axioms HasAnalyticCutoffs.isAnalyticDirection
#print axioms HasPositiveAngularExpansion.nonneg_of_mem_chartAnalyticWaveFrontSet
#print axioms eventually_no_chartAnalyticWaveFrontSet
#print axioms IsAnalyticDirection.isMicrolocallySmoothAt
#print axioms waveFrontSet_subset_chartAnalyticWaveFrontSet

-- Analytic characteristic inclusion.
#print axioms factorial_bound_of_analyticAt
#print axioms Mollification.integral_shrinking_derivative
#print axioms Mollification.bounded_growing_order
#print axioms exists_weighted_cutoffs
#print axioms exists_derivative_cutoffs
#print axioms analytic_growth_shift
#print axioms CutoffSequence.Weighted.scaled
#print axioms smooth_reciprocal
#print axioms slice_bound
#print axioms exists_inverse_symbol
#print axioms weighted_smul
#print axioms tsupport_transportStep
#print axioms tsupport_iterate_transportStep
#print axioms iterate_transportStep_bound
#print axioms cutoffFourier_iterate_transportStep
#print axioms analyticCutoffs_of_transport
#print axioms inner_eq_zero_of_analytic_vector_field
#print axioms inner_eq_zero_of_analytic_transport_on
#print axioms cutoffFourier_lineDeriv
#print axioms analyticCutoffs_of_lineDeriv_eq_zero
#print axioms inner_eq_zero_of_analytic_transport

-- Analytic changes of coordinates.
#print axioms uniform_phase_direction
#print axioms separated_phase_direction
#print axioms phaseIntegral_le
#print axioms phase_iterate
#print axioms phase_bound_of_scaled_cutoff
#print axioms CutoffSequence.uniform_phase_bound
#print axioms exists_nonstationary_neighborhood
#print axioms exists_nonstationary_cutoffs
#print axioms exists_lattice_expansion
#print axioms UniformlySupported.polynomial_bound
#print axioms UniformlySupported.pointwise_bounded
#print axioms exists_uniformlySupported_iff
#print axioms IsAnalyticDirection.exists_shifted_witness
#print axioms hasAnalyticCutoffs_of_localFourier
#print axioms conic_product_estimate
#print axioms analytic_bound_of_hasSum
#print axioms HasAnalyticCutoffs.of_restrict
#print axioms IsAnalyticDirection.pullback_estimate
#print axioms IsAnalyticDirection.pullback_cutoffs
#print axioms IsAnalyticDirection.restrict_cutoffs
#print axioms isAnalyticDirection_iff_hasAnalyticCutoffs
#print axioms isAnalyticDirection_restrict_iff
#print axioms mem_chartAnalyticWaveFrontSet_of_pullback
#print axioms mem_chartAnalyticWaveFrontSet_iff_of_pullback

-- Projection to the base of the chart.
#print axioms IsAnalyticDirection.estimate
#print axioms exists_common_cutoffs
#print axioms analyticAt_of_derivative_growth
#print axioms derivative_bound_of_fourier
#print axioms analyticAt_of_fourier_sequence
#print axioms hasAnalyticRepresentative_of_no_waveFront
#print axioms HasAnalyticRepresentative.isAnalyticDirection
#print axioms hasAnalyticRepresentative_iff
#print axioms fst_image_chartAnalyticWaveFrontSet

-- The geodesic argument in charts.
#print axioms positive_of_nonnegative_cauchy
#print axioms index_eq_of_positive_jacobi
#print axioms no_nonnegative_jacobi_of_negative_index
#print axioms mem_waveFrontSet_iff_of_pullback
#print axioms nonneg_of_smooth_pullback
#print axioms transverse_ne_zero
#print axioms strict_vertical_of_transport
#print axioms JacobiTransport.positive
#print axioms JacobiTransport.scalar
#print axioms JacobiTransport.impossible
#print axioms not_forall_chartAnalyticWaveFrontSet_of_negative_index
#print axioms hasDerivAt_cotangent_pairing
#print axioms jacobiTransport_of_local_charts
#print axioms SolvesAnalyticTransport.characteristic
#print axioms TimeMap.propagate
#print axioms OrbitCharts.jacobi
#print axioms OrbitCharts.characteristic
#print axioms OrbitCharts.positive
#print axioms OrbitCharts.waveFront_bound
#print axioms OrbitCharts.no_waveFront_of_negative_index
#print axioms OrbitCharts.analytic_of_negative_index

-- The smooth argument, including smoothness in a real-part gap.
#print axioms localize_transport
#print axioms SolvesAnalyticTransport.smooth
#print axioms SolvesSmoothTransport.differentiableAt
#print axioms SolvesSmoothTransport.characteristic
#print axioms TimeMap.propagate_smooth
#print axioms OrbitCharts.smooth_waveFront_bound
#print axioms OrbitCharts.smooth_of_negative_index
#print axioms OrbitCharts.smooth_of_constant_real_part

-- Local motions, test densities and the variational equations.
#print axioms timeSlice_apply
#print axioms hasDerivAt_timeSlice
#print axioms hasDerivAt_timePairing
#print axioms hasDerivAt_timeIntegral
#print axioms SmoothMotion.pull_apply
#print axioms SmoothMotion.smooth_inverse_derivative
#print axioms SmoothMotion.exists_time_test
#print axioms SmoothMotion.hasDerivAt_integral_comp
#print axioms SmoothMotion.hasDerivAt_integral_push
#print axioms SmoothMotion.exists_velocity
#print axioms SolvesSmoothTransport.annihilates_velocity
#print axioms SmoothMotion.hasDerivAt_pull_eq_zero
#print axioms SmoothMotion.pull_eq
#print axioms SmoothMotion.forward_variation
#print axioms SmoothMotion.inverse_variation

-- From local charts to global time.
#print axioms SmoothMotion.pull_of_refl
#print axioms TimeMap.ofMotion
#print axioms TimeMap.trans
#print axioms AgreeNear.symm
#print axioms AgreeNear.trans
#print axioms AgreeNear.all_times
#print axioms TimeMap.ofGerm
#print axioms FlowAtlas.invariant
#print axioms FlowAtlas.toOrbitCharts
#print axioms FlowAtlas.analyticDynamics_toOrbitCharts
#print axioms FlowAtlas.waveFront_bound
#print axioms FlowAtlas.analytic_of_negative_index

-- Base structure equations and the rotating frame in an angular chart.
#print axioms differentiableAt_rotateFrame
#print axioms differentiableAt_rotateNormal
#print axioms fderiv_rotateFrame
#print axioms fderiv_rotateNormal
#print axioms lieBracket_rotateFrame_rotateNormal
#print axioms mem_of_rotateFrame_rotateNormal
#print axioms baseCoord_apply
#print axioms angleCoord_apply
#print axioms hasFDerivAt_liftField
#print axioms fderiv_liftField
#print axioms SurfaceFrameAt.frame_span
#print axioms SurfaceFrameAt.normal_differentiableAt
#print axioms SurfaceFrameAt.bracket_VX
#print axioms SurfaceFrameAt.bracket_HV
#print axioms SurfaceFrameAt.bracket_XH
#print axioms AngularData.ofSurfaceFrame
#print axioms AngularData.ofSurfaceFrame_hasSurfaceFrame
#print axioms AngularData.HasSurfaceFrame.brackets
#print axioms MotionAtlas.ofSurfaceFrames

-- Analytic dependence and the full chartwise implication of Lemma 3.3.
#print axioms analyticAt_path_comp
#print axioms analytic_inverse_scaled
#print axioms analytic_picard_endpoint
#print axioms picard_eq_of_trajectory
#print axioms analytic_endpoint_of_trajectory
#print axioms SmoothMotion.analyticAt_nearby
#print axioms SmoothMotion.analyticAt_iff
#print axioms SolvesAnalyticTransport.analyticOnNhd
#print axioms analyticAt_of_transition
#print axioms MotionAtlas.analytic_time_maps
#print axioms FlowAtlas.analyticDynamics_of_overlaps
#print axioms MotionAtlas.analytic_waveFront

-- Construct the angular series and test the chart argument on the flat plane.
#print axioms norm_mode
#print axioms summable_primitiveWeight
#print axioms integral_mode_second_vertical
#print axioms locallyIntegrable_seriesPrimitive
#print axioms seriesPrimitive_pairing
#print axioms modeDistribution_pairing
#print axioms angularTerm_measurable
#print axioms angularTerm_bound
#print axioms angularTerm_integral
#print axioms hasSum_angularSeries
#print axioms angularSeries_expansion
#print axioms hardySeries_expansion
#print axioms hasSum_hardySeries
#print axioms contDiff_mode
#print axioms hardySeries_horizontal
#print axioms hardySeries_equation
#print axioms hardySeries_singular
#print axioms FlatModel.X_eq
#print axioms FlatModel.smooth_X
#print axioms FlatModel.X_line
#print axioms FlatModel.motion
#print axioms FlatModel.motion_zero
#print axioms FlatModel.surface_frame
#print axioms FlatModel.solves
#print axioms FlatModel.chart_zero
#print axioms FlatModel.atlas
#print axioms FlatModel.analytic_overlaps
#print axioms FlatModel.has_frame
#print axioms FlatModel.analytic_sign
#print axioms FlatModel.waveFront_fiber
#print axioms FlatModel.boundarySeries_origin

end MicrolocalAnalysis

/-! ## Curved surfaces in a two-dimensional Euclidean model

There is no flatness hypothesis on the metric on M. The same linear
identification as in the flat regression only fixes the model space.
-/
section SurfaceGeometry

open Bundle GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal.FlatModel
open scoped ContDiff Manifold

variable {M : Type*} [TopologicalSpace M] [ChartedSpace Plane M]
  [T2Space M] [CompactSpace M] [IsManifold 𝓘(ℝ, Plane) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, Plane) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, Plane) ω Plane (fun x : M ↦ TangentSpace 𝓘(ℝ, Plane) x)]
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, Plane) M (Fin 2))

example :
    letI := AngularFrame.chartedSpace o coordinates
    IsManifold 𝓘(ℝ, Phase) ω (UnitTangent 𝓘(ℝ, Plane) M) ∧
      ContMDiff (𝓘(ℝ).prod 𝓘(ℝ, Phase)) 𝓘(ℝ, Phase) ∞
        (fun p : ℝ × UnitTangent 𝓘(ℝ, Plane) M ↦ UnitTangent.flow 𝓘(ℝ, Plane) M p.1 p.2) :=
  ⟨AngularFrame.isManifold o coordinates, AngularFrame.smooth_flow o coordinates⟩

example (z : UnitTangent 𝓘(ℝ, Plane) M) :
    letI := AngularFrame.chartedSpace o coordinates
    letI := AngularFrame.isManifold o coordinates
    let c := AngularFrame.atPoint o z
    mfderiv 𝓘(ℝ, Phase) 𝓘(ℝ, Phase) (c.chart coordinates) z
      (VectorField.mlieBracket 𝓘(ℝ, Phase) (verticalVector o coordinates)
        (geodesicVector o coordinates) z) = c.H coordinates (c.chart coordinates z) :=
  (AngularFrame.atPoint o z).horizontalNormal_chart coordinates (AngularFrame.mem_atPoint o z)

open GrassmannianEquidistribution.Microlocal

example (z : UnitTangent 𝓘(ℝ, Plane) M) :
    letI := AngularFrame.chartedSpace o coordinates
    letI := AngularFrame.isManifold o coordinates
    letI := UnitTangent.compactSpace 𝓘(ℝ, Plane) M
    ∀ u : ScalarDistribution Phase (UnitTangent 𝓘(ℝ, Plane) M),
      u.SolvesTransport (geodesicVector o coordinates) →
      PositiveAngularSpectrum o coordinates u →
      SolvesAnalyticTransport (u.read z) ((AngularFrame.atPoint o z).X coordinates) ∧
        ∃ a, HasPositiveAngularExpansion (u.read z) coordinates a :=
  fun u hX hpos ↦ ⟨geodesic_transport o coordinates u hX z,
    expansion_at o coordinates (WithLp.volume_preserving_toLp _ _) u hpos z⟩

/-! ### Manuscript hypotheses without the intermediate structures

This call uses ordinary partial sums of the positive modes. The compact
essential bound, Lie derivative test and regular distribution near z
are written out so their quantifiers are checked by elaboration.
-/

open scoped Distributions CompactConvergenceCLM

local notation "SM" => UnitTangent 𝓘(ℝ, Plane) M
local notation "I₃" => 𝓘(ℝ, Phase)
local notation "Dens" => TauCeti.DualDensityTest I₃ SM ℝ (Trivial SM ℝ)

set_option maxHeartbeats 600000 in
example :
    letI := AngularFrame.chartedSpace o coordinates
    letI := AngularFrame.isManifold o coordinates
    letI := UnitTangent.compactSpace 𝓘(ℝ, Plane) M
    ∀ u : Dens →L_c[ℝ] ℂ,
      (∀ ρ σ : Dens, (∀ f : SM → ℝ, ContMDiff I₃ 𝓘(ℝ) ∞ f →
        TauCeti.BundleDistribution.ofSection I₃ ℝ (W := Trivial SM ℝ) f σ =
          -TauCeti.BundleDistribution.ofSection I₃ ℝ (W := Trivial SM ℝ)
            (fun z ↦ mvfderiv I₃ f z (geodesicVector o coordinates z)) ρ) → u σ = 0) →
      (∀ c : AngularFrame o, ∃ a : ℕ → Plane → ℂ,
        ((∀ k, AEStronglyMeasurable (a k) (volume.restrict c.baseDomain)) ∧
          ∀ K : Set Plane, IsCompact K → K ⊆ c.baseDomain →
            ∃ A : ℝ, 0 ≤ A ∧ ∀ k, ∀ᵐ x ∂volume.restrict K, ‖a k x‖ ≤ A) ∧
        ∀ φ : 𝓓(c.domain coordinates, ℂ),
          Tendsto (fun n ↦ ∑ k ∈ Finset.range n, ∫ w,
            a k (baseCoord coordinates w) *
              Complex.exp (Complex.I * ((k : ℂ) + 1) * angleCoord coordinates w) * φ w)
            atTop (𝓝 ((ScalarDistribution.inChart u (c := c.chart coordinates)
              (IsManifold.subset_maximalAtlas ⟨c, rfl⟩)).complexPairing φ))) →
      ScalarDistribution.analyticWaveFrontSet u ⊆
        {q | q.snd (geodesicVector o coordinates q.proj) = 0 ∧
          0 < q.snd (verticalVector o coordinates q.proj)} ∧
      ∀ z : SM, (∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧
        (∫ t : ℝ, (deriv b t) ^ 2 -
          gaussianCurvature 𝓘(ℝ, Plane) (UnitTangent.flow 𝓘(ℝ, Plane) M t z).val.proj * b t ^ 2)
            < 0) →
      ∃ U : Set SM, IsOpen U ∧ z ∈ U ∧ ∃ f : SM → ℂ, Continuous f ∧
        ContMDiffOn I₃ 𝓘(ℝ, ℂ) ω f U ∧
        ∀ ρ : Dens, closure {x | ρ x ≠ 0} ⊆ U → u ρ = ScalarDistribution.densityIntegral Phase f ρ :=
  lemma33 o

end SurfaceGeometry

/-! ## Phase 2 public declarations -/

#print axioms GrassmannianEquidistribution.fderiv_lieBracket_of_eventually_related
#print axioms GrassmannianEquidistribution.Microlocal.pushforward_eqOn
#print axioms GrassmannianEquidistribution.Microlocal.pullback_eqOn
#print axioms GrassmannianEquidistribution.Microlocal.AgreeNear.of_pullbacks
#print axioms GrassmannianEquidistribution.Microlocal.divergenceTest
#print axioms GrassmannianEquidistribution.Microlocal.transport_apply
#print axioms GrassmannianEquidistribution.Microlocal.integral_divergenceTest
#print axioms GrassmannianEquidistribution.Microlocal.LocallyBoundedModes
#print axioms GrassmannianEquidistribution.Microlocal.LocallyBoundedModes.rephase
#print axioms GrassmannianEquidistribution.Microlocal.LocallyBoundedModes.truncate
#print axioms GrassmannianEquidistribution.Microlocal.LocallyBoundedModes.hasSum_iff_partialSums
#print axioms GrassmannianEquidistribution.Microlocal.LocallyBoundedModes.integral_mode
#print axioms GrassmannianEquidistribution.Microlocal.LocallyBoundedModes.expansion
#print axioms GrassmannianEquidistribution.Microlocal.det_eq_of_vertical
#print axioms GrassmannianEquidistribution.Microlocal.SmoothMotion.exists_localMotion
#print axioms GrassmannianEquidistribution.Microlocal.SmoothMotion.transition_eq
#print axioms GrassmannianEquidistribution.Microlocal.SmoothMotion.back_eq
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.analytic_axis
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.analytic_read
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.analytic_decode
#print axioms GrassmannianEquidistribution.Surface.analyticAt_liftField
#print axioms GrassmannianEquidistribution.Surface.analytic_spin
#print axioms GrassmannianEquidistribution.Surface.analytic_fields
#print axioms GrassmannianEquidistribution.Surface.exists_analytic_surface_frame
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.open_source
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.open_target
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.unchart
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.chart
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.chart_source
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.chart_target
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.chart_apply
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.chart_symm_val
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.analytic_change
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.atPoint
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.mem_atPoint
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.chartedSpace
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.isManifold
#print axioms GrassmannianEquidistribution.Surface.AngularFrame
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.source
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.target
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.read
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.decode
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.read_mem
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.decode_unit
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.decode_mem
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.decode_read
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.read_decode
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.exists_centered
#print axioms GrassmannianEquidistribution.Surface.verticalVector
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.verticalVector_chart
#print axioms GrassmannianEquidistribution.Surface.geodesicVector
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.geodesicVector_chart
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.horizontalNormal_chart
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.change_V
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.change_X
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.change_H
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.X
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.H
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.smooth_frame
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.analytic_base
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.invertible_base
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.analytic_XH
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.frame_equations
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.span_XHV
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.bracket_VX
#print axioms GrassmannianEquidistribution.Surface.spin
#print axioms GrassmannianEquidistribution.Surface.contMDiffOn_spin
#print axioms GrassmannianEquidistribution.Surface.covariant_frame
#print axioms GrassmannianEquidistribution.Surface.bracket
#print axioms GrassmannianEquidistribution.Surface.curvature
#print axioms GrassmannianEquidistribution.Surface.continuous_gauss_along
#print axioms GrassmannianEquidistribution.Surface.directional_pullback
#print axioms GrassmannianEquidistribution.Surface.surfaceFrameAt
#print axioms GrassmannianEquidistribution.Surface.direction
#print axioms GrassmannianEquidistribution.Surface.normal
#print axioms GrassmannianEquidistribution.Surface.direction_derivative
#print axioms GrassmannianEquidistribution.Surface.direction_inner
#print axioms GrassmannianEquidistribution.Surface.along_direction
#print axioms GrassmannianEquidistribution.Surface.PositiveAngularSpectrum
#print axioms GrassmannianEquidistribution.Surface.expansion_at
#print axioms GrassmannianEquidistribution.Surface.geodesic_density_derivative
#print axioms GrassmannianEquidistribution.Surface.geodesic_transport
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.smooth_orbit
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.hasDerivAt_orbit
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.phase
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.phase_eq
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.norm_phase
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.mode_change
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.continuousOn_phase
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.mode_chart
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.rephase
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.change_term
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.rephase_bounds
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.integral_change
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.change_expansion
#print axioms GrassmannianEquidistribution.Surface.horizontal_iff
#print axioms GrassmannianEquidistribution.Surface.normalField_iff
#print axioms GrassmannianEquidistribution.Surface.geodesicField_iff
#print axioms GrassmannianEquidistribution.Surface.quarterTurn
#print axioms GrassmannianEquidistribution.Surface.quarterTurn_quarterTurn
#print axioms GrassmannianEquidistribution.Surface.normal_eq_quarterTurn
#print axioms GrassmannianEquidistribution.Surface.gaussianCurvature
#print axioms GrassmannianEquidistribution.Surface.sectionalCurvature_eq_gaussian
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.baseDomain
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.isOpen_baseDomain
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.base_mem
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.baseOverlap
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.isOpen_baseOverlap
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.baseOverlap_subset
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.mapsTo_baseOverlap
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.base_overlap
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.base_change
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.det_change
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.domain
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.mem_domain
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.open_inverseDomain
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.exists_motion
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.orbit_motions
#print axioms GrassmannianEquidistribution.Surface.abs_area
#print axioms GrassmannianEquidistribution.Surface.exists_oriented_frame
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.overlap
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.frame_overlap
#print axioms GrassmannianEquidistribution.Surface.direction_add
#print axioms GrassmannianEquidistribution.Surface.polarAngle
#print axioms GrassmannianEquidistribution.Surface.polarAngle_mem
#print axioms GrassmannianEquidistribution.Surface.inner_direction
#print axioms GrassmannianEquidistribution.Surface.polarAngle_direction
#print axioms GrassmannianEquidistribution.Surface.exists_direction
#print axioms GrassmannianEquidistribution.Surface.direction_polarAngle
#print axioms GrassmannianEquidistribution.Surface.direction_add_congr
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.timeMap
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.timeMap_source
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.timeMap_target
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.timeMap_apply
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.timeMap_symm_apply
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.open_timeDomain
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.joint_timeMap
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.joint_inverse
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.smooth_timeMap
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.smooth_inverse
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.ode_timeMap
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.smooth_flow
#print axioms GrassmannianEquidistribution.Surface.norm_rotation
#print axioms GrassmannianEquidistribution.Surface.rotate
#print axioms GrassmannianEquidistribution.Surface.rotate_zero
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.decode_rotate
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.chart_rotate
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.eventually_rotate
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.hasDerivAt_rotate
#print axioms GrassmannianEquidistribution.UnitTangent
#print axioms GrassmannianEquidistribution.UnitTangent.complete_spray
#print axioms GrassmannianEquidistribution.UnitTangent.sprayFlow
#print axioms GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow
#print axioms GrassmannianEquidistribution.UnitTangent.sprayFlow_eq
#print axioms GrassmannianEquidistribution.UnitTangent.invariant
#print axioms GrassmannianEquidistribution.UnitTangent.flow
#print axioms GrassmannianEquidistribution.UnitTangent.flow_val
#print axioms GrassmannianEquidistribution.UnitTangent.velocity_lift
#print axioms GrassmannianEquidistribution.UnitTangent.geodesic
#print axioms GrassmannianEquidistribution.UnitTangent.compactSpace
#print axioms GrassmannianEquidistribution.chartFrequency
#print axioms GrassmannianEquidistribution.chartFrequency_pair
#print axioms GrassmannianEquidistribution.chartFrequency_eq_zero
#print axioms GrassmannianEquidistribution.chartFrequency_change
#print axioms GrassmannianEquidistribution.chartFrequency_realize
#print axioms GrassmannianEquidistribution.ScalarDistribution.overlap
#print axioms GrassmannianEquidistribution.ScalarDistribution.readIn
#print axioms GrassmannianEquidistribution.ScalarDistribution.readIn_compatible
#print axioms GrassmannianEquidistribution.ScalarDistribution.existsUnique_inChart
#print axioms GrassmannianEquidistribution.ScalarDistribution.inChart
#print axioms GrassmannianEquidistribution.ScalarDistribution.restrict_inChart
#print axioms GrassmannianEquidistribution.ScalarDistribution.inChart_preferred
#print axioms GrassmannianEquidistribution.ScalarDistribution.IsDensityDerivative
#print axioms GrassmannianEquidistribution.ScalarDistribution.SolvesTransport
#print axioms GrassmannianEquidistribution.ScalarDistribution.IsDensityDerivative.unique
#print axioms GrassmannianEquidistribution.ScalarDistribution.derivative_coordinateDensity
#print axioms GrassmannianEquidistribution.ScalarDistribution.existsUnique_densityDerivative
#print axioms GrassmannianEquidistribution.ScalarDistribution.SolvesTransport.in_chart
#print axioms GrassmannianEquidistribution.ScalarDistribution
#print axioms GrassmannianEquidistribution.chartRegion
#print axioms GrassmannianEquidistribution.ScalarDistribution.density_chart
#print axioms GrassmannianEquidistribution.ScalarDistribution.chartRegion_le
#print axioms GrassmannianEquidistribution.ScalarDistribution.volumeFactor
#print axioms GrassmannianEquidistribution.ScalarDistribution.volumeFactor_pos
#print axioms GrassmannianEquidistribution.ScalarDistribution.coordinateDensity
#print axioms GrassmannianEquidistribution.ScalarDistribution.read
#print axioms GrassmannianEquidistribution.ScalarDistribution.read_apply
#print axioms GrassmannianEquidistribution.ScalarDistribution.existsUnique_test
#print axioms GrassmannianEquidistribution.ScalarDistribution.support_coordinateDensity
#print axioms GrassmannianEquidistribution.ScalarDistribution.read_change
#print axioms GrassmannianEquidistribution.ScalarDistribution.agreeNear_read
#print axioms GrassmannianEquidistribution.ScalarDistribution.decompose_density
#print axioms GrassmannianEquidistribution.ScalarDistribution.eq_of_read_eq
#print axioms GrassmannianEquidistribution.ScalarDistribution.integral_coordinateDensity
#print axioms GrassmannianEquidistribution.ScalarDistribution.analyticWaveFrontSet
#print axioms GrassmannianEquidistribution.ScalarDistribution.covector_ne_zero
#print axioms GrassmannianEquidistribution.ScalarDistribution.change_frequency_iff
#print axioms GrassmannianEquidistribution.ScalarDistribution.mem_iff_inChart
#print axioms GrassmannianEquidistribution.ScalarDistribution.mem_iff_chart
#print axioms GrassmannianEquidistribution.ScalarDistribution.densityIntegral
#print axioms GrassmannianEquidistribution.ScalarDistribution.HasAnalyticRepresentative
#print axioms GrassmannianEquidistribution.ScalarDistribution.densityIntegral_coordinateDensity
#print axioms GrassmannianEquidistribution.ScalarDistribution.representative_of_chart
#print axioms GrassmannianEquidistribution.ScalarDistribution.representative_iff_chart
#print axioms GrassmannianEquidistribution.ScalarDistribution.representative_iff_empty_fiber
#print axioms GrassmannianEquidistribution.chart_velocity
#print axioms GrassmannianEquidistribution.chart_pullback_eq
#print axioms GrassmannianEquidistribution.chart_bracket
#print axioms GrassmannianEquidistribution.lemma33
#print axioms GrassmannianEquidistribution.Surface.angularDataAt
#print axioms GrassmannianEquidistribution.Surface.angularDataAt_frame
#print axioms GrassmannianEquidistribution.Surface.exists_geometricAtlas
#print axioms GrassmannianEquidistribution.Surface.analytic_in_angular_chart

-- Phase 3. Paper results and their dependencies.
#print axioms GrassmannianEquidistribution.analytic_constant_at_graph
#print axioms GrassmannianEquidistribution.offAxisZeros
#print axioms GrassmannianEquidistribution.offAxisZeros.deriv
#print axioms GrassmannianEquidistribution.offAxisZeros.zero
#print axioms GrassmannianEquidistribution.analytic_rectangle_zero
#print axioms GrassmannianEquidistribution.analytic_constant_at_crossings
#print axioms GrassmannianEquidistribution.Elliptic.area_apply
#print axioms GrassmannianEquidistribution.Elliptic.PreservesAreaAt
#print axioms GrassmannianEquidistribution.Elliptic.areaDefect
#print axioms GrassmannianEquidistribution.Elliptic.closed_areaDefect
#print axioms GrassmannianEquidistribution.Elliptic.disk_primitive
#print axioms GrassmannianEquidistribution.FlatJetThree
#print axioms GrassmannianEquidistribution.littleO_of_littleO_deriv
#print axioms GrassmannianEquidistribution.FlatJetThree.estimates
#print axioms GrassmannianEquidistribution.invertible_second_partial
#print axioms GrassmannianEquidistribution.periodic_zero_graph
#print axioms GrassmannianEquidistribution.periodic_minimum
#print axioms GrassmannianEquidistribution.regular_crossing
#print axioms GrassmannianEquidistribution.separated_time_cutoffs
#print axioms GrassmannianEquidistribution.Microlocal.analyticValue
#print axioms GrassmannianEquidistribution.Microlocal.HasAnalyticRepresentative.value_spec
#print axioms GrassmannianEquidistribution.Microlocal.HasAnalyticRepresentative.value_eq
#print axioms GrassmannianEquidistribution.Microlocal.IsAnalyticDirection.sub
#print axioms GrassmannianEquidistribution.absoluteSineCoeff
#print axioms GrassmannianEquidistribution.absoluteSineCoeff_neg
#print axioms GrassmannianEquidistribution.summable_absoluteSineCoeff
#print axioms GrassmannianEquidistribution.hasSum_absoluteSine
#print axioms GrassmannianEquidistribution.angularVector_add
#print axioms GrassmannianEquidistribution.angularVector_injective
#print axioms GrassmannianEquidistribution.angularVector_zero
#print axioms GrassmannianEquidistribution.angularHerglotzDerivative
#print axioms GrassmannianEquidistribution.angularHerglotzDerivative_zero
#print axioms GrassmannianEquidistribution.radial_off_diagonal
#print axioms GrassmannianEquidistribution.continuousAt_angularHerglotzDerivative
#print axioms GrassmannianEquidistribution.continuousOn_herglotz_on_gap
#print axioms GrassmannianEquidistribution.bounded_herglotz_on_gap
#print axioms GrassmannianEquidistribution.uniform_herglotz_on_gap
#print axioms GrassmannianEquidistribution.angularHerglotzDerivative_im
#print axioms GrassmannianEquidistribution.angularHerglotzDerivative_le
#print axioms GrassmannianEquidistribution.angularPeriodPositive
#print axioms GrassmannianEquidistribution.angularVector
#print axioms GrassmannianEquidistribution.angularVector_norm
#print axioms GrassmannianEquidistribution.circleAngle_surjective
#print axioms GrassmannianEquidistribution.angularVector_surjective
#print axioms GrassmannianEquidistribution.angularVector_coe
#print axioms GrassmannianEquidistribution.exists_angular_reparametrization
#print axioms GrassmannianEquidistribution.continuousAt_kernel_mul
#print axioms GrassmannianEquidistribution.continuousAt_positive_kernel_mul
#print axioms GrassmannianEquidistribution.integrable_on_carrier
#print axioms GrassmannianEquidistribution.limit_integral_on_carrier
#print axioms GrassmannianEquidistribution.weak_boundary_on_gap
#print axioms GrassmannianEquidistribution.radialHerglotz
#print axioms GrassmannianEquidistribution.radialHerglotz_eq
#print axioms GrassmannianEquidistribution.angularVector_sub
#print axioms GrassmannianEquidistribution.hasSum_herglotz
#print axioms GrassmannianEquidistribution.herglotz_integral
#print axioms GrassmannianEquidistribution.abel_limit_of_hasSum
#print axioms GrassmannianEquidistribution.angularMoment
#print axioms GrassmannianEquidistribution.fourier_radians
#print axioms GrassmannianEquidistribution.fourier_translate
#print axioms GrassmannianEquidistribution.angularVector_add_pi
#print axioms GrassmannianEquidistribution.angularMoment_neg
#print axioms GrassmannianEquidistribution.angularMoment_of_antipodal
#print axioms GrassmannianEquidistribution.angularMoment_zero
#print axioms GrassmannianEquidistribution.norm_angularMoment_le
#print axioms GrassmannianEquidistribution.angularMoment_haar
#print axioms GrassmannianEquidistribution.angularMeasure_ext
#print axioms GrassmannianEquidistribution.angularMeasure_eq_haar
#print axioms GrassmannianEquidistribution.hasSum_herglotz_positive
#print axioms GrassmannianEquidistribution.integral_herglotz_positive
#print axioms GrassmannianEquidistribution.weak_abel_limit
#print axioms GrassmannianEquidistribution.analytic_flowCoordinates
#print axioms GrassmannianEquidistribution.Approaches
#print axioms GrassmannianEquidistribution.Approaches.map
#print axioms GrassmannianEquidistribution.Approaches.value
#print axioms GrassmannianEquidistribution.Approaches.visits
#print axioms GrassmannianEquidistribution.StableGerm
#print axioms GrassmannianEquidistribution.StableBranch
#print axioms GrassmannianEquidistribution.Approaches.unshift
#print axioms GrassmannianEquidistribution.AsymptoticPhase
#print axioms GrassmannianEquidistribution.compact_periodic_orbit
#print axioms GrassmannianEquidistribution.AsymptoticPhase.approaches
#print axioms GrassmannianEquidistribution.tail_in_component
#print axioms GrassmannianEquidistribution.separated_orbit_tubes
#print axioms GrassmannianEquidistribution.covering_tube
#print axioms GrassmannianEquidistribution.FlowCoordinates.Regular
#print axioms GrassmannianEquidistribution.FlowCoordinates.Regular.transition
#print axioms GrassmannianEquidistribution.FlowCoordinates.Regular.transition_deriv
#print axioms GrassmannianEquidistribution.FlowCoordinates.Regular.transition_equiv
#print axioms GrassmannianEquidistribution.FlowCoordinates.Regular.deriv_commutes
#print axioms GrassmannianEquidistribution.flowBox_derivative
#print axioms GrassmannianEquidistribution.analytic_flowBox_inverse
#print axioms GrassmannianEquidistribution.integral_generator_eq_zero
#print axioms GrassmannianEquidistribution.FlowCoordinates.iterate_hitting
#print axioms GrassmannianEquidistribution.FlowCoordinates.centered_return
#print axioms GrassmannianEquidistribution.FlowCoordinates.clock_ok
#print axioms GrassmannianEquidistribution.FlowCoordinates.slice_eq_shift
#print axioms GrassmannianEquidistribution.FlowCoordinates.frequent_marks
#print axioms GrassmannianEquidistribution.FlowCoordinates.return_power
#print axioms GrassmannianEquidistribution.FlowCoordinates.level_crossings
#print axioms GrassmannianEquidistribution.orbit_tube_preimage
#print axioms GrassmannianEquidistribution.Approaches.project
#print axioms GrassmannianEquidistribution.StableBranch.project
#print axioms GrassmannianEquidistribution.lift_stable_branch
#print axioms GrassmannianEquidistribution.FlowCoordinates.Regular.lift
#print axioms GrassmannianEquidistribution.FlowCoordinates.liftReturn
#print axioms GrassmannianEquidistribution.FlowCoordinates.liftSection
#print axioms GrassmannianEquidistribution.FlowCoordinates.liftSection_slice
#print axioms GrassmannianEquidistribution.FlowCoordinates.liftSection_return
#print axioms GrassmannianEquidistribution.BranchCurve.project
#print axioms GrassmannianEquidistribution.lift_branch_curve
#print axioms GrassmannianEquidistribution.TransverseBranches.lift
#print axioms GrassmannianEquidistribution.FlowCoordinates.linearChange
#print axioms GrassmannianEquidistribution.FlowCoordinates.linearChange_slice
#print axioms GrassmannianEquidistribution.FlowCoordinates.linearChange_project
#print axioms GrassmannianEquidistribution.FlowCoordinates.linearChange_poincare
#print axioms GrassmannianEquidistribution.FlowCoordinates.analytic_linearChange
#print axioms GrassmannianEquidistribution.FlowCoordinates.linearChange_deriv
#print axioms GrassmannianEquidistribution.FlowCoordinates.orbit_filter
#print axioms GrassmannianEquidistribution.FlowCoordinates.project_orbit_near
#print axioms GrassmannianEquidistribution.FlowCoordinates.trap
#print axioms GrassmannianEquidistribution.FlowCoordinates.RegularDisk
#print axioms GrassmannianEquidistribution.FlowCoordinates.recenter
#print axioms GrassmannianEquidistribution.FlowCoordinates.project_tendsto
#print axioms GrassmannianEquidistribution.FlowCoordinates.clock_tendsto
#print axioms GrassmannianEquidistribution.FlowCoordinates.project_shift
#print axioms GrassmannianEquidistribution.FlowCoordinates.project_remove
#print axioms GrassmannianEquidistribution.FlowCoordinates.transition
#print axioms GrassmannianEquidistribution.FlowCoordinates.transition_zero
#print axioms GrassmannianEquidistribution.FlowCoordinates.transition_tendsto
#print axioms GrassmannianEquidistribution.FlowCoordinates.transition_left
#print axioms GrassmannianEquidistribution.FlowCoordinates.transition_commutes
#print axioms GrassmannianEquidistribution.FlowCoordinates.poincare_add
#print axioms GrassmannianEquidistribution.FlowCoordinates.return_eq_of_hitting
#print axioms GrassmannianEquidistribution.DiagonalSaddle
#print axioms GrassmannianEquidistribution.trappedStable
#print axioms GrassmannianEquidistribution.trappedStable.mono
#print axioms GrassmannianEquidistribution.trappedStable.mapsTo
#print axioms GrassmannianEquidistribution.DiagonalSaddle.derivEquiv
#print axioms GrassmannianEquidistribution.DiagonalSaddle.differentiableAt
#print axioms GrassmannianEquidistribution.FlowCoordinates.Regular.linearChange
#print axioms GrassmannianEquidistribution.FlowCoordinates.Regular.diagonalize
#print axioms GrassmannianEquidistribution.FlowCoordinates.bounds_near
#print axioms GrassmannianEquidistribution.FlowCoordinates.trapped_of_stableBranch
#print axioms GrassmannianEquidistribution.FlowCoordinates.trapped_of_approaches
#print axioms GrassmannianEquidistribution.FlowCoordinates.tube_of_trapped
#print axioms GrassmannianEquidistribution.FlowCoordinates.escape_of_not_stableGerm
#print axioms GrassmannianEquidistribution.FlowCoordinates.approaches_of_trapped
#print axioms GrassmannianEquidistribution.FlowCoordinates.escape_of_not_stableBranch
#print axioms GrassmannianEquidistribution.transverse_frame
#print axioms GrassmannianEquidistribution.FlowCoordinates
#print axioms GrassmannianEquidistribution.FlowCoordinates.slice
#print axioms GrassmannianEquidistribution.FlowCoordinates.project
#print axioms GrassmannianEquidistribution.FlowCoordinates.clock
#print axioms GrassmannianEquidistribution.FlowCoordinates.center_eq
#print axioms GrassmannianEquidistribution.FlowCoordinates.target_zero
#print axioms GrassmannianEquidistribution.FlowCoordinates.slice_zero
#print axioms GrassmannianEquidistribution.FlowCoordinates.project_center
#print axioms GrassmannianEquidistribution.FlowCoordinates.clock_center
#print axioms GrassmannianEquidistribution.FlowCoordinates.continuousAt_slice
#print axioms GrassmannianEquidistribution.FlowCoordinates.continuousAt_project
#print axioms GrassmannianEquidistribution.FlowCoordinates.continuousAt_clock
#print axioms GrassmannianEquidistribution.FlowCoordinates.project_slice
#print axioms GrassmannianEquidistribution.FlowCoordinates.flow_slice
#print axioms GrassmannianEquidistribution.FlowCoordinates.project_orbit
#print axioms GrassmannianEquidistribution.FlowCoordinates.poincare
#print axioms GrassmannianEquidistribution.FlowCoordinates.returnTime
#print axioms GrassmannianEquidistribution.FlowCoordinates.poincare_zero
#print axioms GrassmannianEquidistribution.FlowCoordinates.returnTime_zero
#print axioms GrassmannianEquidistribution.FlowCoordinates.slice_tendsto
#print axioms GrassmannianEquidistribution.FlowCoordinates.end_tendsto
#print axioms GrassmannianEquidistribution.FlowCoordinates.poincare_tendsto
#print axioms GrassmannianEquidistribution.FlowCoordinates.returnTime_tendsto
#print axioms GrassmannianEquidistribution.FlowCoordinates.poincare_flow
#print axioms GrassmannianEquidistribution.BranchCurve
#print axioms GrassmannianEquidistribution.TransverseBranches
#print axioms GrassmannianEquidistribution.Approaches.backward
#print axioms GrassmannianEquidistribution.TransverseBranches.separated
#print axioms GrassmannianEquidistribution.Elliptic.action_iterate
#print axioms GrassmannianEquidistribution.Elliptic.area_rescaled
#print axioms GrassmannianEquidistribution.compare_iterations
#print axioms GrassmannianEquidistribution.Elliptic.area_det
#print axioms GrassmannianEquidistribution.Elliptic.PreservesAreaAt.det
#print axioms GrassmannianEquidistribution.Elliptic.unit
#print axioms GrassmannianEquidistribution.Elliptic.ray
#print axioms GrassmannianEquidistribution.Elliptic.rotated
#print axioms GrassmannianEquidistribution.Elliptic.norm_unit
#print axioms GrassmannianEquidistribution.Elliptic.norm_ray
#print axioms GrassmannianEquidistribution.Elliptic.unit_conj
#print axioms GrassmannianEquidistribution.Elliptic.periodic_unit
#print axioms GrassmannianEquidistribution.Elliptic.periodic_ray
#print axioms GrassmannianEquidistribution.Elliptic.periodic_rotated
#print axioms GrassmannianEquidistribution.Elliptic.image_ray
#print axioms GrassmannianEquidistribution.Elliptic.smooth_unit
#print axioms GrassmannianEquidistribution.Elliptic.deriv_unit
#print axioms GrassmannianEquidistribution.Elliptic.smooth_ray
#print axioms GrassmannianEquidistribution.Elliptic.deriv_ray
#print axioms GrassmannianEquidistribution.Elliptic.area_velocity
#print axioms GrassmannianEquidistribution.radialScale
#print axioms GrassmannianEquidistribution.radialScale_pos
#print axioms GrassmannianEquidistribution.radialScale_sq
#print axioms GrassmannianEquidistribution.radialScale_zero
#print axioms GrassmannianEquidistribution.eventually_on_shrinking_ball
#print axioms GrassmannianEquidistribution.scaled_tangent_error
#print axioms GrassmannianEquidistribution.tangentStep
#print axioms GrassmannianEquidistribution.tangentStep_comp
#print axioms GrassmannianEquidistribution.tangentStep_fst
#print axioms GrassmannianEquidistribution.tangentStep_iterate
#print axioms GrassmannianEquidistribution.rescaled
#print axioms GrassmannianEquidistribution.rescaled_deriv
#print axioms GrassmannianEquidistribution.rescaled_iterate
#print axioms GrassmannianEquidistribution.Elliptic.twist
#print axioms GrassmannianEquidistribution.Elliptic.twist_zero
#print axioms GrassmannianEquidistribution.Elliptic.smooth_twist
#print axioms GrassmannianEquidistribution.Elliptic.contDiff_twist
#print axioms GrassmannianEquidistribution.Elliptic.smooth_tangent_twist
#print axioms GrassmannianEquidistribution.Elliptic.norm_twist
#print axioms GrassmannianEquidistribution.Elliptic.iterate_twist
#print axioms GrassmannianEquidistribution.Elliptic.rescaled_twist
#print axioms GrassmannianEquidistribution.Elliptic.iterate_tangent_twist
#print axioms GrassmannianEquidistribution.Elliptic.model_lipschitz
#print axioms GrassmannianEquidistribution.Elliptic.twist_estimate
#print axioms GrassmannianEquidistribution.uniform_iteration
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.arc
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.arc_zero
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.smooth_arc
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.tendsto_arc
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.arc_in_sheet
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.arc_branch
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.arc_branch_zero
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.trajectory
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.step
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.bounds
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.normal
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.origin
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.back_origin
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.smooth_normal
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.approaches
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.annihilates
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.coordinates
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.branch_graph
#print axioms GrassmannianEquidistribution.FlowCoordinates.stable_of_trapped_tails
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.change
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.change_center
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.reverse
#print axioms GrassmannianEquidistribution.Saddle.continue_fixedPoint
#print axioms GrassmannianEquidistribution.Saddle.isolated_fixedPoint
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.transverse_arc
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.crossing
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.poincare_eq
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.diagonalize
#print axioms GrassmannianEquidistribution.EmbeddedFlow
#print axioms GrassmannianEquidistribution.EmbeddedFlow.smooth_comp
#print axioms GrassmannianEquidistribution.EmbeddedFlow.continuous_comp
#print axioms GrassmannianEquidistribution.EmbeddedFlow.tendsto_comp
#print axioms GrassmannianEquidistribution.EmbeddedFlow.reverse
#print axioms GrassmannianEquidistribution.EmbeddedFlow.section_of_disk
#print axioms GrassmannianEquidistribution.EmbeddedFlow.section_of_chart
#print axioms GrassmannianEquidistribution.FlowCoordinates.finite_passage
#print axioms GrassmannianEquidistribution.FlowCoordinates.trapped_germ_of_stable
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.flatten
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.unflatten
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.sheetRead
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.sheetBack
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.sheetRead_center
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.smooth_sheetRead
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.smooth_unflatten
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.smooth_sheetBack
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.sheet_encode
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.sheet_decode
#print axioms GrassmannianEquidistribution.Saddle.stable_graph
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.center_tendsto
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.off_orbit
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.homoclinic
#print axioms GrassmannianEquidistribution.Saddle.operator_partial
#print axioms GrassmannianEquidistribution.Saddle.operator_partial_norm
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.sheet_branch
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.local_branch
#print axioms GrassmannianEquidistribution.local_homeomorph_of_germs
#print axioms GrassmannianEquidistribution.Saddle.orbitOperator
#print axioms GrassmannianEquidistribution.Saddle.pointwise_maps
#print axioms GrassmannianEquidistribution.Saddle.operator_smooth
#print axioms GrassmannianEquidistribution.Saddle.operator_pointwise
#print axioms GrassmannianEquidistribution.Saddle.operator_fixed_iff
#print axioms GrassmannianEquidistribution.parameter_inverse
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.returns_zero
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.differentiable
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.eventually_pos
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.persistence
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.locate_zero
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.coords_slice
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.fiber_laws
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.fiber
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.reverse
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.inverse_return
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.flipped
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.flipped_center
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.flipped
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.return_diff
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.flipped_saddle
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.coords
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.locate
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.returns
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.slice_tendsto
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.coords_center
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.coords_tendsto
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.smooth_returns
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.regular_near
#print axioms GrassmannianEquidistribution.Saddle.converges
#print axioms GrassmannianEquidistribution.Saddle.ext_nat
#print axioms GrassmannianEquidistribution.Saddle.norm_le_of_nat
#print axioms GrassmannianEquidistribution.Saddle.withParameter
#print axioms GrassmannianEquidistribution.Saddle.withParameter_apply
#print axioms GrassmannianEquidistribution.Saddle.update
#print axioms GrassmannianEquidistribution.Saddle.update_fst_zero
#print axioms GrassmannianEquidistribution.Saddle.update_fst_succ
#print axioms GrassmannianEquidistribution.Saddle.update_snd
#print axioms GrassmannianEquidistribution.StableBranch.shift
#print axioms GrassmannianEquidistribution.stableBranch_iff_shift
#print axioms GrassmannianEquidistribution.Saddle.stable_sequences
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.tangent_arc
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.detects
#print axioms GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.transport
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.derivative
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.tendsto_derivative
#print axioms GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.hyperbolic
#print axioms GrassmannianEquidistribution.analytic_flow_maps
#print axioms GrassmannianEquidistribution.exists_smooth_motion_of_vector
#print axioms GrassmannianEquidistribution.tangentMap_chartExtend
#print axioms GrassmannianEquidistribution.exists_smooth_tangent_motion
#print axioms GrassmannianEquidistribution.finite_order_neighborhood
#print axioms GrassmannianEquidistribution.dense_analytic_of_finite_order
#print axioms GrassmannianEquidistribution.dense_analytic_metrics
#print axioms GrassmannianEquidistribution.isCoveringMap_of_radial_length
#print axioms GrassmannianEquidistribution.isCoveringMap_exp_of_local
#print axioms GrassmannianEquidistribution.smooth_metricSprayFlow
#print axioms GrassmannianEquidistribution.chartMetric_smooth_family
#print axioms GrassmannianEquidistribution.smooth_metricSpray
#print axioms GrassmannianEquidistribution.lift_edist_le_length
#print axioms GrassmannianEquidistribution.exists_displacement_le_length
#print axioms GrassmannianEquidistribution.continuousAt_christoffel_chartMetric
#print axioms GrassmannianEquidistribution.metricSpray
#print axioms GrassmannianEquidistribution.metricSpray_coordinates
#print axioms GrassmannianEquidistribution.continuous_metricSpray
#print axioms GrassmannianEquidistribution.metricSprayFlow
#print axioms GrassmannianEquidistribution.continuous_metricSprayFlow
#print axioms GrassmannianEquidistribution.continuous_maximalGeodesic
#print axioms GrassmannianEquidistribution.bijective_exp_on_cover
#print axioms GrassmannianEquidistribution.dist_exp_of_injective
#print axioms GrassmannianEquidistribution.isLocalDiffeomorph_exp_of_no_conjugate
#print axioms GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate
#print axioms GrassmannianEquidistribution.dirichletIndex
#print axioms GrassmannianEquidistribution.continuous_dirichletIndex
#print axioms GrassmannianEquidistribution.dirichletIndex_test
#print axioms GrassmannianEquidistribution.dirichletIndex_neg_iff
#print axioms GrassmannianEquidistribution.Microlocal.derivative_along_first_integral
#print axioms GrassmannianEquidistribution.Microlocal.SurfaceFrameAt.geodesic_differentiableAt
#print axioms GrassmannianEquidistribution.Microlocal.jacobi_first_integral_local
#print axioms GrassmannianEquidistribution.Microlocal.contDiff_jacobi_of_pointwise
#print axioms GrassmannianEquidistribution.parallel_tangent_frame
#print axioms GrassmannianEquidistribution.conjugate_segment_iff
#print axioms GrassmannianEquidistribution.hasConjugatePoints_iff_segment
#print axioms GrassmannianEquidistribution.continuous_iteratedFDeriv_slices
#print axioms GrassmannianEquidistribution.continuous_metric_family
#print axioms GrassmannianEquidistribution.continuous_pullback_family
#print axioms GrassmannianEquidistribution.smooth_metric_interpolation
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.analytic_timeMap_zero
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.analytic_action_zero
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.analytic_section
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.change_regular
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.exists_centered_of_order
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.smooth_frame_of_le
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.regular_base
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.frame_equations_of_le
#print axioms GrassmannianEquidistribution.Surface.basedFrame
#print axioms GrassmannianEquidistribution.Surface.turn
#print axioms GrassmannianEquidistribution.Surface.turn_coe
#print axioms GrassmannianEquidistribution.Surface.turn_zero
#print axioms GrassmannianEquidistribution.Surface.turn_pi
#print axioms GrassmannianEquidistribution.Surface.turn_add
#print axioms GrassmannianEquidistribution.Surface.map_turn_haar
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.shift
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.shift_mem
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.turn_in_branch
#print axioms GrassmannianEquidistribution.Surface.continuous_rotate
#print axioms GrassmannianEquidistribution.Surface.continuous_turn
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.smooth_orbit_of_le
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.hasDerivAt_orbit_of_le
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.joint_flow
#print axioms GrassmannianEquidistribution.Surface.turnGraph
#print axioms GrassmannianEquidistribution.Surface.angleCharacter
#print axioms GrassmannianEquidistribution.Surface.angleCharacter_apply
#print axioms GrassmannianEquidistribution.Surface.angleCharacter_zero
#print axioms GrassmannianEquidistribution.Surface.exists_turn
#print axioms GrassmannianEquidistribution.Surface.angleCharacter_bound
#print axioms GrassmannianEquidistribution.Surface.angleCharacter_turn
#print axioms GrassmannianEquidistribution.Surface.angleCharacter_from_turn
#print axioms GrassmannianEquidistribution.Surface.measurable_angleCharacter
#print axioms GrassmannianEquidistribution.analytic_symmetric_pullback
#print axioms GrassmannianEquidistribution.symmetric_pullback_surjective
#print axioms GrassmannianEquidistribution.UnitTangent.absoluteSine
#print axioms GrassmannianEquidistribution.UnitTangent.absoluteSine_bounds
#print axioms GrassmannianEquidistribution.UnitTangent.absoluteSine_frame
#print axioms GrassmannianEquidistribution.UnitTangent.measurable_absoluteSine
#print axioms GrassmannianEquidistribution.UnitTangent.framedDirection_injective
#print axioms GrassmannianEquidistribution.UnitTangent.framedDirection_range
#print axioms GrassmannianEquidistribution.UnitTangent.framedDirection_add_pi
#print axioms GrassmannianEquidistribution.UnitTangent.exists_angleMeasure
#print axioms GrassmannianEquidistribution.UnitTangent.angleMeasure_antipodal
#print axioms GrassmannianEquidistribution.UnitTangent.directionMap_angular
#print axioms GrassmannianEquidistribution.UnitTangent.framedDirection
#print axioms GrassmannianEquidistribution.UnitTangent.continuous_framedDirection
#print axioms GrassmannianEquidistribution.UnitTangent.continuous_framedDirection_at
#print axioms GrassmannianEquidistribution.UnitTangent.framedLaw
#print axioms GrassmannianEquidistribution.UnitTangent.continuous_framedLaw
#print axioms GrassmannianEquidistribution.UnitTangent.framedLaw_eq
#print axioms GrassmannianEquidistribution.UnitTangent.frameAtPoint
#print axioms GrassmannianEquidistribution.UnitTangent.angularLaw
#print axioms GrassmannianEquidistribution.UnitTangent.angularLaw_eq
#print axioms GrassmannianEquidistribution.UnitTangent.continuous_angularLaw
#print axioms GrassmannianEquidistribution.UnitTangent.integral_framedLaw
#print axioms GrassmannianEquidistribution.UnitTangent.support_framedLaw
#print axioms GrassmannianEquidistribution.UnitTangent.map_framedLaw_reverse
#print axioms GrassmannianEquidistribution.UnitTangent.angularLaw_support
#print axioms GrassmannianEquidistribution.UnitTangent.angularLaw_reverse
#print axioms GrassmannianEquidistribution.UnitTangent.angularLaw_projection
#print axioms GrassmannianEquidistribution.UnitTangent.connected_fiber
#print axioms GrassmannianEquidistribution.UnitTangent.connectedSpace
#print axioms GrassmannianEquidistribution.UnitTangent.Lines
#print axioms GrassmannianEquidistribution.UnitTangent.velocity_ne_zero
#print axioms GrassmannianEquidistribution.UnitTangent.line
#print axioms GrassmannianEquidistribution.UnitTangent.line_surjective
#print axioms GrassmannianEquidistribution.UnitTangent.line_reversal
#print axioms GrassmannianEquidistribution.UnitTangent.line_eq_iff
#print axioms GrassmannianEquidistribution.UnitTangent.directionMap
#print axioms GrassmannianEquidistribution.UnitTangent.directionMap_reverse
#print axioms GrassmannianEquidistribution.UnitTangent.directionMap_surjective
#print axioms GrassmannianEquidistribution.UnitTangent.directionMap_inj_fiber
#print axioms GrassmannianEquidistribution.UnitTangent.directionMap_flow
#print axioms GrassmannianEquidistribution.UnitTangent.footpoint
#print axioms GrassmannianEquidistribution.UnitTangent.reversal
#print axioms GrassmannianEquidistribution.UnitTangent.reversal_involutive
#print axioms GrassmannianEquidistribution.UnitTangent.maximalGeodesic_neg
#print axioms GrassmannianEquidistribution.UnitTangent.flow_reversal
#print axioms GrassmannianEquidistribution.UnitTangent.exists_flow_ne
#print axioms GrassmannianEquidistribution.tangent_local_inverse
#print axioms GrassmannianEquidistribution.analytic_evaluation
#print axioms GrassmannianEquidistribution.dense_analytic_sections
#print axioms GrassmannianEquidistribution.eventually_contMDiffAt_of_analytic
#print axioms GrassmannianEquidistribution.smooth_coefficients
#print axioms GrassmannianEquidistribution.ScalarDistribution.smooth_chart_ratio
#print axioms GrassmannianEquidistribution.ScalarDistribution.ratio_coordinateDensity
#print axioms GrassmannianEquidistribution.ScalarDistribution.realize_coordinateDensity
#print axioms GrassmannianEquidistribution.ScalarDistribution.realize_density
#print axioms GrassmannianEquidistribution.ScalarDistribution.DensityRatio
#print axioms GrassmannianEquidistribution.ScalarDistribution.DensityRatio.real
#print axioms GrassmannianEquidistribution.ScalarDistribution.eq_of_smooth_integrals
#print axioms GrassmannianEquidistribution.ScalarDistribution.exists_density_local
#print axioms GrassmannianEquidistribution.ScalarDistribution.exists_density
#print axioms GrassmannianEquidistribution.ScalarDistribution.bounded_chart_integrable
#print axioms GrassmannianEquidistribution.ScalarDistribution.locallyIntegrableSection_of_bound
#print axioms GrassmannianEquidistribution.ScalarDistribution.bounded_coordinateDensity
#print axioms GrassmannianEquidistribution.ScalarDistribution.regular
#print axioms GrassmannianEquidistribution.ScalarDistribution.regular_apply
#print axioms GrassmannianEquidistribution.ScalarDistribution.regular_coordinateDensity
#print axioms GrassmannianEquidistribution.ScalarDistribution.read_regular
#print axioms GrassmannianEquidistribution.ScalarDistribution.inChart_regular
#print axioms GrassmannianEquidistribution.ScalarDistribution.integral_coordinateDensity_of_locallyIntegrable
#print axioms GrassmannianEquidistribution.ScalarDistribution.exists_weak_limit
#print axioms GrassmannianEquidistribution.ScalarDistribution.weak_limit_inChart
#print axioms GrassmannianEquidistribution.ScalarDistribution.weak_limit_complex
#print axioms GrassmannianEquidistribution.smooth_interpolation
#print axioms GrassmannianEquidistribution.ScalarDistribution.analyticValue
#print axioms GrassmannianEquidistribution.ScalarDistribution.value_eq
#print axioms GrassmannianEquidistribution.ScalarDistribution.contMDiffAt_analyticValue
#print axioms GrassmannianEquidistribution.ScalarDistribution.constant_patch
#print axioms GrassmannianEquidistribution.ScalarDistribution.analyticWaveFrontSet_sub_constant
#print axioms GrassmannianEquidistribution.continuous_material_derivative
#print axioms GrassmannianEquidistribution.hasDerivAt_along_orbit
#print axioms GrassmannianEquidistribution.eventually_small_transport_derivative
#print axioms GrassmannianEquidistribution.continuous_flow_parameters
#print axioms GrassmannianEquidistribution.Planar.det_eq_one_of_alternating
#print axioms GrassmannianEquidistribution.Planar.det_conjugate
#print axioms GrassmannianEquidistribution.Planar.displacement_det
#print axioms GrassmannianEquidistribution.Planar.hyperbolic_of_displacement
#print axioms GrassmannianEquidistribution.Planar.real_saddle_pair
#print axioms GrassmannianEquidistribution.Planar.eigenbasis
#print axioms GrassmannianEquidistribution.Planar.diagonalize
#print axioms GrassmannianEquidistribution.Planar.hyperbolic_near
#print axioms GrassmannianEquidistribution.Planar.Multiplier
#print axioms GrassmannianEquidistribution.Planar.charpoly
#print axioms GrassmannianEquidistribution.Planar.real_iff
#print axioms GrassmannianEquidistribution.Planar.multiplier_iff
#print axioms GrassmannianEquidistribution.Planar.multiplier_ofReal
#print axioms GrassmannianEquidistribution.Planar.exists_multiplier
#print axioms GrassmannianEquidistribution.Planar.Multiplier.pow
#print axioms GrassmannianEquidistribution.Planar.Multiplier.conj
#print axioms GrassmannianEquidistribution.Planar.multiplier_conjugate
#print axioms GrassmannianEquidistribution.Planar.Multiplier.product
#print axioms GrassmannianEquidistribution.Planar.Multiplier.real_of_norm_ne
#print axioms GrassmannianEquidistribution.fiberKernel
#print axioms GrassmannianEquidistribution.fiberKernel_markov
#print axioms GrassmannianEquidistribution.fiberKernel_comp
#print axioms GrassmannianEquidistribution.ae_fiberKernel
#print axioms GrassmannianEquidistribution.fiberKernel_concentrated
#print axioms GrassmannianEquidistribution.fiberKernel_map
#print axioms GrassmannianEquidistribution.bind_fiberKernel
#print axioms GrassmannianEquidistribution.integral_fiberKernel
#print axioms GrassmannianEquidistribution.measurable_conditional_law
#print axioms GrassmannianEquidistribution.mixture
#print axioms GrassmannianEquidistribution.integral_mixture
#print axioms GrassmannianEquidistribution.map_mixture
#print axioms GrassmannianEquidistribution.mixture_projection
#print axioms GrassmannianEquidistribution.mixture_invariant
#print axioms GrassmannianEquidistribution.mixture_open_pos
#print axioms GrassmannianEquidistribution.continuous_mixture
#print axioms GrassmannianEquidistribution.tendsto_integral_parametric
#print axioms GrassmannianEquidistribution.tendsto_finiteMeasure_map
#print axioms GrassmannianEquidistribution.continuous_probability_map_compact
#print axioms GrassmannianEquidistribution.TwoSheeted
#print axioms GrassmannianEquidistribution.TwoSheeted.proj_deck
#print axioms GrassmannianEquidistribution.TwoSheeted.conditional
#print axioms GrassmannianEquidistribution.TwoSheeted.conditional_proj
#print axioms GrassmannianEquidistribution.TwoSheeted.lift
#print axioms GrassmannianEquidistribution.TwoSheeted.integral_lift
#print axioms GrassmannianEquidistribution.TwoSheeted.map_lift
#print axioms GrassmannianEquidistribution.TwoSheeted.deck_lift
#print axioms GrassmannianEquidistribution.TwoSheeted.lift_map
#print axioms GrassmannianEquidistribution.TwoSheeted.lift_unique
#print axioms GrassmannianEquidistribution.TwoSheeted.lift_natural
#print axioms GrassmannianEquidistribution.map_probability_comp
#print axioms GrassmannianEquidistribution.integral_map_probability
#print axioms GrassmannianEquidistribution.weightedProbability
#print axioms GrassmannianEquidistribution.weightedProbability_apply
#print axioms GrassmannianEquidistribution.map_weightedProbability
#print axioms GrassmannianEquidistribution.integral_weightedProbability
#print axioms GrassmannianEquidistribution.midpointProbability
#print axioms GrassmannianEquidistribution.midpointProbability_comm
#print axioms GrassmannianEquidistribution.midpointProbability_self
#print axioms GrassmannianEquidistribution.map_midpointProbability
#print axioms GrassmannianEquidistribution.integral_midpointProbability
#print axioms GrassmannianEquidistribution.SmoothMetric.transverse
#print axioms GrassmannianEquidistribution.SmoothMetric.HasTransverseHomoclinic
#print axioms GrassmannianEquidistribution.SmoothMetric.multiplier_power
#print axioms GrassmannianEquidistribution.SmoothMetric.SimpleReturns
#print axioms GrassmannianEquidistribution.SmoothMetric.Nonresonant
#print axioms GrassmannianEquidistribution.SmoothMetric.TransverseIntersections
#print axioms GrassmannianEquidistribution.SmoothMetric.KupkaSmale
#print axioms GrassmannianEquidistribution.SmoothMetric.ReturnChart
#print axioms GrassmannianEquidistribution.SmoothMetric.HasMultiplier
#print axioms GrassmannianEquidistribution.SmoothMetric.HyperbolicReturn
#print axioms GrassmannianEquidistribution.SmoothMetric.NondegenerateReturn
#print axioms GrassmannianEquidistribution.SmoothMetric.IrrationalElliptic
#print axioms GrassmannianEquidistribution.SmoothMetric.hasMultiplier_iff
#print axioms GrassmannianEquidistribution.SmoothMetric.SaddleReturn
#print axioms GrassmannianEquidistribution.SmoothMetric.SaddleReturn.linear_change
#print axioms GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn
#print axioms GrassmannianEquidistribution.SmoothMetric.TwistJet
#print axioms GrassmannianEquidistribution.SmoothMetric.GenericJets
#print axioms GrassmannianEquidistribution.Surface.exists_direction_bump
#print axioms GrassmannianEquidistribution.Surface.TestNull
#print axioms GrassmannianEquidistribution.Surface.IsDistribution
#print axioms GrassmannianEquidistribution.Surface.IsRealDistribution
#print axioms GrassmannianEquidistribution.Surface.IsDistribution.const_mul
#print axioms GrassmannianEquidistribution.Surface.IsDistribution.sub
#print axioms GrassmannianEquidistribution.Surface.pairing
#print axioms GrassmannianEquidistribution.Surface.pairing_real
#print axioms GrassmannianEquidistribution.Surface.pairing_distribution
#print axioms GrassmannianEquidistribution.SmoothMetric.modeDensity
#print axioms GrassmannianEquidistribution.SmoothMetric.modeDensity_bound
#print axioms GrassmannianEquidistribution.SmoothMetric.measurable_modeDensity
#print axioms GrassmannianEquidistribution.SmoothMetric.modeDensity_turn
#print axioms GrassmannianEquidistribution.Surface.dualMode
#print axioms GrassmannianEquidistribution.Surface.dualMode_conj
#print axioms GrassmannianEquidistribution.Surface.dualMode_turn
#print axioms GrassmannianEquidistribution.Surface.dualMode_dualMode
#print axioms GrassmannianEquidistribution.Surface.dualMode_turn_pi
#print axioms GrassmannianEquidistribution.Surface.dualMode_zero
#print axioms GrassmannianEquidistribution.Surface.SmoothAtDirection
#print axioms GrassmannianEquidistribution.Surface.SmoothTest
#print axioms GrassmannianEquidistribution.Surface.SmoothAtDirection.of_chart
#print axioms GrassmannianEquidistribution.Surface.SmoothAtDirection.continuousAt
#print axioms GrassmannianEquidistribution.Surface.SmoothTest.continuous
#print axioms GrassmannianEquidistribution.Surface.smoothTest_const
#print axioms GrassmannianEquidistribution.Surface.SmoothTest.add
#print axioms GrassmannianEquidistribution.Surface.SmoothTest.mul
#print axioms GrassmannianEquidistribution.Surface.SmoothTest.conj
#print axioms GrassmannianEquidistribution.Surface.SmoothAtDirection.congr
#print axioms GrassmannianEquidistribution.Surface.SmoothTest.rotate
#print axioms GrassmannianEquidistribution.Surface.HasMode
#print axioms GrassmannianEquidistribution.Surface.IsSzego
#print axioms GrassmannianEquidistribution.Surface.verticalDerivative
#print axioms GrassmannianEquidistribution.Surface.flowDerivative
#print axioms GrassmannianEquidistribution.Surface.horizontalDerivative
#print axioms GrassmannianEquidistribution.Surface.WeakFirstIntegral
#print axioms GrassmannianEquidistribution.Surface.functionPairing
#print axioms GrassmannianEquidistribution.Surface.RepresentsOn
#print axioms GrassmannianEquidistribution.Surface.singularSupport
#print axioms GrassmannianEquidistribution.SmoothMetric.IsAnalytic
#print axioms GrassmannianEquidistribution.SmoothMetric.IsAnalytic.bundle
#print axioms GrassmannianEquidistribution.SmoothMetric.IsAnalytic.lift
#print axioms GrassmannianEquidistribution.ChangeAtlas.isometry
#print axioms GrassmannianEquidistribution.ChangeAtlas.directions
#print axioms GrassmannianEquidistribution.ChangeAtlas.bijective
#print axioms GrassmannianEquidistribution.ChangeAtlas.reverse
#print axioms GrassmannianEquidistribution.ChangeAtlas.flow
#print axioms GrassmannianEquidistribution.SmoothMetric.IsClosedGeodesic
#print axioms GrassmannianEquidistribution.SmoothMetric.IsClosedGeodesic.lift
#print axioms GrassmannianEquidistribution.SmoothMetric.traversal
#print axioms GrassmannianEquidistribution.SmoothMetric.traversal_eq
#print axioms GrassmannianEquidistribution.SmoothMetric.represents
#print axioms GrassmannianEquidistribution.SmoothMetric.loopLength
#print axioms GrassmannianEquidistribution.SmoothMetric.periodic_geodesic
#print axioms GrassmannianEquidistribution.SmoothMetric.unit_iff
#print axioms GrassmannianEquidistribution.SmoothMetric.unit_inner
#print axioms GrassmannianEquidistribution.SmoothMetric.unit_ne_zero
#print axioms GrassmannianEquidistribution.SmoothMetric.geodesic
#print axioms GrassmannianEquidistribution.SmoothMetric.geodesic_unit
#print axioms GrassmannianEquidistribution.SmoothMetric.geodesic_smul
#print axioms GrassmannianEquidistribution.SmoothMetric.periodic_iff_return
#print axioms GrassmannianEquidistribution.SmoothMetric.normalIndex
#print axioms GrassmannianEquidistribution.SmoothMetric.negativeIndex
#print axioms GrassmannianEquidistribution.SmoothMetric.conjugateDirection
#print axioms GrassmannianEquidistribution.SmoothMetric.noConjugatePoints_iff
#print axioms GrassmannianEquidistribution.SmoothMetric.negativeIndex_iff
#print axioms GrassmannianEquidistribution.OrientationLift.projection
#print axioms GrassmannianEquidistribution.OrientationLift.deck
#print axioms GrassmannianEquidistribution.OrientationLift.quotient
#print axioms GrassmannianEquidistribution.OrientationLift.twoSheeted
#print axioms GrassmannianEquidistribution.OrientationLift.connected
#print axioms GrassmannianEquidistribution.OrientationLift.secondCountable
#print axioms GrassmannianEquidistribution.OrientationLift.measurable
#print axioms GrassmannianEquidistribution.OrientationLift.borelSpace
#print axioms GrassmannianEquidistribution.OrientationLift.canonical
#print axioms GrassmannianEquidistribution.OrientationLift.invertible
#print axioms GrassmannianEquidistribution.OrientationLift.metric
#print axioms GrassmannianEquidistribution.OrientationLift.projection_isometry
#print axioms GrassmannianEquidistribution.OrientationLift.deck_isometry
#print axioms GrassmannianEquidistribution.OrientationLift.sphereProjection
#print axioms GrassmannianEquidistribution.OrientationLift.sphereDeck
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_metric_pairing
#print axioms GrassmannianEquidistribution.SmoothMetric.fiber_square_smul
#print axioms GrassmannianEquidistribution.SmoothMetric.normalizeVector
#print axioms GrassmannianEquidistribution.SmoothMetric.normalizeVector_unit
#print axioms GrassmannianEquidistribution.SmoothMetric.continuousAt_normalizeVector
#print axioms GrassmannianEquidistribution.SmoothMetric.radialMap
#print axioms GrassmannianEquidistribution.SmoothMetric.radialMap_inverse
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_radialMap
#print axioms GrassmannianEquidistribution.SmoothMetric.radial
#print axioms GrassmannianEquidistribution.SmoothMetric.radial_base
#print axioms GrassmannianEquidistribution.SmoothMetric.radial_reverse
#print axioms GrassmannianEquidistribution.SmoothMetric.radial_self
#print axioms GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families
#print axioms GrassmannianEquidistribution.SmoothMetric
#print axioms GrassmannianEquidistribution.SmoothMetric.Sphere
#print axioms GrassmannianEquidistribution.SmoothMetric.base
#print axioms GrassmannianEquidistribution.SmoothMetric.reverse
#print axioms GrassmannianEquidistribution.SmoothMetric.reverse_involutive
#print axioms GrassmannianEquidistribution.SmoothMetric.base_reverse
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_metric
#print axioms GrassmannianEquidistribution.SmoothMetric.Grassmannian
#print axioms GrassmannianEquidistribution.SmoothMetric.line
#print axioms GrassmannianEquidistribution.SmoothMetric.line_surjective
#print axioms GrassmannianEquidistribution.SmoothMetric.line_eq_iff
#print axioms GrassmannianEquidistribution.SmoothMetric.line_reverse
#print axioms GrassmannianEquidistribution.SmoothMetric.sphere_compact
#print axioms GrassmannianEquidistribution.SmoothMetric.lines_compact
#print axioms GrassmannianEquidistribution.SmoothMetric.flow
#print axioms GrassmannianEquidistribution.SmoothMetric.flow_reverse
#print axioms GrassmannianEquidistribution.SmoothMetric.exists_flow_ne
#print axioms GrassmannianEquidistribution.SmoothMetric.noConjugatePoints
#print axioms GrassmannianEquidistribution.smoothMetric_completelyMetrizable
#print axioms GrassmannianEquidistribution.smoothMetric_baire
#print axioms GrassmannianEquidistribution.SmoothMetric.sphereMeasurable
#print axioms GrassmannianEquidistribution.SmoothMetric.sphereBorel
#print axioms GrassmannianEquidistribution.SmoothMetric.linesMeasurable
#print axioms GrassmannianEquidistribution.SmoothMetric.linesBorel
#print axioms GrassmannianEquidistribution.SmoothMetric.sphereSecondCountable
#print axioms GrassmannianEquidistribution.SmoothMetric.sphereMetrizable
#print axioms GrassmannianEquidistribution.SmoothMetric.area
#print axioms GrassmannianEquidistribution.SmoothMetric.area_open_pos
#print axioms GrassmannianEquidistribution.SmoothMetric.area_ne_zero
#print axioms GrassmannianEquidistribution.SmoothMetric.areaProbability
#print axioms GrassmannianEquidistribution.SmoothMetric.integral_areaProbability
#print axioms GrassmannianEquidistribution.SmoothMetric.areaProbability_open_pos
#print axioms GrassmannianEquidistribution.ChangeAtlas.map_areaProbability
#print axioms GrassmannianEquidistribution.ChangeAtlas.map_injective
#print axioms GrassmannianEquidistribution.ChangeAtlas.map_admissible
#print axioms GrassmannianEquidistribution.ChangeAtlas.map_liouville
#print axioms GrassmannianEquidistribution.ChangeAtlas.rigidity
#print axioms GrassmannianEquidistribution.cumulative
#print axioms GrassmannianEquidistribution.map_cumulative
#print axioms GrassmannianEquidistribution.cumulative_invariant
#print axioms GrassmannianEquidistribution.integral_cumulative
#print axioms GrassmannianEquidistribution.lengthEquidistributed_iff
#print axioms GrassmannianEquidistribution.SmoothMetric.angular
#print axioms GrassmannianEquidistribution.SmoothMetric.liouville
#print axioms GrassmannianEquidistribution.SmoothMetric.grassmannianProbability
#print axioms GrassmannianEquidistribution.SmoothMetric.admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.liouville_base
#print axioms GrassmannianEquidistribution.SmoothMetric.liouville_reverse
#print axioms GrassmannianEquidistribution.SmoothMetric.liouville_open_pos
#print axioms GrassmannianEquidistribution.SmoothMetric.grassmannian_open_pos
#print axioms GrassmannianEquidistribution.SmoothMetric.integral_liouville
#print axioms GrassmannianEquidistribution.orbitProbability
#print axioms GrassmannianEquidistribution.symmetrizedOrbit
#print axioms GrassmannianEquidistribution.integral_orbitProbability
#print axioms GrassmannianEquidistribution.flow_map_orbitProbability
#print axioms GrassmannianEquidistribution.symmetrizedOrbit_map
#print axioms GrassmannianEquidistribution.symmetrizedOrbit_reversal
#print axioms GrassmannianEquidistribution.symmetrizedOrbit_flow
#print axioms GrassmannianEquidistribution.integral_symmetrizedOrbit
#print axioms GrassmannianEquidistribution.period_mul_integral_projection
#print axioms GrassmannianEquidistribution.ProjectedEquidistributed
#print axioms GrassmannianEquidistribution.projectedEquidistributed_iff
#print axioms GrassmannianEquidistribution.SmoothMetric.referenceOrbit
#print axioms GrassmannianEquidistribution.probability_map_inverse
#print axioms GrassmannianEquidistribution.IsAdmissible.push
#print axioms GrassmannianEquidistribution.SmoothMetric.unnormalizedLiouville
#print axioms GrassmannianEquidistribution.SmoothMetric.mass_eq_area_of_projection
#print axioms GrassmannianEquidistribution.AdaptedAxes
#print axioms GrassmannianEquidistribution.DiagonalSaddle.adapted
#print axioms GrassmannianEquidistribution.StableGraph
#print axioms GrassmannianEquidistribution.External.AbbondandoloMajer
#print axioms GrassmannianEquidistribution.stableGraph_of_saddle
#print axioms GrassmannianEquidistribution.External.BLPSmoothProjection
#print axioms GrassmannianEquidistribution.External.BLPExpansion
#print axioms GrassmannianEquidistribution.External.BLPSzego
#print axioms GrassmannianEquidistribution.External.BLPSingularSupport
#print axioms GrassmannianEquidistribution.External.Contreras
#print axioms GrassmannianEquidistribution.External.ContrerasOliveira
#print axioms GrassmannianEquidistribution.External.LiStaffa
#print axioms GrassmannianEquidistribution.generic_base_of_liStaffa
#print axioms GrassmannianEquidistribution.External.liouvilleIntegral
#print axioms GrassmannianEquidistribution.External.Liouville
#print axioms GrassmannianEquidistribution.SmoothMetric.integral_liouville_normalized
#print axioms GrassmannianEquidistribution.SmoothMetric.liouville_admissible_oriented
#print axioms GrassmannianEquidistribution.External.segmentIndex
#print axioms GrassmannianEquidistribution.External.MorseIndex
#print axioms GrassmannianEquidistribution.External.StrohmaierWitten
#print axioms GrassmannianEquidistribution.External.SymplecticReturn
#print axioms GrassmannianEquidistribution.SmoothMetric.exists_area_return
#print axioms GrassmannianEquidistribution.SmoothMetric.det_return
#print axioms GrassmannianEquidistribution.External.WhitneyEmbedding
#print axioms GrassmannianEquidistribution.External.WhitneyApproximation
#print axioms GrassmannianEquidistribution.analytic_metric_density
#print axioms GrassmannianEquidistribution.isOpenMap_of_two_directions
#print axioms GrassmannianEquidistribution.dense_periodic_of_dense_lines
#print axioms GrassmannianEquidistribution.closing_of_dense_periodic_metrics
#print axioms GrassmannianEquidistribution.corollary12_of_main
#print axioms GrassmannianEquidistribution.surface_closing_reduction
#print axioms GrassmannianEquidistribution.SmoothMetric.geodesic_pullback
#print axioms GrassmannianEquidistribution.SmoothMetric.return_pullback
#print axioms GrassmannianEquidistribution.SmoothMetric.close_at_fixed_metric
#print axioms GrassmannianEquidistribution.SmoothMetric.exists_normalization
#print axioms GrassmannianEquidistribution.SmoothMetric.dense_periodic_rescale
#print axioms GrassmannianEquidistribution.ProjectedEquidistributed.dense
#print axioms GrassmannianEquidistribution.ProjectedEquidistributed.dense_of_surjective
#print axioms GrassmannianEquidistribution.projectedEquidistributed_of_individual
#print axioms GrassmannianEquidistribution.main_of_base_rigidity_individual
#print axioms GrassmannianEquidistribution.surface_main_reduction
#print axioms GrassmannianEquidistribution.arclength_conclusion
#print axioms GrassmannianEquidistribution.periodic_directions_of_grassmannian
#print axioms GrassmannianEquidistribution.projectedEquidistributed_of_unique_admissible
#print axioms GrassmannianEquidistribution.uniqueness_isGδ
#print axioms GrassmannianEquidistribution.rigidity_of_dense_uniqueness
#print axioms GrassmannianEquidistribution.theorem13
#print axioms GrassmannianEquidistribution.uniqueness_metrics_isGδ
#print axioms GrassmannianEquidistribution.liouville_mem_of_dense_uniqueness
#print axioms GrassmannianEquidistribution.theorem13_of_density
#print axioms GrassmannianEquidistribution.invariant_of_mapClusterPt
#print axioms GrassmannianEquidistribution.admissible_of_mapClusterPt
#print axioms GrassmannianEquidistribution.tendsto_of_unique_admissible
#print axioms GrassmannianEquidistribution.cumulative_tendsto_of_unique_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.trace_ne_univ
#print axioms GrassmannianEquidistribution.SmoothMetric.base_orbit_zero
#print axioms GrassmannianEquidistribution.SmoothMetric.distinct_subsequence
#print axioms GrassmannianEquidistribution.theorem14_of_selection
#print axioms GrassmannianEquidistribution.injective_subsequence_of_escape
#print axioms GrassmannianEquidistribution.residual_individual_of_selection
#print axioms GrassmannianEquidistribution.SmoothMetric.flow_is_velocity
#print axioms GrassmannianEquidistribution.SmoothMetric.trajectory_isClosedGeodesic
#print axioms GrassmannianEquidistribution.SmoothMetric.lift_trajectory
#print axioms GrassmannianEquidistribution.SmoothMetric.exists_trajectory_of_closed
#print axioms GrassmannianEquidistribution.SmoothMetric.exists_admissible_of_area_projection
#print axioms GrassmannianEquidistribution.SmoothMetric.areaProbability_ae
#print axioms GrassmannianEquidistribution.SmoothMetric.sphereStandardBorel
#print axioms GrassmannianEquidistribution.SmoothMetric.disintegrate_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.integral_disintegrate_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.conditional_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.support_flow_iff
#print axioms GrassmannianEquidistribution.SmoothMetric.angular_frame_on_reference
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_integral_area
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_area
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_areaProbability
#print axioms GrassmannianEquidistribution.SmoothMetric.orientation_of_orientable
#print axioms GrassmannianEquidistribution.SmoothMetric.liouville_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_angular_of_fields
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_angular_reference
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_liouville_reference
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_unit_field
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_orthogonalization
#print axioms GrassmannianEquidistribution.weak_limits_invariant
#print axioms GrassmannianEquidistribution.admissible_closed_graph
#print axioms GrassmannianEquidistribution.isCompact_admissible
#print axioms GrassmannianEquidistribution.admissible_of_weak_limit
#print axioms GrassmannianEquidistribution.SmoothMetric.radialFlow
#print axioms GrassmannianEquidistribution.SmoothMetric.radialFlow_apply
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_spray_from_reference
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_radialFlow
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_radial_time
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_geodesic_from_reference
#print axioms GrassmannianEquidistribution.SmoothMetric.referenceAdmissible
#print axioms GrassmannianEquidistribution.SmoothMetric.radial_probability_inverse
#print axioms GrassmannianEquidistribution.SmoothMetric.admissible_to_reference
#print axioms GrassmannianEquidistribution.SmoothMetric.reference_to_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.referenceAdmissible_eq_image
#print axioms GrassmannianEquidistribution.SmoothMetric.uniqueness_radial_iff
#print axioms GrassmannianEquidistribution.SmoothMetric.reference_closed_graph
#print axioms GrassmannianEquidistribution.SmoothMetric.compact_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.compact_referenceAdmissible
#print axioms GrassmannianEquidistribution.SmoothMetric.reference_weak_limit
#print axioms GrassmannianEquidistribution.SmoothMetric.weak_limit_varying_metric
#print axioms GrassmannianEquidistribution.SmoothMetric.multiplier_product
#print axioms GrassmannianEquidistribution.SmoothMetric.nondegenerate_of_simple
#print axioms GrassmannianEquidistribution.SmoothMetric.nonresonant_of_simple
#print axioms GrassmannianEquidistribution.SmoothMetric.return_dichotomy
#print axioms GrassmannianEquidistribution.SmoothMetric.lemma212
#print axioms GrassmannianEquidistribution.OrientationLift.transverse_lift
#print axioms GrassmannianEquidistribution.SmoothMetric.hyperbolic_iterate_iff
#print axioms GrassmannianEquidistribution.OrientationLift.local_sphereProjection
#print axioms GrassmannianEquidistribution.OrientationLift.sphereProjection_val
#print axioms GrassmannianEquidistribution.OrientationLift.tangent_projection
#print axioms GrassmannianEquidistribution.OrientationLift.ambient_inverse
#print axioms GrassmannianEquidistribution.OrientationLift.projected_trajectory
#print axioms GrassmannianEquidistribution.OrientationLift.deck_orbit_compact
#print axioms GrassmannianEquidistribution.OrientationLift.preimage_orbit
#print axioms GrassmannianEquidistribution.OrientationLift.periods_down
#print axioms GrassmannianEquidistribution.OrientationLift.period_alternative
#print axioms GrassmannianEquidistribution.OrientationLift.double_period
#print axioms GrassmannianEquidistribution.OrientationLift.period_deck
#print axioms GrassmannianEquidistribution.OrientationLift.prime_period
#print axioms GrassmannianEquidistribution.OrientationLift.lemma213
#print axioms GrassmannianEquidistribution.OrientationLift.hyperbolic_lift
#print axioms GrassmannianEquidistribution.OrientationLift.lifted_return
#print axioms GrassmannianEquidistribution.OrientationLift.multiplier_iff
#print axioms GrassmannianEquidistribution.OrientationLift.hyperbolic_iff
#print axioms GrassmannianEquidistribution.OrientationLift.map_area
#print axioms GrassmannianEquidistribution.OrientationLift.area_mass
#print axioms GrassmannianEquidistribution.OrientationLift.deck_area
#print axioms GrassmannianEquidistribution.OrientationLift.map_areaProbability
#print axioms GrassmannianEquidistribution.OrientationLift.area_lift
#print axioms GrassmannianEquidistribution.OrientationLift.sphereProjection_deck
#print axioms GrassmannianEquidistribution.OrientationLift.sphereTwoSheeted
#print axioms GrassmannianEquidistribution.OrientationLift.sphereProjection_reverse
#print axioms GrassmannianEquidistribution.OrientationLift.sphereDeck_reverse
#print axioms GrassmannianEquidistribution.OrientationLift.sphereProjection_flow
#print axioms GrassmannianEquidistribution.OrientationLift.sphereDeck_flow
#print axioms GrassmannianEquidistribution.OrientationLift.normalIndex
#print axioms GrassmannianEquidistribution.OrientationLift.negativeIndex
#print axioms GrassmannianEquidistribution.OrientationLift.conjugateDirection
#print axioms GrassmannianEquidistribution.OrientationLift.map_angular
#print axioms GrassmannianEquidistribution.OrientationLift.lift_integral
#print axioms GrassmannianEquidistribution.OrientationLift.lift_admissible
#print axioms GrassmannianEquidistribution.OrientationLift.map_admissible
#print axioms GrassmannianEquidistribution.OrientationLift.map_liouville
#print axioms GrassmannianEquidistribution.OrientationLift.uniqueness_descends
#print axioms GrassmannianEquidistribution.SmoothMetric.normalIndex_flow
#print axioms GrassmannianEquidistribution.SmoothMetric.normalIndex_reverse
#print axioms GrassmannianEquidistribution.SmoothMetric.negativeIndex_flow
#print axioms GrassmannianEquidistribution.SmoothMetric.negativeIndex_reverse
#print axioms GrassmannianEquidistribution.normal_segment_index
#print axioms GrassmannianEquidistribution.negative_segment_index_iff
#print axioms GrassmannianEquidistribution.normal_curvature_matrix
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_normalIndex_C2
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_normalIndex
#print axioms GrassmannianEquidistribution.SmoothMetric.normalIndex_persists
#print axioms GrassmannianEquidistribution.SmoothMetric.isOpen_negativeIndex_joint
#print axioms GrassmannianEquidistribution.SmoothMetric.isOpen_negativeIndex
#print axioms GrassmannianEquidistribution.SmoothMetric.isOpen_exists_negativeIndex
#print axioms GrassmannianEquidistribution.SmoothMetric.conjugateDirection_iff_negativeIndex
#print axioms GrassmannianEquidistribution.SmoothMetric.isOpen_conjugateDirection
#print axioms GrassmannianEquidistribution.SmoothMetric.conjugateDirection_flow
#print axioms GrassmannianEquidistribution.SmoothMetric.conjugateDirection_reverse
#print axioms GrassmannianEquidistribution.SmoothMetric.noConjugatePoints_iff_no_negative
#print axioms GrassmannianEquidistribution.SmoothMetric.isClosed_noConjugatePoints
#print axioms GrassmannianEquidistribution.SmoothMetric.interior_conjugate_iff_negative_test
#print axioms GrassmannianEquidistribution.SmoothMetric.no_positive_jacobi
#print axioms GrassmannianEquidistribution.Surface.vertical_eq_in_chart
#print axioms GrassmannianEquidistribution.Surface.geodesic_eq_in_chart
#print axioms GrassmannianEquidistribution.Surface.jacobi_of_first_integral
#print axioms GrassmannianEquidistribution.SmoothMetric.pairing_average
#print axioms GrassmannianEquidistribution.SmoothMetric.zero_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.odd_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.firstIntegral_admissible
#print axioms GrassmannianEquidistribution.Surface.SmoothAtDirection.flowDerivative_in_chart
#print axioms GrassmannianEquidistribution.Surface.SmoothAtDirection.hasDerivAt
#print axioms GrassmannianEquidistribution.Surface.continuousAt_flowDerivative
#print axioms GrassmannianEquidistribution.Surface.SmoothTest.continuous_flowDerivative
#print axioms GrassmannianEquidistribution.Surface.integral_flowDerivative_zero
#print axioms GrassmannianEquidistribution.SmoothMetric.positive_modes
#print axioms GrassmannianEquidistribution.SmoothMetric.positive_admissible
#print axioms GrassmannianEquidistribution.Surface.IsDistribution.zero
#print axioms GrassmannianEquidistribution.Surface.IsRealDistribution.mode_conj
#print axioms GrassmannianEquidistribution.Surface.negative_first_zero
#print axioms GrassmannianEquidistribution.Surface.IsSzego.positive_part
#print axioms GrassmannianEquidistribution.Surface.IsSzego.nonnegative_mode
#print axioms GrassmannianEquidistribution.Surface.IsSzego.reconstruct
#print axioms GrassmannianEquidistribution.positiveCoefficients
#print axioms GrassmannianEquidistribution.measurable_positiveCoefficients
#print axioms GrassmannianEquidistribution.positiveCoefficients_le
#print axioms GrassmannianEquidistribution.positiveCoefficients_expansion
#print axioms GrassmannianEquidistribution.mode_eq_power
#print axioms GrassmannianEquidistribution.angular_abel_eq
#print axioms GrassmannianEquidistribution.angular_abel_pairing
#print axioms GrassmannianEquidistribution.angular_abel_limit
#print axioms GrassmannianEquidistribution.Surface.pairing_mode_eq_prod
#print axioms GrassmannianEquidistribution.Surface.pairing_average_eq_prod
#print axioms GrassmannianEquidistribution.Surface.angular_abel_limit
#print axioms GrassmannianEquidistribution.Surface.vanishes_at_pole
#print axioms GrassmannianEquidistribution.Surface.ae_on_pole_carrier
#print axioms GrassmannianEquidistribution.Surface.pairing_on_gap
#print axioms GrassmannianEquidistribution.dist_integrals_probability_le
#print axioms GrassmannianEquidistribution.probability_tendsto_of_smooth_tests
#print axioms GrassmannianEquidistribution.baseEquidistributed_of_smooth_tests
#print axioms GrassmannianEquidistribution.SmoothMetric.transverse_homoclinic
#print axioms GrassmannianEquidistribution.orbit_hits_open_of_cluster_support
#print axioms GrassmannianEquidistribution.exists_admissible_cluster
#print axioms GrassmannianEquidistribution.SmoothMetric.corollary32_oriented
#print axioms GrassmannianEquidistribution.exists_admissible_of_base
#print axioms GrassmannianEquidistribution.corollary32_of_support
#print axioms GrassmannianEquidistribution.corollary32
#print axioms GrassmannianEquidistribution.Elliptic.graph_derivative
#print axioms GrassmannianEquidistribution.Elliptic.action_derivative
#print axioms GrassmannianEquidistribution.Elliptic.action_minimum
#print axioms GrassmannianEquidistribution.Elliptic.graph_crossing
#print axioms GrassmannianEquidistribution.Elliptic.profile_near
#print axioms GrassmannianEquidistribution.Elliptic.profile_band
#print axioms GrassmannianEquidistribution.Elliptic.rotated_bounds
#print axioms GrassmannianEquidistribution.Elliptic.fixed_point_close
#print axioms GrassmannianEquidistribution.Elliptic.planarDerivative
#print axioms GrassmannianEquidistribution.Elliptic.derivative_hyperbolic
#print axioms GrassmannianEquidistribution.Elliptic.crossing_identity
#print axioms GrassmannianEquidistribution.Elliptic.smooth_rotated
#print axioms GrassmannianEquidistribution.Elliptic.ray_derivative
#print axioms GrassmannianEquidistribution.Elliptic.rotated_derivative
#print axioms GrassmannianEquidistribution.Elliptic.signed_radial_derivative
#print axioms GrassmannianEquidistribution.Elliptic.fixed_point_in_band
#print axioms GrassmannianEquidistribution.Elliptic.small_cycle
#print axioms GrassmannianEquidistribution.Elliptic.hyperbolic_cycles
#print axioms GrassmannianEquidistribution.Elliptic.limiting_phase
#print axioms GrassmannianEquidistribution.Elliptic.resonant_radius
#print axioms GrassmannianEquidistribution.Elliptic.profile
#print axioms GrassmannianEquidistribution.Elliptic.rotated_twist
#print axioms GrassmannianEquidistribution.Elliptic.profile_deriv
#print axioms GrassmannianEquidistribution.Elliptic.profile_has_twist
#print axioms GrassmannianEquidistribution.Surface.SmoothAtDirection.verticalDerivative_in_chart
#print axioms GrassmannianEquidistribution.Surface.SmoothAtDirection.hasDerivAt_rotate
#print axioms GrassmannianEquidistribution.Surface.smoothAt_verticalDerivative
#print axioms GrassmannianEquidistribution.Surface.SmoothTest.vertical
#print axioms GrassmannianEquidistribution.Surface.verticalDerivative_support
#print axioms GrassmannianEquidistribution.Surface.SmoothTest.hasDerivAt_turn
#print axioms GrassmannianEquidistribution.Surface.verticalDerivative_mul
#print axioms GrassmannianEquidistribution.angularIntegral
#print axioms GrassmannianEquidistribution.measurable_angularIntegral
#print axioms GrassmannianEquidistribution.angularIntegral_bound
#print axioms GrassmannianEquidistribution.angularIntegral_distribution_eq
#print axioms GrassmannianEquidistribution.circle_derivative_integral
#print axioms GrassmannianEquidistribution.circle_herglotz_parts
#print axioms GrassmannianEquidistribution.Surface.SmoothTest.flowDerivative
#print axioms GrassmannianEquidistribution.Surface.flowDerivative_support
#print axioms GrassmannianEquidistribution.Surface.smoothTest_mul_of_support
#print axioms GrassmannianEquidistribution.Surface.integrable_pole_derivative
#print axioms GrassmannianEquidistribution.Surface.integrable_pole
#print axioms GrassmannianEquidistribution.Surface.derivative_pairing_on_gap
#print axioms GrassmannianEquidistribution.Surface.pairing_vertical_zero
#print axioms GrassmannianEquidistribution.Surface.RepresentsOn.vertical_identity
#print axioms GrassmannianEquidistribution.measurable_radialHerglotz
#print axioms GrassmannianEquidistribution.hasDerivAt_herglotz_boundary
#print axioms GrassmannianEquidistribution.boundary_herglotz_derivative
#print axioms GrassmannianEquidistribution.im_herglotz_derivative_le
#print axioms GrassmannianEquidistribution.SmoothMetric.lemma31_oriented
#print axioms GrassmannianEquidistribution.SmoothMetric.lemma31
#print axioms GrassmannianEquidistribution.SmoothMetric.admissible_regular
#print axioms GrassmannianEquidistribution.Surface.integrable_local_test
#print axioms GrassmannianEquidistribution.Surface.RepresentsOn.eq_on
#print axioms GrassmannianEquidistribution.Surface.exists_representative
#print axioms GrassmannianEquidistribution.Surface.continuous_mul_local
#print axioms GrassmannianEquidistribution.Surface.le_zero_of_local_tests
#print axioms GrassmannianEquidistribution.Surface.zero_of_local_tests
#print axioms GrassmannianEquidistribution.Surface.vertical_test_bound
#print axioms GrassmannianEquidistribution.Surface.RepresentsOn.vertical_im_le
#print axioms GrassmannianEquidistribution.Surface.RepresentsOn.flowDerivative_zero
#print axioms GrassmannianEquidistribution.Surface.jacobi_on_regular_locus
#print axioms GrassmannianEquidistribution.vertical_im_le_on_gap
#print axioms GrassmannianEquidistribution.SmoothMetric.analytic_admissible
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.turn_zero_val
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.turn_zero_mem
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.target_pair
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.integral_angular
#print axioms GrassmannianEquidistribution.Surface.angular_limit
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.integrable_weighted
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.branch_integral
#print axioms GrassmannianEquidistribution.constant_of_one_sided_waveFront
#print axioms GrassmannianEquidistribution.SmoothMetric.continuous_angular_integral
#print axioms GrassmannianEquidistribution.SmoothMetric.tsupport_angular_integral
#print axioms GrassmannianEquidistribution.SmoothMetric.liouville_complex_integral
#print axioms GrassmannianEquidistribution.constant_at_homoclinic
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.smoothVersion
#print axioms GrassmannianEquidistribution.Surface.intrinsic_test
#print axioms GrassmannianEquidistribution.Surface.smoothTest_of_real
#print axioms GrassmannianEquidistribution.Surface.flowDerivative_intrinsic
#print axioms GrassmannianEquidistribution.Surface.analyticValue_flow
#print axioms GrassmannianEquidistribution.SmoothMetric.liouville_density
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.zeroDirection
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.branchCenter_mem
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.continuousOn_zeroDirection
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.from_zeroDirection
#print axioms GrassmannianEquidistribution.Surface.AngularFrame.read_modes
#print axioms GrassmannianEquidistribution.probability_eq_of_constant
#print axioms GrassmannianEquidistribution.SmoothMetric.pairing_modeDensity
#print axioms GrassmannianEquidistribution.SmoothMetric.hyperbolic_saddle
#print axioms GrassmannianEquidistribution.SmoothMetric.analytic_obstruction
#print axioms GrassmannianEquidistribution.SmoothMetric.liouville_of_patch
#print axioms GrassmannianEquidistribution.Surface.positiveAngularSpectrum_of_weakLimit
#print axioms GrassmannianEquidistribution.SmoothMetric.proposition34
#print axioms GrassmannianEquidistribution.Microlocal.TimeMap.value_eq
#print axioms GrassmannianEquidistribution.Microlocal.FlowAtlas.value_eq
#print axioms GrassmannianEquidistribution.SmoothMetric.proposition34_of_saddle
#print axioms GrassmannianEquidistribution.SmoothMetric.proposition34_in_section
#print axioms GrassmannianEquidistribution.constant_at_transverse
#print axioms GrassmannianEquidistribution.Surface.contMDiff_generator
#print axioms GrassmannianEquidistribution.Surface.integral_by_parts
#print axioms GrassmannianEquidistribution.Surface.densityDerivative_ratio
#print axioms GrassmannianEquidistribution.rigidity_of_marked
#print axioms GrassmannianEquidistribution.exists_analytic_model
#print axioms GrassmannianEquidistribution.OrientationLift.continuous_metric
#print axioms GrassmannianEquidistribution.proposition35_on_analytic_model
#print axioms GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn.area
#print axioms GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn.flow_cycles
#print axioms GrassmannianEquidistribution.density_of_analytic_models
#print axioms GrassmannianEquidistribution.SmoothMetric.HasMarkedHomoclinic
#print axioms GrassmannianEquidistribution.SmoothMetric.homoclinic_or_lift
#print axioms GrassmannianEquidistribution.SmoothMetric.TwistJet.hyperbolic_near
#print axioms GrassmannianEquidistribution.SmoothMetric.hyperbolic_with_test
#print axioms GrassmannianEquidistribution.smooth_marked_in_open
#print axioms GrassmannianEquidistribution.SmoothMetric.continued_homoclinic
#print axioms GrassmannianEquidistribution.SmoothMetric.isOpen_markedHomoclinic_of_orientation
#print axioms GrassmannianEquidistribution.SmoothMetric.isOpen_markedHomoclinic
#print axioms GrassmannianEquidistribution.proposition35
#print axioms GrassmannianEquidistribution.SmoothMetric.normalizeVector_smooth
#print axioms GrassmannianEquidistribution.SmoothMetric.ambientMotion
#print axioms GrassmannianEquidistribution.SmoothMetric.ambientMotion_apply
#print axioms GrassmannianEquidistribution.SmoothMetric.smooth_ambientMotion
#print axioms GrassmannianEquidistribution.SmoothMetric.radial_forward
#print axioms GrassmannianEquidistribution.SmoothMetric.radial_backward
#print axioms GrassmannianEquidistribution.SmoothMetric.differentiable_normalize
#print axioms GrassmannianEquidistribution.SmoothMetric.radial_hyperbolic
#print axioms GrassmannianEquidistribution.SmoothMetric.radial_homoclinic
#print axioms GrassmannianEquidistribution.generic_negative_orbit
#print axioms GrassmannianEquidistribution.select_negative_orbit
#print axioms GrassmannianEquidistribution.ChangeAtlas.density
#print axioms GrassmannianEquidistribution.ChangeAtlas.normalIndex
#print axioms GrassmannianEquidistribution.ChangeAtlas.noConjugatePoints
#print axioms GrassmannianEquidistribution.SmoothMetric.embeddedRadial
#print axioms GrassmannianEquidistribution.SmoothMetric.radialFlow_self
#print axioms GrassmannianEquidistribution.SmoothMetric.geodesic_section
#print axioms GrassmannianEquidistribution.sineAverage
#print axioms GrassmannianEquidistribution.hasSum_sineAverage
#print axioms GrassmannianEquidistribution.hasSum_sineAverage_self
#print axioms GrassmannianEquidistribution.sineAverage_le
#print axioms GrassmannianEquidistribution.angularMeasure_eq_haar_of_sineAverage
#print axioms GrassmannianEquidistribution.SmoothMetric.angularEnergy
#print axioms GrassmannianEquidistribution.SmoothMetric.angularEnergy_admissible
#print axioms GrassmannianEquidistribution.SmoothMetric.angularEnergy_bound
#print axioms GrassmannianEquidistribution.UnitTangent.meanSine
#print axioms GrassmannianEquidistribution.UnitTangent.meanSine_map
#print axioms GrassmannianEquidistribution.UnitTangent.meanSine_bound_and_rigidity
#print axioms GrassmannianEquidistribution.displacement_le_of_axis
#print axioms GrassmannianEquidistribution.axis_of_periodic
#print axioms GrassmannianEquidistribution.period_le_displacement
#print axioms GrassmannianEquidistribution.SmoothMetric.traversal_smooth
#print axioms GrassmannianEquidistribution.SmoothMetric.traversal_length
#print axioms GrassmannianEquidistribution.lemma51
#print axioms GrassmannianEquidistribution.residual_on_open
#print axioms GrassmannianEquidistribution.residual_imp_of_subtype
#print axioms GrassmannianEquidistribution.residual_of_compl_and_interior
#print axioms GrassmannianEquidistribution.tendsto_length_sum
#print axioms GrassmannianEquidistribution.tendsto_weighted_averages
#print axioms GrassmannianEquidistribution.lengthEquidistributed_of_tendsto
#print axioms GrassmannianEquidistribution.tendsto_sum_period
#print axioms GrassmannianEquidistribution.isGδ_subset_of_closed_graph
#print axioms GrassmannianEquidistribution.isGδ_singleton_of_closed_graph
#print axioms GrassmannianEquidistribution.isGδ_exact_fiber_of_closed_graph
#print axioms GrassmannianEquidistribution.HasMonodromy
#print axioms GrassmannianEquidistribution.HasMonodromy.closed
#print axioms GrassmannianEquidistribution.HasMonodromy.conj
#print axioms GrassmannianEquidistribution.HasMonodromy.conjugate
#print axioms GrassmannianEquidistribution.HasMonodromy.exists_of_loop
#print axioms GrassmannianEquidistribution.HasMonodromy.eventually_of_continuous
#print axioms GrassmannianEquidistribution.HasMonodromy.locally_constant
#print axioms GrassmannianEquidistribution.HasMonodromy.isClosed
#print axioms GrassmannianEquidistribution.HasMonodromy.ne_const
#print axioms GrassmannianEquidistribution.convergent_diagonal_steps
#print axioms GrassmannianEquidistribution.TwoSheeted.isOpenMap
#print axioms GrassmannianEquidistribution.TwoSheeted.isLocalHomeomorph
