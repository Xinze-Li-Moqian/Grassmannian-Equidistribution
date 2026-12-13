---
id: GE-S5-move
kind: step
status: statement-frozen
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · overleaf/sections/05-selection.tex:31 · paper/sections/05-selection.tex:97-104 · paper/sections/05-selection.tex:211-214"
package: selection
statement_inputs: [GE-D2-ref, GE-D1-orbit, GE-D1-region, GE-D1-metric, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-continue, GE-S6-empty]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
constitutional: true
lean_target: GrassmannianYangyang.orbitPersistence
lean_module: GrassmannianYangyang.Frozen.Paper.OrbitPersistence
lean_fingerprint: n1:000000007575dedd
---

# GE-S5-move: Persistence in weak orbital neighborhoods

## Statement

For any reference r, metric g in O, marked orbit a of g and neighborhood U of its reference probability, every sufficiently nearby h in O has a marked orbit with reference probability in U.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use every surface and the relative smooth topology on O, including the empty case. Fix one radial reference for all laws.

See [GE-D2-ref](GE-D2-ref.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. If χ ≥ 0 the domain is empty by GE-S6-empty. For χ < 0 continue the marked period by GE-S5-continue. Integrate each test over a rescaled unit interval in the reference sphere. Continuity gives eventual membership in the prescribed weak neighborhood.

## Lean correspondence

Draft `GrassmannianYangyang.orbitPersistence` in `GrassmannianYangyang.Frozen.Paper.OrbitPersistence`. Generalization of §5 to all Euler characteristics as in the persistence premise. The nonnegative case is vacuous by GE-S6-empty. Neighborhoods of metrics are relative to the interior.

- Adapt the premise of `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.

## Open issues

- [doubt] This is hmove of theorem14_of_selection, generalized beyond the negative-χ standing convention of §5 by emptiness in GE-S6-empty. Marking and continuity of normalized integration remain open.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
