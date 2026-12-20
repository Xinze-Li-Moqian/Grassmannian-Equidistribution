import Lean
import Grassmannian.Paper.Theorem_1_3.Alternative.SupportBridge
import Grassmannian.Paper.Theorem_1_3.Alternative.SmoothRegularity
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Proof

open Lean

-- Audit only. Follow the project declaration graph across public and private
-- bodies. Mathlib and TauCeti are upstream, their axioms are checked separately.
#print axioms Grassmannian.Surface.chartDist
#print axioms Grassmannian.Microlocal.characteristic_of_weak_field
#print axioms Grassmannian.Surface.characteristic_of_weak
#print axioms Grassmannian.Surface.wave_transport
#print axioms Grassmannian.Surfaces.smoothCone
#print axioms Grassmannian.Surfaces.smoothCone_completion
#print axioms Grassmannian.Surfaces.Alternative.regular_of_empty_fiber
#print axioms Grassmannian.Surfaces.Alternative.exists_negative_vertical
#print axioms Grassmannian.Surfaces.Alternative.smooth_of_cone
#print axioms Grassmannian.Surfaces.Alternative.smooth_positive
#print axioms Grassmannian.Surfaces.Alternative.smooth_completion
#print axioms Grassmannian.Surfaces.Alternative.invariant_on_conjugate
#print axioms Grassmannian.Surfaces.positivePart_smooth
#print axioms Grassmannian.Surfaces.derivativeSign
#print axioms Grassmannian.Surfaces.Alternative.support_of_regular
#print axioms Grassmannian.Surfaces.Alternative.support_oriented
#print axioms Grassmannian.Surfaces.Alternative.propagate
#print axioms Grassmannian.Surfaces.regular
#print axioms Grassmannian.Surfaces.positiveJacobi
#print axioms Grassmannian.Surfaces.supportInclusion

private def roots : Array Name := #[
  `Grassmannian.Surface.chartDist,
  `Grassmannian.Microlocal.characteristic_of_weak_field,
  `Grassmannian.Surface.characteristic_of_weak,
  `Grassmannian.Surface.wave_transport,
  `Grassmannian.Surfaces.smoothCone,
  `Grassmannian.Surfaces.smoothCone_completion,
  `Grassmannian.Surfaces.Alternative.regular_of_empty_fiber,
  `Grassmannian.Surfaces.Alternative.exists_negative_vertical,
  `Grassmannian.Surfaces.Alternative.smooth_of_cone,
  `Grassmannian.Surfaces.Alternative.smooth_positive,
  `Grassmannian.Surfaces.Alternative.smooth_completion,
  `Grassmannian.Surfaces.Alternative.invariant_on_conjugate,
  `Grassmannian.Surfaces.positivePart_smooth,
  `Grassmannian.Surfaces.derivativeSign,
  `Grassmannian.Surfaces.Alternative.support_of_regular,
  `Grassmannian.Surfaces.Alternative.support_oriented,
  `Grassmannian.Surfaces.Alternative.propagate,
  `Grassmannian.Surfaces.regular,
  `Grassmannian.Surfaces.positiveJacobi,
  `Grassmannian.Surfaces.supportInclusion]

private def ownCode (env : Environment) (n : Name) : Bool :=
  match env.getModuleIdxFor? n with
  | some j => (`Grassmannian).isPrefixOf env.header.moduleNames[j.toNat]!
  | none => false

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  for root in roots do
    let mut seen : Std.HashSet Name := {}
    let mut todo := #[root]
    let mut i := 0
    let mut matched : Array String := #[]
    seen := seen.insert root
    while i < todo.size do
      let n := todo[i]!
      i := i+1
      let some ci := env.find? n | throwError "missing constant {n}"
      let m := match env.getModuleIdxFor? n with
        | some j => env.header.moduleNames[j.toNat]!.toString
        | none => "?"
      if m.startsWith "Grassmannian.External." ||
        m.startsWith "Grassmannian.Analysis.Microlocal.Analytic" ||
        m.startsWith "Grassmannian.Paper.Theorem_1_3.Lemma_4" ||
        n.toString.endsWith ".positiveJacobi" || n.toString.endsWith ".regular" ||
        n.toString.endsWith ".supportInclusion" || n.toString.endsWith ".regular_glue" ||
        n.toString.endsWith ".jacobi_angular_box" ||
        n.toString.endsWith ".jacobi_local_angle_law" ||
        n.toString.endsWith ".jacobi_borel_angle" then
        matched := matched.push n.toString
      let valdeps := match ci.value? (allowOpaque := true) with
        | some e => e.getUsedConstants
        | none => #[]
      let misc : Array Name := match ci with
        | .inductInfo d => d.ctors.toArray
        | .recInfo d => d.all.toArray
        | _ => #[]
      for ns in #[ci.type.getUsedConstants, valdeps, misc] do
        for k in ns do
          unless seen.contains k || !(ownCode env k) do
            seen := seen.insert k
            todo := todo.push k
    IO.println s!"ROOT {root} | project declarations {seen.size} | monitored declarations {matched.size}"
    for n in matched do
      IO.println s!"  {n}"
