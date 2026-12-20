import Lean
import Lean.Replay
import Grassmannian

/-!
Check the closures of the unconditional theorem, local rigidity and the explicit implications together in a fresh kernel
environment. No registered external theorem is being replaced by an axiom.
The entry referring to the original registry is audited separately.
-/

open Lean Elab Command

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let roots := #[`Grassmannian.theorem13_alternative,
    `Grassmannian.NoWidth.denseGδ,
    `Grassmannian.NoWidth.genericLocalIntegralRigidity,
    `Grassmannian.theorem13_of_liStaffa,
    `Grassmannian.theorem13_of_projected_sequence,
    `Grassmannian.theorem13_of_dense_projected,
    `Grassmannian.theorem13_of_scalar_path,
    `Grassmannian.theorem13_of_surface_widths,
    `Grassmannian.Surfaces.Alternative.target_of_smooth_positive_sums,
    `Grassmannian.Surfaces.Alternative.dense_markedApproximation,
    `Grassmannian.Surfaces.Alternative.isGδ_markedApproximation,
    `Grassmannian.Surfaces.Alternative.lift_nondegenerate_dense,
    `Grassmannian.Surfaces.Alternative.nondegenerateReturn_iff_exists_smooth_return]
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

