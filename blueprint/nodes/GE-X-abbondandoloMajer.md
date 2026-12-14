---
id: GE-X-abbondandoloMajer
kind: theorem
status: statement-frozen
source: "Abbondandolo–Majer Thm. 3.1, arXiv math/0506292v2 pp. 9–10 · paper/sections/03-conjugate-points.tex:176-181"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalStableGraph
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalStableGraph
lean_fingerprint: n1:0000000065dbeee7
---

# GE-X-abbondandoloMajer: Abbondandolo–Majer Thm. 3.1, arXiv math/0506292v2 pp. 9–10

## Statement

[Abbondandolo–Majer, math/0506292v2, pp. 9–10, Theorem 3.1](https://arxiv.org/pdf/math/0506292v2#page=10)

> “Let $U$ be an open neighborhood of $0$ in the Banach space $E$, $f:U\to f(U)\subset E$ be a $C^k$ diffeomorphism, $1\le k\le\omega$, having $0$ as a hyperbolic fixed point, inducing the splitting $E=E^s\oplus E^u$. If $r>0$ is small enough, then $W^s_{\mathrm{loc},r}(0)$ is the graph of a $C^k$ map $w:E^s(r)\to E^u(r)$ such that $w(0)=0$ and $Dw(0)=0$.”

Let E be a Banach space, U an open neighborhood of 0, f:U→f(U)⊂E a Cᵏ diffeomorphism onto an open set, k a positive integer, ∞ or ω, f(0)=0 and T=Df(0) hyperbolic. In an adapted norm there is r₀>0 such that for each 0<r≤r₀ the closed ball E(r) lies in U and there exists a Cᵏ map w:Eˢ(r)→Eᵘ(r) with w(0)=0 and Dw(0)=0. Its graph equals the set of p whose forward iterates are all defined, lie in E(r) for every j≥0 and converge to 0.

## Conventions

Hyperbolicity excludes unit-circle spectrum. Eˢ,Eᵘ are the spectral subspaces inside and outside the unit circle. Use an equivalent maximum norm on their sum with both T|Eˢ and T⁻¹|Eᵘ bounded by a common λ<1. The radii use closed balls, as in (2) and the definition preceding (4), p. 9. C^ω means analytic. The graph is {x+w(x)}.

**Project application outside the stub.** Use the real plane with stable and unstable axes, k=ω, and restrict to a smaller open disk to avoid boundary regularity conventions. Apply the same result to the inverse for unstable graphs. This theorem addresses one map at a time.

Checked PDF SHA-256 `853b0e19262d50c888e94a83be44d819791766060b0f4b4a5581bda522e0290e`.

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open GrassmannianEquidistribution
namespace ExternalInputs
theorem abbondandoloMajer : External.AbbondandoloMajer
```

Predicate body in its original local context.

```lean
def External.AbbondandoloMajer : Prop :=
  ∀ (f : OpenPartialHomeomorph P P) (U : Set P), IsOpen U → 0 ∈ U → U ⊆ f.source →
    AnalyticOnNhd ℝ f U → AnalyticOnNhd ℝ f.symm (f '' U) → f 0 = 0 →
    DiagonalSaddle f → AdaptedAxes f → ∀ᶠ r in 𝓝[>] (0 : ℝ), ∃ w, StableGraph f r w
```

- Adapt `ExternalInputs.abbondandoloMajer` from `formalization/ExternalInputs/AbbondandoloMajer.lean:25` at `836d63c`.
- Import `GrassmannianEquidistribution.External.AbbondandoloMajer` from `formalization/GrassmannianEquidistribution/Paper/External/AbbondandoloMajer.lean:54` at `836d63c`.

## Open issues

None concerning the cited statement. The project application remains to be verified separately.

## Review log
- 2026-12-13 | reviewer: ctx_1a861a7d3a9e | scope: statement | verdict: pass | campaign/reviews/literature-eight-statement-v1.md
