---
id: GE-X-GR-countable
kind: theorem
status: statement-frozen
source: "Gelfert–Ruggiero, Lemma 3.7 and Corollary 3.8, p. 10, arXiv:1703.07455v2"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalGRCountable
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalGRCountable
lean_fingerprint: n1:00000000fa3bdac0
---

# GE-X-GR-countable: Gelfert–Ruggiero, Lemma 3.7 and Corollary 3.8, p. 10

## Statement

[Gelfert–Ruggiero, Lemma 3.7 and Corollary 3.8, p. 10, arXiv:1703.07455v2](https://arxiv.org/pdf/1703.07455v2#page=10)

> Lemma 3.7. Any nontrivial strip is periodic.
>
> Corollary 3.8. For any $θ ∈ T_1M$ and any of its lifts $\bar θ ∈ T_1\widetilde M$, the set $\widetilde{𝓕}^{cs}(\bar θ)$ contains at most one nontrivial strip. In particular, the set of nontrivial strips is countable and hence the set of expansive points is open and dense in $T_1\widetilde M$.

## Conventions

Apply the standing hypotheses of §3, p. 9, to a smooth compact connected surface without focal points of genus greater than one. Definition 3.1 counts maximal strips containing more than a single geodesic.

The quotation normalizes mathematical typography and line breaks. Checked PDF SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`.

### Intended consumers

[GE-S6-null](GE-S6-null.md) uses only countability of the lifted nontrivial strips. The Liouville nullity argument remains internal.

## Proof

External literature input. The owner checked the quoted statements in msg_1e7fc15f972a.

## Lean correspondence

`GrassmannianYangyang.externalGRCountable` exports the countability conclusion of Corollary 3.8 used by GE-S6-null. It uses the disk covering, lifted path distance and no-focal hypothesis of GE-S6-quotient. For each lifted geodesic take the entire family of images of its bi-asymptotic unit geodesics. A uniform distance bound for all real times allows arbitrary fixed phase shifts. Taking images identifies all parametrizations of a single line. A nontrivial maximal strip contains at least two distinct lines. The family is counted upstairs before taking deck orbits. The statement makes no Liouville nullity claim.

## Open issues



## Review log
- 2026-12-14 | reviewer: owner | scope: statement | verdict: pass | campaign/reviews/owner-citation-check-v1.md
- 2026-12-14 | reviewer: ctx_a97267b33ce0 | scope: statement | verdict: pass | campaign/reviews/literature-cleared-statement-v1.md
