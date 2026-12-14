---
id: GE-X-Han
kind: theorem
status: statement-frozen
source: "Xiaolong Han, Theorem 1.1 p. 3 and equation (1.1) p. 2, arXiv:2611.18817v1"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D1-liouville, GE-D1-normal]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalHan
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalHan
lean_fingerprint: n1:00000000c36354c1
---

# GE-X-Han: Xiaolong Han, Theorem 1.1 p. 3 and equation (1.1) p. 2

## Statement

[Xiaolong Han, Theorem 1.1 p. 3 and equation (1.1) p. 2, arXiv:2611.18817v1](https://arxiv.org/pdf/2611.18817v1#page=3)

> Theorem 1.1 (Invariant measures with uniform projection on surfaces). Let $M$ be a connected complete oriented Riemannian surface of finite area. Suppose that the geodesic flow is ergodic with respect to $d\mathrm{Vol}_L$. If a probability measure $μ$ on $SM$ satisfies (1.1), then $μ=d\mathrm{Vol}_L$.
>
> $(a_t)_*μ=μ$ for $t ∈ ℝ$ and $Π_*μ=d\mathrm{Vol}_M$. (1.1)

## Conventions

Page 1 denotes the geodesic flow by $a_t$ and the base projection by $Π$. Both Liouville measure and Riemannian volume are normalized. Equation (1.1) requires no reversal invariance.

The quotation normalizes mathematical typography and line breaks. Checked PDF SHA-256 `13aad5a6e960d2a257b4fd16cd417a5dd9b8b09797d38823d02a462ecba4a3a3`.

### Intended consumers

[GE-S1-nonpositive](GE-S1-nonpositive.md) uses uniqueness on the oriented surface for each admissible probability. Descent through the orientation cover and the sequence implication remain internal.

## Proof

External literature input. The owner checked the quoted statement in msg_fec860923d5f.

## Lean correspondence

`GrassmannianYangyang.externalHan`

The closed smooth surface is complete and has finite area. The ergodicity premise uses the full flow. The probability has normalized base marginal and is invariant under every time map. No flip symmetry is assumed.

## Open issues



## Review log
- 2026-12-14 | reviewer: owner | scope: statement | verdict: pass | campaign/reviews/owner-citation-check-v1.md
- 2026-12-14 | reviewer: ctx_a97267b33ce0 | scope: statement | verdict: pass | campaign/reviews/literature-cleared-statement-v1.md
