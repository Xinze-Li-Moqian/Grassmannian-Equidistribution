import Lean
import Grassmannian
import Grassmannian.Paper.Theorem_1_3.Alternative.Proof
import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnCriterion
import Grassmannian.Paper.Theorem_1_3.Alternative.ComparisonJets
import Grassmannian.Paper.Theorem_1_3.Alternative.GenericReturns
import Grassmannian.Paper.Theorem_1_3.Alternative.SmoothRegularity
import Grassmannian.Paper.Theorem_1_3.Alternative.MixtureTests
import Grassmannian.Analysis.ODE.PeriodicJacobi
import Grassmannian.Geometry.Surface.ImmersedZero
import Grassmannian.Analysis.Fourier.OneSided
import Grassmannian.External.LiStaffa

open Lean Meta Elab Command
open Grassmannian Grassmannian.Surfaces Grassmannian.Surfaces.Alternative

/- Compare complete declaration types, including all binders and universes.
The second check compares the base premise to its registered statement. -/
run_cmd do
  let env ← getEnv
  let some t := env.find? `Grassmannian.theorem13 | throwError "missing original"
  let some s := env.find? `Grassmannian.theorem13_alternative | throwError "missing alternative"
  let levels := t.levelParams.map Level.param
  let st := s.instantiateTypeLevelParams levels
  liftTermElabM do
    unless ← isDefEq t.type st do throwError "the complete types differ"
    forallTelescope st fun xs body ↦ do
      unless body.isAppOf `Grassmannian.Target13 do throwError "wrong conclusion"
      logInfo m!"identical types, {xs.size} parameters, {levels.length} universes, conclusion {body}"
  let some v := env.find? `Grassmannian.theorem13_via_liStaffa | throwError "missing sequence proof"
  liftTermElabM do
    unless ← isDefEq t.type (v.instantiateTypeLevelParams levels) do
      throwError "sequence proof changes the complete target"
    logInfo "Both the unconditional proof and the registered sequence proof match the historical declaration."
  let some d := env.find? `Grassmannian.theorem13_via_distributions | throwError "missing distribution proof"
  liftTermElabM do
    unless ← isDefEq t.type (d.instantiateTypeLevelParams levels) do
      throwError "distribution proof changes the complete target"
    logInfo "The independent proof by projection injectivity also matches the historical declaration."
  let some c := env.find? `Grassmannian.theorem13_of_liStaffa | throwError "missing relative proof"
  let some l := env.find? `Grassmannian.Surfaces.externalLiStaffa | throwError "missing base input"
  liftTermElabM do
    forallTelescope (c.instantiateTypeLevelParams levels) fun xs body ↦ do
      unless body.isAppOf `Grassmannian.Target13 do throwError "conditional conclusion changed"
      let given ← inferType xs.back!
      let params := xs.pop.pop
      let conn := xs[xs.size-2]!
      let ne ← synthInstance (← inferType (mkAppN (mkConst l.name levels) params)).bindingDomain!
      let expected ← inferType (mkAppN (mkConst l.name levels) (params.push ne))
      unless ← isDefEq given expected do throwError "base premise differs"
      logInfo m!"verified base premise against registered input under {conn}"

#check @Grassmannian.theorem13
#check @Grassmannian.theorem13_alternative
#check @Grassmannian.theorem13_of_liStaffa
#print Grassmannian.Target13
#print Grassmannian.theorem13_alternative
#print axioms Grassmannian.theorem13
#print axioms Grassmannian.theorem13_alternative
#print Grassmannian.theorem13_via_liStaffa
#print axioms Grassmannian.theorem13_via_liStaffa
#print axioms Grassmannian.theorem13_via_genericJets
#print axioms Grassmannian.theorem13_of_liStaffa
#print axioms Grassmannian.theorem13_of_projected_sequence
#print axioms Grassmannian.Surfaces.externalLiStaffa
#print axioms target_of_base_and_approximation
#print axioms target_of_smooth_positive_sums
#print axioms target_of_projected_mixtures
#print axioms genericPeriodicApproximation
#print axioms genericNondegeneratePeriods
#print axioms isOpen_nondegenerateVectors
#print axioms perturb_period
#print axioms square_countable_exceptions
#print axioms jacobi_of_degenerate_return
#print axioms Grassmannian.exists_regular_zero_on_periodic_curve
#print axioms Grassmannian.countable_periodic_jacobi
#print axioms Grassmannian.SmoothMetric.square_weight
#print axioms Grassmannian.SmoothMetric.square_same_orbit
#print axioms Grassmannian.residual_of_open_hits
#print axioms fixedMetric
#print axioms fixedMetric_on_patch
#print axioms fixedMetric_of_base
#print axioms fixedMetric_of_regular_closure
#print axioms Grassmannian.Surfaces.Alternative.supportInclusion
#print axioms support_oriented
#print axioms support_of_regular
#print axioms periodicDensity
#print axioms Grassmannian.PeriodicRigidity.critical
#print axioms Grassmannian.PeriodicRigidity.periodic_dense
#print axioms Grassmannian.PeriodicRigidity.local_constancy
#print axioms Grassmannian.PeriodicRigidity.local_constancy_of_dense_set
#print axioms Grassmannian.PeriodicRigidity.constant_from_base
#print axioms nondegenerateReturn_iff_invertible
#print axioms nondegenerateReturn_iff_det_of_hitting
#print axioms nondegenerateReturn_iff_exists_smooth_return
#print axioms regularReturnBoxesAt
#print axioms constant_on_patch
#print axioms smooth_positive
#print axioms smooth_completion
#print axioms smooth_of_cone
#print axioms smoothCone
#print axioms positivePart_smooth
#print axioms Grassmannian.Surface.characteristic_of_weak
#print axioms Grassmannian.Surface.wave_transport
#print axioms exists_negative_vertical
#print axioms regular_of_empty_fiber
#print axioms Grassmannian.Surface.WeakFirstIntegral.invariant
#print axioms invariant_on_conjugate
#print axioms zero_of_constant_germ
#print axioms propagate
#print axioms Grassmannian.TwoSheeted.invariant_branch
#print axioms periodic_lift_alternative
#print axioms nondegenerateVector_lift_of_period
#print axioms lift_nondegenerate_dense
#print axioms conjugateDirection_lift_iff
#print axioms SmoothPositiveOrbitSums.projectedRegularMixtures
#print axioms ProjectedRegularMixtures.exists_admissible
