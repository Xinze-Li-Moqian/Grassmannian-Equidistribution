---
id: GE-X-GR-spec
kind: theorem
status: statement-specified
source: "Gelfert–Ruggiero, Corollary 6.4 p. 28 and §6.1 p. 27, arXiv:1703.07455v2"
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

# GE-X-GR-spec: Gelfert–Ruggiero, Corollary 6.4 p. 28 and §6.1 p. 27

## Statement

[Gelfert–Ruggiero, Corollary 6.4 p. 28 and §6.1 p. 27, arXiv:1703.07455v2](https://arxiv.org/pdf/1703.07455v2#page=28)

> Corollary 6.4. If a continuous expansive topologically mixing flow without singular points on a compact metric space has local product structure then the flow has the periodic orbit specification property.
>
> We say that the flow $(ψ_t)_t$ has the periodic orbit specification property if for every $ε > 0$ there is a positive number $T=T(ε)$ such that for any integer $n ≥ 2$, any collection of points $x_0,…,x_n ∈ X$, and any sequence of real numbers $t_0 < t_1 < ⋯ < t_{n+1}$ satisfying $t_{k+1}-t_k ≥ T$ for every $k=0,…,n$, there is a sequence of numbers $r_0,…,r_{n+1}$ having the following properties:
> $r_0=0$ and for every $k=0,…,n$
> 1) $r_{k+1}$ is determined by $x_0,…,x_{k+1}$ and by $t_0,…,t_{k+1}$,
> 2) $|r_{k+1}-r_k| < ε$,
> 3) there is a periodic point $y ∈ X$ with period $τ$ satisfying
> $|τ-(t_{k+1}-t_0)| ≤ (k+1)ε$
> and satisfying for every $ℓ=0,…,k$ and for every $t ∈ [t_ℓ,t_{ℓ+1}-T]$
> $d(ψ_{t+r_ℓ}(y),ψ_{t-t_ℓ}(x_ℓ)) < ε$.

## Conventions

The second quotation is the definition on p. 27, with footnote marker 4 omitted. The transition time depends on the tolerance before the points and block times are chosen.

The quotation normalizes mathematical typography and line breaks. Checked PDF SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`.

### Intended consumers

[GE-S6-spec](GE-S6-spec.md) uses the final prefix with $n=k-1$ for $k≥3$ blocks, the successive shift bounds, the tracing inequality and the period error. Averaging the tests is internal.

## Proof

Outline. External literature obligation. Verify the quoted scope before registration.

## Lean correspondence

No registered signature yet.

## Open issues

Item 1 on p. 27 mentions $x_{n+1}$ at the final index although the list ends at $x_n$. Omit the unused recursive determination clause from the intended specialization. Check the local product hypothesis against the quotient convention.

## Review log
