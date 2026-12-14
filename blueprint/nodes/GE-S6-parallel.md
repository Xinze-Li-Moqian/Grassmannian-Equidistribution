---
id: GE-S6-parallel
kind: step
status: statement-frozen
source: "§6 rem:torus (overleaf/sections/06-conclusion.tex:16) · paper/sections/06-conclusion.tex:130-134"
package: special
statement_inputs: [GE-D1-normal, GE-D1-admissible, GE-D1-angle, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D1-reverse, GE-D1-liouville, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.parallelLaw
lean_module: GrassmannianYangyang.Frozen.Paper.ParallelLaw
lean_fingerprint: n1:000000008a095e54
---

# GE-S6-parallel: Parallel two-direction measure

## Statement

On any flat torus take normalized area times the equally weighted opposite parallel directions. Translation invariance and reversal give admissibility. Atomic fibres distinguish the result from Liouville.

The law belongs to P_g and differs from m_g.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-normal](GE-D1-normal.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-angle](GE-D1-angle.md).

## Proof

Outline. Parallel translation preserves each direction and the flat area law. Reversal swaps the two atoms. Their union has full mass for the constructed law and zero angular measure for m_g.

The source argument is located at paper/sections/06-conclusion.tex:130-134.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [note] The flat-plane analytic regression is not the torus example.

## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
