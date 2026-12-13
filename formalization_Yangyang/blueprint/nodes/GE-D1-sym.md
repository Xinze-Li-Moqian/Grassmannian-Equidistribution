---
id: GE-D1-sym
kind: definition
status: statement-specified
source: "§1 eq:orbital (overleaf/sections/01-introduction.tex:106) · overleaf/sections/01-introduction.tex:104-111 · paper/sections/01-introduction.tex:154-161"
package: geometry
statement_inputs: [GE-D1-orbitLaw, GE-D1-reverse, GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-D1-sym: Symmetrized orbital probability

## Statement

Average the oriented probability and its image by velocity reversal with weights 1/2, giving η_γ. The unnormalized orbital measure ν_γ is ℓ times η_γ.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbitLaw](GE-D1-orbitLaw.md), [GE-D1-reverse](GE-D1-reverse.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

Existing definition and its local context, proposed for reuse.

```lean
open MeasureTheory Set
namespace GrassmannianEquidistribution
variable {Y Z : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  [TopologicalSpace Z] [MeasurableSpace Z] [BorelSpace Z]
  {φ : Flow ℝ Y} (R : C(Y, Y)) (γ : φ.PeriodicTrajectory)
def symmetrizedOrbit : ProbabilityMeasure Y :=
  midpointProbability (orbitProbability γ) ((orbitProbability γ).map R)
```

- Import `GrassmannianEquidistribution.symmetrizedOrbit` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.midpointProbability` from `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/WeightedProbability.lean:66` at `836d63c`.

## Open issues



## Review log
