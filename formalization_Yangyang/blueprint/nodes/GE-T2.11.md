---
id: GE-T2.11
kind: theorem
status: scaffold
source: "§2 Theorem 2.11 · Contreras C(i) p. 764 and pp. 763, 766–770 · thm:generic-dynamics (overleaf/sections/02-preliminaries.tex:318) · overleaf/sections/02-preliminaries.tex:318-329 · paper/sections/02-preliminaries.tex:140-159"
package: literature
statement_inputs: [GE-D2-jet, GE-D2-KS, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
---

# GE-T2.11: Theorem 2.11 · Contreras C(i) p. 764 and pp. 763, 766–770

## Statement

On any closed surface, possibly nonorientable, a $C^\infty$-residual
set of metrics satisfies the above transversality condition. Every
closed geodesic and all its iterates have simple multipliers. At
elliptic returns each multiplier $\lambda$ satisfies $\lambda^j\ne1$
for $1\le j\le4$ and the first Birkhoff coefficient is nonzero.

## Conventions

Use exactly the registered binders and strict predicate below. The file header gives the cited edition and specialization.

See [GE-D2-jet](GE-D2-jet.md), [GE-D2-KS](GE-D2-KS.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open GrassmannianEquidistribution
open scoped ContDiff Manifold
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
variable (B M) in
theorem contreras : External.Contreras B M
```

Predicate body in its original local context.

```lean
def External.Contreras : Prop :=
  Module.finrank ℝ B = 2 → ∀ᶠ g in residual (SmoothMetric B M),
    g.GenericJets ∧ g.TransverseIntersections
```

- Adapt `ExternalInputs.contreras` from `formalization/ExternalInputs/Contreras.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.External.Contreras` from `formalization/GrassmannianEquidistribution/Paper/External/Contreras.lean:27` at `836d63c`.

## Open issues



## Review log
