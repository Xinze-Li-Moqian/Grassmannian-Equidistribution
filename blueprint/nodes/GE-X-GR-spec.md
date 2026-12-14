---
id: GE-X-GR-spec
kind: theorem
status: statement-frozen
source: "Gelfert–Ruggiero, Theorem A pp. 3–4, Theorem 5.1(i), (iv), (vii) pp. 19–20, §6.1 pp. 26–27 and Corollary 6.4 p. 28, arXiv:1703.07455v2"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalGRSpec
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalGRSpec
lean_fingerprint: n1:000000001261cb08
---

# GE-X-GR-spec: Gelfert–Ruggiero, Theorem A pp. 3–4, Theorem 5.1(i), (iv), (vii) pp. 19–20, §6.1 pp. 26–27 and Corollary 6.4 p. 28

## Statement

For a $C^\infty$ closed connected surface without focal points of genus $>1$, the quotient flow $\psi_t$ on $X=T_1M/\sim$ (p. 10) has the periodic orbit specification property of p. 27 (items 2–3, omitting item 1).

This specialization combines [Theorem A](https://arxiv.org/pdf/1703.07455v2#page=3), [Theorem 5.1(i), (iv), (vii)](https://arxiv.org/pdf/1703.07455v2#page=19) and Corollary 6.4 for the [Section 4 quotient](https://arxiv.org/pdf/1703.07455v2#page=10). In [§6.1, p. 26](https://arxiv.org/pdf/1703.07455v2#page=26), the authors write “we have in mind the quotient flow defined in Section 4”.

[Gelfert–Ruggiero, Theorem A pp. 3–4, Theorem 5.1(i), (iv), (vii) pp. 19–20, §6.1 pp. 26–27 and Corollary 6.4 p. 28, arXiv:1703.07455v2](https://arxiv.org/pdf/1703.07455v2#page=28)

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

The text following Corollary 6.4 quotes the definition on p. 27, with footnote marker 4 omitted. The proof on pp. 27–28 takes $k=1,…,n$, including $k=n$. Only item 1 refers to the nonexistent $x_{n+1}$ at that index. This typo does not affect items 2–3, and the recursive determination in item 1 is dropped. The transition time depends on the tolerance before the points and block times are chosen.

The quotation normalizes mathematical typography and line breaks. Checked PDF SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`.

### Intended consumers

[GE-S6-spec](GE-S6-spec.md) uses the final prefix with $n=k-1$ for $k≥3$ blocks, the successive shift bounds, the tracing inequality and the period error. Averaging the tests is internal.

## Proof

External literature input. The owner checked the revised citation in msg_30dbb9666cb9.

## Lean correspondence

`GrassmannianYangyang.externalGRSpec`

The input is restricted to the Section 4 quotient. Only the prefixes through index $n$ of the points and through $n+1$ of the times and shifts are used. The shifts are common to every prefix. The tracing point and its period may depend on the prefix. Item 1 is omitted. The lifted stable condition uses the forward Busemann function along the entire second geodesic, with value $-u$ at time $u$. This expresses the negative unit gradient trajectory through level zero (GR §2.1, p. 6). Passing to a single level condition for bi-asymptotic lifts remains internal.

## Open issues

This specialization rests on Gelfert–Ruggiero’s claim that their quotient has local product structure in the sense required by Thomas [44]. The printed definition on p. 19 is defective because a small shift need not be unique. The restricted orbit statement alone does not establish the hypothesis needed by Thomas.

## Review log
- 2026-12-14 | reviewer: owner | scope: statement | verdict: pass | campaign/reviews/owner-citation-check-v1.md (msg_30dbb9666cb9, citation scope)
- 2026-12-14 | reviewer: ctx_57fa6171612a | scope: statement | verdict: pass | campaign/reviews/literature-quotientflow-statement-v1.md
