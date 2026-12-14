---
id: GE-X-GR-model
kind: theorem
status: statement-specified
source: "Gelfert–Ruggiero, Theorem A pp. 3–4, Definition 4.1 and Proposition 4.2 p. 10, Theorem 4.3 p. 11, Theorem 5.1(i), (iv), (vii) pp. 19–20, arXiv:1703.07455v2"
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

# GE-X-GR-model: Gelfert–Ruggiero, Theorem A pp. 3–4, Definition 4.1 and Proposition 4.2 p. 10, Theorem 4.3 p. 11, Theorem 5.1(i), (iv), (vii) pp. 19–20

## Statement

[Gelfert–Ruggiero, Theorem A pp. 3–4, Definition 4.1 and Proposition 4.2 p. 10, Theorem 4.3 p. 11, Theorem 5.1(i), (iv), (vii) pp. 19–20, arXiv:1703.07455v2](https://arxiv.org/pdf/1703.07455v2#page=3)

> Theorem A. Let $(M,g)$ be a $C^∞$ compact connected boundaryless surface without focal points and genus greater than one. Let $φ_t:T_1M → T_1M$ be its geodesic flow.
> Then there exists a compact 3-manifold $X$ diffeomorphic to $T_1M$ and a continuous flow $ψ_t:X → X$ which is expansive and has a local product structure such that $φ_t$ is time-preserving semi-conjugate to $ψ_t$.
>
> Definition 4.1. Two points $θ,η ∈ T_1M$ are related $θ ∼ η$ if, and only if,
> - $η ∈ 𝓕^s(θ)$
> - if $\bar θ$ is any lift of $θ$ and $\bar η$ a lift of $η$ satisfying $\bar η ∈ \widetilde{𝓕}^s(\bar θ)$, then the geodesics $γ_{\bar θ}$ and $γ_{\bar η}$ are bi-asymptotic.
>
> Proposition 4.2. The geodesic flow $φ_t:T_1M → T_1M$ and the quotient flow $ψ_t:X → X$ are time-preserving semi-conjugate by means of the quotient map $χ$.
>
> Theorem 4.3. Let $(M,g)$ be a compact surface without focal points. Then the quotient space $X$ is a compact topological 3-manifold. In particular, $X$ admits a smooth 3-dimensional structure where the quotient flow $ψ_t$ is continuous.
>
> Theorem 5.1. The quotient flow $ψ_t:X → X$ has the following properties:
> (i) The flow is expansive.
> […]
> (iv) If $(p,v) ≠ (q,-w)$ then the center stable set of $[(q,w)]$ intersects the center unstable set of $[(p,v)]$ at a single orbit of $ψ_t$. In particular, the flow has a local product structure.
> […]
> (vii) The flow is topologically mixing.

## Conventions

Use the quotient $X=T_1M/∼$ of p. 10, with $χ(θ)=[θ]$ and $ψ_t([θ])=[φ_t(θ)]$. The excerpts of Theorem 5.1 refer to this same flow.

The quotation normalizes mathematical typography and line breaks. Checked PDF SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`.

### Intended consumers

[GE-S6-quotient](GE-S6-quotient.md) uses compact metrizability, the time-preserving quotient, expansivity, local product structure and topological mixing. The translation of the stable-leaf condition to a Busemann level belongs to the consumer.

## Proof

Outline. External literature obligation. Verify the quoted scope before registration.

## Lean correspondence

No registered signature yet.

## Open issues

Check the precise local product predicate before freeze. Page 19 requires a unique small shift, whereas Theorem 5.1(iv) speaks of a single orbit. For coincident points, arbitrarily small shifts keep the two trajectories uniformly close on a compact flow. Do not silently equate these predicates.

## Review log
