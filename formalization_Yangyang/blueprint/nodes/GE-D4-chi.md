---
id: GE-D4-chi
kind: definition
status: statement-specified
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:3-4 · overleaf/sections/05-selection.tex:3-4 · paper/sections/06-conclusion.tex:3-15 · paper/sections/04-currents.tex:3-7"
package: geometry
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D4-chi: Euler characteristic of the surface

## Statement

Use integer Euler characteristic via a finite CW model of the compact smooth surface. Derive finite CW type from the given manifold, with no triangulation supplied as a premise.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Proposed definition using pinned Tau Ceti declarations.

Use TauCeti.FiniteCWType.of_isManifold in TauCeti/Geometry/Manifold/Morse/CWModel.lean:576 and TauCeti.eulerChar in TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean at c7c4564a2d2b.

Proposed interface with the common surface context in [the packet](../DRAFT.md).

```lean
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (B M) in
noncomputable def surfaceEuler : ℤ :=
  letI : TauCeti.FiniteCWType M := TauCeti.FiniteCWType.of_isManifold (I := 𝓘(ℝ, B)) M
  TauCeti.eulerChar M
```

## Open issues

- [note] Use the compact boundaryless manifold theorem to derive finite CW type. Do not add this instance to the source-facing hypotheses. The upstream definition is at TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean:172.

## Review log
