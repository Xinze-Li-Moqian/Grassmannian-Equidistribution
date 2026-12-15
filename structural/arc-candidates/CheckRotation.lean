import Lean
import Grassmannian.Analysis.Fourier.ArcMoments
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.ArcBridge
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.ZeroGerm
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Propagate
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Recovery
import Grassmannian.Paper.Preliminaries.ExtendTests
open Lean Grassmannian.Surfaces Filter Set
#print axioms disk_arc_unique
#print axioms arc_unique
#print axioms propagate_rotation_tests
#print axioms zeroGerm_of_crossings
#print axioms propagate
#print axioms recoverPositivePart
#print axioms extendSmoothTests
#print axioms extendTests
run_cmd do
  let env ← getEnv
  for m in env.header.moduleNames, data in env.header.moduleData do
    unless m == `Grassmannian.Analysis.Fourier.ArcMoments ||
      m == `Grassmannian.Paper.Theorem_1_3.Proposition_4_2.ArcBridge ||
      m == `Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Propagate ||
      m == `Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Recovery ||
      m == `Grassmannian.Paper.Preliminaries.ExtendTests ||
      m == `Grassmannian.Paper.Theorem_1_3.Proposition_4_2.ZeroGerm do continue
    let mut count : Nat := 0
    let mut objects : Nat := 0
    for n in data.constNames do
      let some ci := env.find? n | throwError "missing {n}"
      unless ci.isTheorem do continue
      count := count + 1
      let some e := ci.value? (allowOpaque := true) | throwError "no body for {n}"
      objects := objects + (← e.numObjs)
    logInfo m!"{m} {count} {objects}"
