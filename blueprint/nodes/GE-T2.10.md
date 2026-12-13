---
id: GE-T2.10
kind: theorem
status: statement-specified
source: "§2 Theorem 2.10 · Strohmaier–Witten Prop. D.2, v2 p. 36 · thm:unique-continuation (overleaf/sections/02-preliminaries.tex:287) · overleaf/sections/02-preliminaries.tex:286-294 · paper/sections/02-preliminaries.tex:258-265"
package: literature
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
---

# GE-T2.10: Theorem 2.10 · Strohmaier–Witten Prop. D.2, v2 p. 36

## Statement

[Strohmaier–Witten, 2302.02709v2, Proposition D.2, p. 36](https://arxiv.org/pdf/2302.02709v2#page=36)

> “Unique continuation holds across any hypersurface for the class of distributions $u\in\mathcal D'(M)$ satisfying $\mathrm{WF}_a(u)\cap-\mathrm{WF}_a(u)=\varnothing$. In particular, if $M$ is connected and such a $u\in\mathcal D'(M),\mathrm{WF}_a(u)\cap-\mathrm{WF}_a(u)=\varnothing$ vanishes on a non-empty open subset of $M$, then $u$ must vanish identically.”

Let $Z$ be a connected real-analytic manifold and
$u\in\mathcal D'(Z)$. If
$$
 \mathrm{WF}_A(u)\cap\bigl(-\mathrm{WF}_A(u)\bigr)=\varnothing
$$
and $u$ vanishes on a nonempty open subset of $Z$, then $u=0$ on $Z$.

## Conventions

**Normalization.** Use only the connected real-analytic manifold consequence. Negation acts on covectors, keeping their basepoints fixed. No smooth wavefront substitute is used.

Checked PDF SHA-256 `b04fe2d6e7f7b01f89daca0b2f125878fb6493dd25fb1e7919c09eafec1947cb`.

The quotation uses the cited edition with mathematical typography normalized. The specialization in the registered predicate is the external obligation.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open Bundle Set TauCeti
open scoped Manifold ContDiff
open GrassmannianEquidistribution
namespace ExternalInputs
variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N]
  [MeasurableSpace E] [BorelSpace E]
variable (E N) in
theorem strohmaierWitten : External.StrohmaierWitten E N
```

Predicate body in its original local context.

```lean
def External.StrohmaierWitten : Prop :=
  ∀ [ConnectedSpace N] [SecondCountableTopology N],
  ∀ u : ScalarDistribution E N, (∀ q ∈ u.analyticWaveFrontSet,
      (⟨q.proj,-q.snd⟩ : CotangentBundle IE N) ∉ u.analyticWaveFrontSet) →
    ∀ U : Set N, IsOpen U → U.Nonempty →
      (∀ ρ : Dens, closure {x | ρ x ≠ 0} ⊆ U → u ρ = 0) → u = 0
```

- Adapt `ExternalInputs.strohmaierWitten` from `formalization/ExternalInputs/StrohmaierWitten.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.External.StrohmaierWitten` from `formalization/GrassmannianEquidistribution/Paper/External/StrohmaierWitten.lean:31` at `836d63c`.

## Open issues



## Review log
