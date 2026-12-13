module

import GrassmannianEquidistribution
import TauCeti.Analysis.Bochner.Herglotz
import TauCeti.Dynamics.Flow.ClosedOrbit
import TauCeti.Dynamics.Flow.InvariantProbabilities.Basic
import TauCeti.Dynamics.HyperbolicSet.Flow.Basic
import TauCeti.Dynamics.LambdaLemma.Nonlinear
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Compact
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Conjugate.Shortening
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Flow
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.TwoDim
import TauCeti.Geometry.MeasureTheory.Varifold.Bundle.Convergence
import TauCeti.MeasureTheory.Measure.Portmanteau
import TauCeti.Probability.Kernel.Disintegration.StandardBorel
import TauCeti.Topology.Grassmannian.Unoriented

/-!
# Infrastructure by subject

From the formalization directory run `lake lean Infrastructure.lean`.
Each #check prints the full type, including hypotheses. Use Go to Definition
to open its source. This standalone index adds no imports to the paper library.

The subject tree, migration map and declaration counts are in INVENTORY.md.
See INFRASTRUCTURE.md for the hypotheses that remain at each paper label.
A name checked here can be an upstream search result. The compiled references
in declarations.tsv distinguish those from results used by the local library.
-/

open GrassmannianEquidistribution GrassmannianEquidistribution.Microlocal
open MeasureTheory

/-! ## 1. Invariant measures and disintegration · §§1–2

The local definition fixes a flow, a reversal, a projection and a reference
probability. The upstream compactness theorem only imposes flow invariance.
For fixed data, intersect with the two closed pushforward conditions.
The varying-metric version also needs control of the time maps and area.
-/

#check IsAdmissible
#check admissibleProbabilities
#check IsAdmissible.flowInvariant
#check IsAdmissible.reversalInvariant
#check IsAdmissible.areaProjection
#check Flow.isClosed_flowInvariantProbabilities
#check Flow.isCompact_flowInvariantProbabilities
#check Flow.convex_flowInvariantProbabilities
#check ProbabilityMeasure.continuous_map
#check ProbabilityMeasure.eventually_measure_pos_of_tendsto_of_mem_support
#check Measure.condKernel
#check Measure.disintegrate

/-! ## 2. Grassmann bundles and varifolds · §§1–2, 6

The projection theorem goes from tangent-plane measures to weights.
To use it here, identify the projected orbit probabilities with normalized
length varifolds. The reverse implication needs additional information.
-/

#check LengthEquidistributed
#check TauCeti.grassmannBundle
#check TauCeti.grassmannBundle.weight
#check TauCeti.grassmannBundle.weight_univ
#check TauCeti.VarifoldTendsto.grassmannBundle_weight
#check TauCeti.grassmannBundle.exists_subseq_varifoldTendsto
#check TauCeti.finiteGrassmannian.orientationCoverQuotientHomeomorph 1 2
#check TauCeti.VectorBundleOrientationCover.isQuotientCoveringMap_proj

/-! ## 3. Geodesic flow, Jacobi fields and index forms · §§2–3

The scalar index argument is local to the project. The geometric shortening
theorem provides a piecewise smooth vector field. Passing to the required
compactly supported scalar test is a separate step.
-/

#check HasConjugatePoints
#check TauCeti.Manifold.contMDiffOn_maximalGeodesic
#check TauCeti.Manifold.isGeodesicallyCompleteAt_of_compactSpace
#check TauCeti.Manifold.isJacobiFieldOn_variationField_maximalGeodesic
#check TauCeti.Manifold.IsJacobiFieldOn.deriv_deriv_norm_add_sectionalCurvature_mul
#check TauCeti.Manifold.IsConjugateOn.exists_isPiecewiseContMDiffOn_indexForm_neg
#check index_eq_of_positive_jacobi
#check no_nonnegative_jacobi_of_negative_index
#check SurfaceFrameAt
#check SurfaceFrameAt.frame_span
#check SurfaceFrameAt.bracket_VX
#check SurfaceFrameAt.bracket_HV
#check SurfaceFrameAt.bracket_XH
#check hasDerivAt_cotangent_pairing
#check jacobiTransport_of_local_charts
#check JacobiTransport.scalar
#check JacobiTransport.impossible

