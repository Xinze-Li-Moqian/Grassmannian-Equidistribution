import Lean
import Decay
import Grassmannian.Analysis.Microlocal.Analytic.NonstationaryPhase

open Lean

-- Match formalization/tools/Graph.lean. Include generated declarations.
run_cmd do
  let env ← getEnv
  for m in [`Phase, `Decay, `Grassmannian.Analysis.Microlocal.Analytic.Symbol,
            `Grassmannian.Analysis.Microlocal.Analytic.PhaseDirection,
            `Grassmannian.Analysis.Microlocal.Analytic.WeightedLeibniz,
            `Grassmannian.Analysis.Microlocal.Analytic.PhaseIntegral,
            `Grassmannian.Analysis.Microlocal.Analytic.NonstationaryPhase] do
    let some idx := env.getModuleIdx? m | throwError "missing {m}"
    let mut thms := 0
    let mut proofs := 0
    let mut types := 0
    let mut defs := 0
    for n in env.header.moduleData[idx.toNat]!.constNames do
      let some ci := env.find? n | throwError "missing {n}"
      let size ← match ci.value? (allowOpaque := true) with
        | some e => e.numObjs
        | none => pure 0
      if ci.isTheorem then
        thms := thms + 1
        proofs := proofs + size
        types := types + (← ci.type.numObjs)
        if m == `Phase || m == `Decay then IO.println s!"  {n}: {size}"
      else defs := defs + size
    IO.println s!"{m}: thms={thms} proofObjects={proofs} statementObjects={types} otherBodyObjects={defs}"
#print axioms PhasePrototype.phase_decay
