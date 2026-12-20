import Lean
import Grassmannian.Paper.Theorem_1_3.Alternative.LowModeRegularity
import Grassmannian.External.SingularSupport

open Lean Meta Elab Command

-- This comparison lives outside the proof module. Instantiate the
-- registered statement with the Nonempty instance from ConnectedSpace.
run_cmd do
  let env ← getEnv
  let some s := env.find? `Grassmannian.Surfaces.Alternative.lowModeSingularSupport
    | throwError "missing proof"
  let some t := env.find? `Grassmannian.Surfaces.externalSingularSupport
    | throwError "missing comparison"
  let levels := s.levelParams.map Level.param
  liftTermElabM do
    forallBoundedTelescope s.type (some 15) fun xs body ↦ do
      unless (← inferType xs.back!).isAppOf `ConnectedSpace do
        throwError "expected the last parameter to be connectedness"
      let base := mkAppN (mkConst t.name levels) xs.pop
      let last := (← inferType base).bindingDomain!
      unless last.isAppOf `Nonempty do throwError "expected Nonempty"
      let ne ← synthInstance last
      let expected ← inferType (mkApp base ne)
      unless ← isDefEq body expected do throwError "different distribution, hypothesis or conclusion"
      logInfo "PASS. Same low-mode hypotheses and conclusion on a connected surface. The registry uses Nonempty."

#check @Grassmannian.Surfaces.externalSingularSupport
#check @Grassmannian.Surfaces.Alternative.lowModeSingularSupport
#print Grassmannian.Surfaces.Alternative.lowModeSingularSupport
#print axioms Grassmannian.Surfaces.Split.smooth_defect
#print axioms Grassmannian.Surface.integrate_adjoint_flow
#print axioms Grassmannian.Surface.IsDistribution.translate_mod_smooth
#print axioms Grassmannian.Surface.IsDistribution.nonpositive_waveFront
#print axioms Grassmannian.Surface.wave_transport_of_pairing
#print axioms Grassmannian.Surfaces.Split.chart_error
#print axioms Grassmannian.Surfaces.Split.wave_transport_smooth
#print axioms Grassmannian.Surface.singularSupport_isClosed
#print axioms Grassmannian.Surface.IsDistribution.singularSupport_invariant
#print axioms Grassmannian.Surfaces.Alternative.lowModeSingularSupport

