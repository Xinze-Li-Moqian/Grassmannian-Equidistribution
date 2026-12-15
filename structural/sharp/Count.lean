import Lean
import Sharp
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.WeakGap

open Lean

run_cmd do
  let env ← getEnv
  for m in [`Sharp, `Grassmannian.Paper.Theorem_1_3.Lemma_3_1.WeakGap] do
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
        IO.println s!"  {n}: {size}"
      else defs := defs + size
    IO.println s!"{m}: thms={thms} proofObjects={proofs} statementObjects={types} otherBodyObjects={defs}"
#print axioms Grassmannian.Surfaces.sharpGap
