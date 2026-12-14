---
id: GE-S6-nofocal
kind: step
status: statement-frozen
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · overleaf/sections/06-conclusion.tex:7-7 · paper/sections/01-introduction.tex:119-123 · paper/sections/06-conclusion.tex:100-106"
package: special
statement_inputs: [GE-D1-orbitLaw, GE-D1-liouville, GE-D4-chi, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D1-orbit, GE-D1-reverse, GE-D1-sym]
proof_inputs: [GE-S6-null, GE-S6-spec, GE-S6-lift, GE-L2.2, GE-S4-hyp, GE-S6-quotient]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.noFocalApproximation
lean_module: GrassmannianYangyang.Frozen.Paper.NoFocalApproximation
lean_fingerprint: n1:00000000fd1af32c
---

# GE-S6-nofocal: Single-orbit approximation without focal points

## Statement

For a fixed no-focal-points metric with χ<0, lifted periodic probabilities tend to Liouville by singleton fibres almost everywhere. Project the orientation cover when needed. The assertion holds before and after symmetrization.

Thus there exists a sequence of single periodic orbit probabilities converging weakly to m_g, also after symmetrization, for each fixed such metric, oriented or otherwise.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbitLaw](GE-D1-orbitLaw.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D4-chi](GE-D4-chi.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:100–106).

~~~tex
Lift the periodic probabilities by the periodic points just obtained.
Time preservation ensures that their projections are the prescribed
probabilities. Every weak limit of the lifts projects to the image of
$m_g$ and hence equals $m_g$ by disintegration, since almost every
fiber for this image measure is a singleton. On a nonorientable
surface apply the argument to the orientation cover and project its
periodic orbits. In either case symmetrization preserves the limit.
~~~

Use [GE-S6-null](GE-S6-null.md), [GE-S6-spec](GE-S6-spec.md), [GE-S6-lift](GE-S6-lift.md), [GE-L2.2](GE-L2.2.md), [GE-S4-hyp](GE-S4-hyp.md), [GE-S6-quotient](GE-S6-quotient.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:100-106.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_3995c7dc4255 | scope: statement | verdict: pass | campaign/reviews/special-fibres-statement-v1.md