/-! ## 4. Fourier analysis on the circle · Lemmas 3.1 and 3.3

The local series constructor uses a volume-preserving linear identification
and a common essential bound on the whole base. The expansion predicate only
requires bounds over compact subsets. Deriving the coefficients, overlap law
and transport identities from an admissible probability remains open.
-/

#check Measure.ext_of_forall_integral_circle_pow_eq
#check HasPositiveAngularExpansion
#check integral_mode_second_vertical
#check modeDistribution_pairing
#check hasSum_angularSeries
#check angularSeries_expansion
#check hardySeries_equation
#check hardySeries_singular
#check exists_angular_cutoffs
#check analytic_estimate_of_positive_modes
#check HasPositiveAngularExpansion.nonneg_of_mem_waveFrontSet

/-! ## 5. Microlocal analysis · Lemmas 3.1 and 3.3

### Smooth wave front sets
The pullback equivalence in this block concerns the smooth wave front set.
-/

#check cutoffFourier_eq
#check notMem_waveFrontSet_iff_cutoff
#check SolvesSmoothTransport
#check inner_eq_zero_of_transport
#check mem_waveFrontSet_iff_of_pullback
#check notMem_singularSupport_of_oneSided
#check mem_waveFrontSet_horizontalLength

/-! ### Analytic wave front sets in one chart

The two local conclusions are ξ(X) = 0 and ξ(V) ≥ 0. Nonstationary phase
controls separated frequencies in the analytic pullback argument.
-/

#check IsAnalyticDirection
#check chartAnalyticWaveFrontSet
#check HasPositiveAngularExpansion.negative_frequency
#check exists_uniformlySupported_iff
#check isAnalyticDirection_iff_hasAnalyticCutoffs
#check waveFrontSet_subset_chartAnalyticWaveFrontSet
#check SolvesAnalyticTransport
#check inner_eq_zero_of_analytic_transport_on
#check HasPositiveAngularExpansion.nonneg_of_mem_chartAnalyticWaveFrontSet
#check separated_phase_direction
#check phase_iterate
#check exists_nonstationary_cutoffs
#check UniformlySupported.polynomial_bound
#check IsAnalyticDirection.exists_shifted_witness
#check hasAnalyticCutoffs_of_localFourier
#check eventually_no_chartAnalyticWaveFrontSet
#check mem_chartAnalyticWaveFrontSet_iff_of_pullback
#check HasAnalyticRepresentative
#check hasAnalyticRepresentative_iff
#check fst_image_chartAnalyticWaveFrontSet
#check smooth_but_analytic_waveFront_nonempty

/-! ## 6. Analytic ODEs and transport of distributions by smooth motions

The Picard argument takes a trajectory as input. The distributional pullback
differentiates test densities, including the absolute Jacobian of the inverse.
-/

#check analyticAt_path_comp
#check analytic_picard_endpoint
#check analytic_endpoint_of_trajectory
#check SmoothMotion
#check SmoothMotion.pull_eq
#check SmoothMotion.forward_variation
#check SmoothMotion.inverse_variation
#check SmoothMotion.analyticAt_nearby
#check AgreeNear.all_times

/-! ## 7. Paper results in angular charts · lem:support and lem:analytic

The last implication uses a compatible family of angular charts along an
orbit. Flow invariance, the inverse variational equation and analytic time
maps are proved locally. In the last part of the index,
`Surface.exists_geometricAtlas` constructs the family and `lemma33`
gives the two intrinsic conclusions on the unit tangent bundle.
-/

#check strict_vertical_of_transport
#check not_forall_chartAnalyticWaveFrontSet_of_negative_index
#check OrbitCharts.smooth_of_constant_real_part
#check OrbitCharts.smooth_of_negative_index
#check AngularData.HasSurfaceFrame.brackets
#check MotionAtlas.ofSurfaceFrames
#check FlowAtlas.invariant
#check FlowAtlas.toOrbitCharts
#check MotionAtlas.AnalyticOverlaps
#check MotionAtlas.analytic_time_maps
#check MotionAtlas.analytic_waveFront

/-! ### Regression on the flat plane

The boundary series includes odd modes. Its positive singular ray tests the
sign of angular frequency, with no claim about reversal-invariant measures.
-/

