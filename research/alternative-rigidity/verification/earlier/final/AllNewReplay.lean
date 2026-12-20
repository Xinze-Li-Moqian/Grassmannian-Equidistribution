import Lean
import Lean.Replay
import Grassmannian

-- All added declarations, including generated helpers, outside the three
-- explicit literature specializations and one unused Lean compiler helper.
-- Reject even that compiler helper if it occurs in a proof. Fail if any hidden
-- admission or unlisted axiom is needed by any of these declarations.
open Lean Elab Command
set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let modules : Array Name := #[
    `Grassmannian.Analysis.Calculus.CriticalSelection.Chart,
    `Grassmannian.Analysis.Calculus.CriticalSelection.Flat,
    `Grassmannian.Analysis.Calculus.CriticalSelection.Minmax,
    `Grassmannian.Analysis.Calculus.CriticalSelection.Normalize,
    `Grassmannian.Analysis.Calculus.CriticalSelection.Null,
    `Grassmannian.Analysis.Calculus.CriticalSelection.Secant,
    `Grassmannian.Analysis.Calculus.CriticalSelection.Segments,
    `Grassmannian.Analysis.Calculus.CriticalSelection.Test,
    `Grassmannian.Analysis.Calculus.ScalarSpectral,
    `Grassmannian.Analysis.Calculus.StepDerivative,
    `Grassmannian.Analysis.Calculus.StripCoordinates,
    `Grassmannian.Analysis.Distribution.Locality,
    `Grassmannian.Analysis.Distribution.SmoothDensity,
    `Grassmannian.Analysis.Fourier.OneSided,
    `Grassmannian.Analysis.Fourier.OneSidedTests,
    `Grassmannian.Analysis.Fourier.WeakInvariance,
    `Grassmannian.Analysis.Microlocal.FlowPushforward,
    `Grassmannian.Analysis.Microlocal.PositiveWaveFront,
    `Grassmannian.Analysis.Microlocal.SmoothChart,
    `Grassmannian.Analysis.Microlocal.SmoothVertical,
    `Grassmannian.Analysis.Microlocal.WeakCharacteristic,
    `Grassmannian.Analysis.Microlocal.WeakField,
    `Grassmannian.Analysis.ODE.PeriodicJacobi,
    `Grassmannian.Dynamics.Contact.Band.Basic,
    `Grassmannian.Dynamics.Contact.Band.Coordinates,
    `Grassmannian.Dynamics.Contact.Band.LocalStep,
    `Grassmannian.Dynamics.Contact.Band.SmallLifts,
    `Grassmannian.Dynamics.Contact.Band.UniformStep,
    `Grassmannian.Dynamics.Contact.StripTranslation,
    `Grassmannian.Dynamics.Contact.TorusBand,
    `Grassmannian.Dynamics.Contact.TransverseArea,
    `Grassmannian.Dynamics.Flow.DiscreteDrift,
    `Grassmannian.Dynamics.Flow.NondegenerateContinuation,
    `Grassmannian.Dynamics.Flow.PeriodicRigidity,
    `Grassmannian.Dynamics.Flow.RecenterDerivative,
    `Grassmannian.Dynamics.Flow.ReturnCovector,
    `Grassmannian.Dynamics.Flow.TwoBranches,
    `Grassmannian.Dynamics.Planar.Nondegenerate,
    `Grassmannian.Geometry.GeodesicFlow.SquarePerturbation,
    `Grassmannian.Geometry.Liouville.ConformalAreaRay,
    `Grassmannian.Geometry.Liouville.SegmentAverage,
    `Grassmannian.Geometry.Surface.ImmersedZero,
    `Grassmannian.Geometry.Surface.RotationReach,
    `Grassmannian.MeasureTheory.Disintegration.Submersion,
    `Grassmannian.MeasureTheory.InvariantMeasures.Separation,
    `Grassmannian.MeasureTheory.InvariantMeasures.SupportedLimits,
    `Grassmannian.Paper.Theorem_1_3.Alternative.ChartRepresentative,
    `Grassmannian.Paper.Theorem_1_3.Alternative.ComparisonJets,
    `Grassmannian.Paper.Theorem_1_3.Alternative.ConjugateCovectors,
    `Grassmannian.Paper.Theorem_1_3.Alternative.CriticalTestDensity,
    `Grassmannian.Paper.Theorem_1_3.Alternative.DegenerateJacobi,
    `Grassmannian.Paper.Theorem_1_3.Alternative.ExceptionalParameters,
    `Grassmannian.Paper.Theorem_1_3.Alternative.FixedMetricRigidity,
    `Grassmannian.Paper.Theorem_1_3.Alternative.FourierContinuation,
    `Grassmannian.Paper.Theorem_1_3.Alternative.GenericApproximation,
    `Grassmannian.Paper.Theorem_1_3.Alternative.GenericCriterion,
    `Grassmannian.Paper.Theorem_1_3.Alternative.GenericReturns,
    `Grassmannian.Paper.Theorem_1_3.Alternative.GenericRigidity,
    `Grassmannian.Paper.Theorem_1_3.Alternative.GeodesicSegments,
    `Grassmannian.Paper.Theorem_1_3.Alternative.LocalConstancy,
    `Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation,
    `Grassmannian.Paper.Theorem_1_3.Alternative.MixtureDensity,
    `Grassmannian.Paper.Theorem_1_3.Alternative.MixtureSeparation,
    `Grassmannian.Paper.Theorem_1_3.Alternative.MixtureTests,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Action,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.AffineSlice,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.BandDensity,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.FamilyStep,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Iteration,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.LocalIntegral,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Meeting,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.NonAffine,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Observation,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Obstruction,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.PairLimits,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.PairRelation,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Seed,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.SeedPatch,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.SeedRecenter,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.SeedRecurrence,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.SmoothBranch,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Action,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Chart,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Coordinates,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Deck,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Inverse,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Levels,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Normalization,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Pairing,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Panel,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Phase,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Proof,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Recurrence,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Returns,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Section,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.TorusDensity,
    `Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.TorusRank,
    `Grassmannian.Paper.Theorem_1_3.Alternative.OpenReturns,
    `Grassmannian.Paper.Theorem_1_3.Alternative.OrientationCover,
    `Grassmannian.Paper.Theorem_1_3.Alternative.PeriodicDensity,
    `Grassmannian.Paper.Theorem_1_3.Alternative.PeriodicLift,
    `Grassmannian.Paper.Theorem_1_3.Alternative.PositivePart,
    `Grassmannian.Paper.Theorem_1_3.Alternative.Proof,
    `Grassmannian.Paper.Theorem_1_3.Alternative.Recovery,
    `Grassmannian.Paper.Theorem_1_3.Alternative.ReturnCover,
    `Grassmannian.Paper.Theorem_1_3.Alternative.ReturnCriterion,
    `Grassmannian.Paper.Theorem_1_3.Alternative.ReturnGeometry,
    `Grassmannian.Paper.Theorem_1_3.Alternative.ReturnReversal,
    `Grassmannian.Paper.Theorem_1_3.Alternative.RotatedTests,
    `Grassmannian.Paper.Theorem_1_3.Alternative.ScalarCriterion,
    `Grassmannian.Paper.Theorem_1_3.Alternative.SequenceProof,
    `Grassmannian.Paper.Theorem_1_3.Alternative.SingleTest,
    `Grassmannian.Paper.Theorem_1_3.Alternative.SingleTestDensity,
    `Grassmannian.Paper.Theorem_1_3.Alternative.SmoothCone,
    `Grassmannian.Paper.Theorem_1_3.Alternative.SmoothRegularity,
    `Grassmannian.Paper.Theorem_1_3.Alternative.SupportBridge,
    `Grassmannian.Paper.Theorem_1_3.Alternative.SupportOnCover,
    `Grassmannian.Paper.Theorem_1_3.Alternative.TransverseSection,
    `Grassmannian.Topology.ResidualHits]
  let skip : Array Name := #[
    `Grassmannian.theorem13_via_genericJets,
    `Grassmannian.Surfaces.Alternative.genericNondegeneratePeriods,
    `Grassmannian.theorem13_via_liStaffa]
  let mut seen : Std.HashSet Name := {}
  let mut roots : Array Name := #[]
  let mut found : Array Name := #[]
  for m in env.header.moduleNames, data in env.header.moduleData do
    unless modules.contains m do continue
    for n in data.constNames do
      if seen.contains n then continue
      seen := seen.insert n
      let some j := env.getModuleIdxFor? n | throwError "missing owner {n}"
      unless modules.contains env.header.moduleNames[j.toNat]! do continue
      if n == `Grassmannian.DiscreteDrift.drift._unsafe_rec then
        let some ci := env.find? n | throwError "missing generated helper"
        unless ci.isUnsafe || ci.isPartial do throwError "wrong exclusion {n}"
        IO.println s!"Unused Lean compiler implementation {n} is not a proof root. isUnsafe={ci.isUnsafe} isPartial={ci.isPartial}"
        continue
      if skip.contains n then
        found := found.push n
      else
        roots := roots.push n
  unless found.size == skip.size do throwError "wrong exclusion set {found}"
  unless roots.size == 1943 do throwError "wrong count {roots.size}"
  IO.println s!"{roots.size} new declarations from {modules.size} modules. Excluding {found}"
  let accepted := #[`Classical.choice, `propext, `Quot.sound]
  let mut todo := roots ++ #[`Quot, `Quot.lift, `Quot.mk, `Quot.ind, `String.ofList, `Char.ofNat]
  let mut cs : Std.HashMap Name ConstantInfo := {}
  let mut i := 0
  let mut axioms := #[]
  while i < todo.size do
    let n := todo[i]!
    i := i+1
    if cs.contains n then continue
    let some ci := env.find? n | throwError "missing {n}"
    if ci.isUnsafe || ci.isPartial then throwError "unsafe or partial dependency {n}"
    if let .axiomInfo _ := ci then
      unless accepted.contains n do throwError "unexpected axiom {n}"
      axioms := axioms.push n
    if (`Grassmannian.Surfaces.externalLiStaffa == n || n == `Grassmannian.theorem13 ||
        n == `Grassmannian.theorem11 || n == `Grassmannian.theorem14 ||
        n == `Grassmannian.corollary12 || n == `sorryAx) then
      throwError "forbidden dependency {n}"
    cs := cs.insert n ci
    for dep in ci.getUsedConstantsAsSet do
      if !cs.contains dep then todo := todo.push dep
    match ci with
    | .inductInfo d => todo := todo ++ d.all.toArray ++ d.ctors.toArray
    | .ctorInfo d => todo := todo.push d.induct
    | .recInfo d => todo := todo ++ d.all.toArray
    | _ => pure ()
  IO.println s!"Fresh environment. {cs.size} constants, axioms {axioms}"
  let reduced := ((cs.erase `Quot.mk).erase `Quot.lift).erase `Quot.ind
  let ke ← (← mkEmptyEnvironment).toKernelEnv.replay reduced
  for (name,c) in cs do
    let some d := ke.find? name | throwError "lost {name}"
    if d != c then throwError "kernel record mismatch {name}"
  for n in roots do IO.println s!"kernel accepted {n}"
  IO.println "PASS. No registered input, partial definition or nonstandard axiom in replay."

