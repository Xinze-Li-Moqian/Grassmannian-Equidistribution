import Lean
import GrassmannianEquidistribution

/-!
# Local declaration inventory

Run with `lake env lean scripts/Audit.lean` after building the library.
Use the full imported environment to include private declarations and generated
helpers. Each output row records an owner, a name, the declaration kind, the
axioms, the local constants and the Tau Ceti constants used by the type or value.
-/

open Lean

run_cmd do
  let env ← getEnv
  let root := `GrassmannianEquidistribution
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let render := fun ns : Array Name =>
    String.intercalate "," ((ns.map toString).qsort (· < ·)).toList
  let mut owners : NameSet := {}
  for mod in env.header.moduleNames, data in env.header.moduleData do
    if [`ExternalInputs, `GrassmannianYangyang, `GrassmannianPorted].any (·.isPrefixOf mod) then
      throwError "non-strict module in strict closure: {mod}"
    unless root.isPrefixOf mod do continue
    unless data.isModule do throwError "missing module header in {mod}"
    for n in data.constNames, ci in data.constants do
      if owners.contains n then
        -- Two import branches can request the same generated equation lemma.
        -- Only auto-generated reserved names without a source range may coincide.
        let mut written := false
        for i in [:env.header.moduleNames.size] do
          if (declRangeExt.getModuleEntries env i).any (·.1 == n) then
            written := true
            break
        if written || !isReservedName env n then throwError "duplicate owner for {n}"
        continue
      owners := owners.insert n
      let kind := match ci with
        | .thmInfo _ => "thm"
        | .defnInfo _ => "def"
        | .inductInfo _ => "inductive"
        | .ctorInfo _ => "ctor"
        | .recInfo _ => "rec"
        | .opaqueInfo _ => "opaque"
        | .axiomInfo _ => "axiom"
        | .quotInfo _ => "quot"
      let axs ← collectAxioms n
      unless axs.all allowed.contains do throwError "unexpected axiom in {n}: {axs}"
      let mut project := #[]
      let mut upstream := #[]
      for d in ci.getUsedConstantsAsSet do
        if d == n then continue
        if let some i := env.getModuleIdxFor? d then
          let dep := env.header.moduleNames[i.toNat]!
          if root.isPrefixOf dep then project := project.push d
          if (`TauCeti).isPrefixOf dep then upstream := upstream.push d
      IO.println s!"{mod}\t{n}\t{kind}\t{render axs}\t{render project}\t{render upstream}"
