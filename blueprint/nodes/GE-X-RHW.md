---
id: GE-X-RHW
kind: theorem
status: statement-frozen
source: "F. Rodriguez Hertz, J. Rodriguez Hertz and W. Wu, Theorem 1.1, p. 1, arXiv:2610.27697v2"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D1-liouville, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalRHW
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalRHW
lean_fingerprint: n1:00000000bbe0bee3
---

# GE-X-RHW: F. Rodriguez Hertz, J. Rodriguez Hertz and W. Wu, Theorem 1.1, p. 1

## Statement

[F. Rodriguez Hertz, J. Rodriguez Hertz and W. Wu, Theorem 1.1, p. 1, arXiv:2610.27697v2](https://arxiv.org/pdf/2610.27697v2#page=1)

> Theorem 1.1. Let $M$ be a closed, connected Riemannian surface of negative Euler characteristic, with a $C^{3+\mathrm{Lip}}$ metric, of nonpositive curvature. Then the geodesic flow on the unit tangent bundle $SM$ is ergodic with respect to Liouville measure.

## Conventions

Page 1 uses the probability $dm=d\bar a\,dθ/(2π)$ with normalized area $\bar a$. Ergodicity concerns measurable sets invariant under the entire flow. The theorem has no orientability hypothesis.

The quotation normalizes mathematical typography and line breaks. Checked PDF SHA-256 `3db6ce8c1aff0d1104b7b7420b2674c72f4b18dc8204fc92177cbf64d733f856`.

### Intended consumers

[GE-S1-nonpositive](GE-S1-nonpositive.md) uses flow ergodicity for a smooth metric to supply the hypothesis of Han’s theorem on the oriented surface.

## Proof

External literature input. The owner checked the quoted statement in msg_fec860923d5f.

## Lean correspondence

`GrassmannianYangyang.externalRHW`

The project uses the smooth special case of the stated regularity. The sign of scalar curvature agrees with the sign of Gaussian curvature. Invariance means equality of preimages at every real time.

## Open issues



## Review log
- 2026-12-14 | reviewer: owner | scope: statement | verdict: pass | campaign/reviews/owner-citation-check-v1.md
- 2026-12-14 | reviewer: ctx_a97267b33ce0 | scope: statement | verdict: pass | campaign/reviews/literature-cleared-statement-v1.md