#check FlatModel.motion
#check FlatModel.surface_frame
#check FlatModel.solves
#check FlatModel.analytic_sign
#check FlatModel.waveFront_fiber
#check FlatModel.boundarySeries_origin

/-! ## 8. Periodic orbits and hyperbolic dynamics · §§3, 5

The nonlinear inclination lemma is a local graph statement. Its hypotheses
must be verified on a return section. Genericity for Riemannian metrics needs
a perturbation argument in the metric space.
-/

#check Flow.minimalPeriod
#check Flow.apply_minimalPeriod
#check TauCeti.FlowHyperbolicSplitting
#check TauCeti.IsAnosovFlow
#check TauCeti.exists_graph_mem_image_iterate_lipschitzOnWith_tendstoUniformlyOn

/-! ## 9. Geodesic currents and selection · §§4–6

Keep the endpoint-pair current on the universal cover separate from a varifold
on the tangent Grassmann bundle. The paper needs the current intersection
pairing, the angular identification and the selection of closed geodesics.
These steps remain outside the checks above.
-/

/-! ## Oriented Riemannian surfaces -/

section
open GrassmannianEquidistribution.Surface
#check exists_oriented_frame
#check normal_eq_quarterTurn
#check covariant_frame
#check bracket
#check GrassmannianEquidistribution.Surface.curvature
#check sectionalCurvature_eq_gaussian
#check surfaceFrameAt
#check exists_analytic_surface_frame
#check along_direction
#check horizontal_iff
#check normalField_iff
#check geodesicField_iff
end

/-! ## Geometry and motion of the unit tangent bundle -/

section
open GrassmannianEquidistribution GrassmannianEquidistribution.Surface

#check UnitTangent.complete_spray
#check UnitTangent.smooth_sprayFlow
#check UnitTangent.velocity_lift
#check UnitTangent.geodesic
#check direction_add_congr
#check AngularFrame.exists_centered
#check AngularFrame.analytic_change
#check AngularFrame.isManifold
#check AngularFrame.geodesicVector_chart
#check AngularFrame.verticalVector_chart
#check AngularFrame.horizontalNormal_chart
#check AngularFrame.hasDerivAt_orbit
#check AngularFrame.smooth_flow
#check AngularFrame.change_H
#check AngularFrame.change_X
#check AngularFrame.change_V
#check Microlocal.SmoothMotion.exists_localMotion
#check AngularFrame.frame_overlap
#check AngularFrame.orbit_motions
end

/-! ## Scalar distributions on manifolds and angular Fourier series -/

section
open GrassmannianEquidistribution.Surface

#check UnitTangent.compactSpace
#check ScalarDistribution.coordinateDensity
#check ScalarDistribution.integral_coordinateDensity
#check ScalarDistribution.existsUnique_test
#check ScalarDistribution.decompose_density
#check ScalarDistribution.eq_of_read_eq
#check ScalarDistribution.read_change
#check ScalarDistribution.agreeNear_read
#check ScalarDistribution.existsUnique_inChart
#check ScalarDistribution.restrict_inChart
#check ScalarDistribution.IsDensityDerivative
#check ScalarDistribution.SolvesTransport
#check ScalarDistribution.existsUnique_densityDerivative
#check ScalarDistribution.SolvesTransport.in_chart
#check chartFrequency_pair
#check chartFrequency_change
#check ScalarDistribution.mem_iff_inChart
#check ScalarDistribution.representative_iff_empty_fiber
#check LocallyBoundedModes
#check LocallyBoundedModes.hasSum_iff_partialSums
#check LocallyBoundedModes.expansion
#check AngularFrame.det_change
#check AngularFrame.mode_change
#check AngularFrame.rephase_bounds
#check AngularFrame.change_expansion
#check PositiveAngularSpectrum
#check expansion_at
#check geodesic_density_derivative
#check geodesic_transport
end

/-! ## Geometric Lemma 3.3 · lem:analytic -/

#check Surface.angularDataAt
#check Surface.angularDataAt_frame
#check Surface.exists_geometricAtlas
#check Surface.analytic_in_angular_chart
#check @GrassmannianEquidistribution.lemma33
#print axioms GrassmannianEquidistribution.lemma33
