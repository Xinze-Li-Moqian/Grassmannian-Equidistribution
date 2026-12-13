---
id: GE-X-abbondandoloMajer
kind: theorem
status: scaffold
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

Let $0\in U\subset E$ be open in a Banach space and $f:U\to f(U)\subset E$ a $C^k$ diffeomorphism, $1\le k\le\omega$, fixing zero hyperbolically with splitting $E^s\oplus E^u$. For every sufficiently small $r>0$, the points remaining in $E(r)$ under all forward iterates and converging to zero form “the graph of a $C^k$ map $w:E^s(r)\to E^u(r)$ such that $w(0)=0$ and $Dw(0)=0$.”

Analytic stable graph near a planar saddle in adapted axes, for sufficiently small radii.

## Conventions

**Normalization.** Use k = ω on the real plane with adapted maximum norm, closed balls and axes in stable, unstable order. For unstable graphs apply the theorem to the inverse.

Checked PDF SHA-256 `853b0e19262d50c888e94a83be44d819791766060b0f4b4a5581bda522e0290e`.

Use exactly the registered binders and strict predicate below. The file header gives the cited edition and specialization.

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
