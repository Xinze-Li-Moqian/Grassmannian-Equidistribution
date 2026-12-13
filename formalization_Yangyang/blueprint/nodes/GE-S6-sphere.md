---
id: GE-S6-sphere
kind: step
status: scaffold
source: "§6 cor:sphere (overleaf/sections/06-conclusion.tex:9) · paper/sections/06-conclusion.tex:115-126 · paper/sections/01-introduction.tex:97-100"
package: special
statement_inputs: [GE-D1-liouville, GE-D1-admissible]
proof_inputs: [GE-S6-inject, GE-S2-Fourier, GE-S2-low, GE-S2-liouville, GE-L2.2]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S6-sphere: Uniqueness on sphere and projective plane

## Statement

Apply transport recursively to μ−m_g from its zero and first modes. All positive modes vanish, then the negative modes by conjugation. Descend uniqueness to the projective plane.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Use [GE-S6-inject](GE-S6-inject.md), [GE-S2-Fourier](GE-S2-Fourier.md), [GE-S2-low](GE-S2-low.md), [GE-S2-liouville](GE-S2-liouville.md), [GE-L2.2](GE-L2.2.md) for this implication. The detailed argument is located at paper/sections/01-introduction.tex:97-100.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
