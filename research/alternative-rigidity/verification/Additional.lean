import Grassmannian.Paper.Theorem_1_3.Alternative.CriticalTestDensity
import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Paper.Theorem_1_3.Alternative.SingleTest
import Grassmannian.Paper.Theorem_1_3.Alternative.ScalarCriterion
import Grassmannian.Paper.Theorem_1_3.Alternative.SingleTestDensity
import Grassmannian.Paper.Theorem_1_3.Alternative.MixtureSeparation
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.MeasureTheory.InvariantMeasures.Separation
import Grassmannian.Analysis.Calculus.ScalarSpectral
import Grassmannian.Analysis.Calculus.CriticalSelection.Minmax
import Grassmannian.Analysis.Calculus.CriticalSelection.Normalize
import Grassmannian.Analysis.Calculus.CriticalSelection.Test
import Grassmannian.Analysis.Calculus.CriticalSelection.Segments
import Grassmannian.Analysis.Calculus.CriticalSelection.Chart
import Grassmannian.Analysis.Calculus.CriticalSelection.Flat
import Grassmannian.Analysis.Calculus.CriticalSelection.Null
import Grassmannian.Analysis.Calculus.CriticalSelection.Secant

open Grassmannian.CriticalSelection
#check image_null_of_descendingAt
#check secant_le_of_critical_selection
#print axioms exists_parameter_graph
#print axioms image_null_flat
#print axioms image_null_of_descending_aux
#print axioms image_null_of_descendingAt
#print axioms endpoint_le_of_descending
#print axioms secant_le_of_critical_selection

#print axioms corrected_critical
#print axioms areaPotential_deriv
#print axioms normalizedSum_critical
#print axioms normalized_endpoint_limit
#print axioms LengthModel.critical
#print axioms exists_above_of_length_models
#print axioms SegmentModel.assemble_realizes
#check exists_above_of_segments
#print axioms exists_above_of_segments


open Grassmannian Grassmannian.Surfaces.Alternative
#check SmoothMetric.hasDerivAt_rayArea
#check theorem13_of_continuous_spectrum
#print axioms SmoothMetric.integral_area_conformal
#print axioms SmoothMetric.contDiff_rayArea
#print axioms SmoothMetric.hasDerivAt_rayArea
#print axioms RealizedLengths.pos
#print axioms dense_testAbove_of_critical
#print axioms theorem13_of_continuous_spectrum

#check theorem13_of_surface_widths
#print axioms CriticalSelection.RayMinmax.compare
#print axioms CriticalSelection.RayMinmax.continuous
#print axioms CriticalSelection.firstVariation_of_conformal_speed
#print axioms CriticalSelection.exists_segment_models
#print axioms theorem13_of_ray_minmax
#print axioms theorem13_of_surface_widths
#print axioms MarkedApproximation.approximation
#print axioms MarkedApproximation.sequence
#print axioms isOpen_nondegenerateMarked_total
#print axioms isOpen_nondegenerateMarked
#print axioms genericMarkedApproximation
#print axioms isGδ_markedApproximation
#print axioms dense_markedApproximation
#print axioms Grassmannian.exists_admissible_of_single_test
#print axioms Grassmannian.Surfaces.Alternative.singleTestUpper_of_sequence
#print axioms Grassmannian.Surfaces.Alternative.SingleTestUpper.exists_admissible
#print axioms Grassmannian.exists_derivative_gt_of_endpoint_limit
#print axioms Grassmannian.exists_ge_weighted_mean
#print axioms Grassmannian.Surfaces.Alternative.generic_singleTestUpper
#print axioms Grassmannian.Surfaces.Alternative.dense_testAbove_of_spectral
#print axioms SmoothMetric.continuous_segmentAverage
#print axioms SmoothMetric.segmentAverage_eq
#print axioms theorem13_of_single_test
#print axioms TestAbove.mem_closure_interior
#print axioms openDense_of_dense_tests
#print axioms theorem13_of_dense_tests
#print axioms theorem13_of_dense_projected
#print axioms theorem13_of_scalar_path
#print SingleTestUpper
#print TestAbove
#print ScalarTestPath
#print RealizedLengths
#print IsSurfaceMinmax
#print RayMinmax
#check @theorem13_of_dense_tests
#check @theorem13_of_dense_projected
