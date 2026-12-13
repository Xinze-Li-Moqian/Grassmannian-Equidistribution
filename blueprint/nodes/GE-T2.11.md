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

[Contreras, Annals 172 (2010), Theorem C(i), pp. 764, 769–770](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=11)

For the $C^4$ metrics $\mathcal G_0$ whose return jets lie in $Q$ at every closed geodesic and multiple and whose hyperbolic heteroclinic intersections are transverse, “$\mathcal G_0$ contains a residual set in $\mathcal R^k(M)$ for all $k\ge4$.” The three conditions on $Q$ are simple spectrum, the order-four elementary condition on unit eigenvalues, and nonsingularity of the twist matrix.

On any closed surface, possibly nonorientable, a $C^\infty$-residual
set of metrics has transverse intersections of stable and unstable manifolds of hyperbolic closed orbits, including off-orbit homoclinics. Every
closed geodesic and all its iterates have simple multipliers. At
elliptic returns each multiplier $\lambda$ satisfies $\lambda^j\ne1$
for $1\le j\le4$ and the first Birkhoff coefficient is nonzero.

## Conventions

**Normalization.** Use k = ∞ as stated on p. 764, including iterates, and the orbit-intersection convention of pp. 763, 766–767. In dimension two the elliptic twist matrix has one entry. The conjugate pair satisfies the single-angle nonresonance condition. No entropy assertion is used.

Checked PDF SHA-256 `6bfa8dfc42bebb98f9590907f4ec6f5e5a078b1b08cf18bf0ce8bd8a47731be0`.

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
