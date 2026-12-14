import Lean
import GrassmannianEquidistribution
import ExternalInputs
import GrassmannianYangyang

/-!
Check that all three libraries load together. Follow elaborated declarations,
including private proofs, to report the assumptions used by each main result.
-/

section Compatibility

open GrassmannianEquidistribution Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

-- Check all three proofs against the same exact-vector statement.
private def ClosesAt (g : SmoothMetric B M) (z : g.Sphere) : Prop :=
  ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
    ∀ j, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
      ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u

example (g : SmoothMetric B M) (z : g.Sphere) : ClosesAt g z :=
  GrassmannianYangyang.corollary12 g z

example (g : SmoothMetric B M) (z : g.Sphere) : ClosesAt g z := by
  refine corollary12_of_main ?_ g z
  filter_upwards [GrassmannianYangyang.theorem11 (B := B) (M := M)] with h hh
  obtain ⟨γ, hγ, _⟩ := hh
  exact ⟨γ, hγ⟩

example (g : SmoothMetric B M) (z : g.Sphere) : ClosesAt g z :=
  ExternalInputs.closing_of_individual (GrassmannianYangyang.theorem14 (B := B) (M := M)) g z

end Compatibility

open Lean

run_cmd do
  let env ← getEnv
  for mod in env.header.moduleNames do
    if (`GrassmannianPorted).isPrefixOf mod || (`GrassmannianYangyang.Drafts).isPrefixOf mod then
      throwError "unexpected module in joint import: {mod}"
  for target in [``GrassmannianYangyang.theorem11, ``GrassmannianYangyang.corollary12,
                 ``GrassmannianYangyang.theorem13, ``GrassmannianYangyang.theorem14] do
    let mut todo := [target]
    let mut seen : NameSet := {}
    let mut holes : Array String := #[]
    while !todo.isEmpty do
      let n := todo.head!
      todo := todo.tail!
      if seen.contains n then continue
      seen := seen.insert n
      let some ci := env.find? n | throwError "missing declaration {n}"
      for d in ci.getUsedConstantsAsSet do
        if d == ``sorryAx then
          let some i := env.getModuleIdxFor? n | throwError "missing owner for {n}"
          let mod := env.header.moduleNames[i.toNat]!
          unless (`GrassmannianYangyang.Frozen.Paper).isPrefixOf mod do
            throwError "unexpected placeholder in {mod}: {n}"
          holes := holes.push n.toString
        if let some i := env.getModuleIdxFor? d then
          let mod := env.header.moduleNames[i.toNat]!
          if (`ExternalInputs).isPrefixOf mod then
            throwError "unexpected dependency on {mod} in {n}"
          if (`GrassmannianYangyang).isPrefixOf mod then todo := d :: todo
    let axs ← collectAxioms target
    unless axs.all [``propext, ``Classical.choice, ``Quot.sound, ``sorryAx].contains do
      throwError "unexpected axiom in {target}: {axs}"
    unless axs.contains ``sorryAx == !holes.isEmpty do
      throwError "unaccounted placeholder in {target}"
    IO.println s!"{target} depends on {holes.size} placeholders: {holes.qsort (· < ·)}"
