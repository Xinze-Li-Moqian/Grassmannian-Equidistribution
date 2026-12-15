import Lean
import Grassmannian

open Lean
set_option maxHeartbeats 0

/-- Maximum root-to-leaf length, including binders and annotations. The depth
of a shared subterm is independent of which incoming edge we followed. -/
private partial def height (e : Expr) : StateM (Std.HashMap Expr Nat) Nat := do
  if e.approxDepth < 255 then return e.approxDepth.toNat + 1
  if let some d := (← get)[e]? then return d
  let h ← match e with
    | .app a b | .lam _ a b _ | .forallE _ a b _ => do
      pure <| max (← height a) (← height b)
    | .letE _ a b c _ => do
      pure <| max (← height a) (max (← height b) (← height c))
    | .mdata _ a | .proj _ _ a => height a
    | _ => pure 0
  modify (·.insert e (h + 1))
  return h + 1

run_cmd do
  let env ← getEnv
  let some dest ← IO.getEnv "GE_DEPTH" | throwError "set GE_DEPTH"
  let h ← IO.FS.Handle.mk dest .write
  h.putStrLn "name\ttypeDepth\tbodyDepth\tpredicate\ttypeHash\tbodyHash"
  for m in env.header.moduleNames, data in env.header.moduleData do
    unless (`Grassmannian).isPrefixOf m do continue
    for n in data.constNames do
      let some ci := env.find? n | throwError "missing {n}"
      let v := ci.value? (allowOpaque := true)
      let t := (height ci.type).run' {}
      let d := v.elim 0 fun e => (height e).run' {}
      let p := ci.type.getForallBody.isProp
      h.putStrLn s!"{n}\t{t}\t{d}\t{p}\t{hash ci.type}\t{v.map hash |>.getD 0}"
  h.flush
