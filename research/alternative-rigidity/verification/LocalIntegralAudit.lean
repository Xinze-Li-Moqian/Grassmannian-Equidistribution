import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.LocalIntegral
import Lean
open Grassmannian.NoWidth
#check @genericLocalIntegralRigidity
#print axioms AmbientSmoothOn.disks
#print axioms constant_if_dense_germs
#print axioms dense_germs_of_pair_stability
#print axioms locally_constant_of_pair_stability
#print axioms genericLocalIntegralRigidity
#print axioms constant_on_connected_patch

open Lean

private def belongs (m : Name) : Bool :=
  (`Grassmannian).isPrefixOf m

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let mut static : Array String := #[]
  for m in env.header.moduleNames do
    if (`Grassmannian.External).isPrefixOf m then static := static.push m.toString
  IO.println s!"static external modules: {static}"
  unless static.isEmpty do throwError "unexpected external import"
  let root := `Grassmannian.NoWidth.genericLocalIntegralRigidity
  let mut seen : Std.HashSet Name := {root}
  let mut modules : Std.HashSet Name := {}
  let mut todo := #[root]
  let mut i := 0
  while i < todo.size do
    let n := todo[i]!
    i := i+1
    let some ci := env.find? n | throwError "missing {n}"
    let vd := match ci.value? (allowOpaque := true) with
      | some e => e.getUsedConstants
      | none => #[]
    let misc : Array Name := match ci with
      | .inductInfo d => d.ctors.toArray
      | .recInfo d => d.all.toArray
      | _ => #[]
    for ns in #[ci.type.getUsedConstants,vd,misc] do
      for k in ns do
        if seen.contains k then continue
        let some j := env.getModuleIdxFor? k | continue
        let m := env.header.moduleNames[j.toNat]!
        if !(belongs m) then continue
        seen := seen.insert k
        todo := todo.push k
        modules := modules.insert m
  IO.println s!"project declarations {seen.size}, modules {modules.size}"
  for m in modules do
    let s := m.toString
    if ["External","Analytic","Homoclinic","StableManifold","Lemma_4_","Proposition_4_",
        "LiStaffa","Alternative.Proof","SequenceProof","Fourier","SmoothRegularity","SupportBridge",
        "WaveFront","WidthSource","PeriodicDensity","GenericRigidity","Distribution"].any (fun p => s.contains p) then
      IO.println s!"review {s}"
      for k in todo do
        let some j := env.getModuleIdxFor? k | continue
        if env.header.moduleNames[j.toNat]! == m then
          IO.println s!"    {k}"
  IO.println s!"in closure theorem13 {seen.contains `Grassmannian.theorem13}, theorem13_alternative {seen.contains `Grassmannian.theorem13_alternative}"

  if seen.contains `Grassmannian.theorem13 || seen.contains `Grassmannian.theorem13_alternative then
    throwError "circular dependency on main proof"
