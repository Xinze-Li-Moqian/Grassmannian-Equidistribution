---
id: GE-X-BLP-genusZero
kind: theorem
status: statement-frozen
source: "Bohr–Lefeuvre–Paternain, Lemma 2.2(i), p. 9, arXiv:2301.07391v3"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D2-mode, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalBLPGenusZero
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalBLPGenusZero
lean_fingerprint: n1:00000000e20687f0
---

# GE-X-BLP-genusZero: Bohr–Lefeuvre–Paternain, Lemma 2.2(i), p. 9

## Statement

[Bohr–Lefeuvre–Paternain, Lemma 2.2(i), p. 9, arXiv:2301.07391v3](https://arxiv.org/pdf/2301.07391v3#page=9)

> Lemma 2.2. Let $M$ be a closed oriented surface of genus $g≥0$. Then, the following holds:
> (i) If $g=0$, then for all $k ∈ ℤ$,
> - $\dim\ker η_+|_{C^∞(M,Ω_k)}=(2k+1)_+$,
> - $\dim\ker η_-|_{C^∞(M,Ω_k)}=(1-2k)_+$.

## Conventions

Only part (i) is quoted. The positive part is $a_+=\max(a,0)$. The domain consists of smooth sections of $\Omega_k = \ker(V-ik)$, isomorphic to $\kappa^{\otimes k}$ (fibre degree $k$).

The quotation normalizes mathematical typography and line breaks. Checked PDF SHA-256 `897afa2d1b5176f5194d1662d98d43592178cf92311795536bd84e382e2cb774`.

### Intended consumers

[GE-S6-inject](GE-S6-inject.md) uses vanishing of the smooth lowering kernel for every $k≥1$. Passing from distributional solutions to smooth sections by elliptic regularity and matching the mode signs remain internal.

## Proof

External literature input. The owner checked the quoted statement in msg_fec860923d5f.

## Lean correspondence

`GrassmannianYangyang.externalBLPGenusZero`

The two complex kernels are submodules of functions on the unit bundle. Membership imposes smoothness and the vertical eigenvalue $ik$. With horizontal derivative $[V,X]$, the raising sign is minus and the lowering sign is plus. A basis indexed by $\mathrm{Fin}(a.\mathrm{toNat})$ expresses finite dimension $a_+$ even when the kernel is zero.

## Open issues



## Review log
- 2026-12-14 | reviewer: owner | scope: statement | verdict: pass | campaign/reviews/owner-citation-check-v1.md
- 2026-12-14 | reviewer: ctx_a97267b33ce0 | scope: statement | verdict: pass | campaign/reviews/literature-cleared-statement-v1.md
