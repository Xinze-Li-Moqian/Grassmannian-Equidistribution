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
