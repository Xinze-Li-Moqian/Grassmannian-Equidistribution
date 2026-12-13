---
id: GE-X-abbondandoloMajer
kind: theorem
status: statement-specified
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
---

# GE-X-abbondandoloMajer: Abbondandolo–Majer Thm. 3.1, arXiv math/0506292v2 pp. 9–10

## Statement

[Abbondandolo–Majer, math/0506292v2, pp. 9–10, Theorem 3.1](https://arxiv.org/pdf/math/0506292v2#page=10)

> “Let $U$ be an open neighborhood of $0$ in the Banach space $E$, $f:U\to f(U)\subset E$ be a $C^k$ diffeomorphism, $1\le k\le\omega$, having $0$ as a hyperbolic fixed point, inducing the splitting $E=E^s\oplus E^u$. If $r>0$ is small enough, then $W^s_{\mathrm{loc},r}(0)$ is the graph of a $C^k$ map $w:E^s(r)\to E^u(r)$ such that $w(0)=0$ and $Dw(0)=0$.”

## Conventions

**Normalization.** Use k = ω on the real plane with adapted maximum norm, closed balls and axes in stable, unstable order. For unstable graphs apply the theorem to the inverse.

Checked PDF SHA-256 `853b0e19262d50c888e94a83be44d819791766060b0f4b4a5581bda522e0290e`.

The quotation uses the cited edition with mathematical typography normalized. The specialization in the registered predicate is the external obligation.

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



## Review log
