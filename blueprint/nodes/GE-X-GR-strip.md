---
id: GE-X-GR-strip
kind: theorem
status: statement-frozen
source: "Gelfert–Ruggiero, Theorem 3.2, Definition 3.3 and Lemmas 3.4–3.5, p. 9, arXiv:1703.07455v2"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalGRStrip
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalGRStrip
lean_fingerprint: n1:0000000010112305
---

# GE-X-GR-strip: Gelfert–Ruggiero, Theorem 3.2, Definition 3.3 and Lemmas 3.4–3.5, p. 9

## Statement

[Gelfert–Ruggiero, Theorem 3.2, Definition 3.3 and Lemmas 3.4–3.5, p. 9, arXiv:1703.07455v2](https://arxiv.org/pdf/1703.07455v2#page=9)

> From now on we will always assume that $(M,g)$ is a $C^∞$ compact connected Riemannian surface without focal points and of genus greater than one.
>
> Theorem 3.2. Any two bi-asymptotic geodesics in $(\widetilde M,\tilde g)$ are contained in a flat strip, that is, they are contained in an isometrically and totally geodesically embedded copy of an Euclidean strip $[a,b]×ℝ$ into the universal covering $\widetilde M$.
>
> Definition 3.3. By Theorem 3.2, any strip $F(\bar θ)$ is an isometric embedding $f:ℝ×[a,b] → \widetilde M$ into the universal covering. If $[a,b]$ is chosen to be maximal with this property we call $b-a$ the width of the strip $F(\bar θ)$.
>
> Lemma 3.4. The width of any strip is bounded from above by $Q$, where $Q$ is the constant in Proposition 2.6.
>
> Lemma 3.5.
> (i) The intersection of $F(\bar θ)$ with the horosphere $H^+(\bar θ)$ coincides with
> $I(\bar θ) := H^+(\bar θ) ∩ H^-(\bar θ)$.
> (ii) For every $\bar θ ∈ \widetilde M$, the set $I(\bar θ)$ is a flat convex set, namely, if $p,q ∈ I(\bar θ)$ then the geodesic segment joining $p$ to $q$ also belongs to $I(\bar θ)$.

## Conventions

In Lemma 3.5(ii) read theta-bar in T_1 M-tilde (Def 3.1 p.9; p.11); I(theta-bar) is a subset of M-tilde.

Page 9 introduces Lemma 3.5 for nontrivial strips. For a trivial strip, Definition 3.1 and Theorem 3.2 give the singleton fibre. There is only one geodesic, and the forward horosphere fixes its time origin.

The first sentence is the standing assumption of §3. Proposition 2.6 on p. 9 gives a uniform Hausdorff-distance bound $Q(M)>0$. Definition 3.1 takes the maximal strip and allows a single geodesic.

The quotation normalizes mathematical typography and line breaks. Checked PDF SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`.

### Intended consumers

[GE-S6-quotient](GE-S6-quotient.md) uses the bounded transverse section of a maximal strip to describe a lifted fibre. Identifying its projection with a singleton or an embedded interval remains internal.

## Proof

External literature input. The owner checked the revised citation in msg_30dbb9666cb9.

## Lean correspondence

`GrassmannianYangyang.externalGRStrip`

The full transverse family consists of the bi-asymptotic lifted lines whose origins lie on the forward horosphere. Its Euclidean strip parametrization has uniformly bounded width and allows width zero. The backward horosphere condition holds on this section. No projection or interval embedding downstairs is asserted.

## Open issues


## Review log
- 2026-12-14 | reviewer: owner | scope: statement | verdict: pass | campaign/reviews/owner-citation-check-v1.md (msg_30dbb9666cb9, citation scope)
- 2026-12-14 | reviewer: ctx_57fa6171612a | scope: statement | verdict: pass | campaign/reviews/literature-quotientflow-statement-v1.md
