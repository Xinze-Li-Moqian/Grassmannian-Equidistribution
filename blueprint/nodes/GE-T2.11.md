---
id: GE-T2.11
kind: theorem
status: statement-frozen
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
lean_target: GrassmannianYangyang.externalGenericJets
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalGenericJets
lean_fingerprint: n1:000000001e0d5ad7
---

# GE-T2.11: Theorem 2.11 · Contreras C(i) p. 764 and pp. 763, 766–770

## Statement

[Contreras, Annals 172 (2010), Theorem C(i), pp. 764, 768–770](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=11)

> “Let $G_0$ be the set of $C^4$ riemannian metrics on $M$ such that • The $k$-jet of the Poincaré map of every closed geodesic of $g$ (and its multiples) belongs to $Q$. • All heteroclinic points of hyperbolic closed geodesics of $g$ are transversal. Then (i) $G_0$ contains a residual set in $R^k(M)$ for all $k\ge4$.”

**Reading of the printed jet order.** The “k-jet” in Theorem C(i) on p. 770 means membership after truncation to the 3-jet. The projection by truncation is described on [p. 768](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=9), and Q is defined in the symplectic 3-jet space on pp. 769–770. This is the reading in paper/sections/02-preliminaries.tex:148–155.

Let M be a closed smooth manifold of dimension n+1≥2. For every regularity k∈{4,5,…,∞}, in the Cᵏ topology on Rᵏ(M) there is a residual subset such that for every metric in it, every closed geodesic and every positive multiple has Poincaré 3-jet in Q, and every intersection of the weak stable and unstable manifolds of hyperbolic closed orbits is transverse.

## Conventions

In coordinates take finite intersections of uniform derivative bounds on compact chart subsets, through order k for finite k and through arbitrary finite orders for ∞. Represent a transverse section by a family of unit geodesics at time zero. Its time extension has injective derivative into the unit shell, hence is a local chart by equal dimensions. On the center section pull back dα for α=g(v,dx) to ∑dyⱼ∧dxⱼ, with zⱼ=xⱼ+iyⱼ (Contreras pp. 768–770). Compute weak tangent spaces using C¹ plots continuous in the uniform topology on the entire relevant half-orbit, as in GE-X-contrerasOliveira. Their sum must equal the kernel of the differential of g(v,v)−1, including for the same periodic orbit (pp. 763, 767).

Theorem C(i), pp. 764 and 770. On pp. 768–770, Q consists of symplectic 3-jets fixing zero with simple eigenvalues. For the q conjugate pairs of unit multipliers choose ρⱼ=exp(2πiaⱼ), one per pair. Require ∏ρⱼ^νⱼ≠1 for each ν∈ℤ^q with 1≤∑|νⱼ|≤4. In the symplectic center coordinates of (4), Zⱼ=exp(2πi(aⱼ+∑βⱼₗ|zₗ|²))zⱼ modulo a remainder with zero 3-jet. Require det β≠0, vacuously for q=0. By pp. 763 and 767 the two orbits may coincide. At each intersection the two immersed tangent spaces span the ambient tangent space. Weak manifolds are unions over orbit phases of points converging synchronously in forward or backward time.

**Project application outside the stub.** Take n=1 and k=∞. In the displayed phase convention α=2πa and b=4πβ converts the one-entry twist to α+b|z|²/2. Adjust the chart orientation consistently. Distinct eigenvalues for all powers exclude roots of unity. No entropy assertion is used.

Checked PDF SHA-256 `6bfa8dfc42bebb98f9590907f4ec6f5e5a078b1b08cf18bf0ce8bd8a47731be0`.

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

- [note] For a C⁴ metric the return need only be C³. Use its 3-jet directly. For higher regularity the projection on p. 768 discards higher orders. The smooth topology case is explicit on p. 764.

## Review log
- 2026-12-13 | reviewer: ctx_1a861a7d3a9e | scope: statement | verdict: fail | campaign/reviews/literature-eight-statement-v1.md
- 2026-12-13 | reviewer: ctx_29d951274ecd | scope: statement | verdict: pass | campaign/reviews/literature-seven-statement-v2.md
