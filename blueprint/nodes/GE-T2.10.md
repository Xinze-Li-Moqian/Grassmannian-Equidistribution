---
id: GE-T2.10
kind: theorem
status: statement-frozen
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
lean_target: GrassmannianYangyang.externalUniqueContinuation
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalUniqueContinuation
lean_fingerprint: n1:00000000dbab2994
---

# GE-T2.10: Theorem 2.10 · Strohmaier–Witten Prop. D.2, v2 p. 36

## Statement

[Strohmaier–Witten, 2302.02709v2, Proposition D.2, p. 36](https://arxiv.org/pdf/2302.02709v2#page=36)

> “Unique continuation holds across any hypersurface for the class of distributions $u\in\mathcal D'(M)$ satisfying $\mathrm{WF}_a(u)\cap-\mathrm{WF}_a(u)=\varnothing$. In particular, if $M$ is connected and such a $u\in\mathcal D'(M),\mathrm{WF}_a(u)\cap-\mathrm{WF}_a(u)=\varnothing$ vanishes on a non-empty open subset of $M$, then $u$ must vanish identically.”

Let M be a real-analytic manifold. For every codimension-one hypersurface S and x∈S there is a neighborhood U split by S into two connected sides U₋,U₊ such that every u∈D′(M) with WFₐ(u)∩(−WFₐ(u))=∅ and u|U₋=0 vanishes in a neighborhood of S∩U in U. In particular, if M is connected, for every u satisfying this wavefront condition, vanishing on any nonempty open subset implies u=0 on M.

## Conventions

For a distribution density use compactly supported function tests pulled back by the chart and extended by zero. The corresponding scalar reading uses coordinate volume. A change of analytic coordinates introduces a nowhere-zero analytic absolute Jacobian, which preserves wavefront directions by applying the order-zero rule to the multiplier and its reciprocal. The inverse-transpose cotangent map commutes with negation. In a local defining function ρ with dρ≠0 take the two sides ρ<0 and ρ>0, interchanging them by −ρ (Appendix D, p. 36).

Use the local definition at the start of Appendix D p. 36. Both choices of side are allowed. Negation sends (x,ξ) to (x,−ξ) in the punctured real cotangent bundle. Distributional vanishing on an open set means annihilating every smooth test supported compactly there.

**Project application outside the stub.** Use only the connected-manifold consequence. Verify connectedness, analytic charts, the chart criterion and the exclusion of opposite covectors for the distribution at hand.

Checked PDF SHA-256 `b04fe2d6e7f7b01f89daca0b2f125878fb6493dd25fb1e7919c09eafec1947cb`.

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

None concerning the cited statement. The project application remains to be verified separately.

## Review log
- 2026-12-13 | reviewer: ctx_29d951274ecd | scope: statement | verdict: pass | campaign/reviews/literature-seven-statement-v2.md
