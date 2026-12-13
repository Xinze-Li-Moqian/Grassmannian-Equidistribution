---
id: GE-S6-spec
kind: step
status: scaffold
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:79-98"
package: special
statement_inputs: [GE-D1-liouville]
proof_inputs: [GE-S6-quotient, GE-S6-lift, GE-S2-liouville, GE-S6-convex]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S6-spec: Periodic specification approximates the quotient law

## Statement

For finitely many tests approximate the mean of time averages by equal weights with repetitions and at least three blocks. Periodic specification gives error bounded by the modulus at δ plus O((T+δ)/L) times the test norm independently of block count.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Use [GE-S6-quotient](GE-S6-quotient.md), [GE-S6-lift](GE-S6-lift.md), [GE-S2-liouville](GE-S2-liouville.md), [GE-S6-convex](GE-S6-convex.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:79-98.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [doubt] GR §6.1 Cor. 6.4 is unregistered. Check the closing interval and period errors uniformly in the number of blocks.

## Review log
