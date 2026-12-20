import Lean
import Grassmannian.Paper.Theorem_1_3.Alternative.CriticalTestDensity

open Grassmannian Grassmannian.Surfaces.Alternative
#check SmoothMetric.hasDerivAt_rayArea
#check theorem13_of_continuous_spectrum
#print axioms SmoothMetric.integral_area_conformal
#print axioms SmoothMetric.contDiff_rayArea
#print axioms SmoothMetric.hasDerivAt_rayArea
#print axioms RealizedLengths.pos
#print axioms dense_testAbove_of_critical
#print axioms theorem13_of_continuous_spectrum

#check theorem13_of_surface_widths
#print axioms CriticalSelection.RayMinmax.compare
#print axioms CriticalSelection.RayMinmax.continuous
#print axioms CriticalSelection.firstVariation_of_conformal_speed
#print axioms CriticalSelection.exists_segment_models
#print axioms theorem13_of_ray_minmax
#print axioms theorem13_of_surface_widths
open Lean
private def sourceModule (env : Environment) (n : Name) : String :=
  match env.getModuleIdxFor? n with
  | some j => env.header.moduleNames[j.toNat]!.toString
  | none => "?"

private def ownModule (m : String) : Bool :=
  m.startsWith "Grassmannian." || m == "CriticalTestDensity" || m == "ConformalAreaRay" ||
    m == "GeodesicSegments"

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let root := `Grassmannian.theorem13_of_surface_widths
  let mut seen : Std.HashSet Name := {}
  let mut mods : Std.HashMap String Nat := {}
  let mut todo := #[root]
  let mut i := 0
  let mut old : Array String := #[]
  seen := seen.insert root
  while i < todo.size do
    let n := todo[i]!
    i := i + 1
    let some ci := env.find? n | throwError "missing constant {n}"
    let m := sourceModule env n
    mods := mods.insert m ((mods.getD m 0) + 1)
    if m.contains "StableManifold" || m.contains "Proposition_4_" then
      IO.println s!"REUSED {m} {n}"
    let valdeps := match ci.value? (allowOpaque := true) with
      | some e => e.getUsedConstants
      | none => #[]
    let misc : Array Name := match ci with
      | .inductInfo d => d.ctors.toArray
      | .recInfo d => d.all.toArray
      | _ => #[]
    for ns in #[ci.type.getUsedConstants, valdeps, misc] do
      for k in ns do
        unless seen.contains k || !(ownModule (sourceModule env k)) do
          seen := seen.insert k
          todo := todo.push k
  IO.println s!"ROOT {root} | project declarations {seen.size} | project modules {mods.size}"
  for m in (mods.toList.map Prod.fst).toArray.qsort do
    IO.println s!"MODULE {m} {mods.getD m 0}"
    if m.startsWith "Grassmannian.External." || m.contains "Homoclinic" || m.contains "Birkhoff" ||
       m.contains "AnalyticWaveFront" || m.contains "Theorem_1_4." then
      old := old.push m
  unless old.isEmpty do
    throwError "check monitored dependencies {old}"
  IO.println "No project External, Homoclinic, Birkhoff, AnalyticWaveFront or Theorem_1_4 module among used declarations. StableManifold-directory and legacy proposition names listed under REUSED for individual review."

