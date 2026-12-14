---
id: GE-D4-chi
kind: definition
status: audited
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
lean_target: GrassmannianYangyang.surfaceEuler
lean_module: GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
lean_fingerprint: n1:00000000a918a342:00000000d6143a5d
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D4-chi: Euler characteristic of the surface

## Statement

Use integer Euler characteristic via a finite CW model of the compact smooth surface. Derive finite CW type from the given manifold, with no triangulation supplied as a premise.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.surfaceEuler` in `GrassmannianYangyang.Frozen.Geometry.SurfaceEuler`. The compact manifold theorem supplies finite CW type.

Use TauCeti.FiniteCWType.of_isManifold in TauCeti/Geometry/Manifold/Morse/CWModel.lean:576 and TauCeti.eulerChar in TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean at c7c4564a2d2b.

```lean consumer-uses
noncomputable section
open Module
open scoped ContDiff Manifold
open GrassmannianYangyang
universe u v
example (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] : Prop :=
  0 ≤ surfaceEuler B M
end
```

## Open issues

- [note] Use the compact boundaryless manifold theorem to derive finite CW type. Do not add this instance to the source-facing hypotheses. The upstream definition is at TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean:172.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
