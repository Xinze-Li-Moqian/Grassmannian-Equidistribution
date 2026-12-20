import Grassmannian.Paper.Theorem_1_3.Alternative.Proof
import Grassmannian.Analysis.Distribution.Locality
import Grassmannian.Geometry.Riemannian.Topology

/-! Direct check. Neither the historical main entry nor any external declaration
is imported. The dense Gδ statement tests the topology on the open subspace. -/

open Grassmannian Grassmannian.NoWidth Grassmannian.DiscreteDrift
open Grassmannian.Surfaces.Alternative Grassmannian.Surfaces.Alternative.Torus

#print Grassmannian.Target13
#print Grassmannian.theorem13_alternative
#print Grassmannian.NoWidth.rigidity
#check @Grassmannian.NoWidth.denseGδ
#print PeriodicApproximation
#print PairStable
#print Seed
#print Band
#check @seed_of_failure
#check @band_of_seed
#check @Band.meet
#check @Band.affine
#check @Band.exists_nonaffine
#check @Band.impossible

#print axioms Grassmannian.theorem13_alternative
#print axioms Grassmannian.NoWidth.rigidity
#print axioms Grassmannian.NoWidth.denseGδ
#print axioms Grassmannian.smoothMetric_baire
#print axioms Grassmannian.Surface.exists_direction_cutoff
#print axioms Grassmannian.Surface.representsOn_of_local
#print axioms genericPeriodicApproximation
#print axioms generic_closed_limits
#print axioms genericPairStable
#print axioms smooth_lift_param
#print axioms dense_recurs
#print axioms slice_recurs
#print axioms constant_if_critical_recurrent
#print axioms seed_at_regular
#print axioms constant_of_no_seed
#print axioms free_patch_of_failure
#print axioms seed_of_failure
#print axioms Seed.normal
#print axioms Seed.panel
#print axioms Panel.translation
#print axioms Panel.period
#print axioms Panel.marks
#print axioms Panel.grid
#print axioms strip_of_seed
#print axioms Strip.inK
#print axioms Strip.chart
#print axioms Strip.pairing
#print axioms Strip.deck
#print axioms Strip.move
#print axioms band_of_seed
#print axioms Band.observation_limit
#print axioms Band.equal_offsets
#print axioms Band.pair_limit
#print axioms Band.local_step
#print axioms Band.lift_derivative
#print axioms Band.uniform_step
#print axioms Band.iterate_bound
#print axioms Band.offset_control
#print axioms Band.meet
#print axioms step_smooth
#print axioms action_step
#print axioms action_congr
#print axioms Band.contact_step
#print axioms finite_error
#print axioms normalized_error
#print axioms FirstOrder.eventually_error
#print axioms avg_sub_tendsto_zero
#print axioms integral_avg
#print axioms equal_means
#print axioms firstOrder_of_uniform
#print axioms integral_time_one
#print axioms common_mean
#print axioms affine_of_paired_mean
#print axioms paired_mean
#print axioms affine_of_discrete_drift
#print axioms affine_on_torus
#print axioms Grassmannian.Submersion.local_bound
#print axioms Grassmannian.Submersion.compact_bound
#print axioms LocalChart.base_section
#print axioms Band.integrated_slice
#print axioms Band.center_density
#print axioms exists_singular_time
#print axioms singular_angle
#print axioms central_rank_loss
#print axioms singular_shrink
#print axioms chart_area_bound
#print axioms critical_compact_witness
#print axioms no_bounded_density_at
#print axioms Band.central_singular
#print axioms Band.no_bounded_density
#print axioms Band.exists_nonaffine
#print axioms Band.affine
#print axioms Band.impossible
