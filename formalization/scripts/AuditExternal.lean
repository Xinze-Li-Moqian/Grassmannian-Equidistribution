import Lean
import ExternalInputs

/-! Emit every constant in the external target, including generated and private
helpers. The independent registry check follows local references transitively. -/

open Lean

run_cmd do
  let env ← getEnv
  let root := `ExternalInputs
  let render := fun ns : Array Name =>
    String.intercalate "," ((ns.map toString).qsort (· < ·)).toList
  let mut seen : NameSet := {}
  for mod in env.header.moduleNames, data in env.header.moduleData do
    unless root.isPrefixOf mod do continue
    unless data.isModule do throwError "missing module header in {mod}"
    IO.println s!"module\t{mod}"
    for n in data.constNames, ci in data.constants do
      if seen.contains n then throwError "duplicate external owner for {n}"
      seen := seen.insert n
      let kind := match ci with
        | .thmInfo _ => "thm"
        | .defnInfo _ => "def"
        | .axiomInfo _ => "axiom"
        | _ => "other"
      let axs ← collectAxioms n
      let mut deps := #[]
      let mut strict := #[]
      let mut direct := false
      for d in ci.getUsedConstantsAsSet do
        if d == ``sorryAx then direct := true
        if d == n then continue
        if let some i := env.getModuleIdxFor? d then
          let dep := env.header.moduleNames[i.toNat]!
          if root.isPrefixOf dep then deps := deps.push d
          if (`GrassmannianEquidistribution).isPrefixOf dep then strict := strict.push d
      IO.println s!"{mod}\t{n}\t{kind}\t{render axs}\t{direct}\t{render deps}\t{render strict}"

