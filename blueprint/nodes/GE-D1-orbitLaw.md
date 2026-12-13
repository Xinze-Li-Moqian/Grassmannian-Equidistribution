---
id: GE-D1-orbitLaw
kind: definition
status: statement-specified
source: "§1 eq:orbital (overleaf/sections/01-introduction.tex:106) · overleaf/sections/01-introduction.tex:104-111 · paper/sections/01-introduction.tex:154-161"
package: geometry
statement_inputs: [GE-D1-orbit, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: false
---

# GE-D1-orbitLaw: Oriented orbital probability

## Statement

Push Haar probability on the real parameter circle of length ℓ forward under the periodic trajectory. Each traversal is included.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbit](GE-D1-orbit.md).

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
def orbitProbability : ProbabilityMeasure Y :=
  (@AddCircle.haarAddCircle γ.period _).toProbabilityMeasure.map γ.circleMap
```

- Import `GrassmannianEquidistribution.orbitProbability` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:26` at `836d63c`.

## Open issues



## Review log
