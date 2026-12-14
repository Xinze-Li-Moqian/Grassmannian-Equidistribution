---
id: GE-X-GR-model
kind: theorem
status: statement-frozen
source: "Gelfert–Ruggiero, Theorem A pp. 3–4, Definition 4.1 and Proposition 4.2 p. 10, Theorem 4.3 p. 11, Theorem 5.1(i), (iv), (vii) pp. 19–20, Definition 1.1 p. 2, Remark 4.9 pp. 18–19, Lemma 5.9 p. 25, arXiv:1703.07455v2"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalGRModel
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalGRModel
lean_fingerprint: n1:00000000d7a3551c
---

# GE-X-GR-model: Gelfert–Ruggiero, Theorem A pp. 3–4, Definition 4.1 and Proposition 4.2 p. 10, Theorem 4.3 p. 11, Theorem 5.1(i), (iv), (vii) pp. 19–20

## Statement

[Gelfert–Ruggiero, Theorem A pp. 3–4, Definition 4.1 and Proposition 4.2 p. 10, Theorem 4.3 p. 11, Theorem 5.1(i), (iv), (vii) pp. 19–20, Definition 1.1 p. 2, Remark 4.9 pp. 18–19, Lemma 5.9 p. 25, arXiv:1703.07455v2](https://arxiv.org/pdf/1703.07455v2#page=3)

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

[Definition 1.1, p. 2](https://arxiv.org/pdf/1703.07455v2#page=2) (footnote marker omitted)

> Definition 1.1. A continuous flow $ψ_t:X → X$ without singular points on a metric space $(X,d)$ is expansive if there exists $ε>0$ such that for every $x∈X$ and for every $y∈X$ for which there exists a continuous surjective function $ρ:ℝ → ℝ$ with $ρ(0)=0$ satisfying
> $d(ψ_t(x),ψ_{ρ(t)}(y)) ≤ ε$
> for every $t∈ℝ$ we have $ψ_{t(y)}(x)=y$ for some $|t(y)|<ε$. We call such $ε$ an expansivity constant.

[Remark 4.9, pp. 18–19](https://arxiv.org/pdf/1703.07455v2#page=18) (excerpt)

> By the definitions of $\bar X$ and $X$, it is straightforward to see that the map
> $\bar Π: \bar X → X$, $\bar Π(\bar χ(\bar θ))=χ(\bar π(\bar θ))$
> is a covering map, where $\bar π:T_1\widetilde M → T_1M$ is the natural projection and $χ:T_1M → X$ and $\bar χ:T_1\widetilde M → \bar X$ are the quotient maps inducing the quotient spaces. The pullback $\bar d$ of $d$ to $\bar X$ by $\bar Π$ provides a structure of a complete metric space $(\bar X,\bar d)$ locally isometric to $(X,d)$.

[Lemma 5.9, p. 25](https://arxiv.org/pdf/1703.07455v2#page=25)

> Lemma 5.9. Given $\bar θ=(p,v)∈T_1\widetilde M$, for every $\bar η=(q,w)∈T_1\widetilde M$ such that $(q,-w)≠(p,v)$ the set $\widetilde W^{cs}([\bar η]) ∩ \widetilde W^{cu}([\bar θ])$ consists of a single orbit of $\bar ψ_t$.

## Conventions

Local product structure in Theorems A and 5.1(iv) excludes the uniqueness of $\tau$ in the printed predicate on p. 19. We import two assertions. (a) For nearby $x,y$ the local sets $W^{cs}_\varepsilon(\psi_\tau x)$ and $W^{cu}_\varepsilon(y)$ meet for some $|\tau|\leq\varepsilon$. (b) That intersection lies in one $\psi$-orbit by Lemma 5.9 on the cover $\bar X$, carried to $X$ through $\bar\Pi$ for $\varepsilon$ below the covering scale.

Use the quotient $X=T_1M/∼$ of p. 10, with $χ(θ)=[θ]$ and $ψ_t([θ])=[φ_t(θ)]$. The excerpts of Theorem 5.1 refer to this same flow.

The quotation normalizes mathematical typography and line breaks. Checked PDF SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`.

### Intended consumers

[GE-S6-quotient](GE-S6-quotient.md) uses compact metrizability, the time-preserving quotient, expansivity, local product structure and topological mixing. The translation of the stable-leaf condition to a Busemann level belongs to the consumer.

## Proof

External literature input. The owner checked the revised citation in msg_30dbb9666cb9.

## Lean correspondence

`GrassmannianYangyang.externalGRModel`

The compact metric quotient is time preserving. For small tolerances the forward centre uses a shift of absolute value at most the tolerance. The intersection is nonempty and contained in one orbit. There is no uniqueness claim for the shift. The lifted stable condition uses the forward Busemann function along the entire second geodesic, with value $-u$ at time $u$. This expresses the negative unit gradient trajectory through level zero (GR §2.1, p. 6). Passing to a single level condition for bi-asymptotic lifts remains internal.

## Open issues

Check the restricted local product assertion against Lemma 5.9 and Remark 4.9. For coincident points, arbitrarily small shifts keep the two trajectories uniformly close on a compact flow, so the literal uniqueness of the shift on p. 19 fails.

## Review log
- 2026-12-14 | reviewer: owner | scope: statement | verdict: pass | campaign/reviews/owner-citation-check-v1.md (msg_30dbb9666cb9, citation scope)
- 2026-12-14 | reviewer: ctx_57fa6171612a | scope: statement | verdict: pass | campaign/reviews/literature-quotientflow-statement-v1.md
