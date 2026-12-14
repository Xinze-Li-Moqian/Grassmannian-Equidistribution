---
id: GE-P5.3
kind: proposition
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:21-28 · paper/sections/05-selection.tex:3-7 · paper/sections/05-selection.tex:118-203"
package: selection
statement_inputs: [GE-D4-chi, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D2-ref, GE-D2-radial, GE-D1-liouville, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S4-hyp, GE-S5-current, GE-S5-diagonal, GE-S5-limit, GE-S5-normalize]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.proposition53
lean_module: GrassmannianYangyang.Frozen.Paper.Proposition53
lean_fingerprint: n1:00000000fa227152
---

# GE-P5.3: Proposition 5.3 · Nearby metric selection

## Statement

Each $g\in\mathcal O$ admits metrics $h_j\in\mathcal O$ and
closed $h_j$-geodesics $\gamma_j$ with
$$
 h_j\longrightarrow g\ \text{smoothly},\qquad
 \eta_{\gamma_j}\rightharpoonup \mathfrak{m}_{g} .
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D2-ref](GE-D2-ref.md), [GE-D2-radial](GE-D2-radial.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Keep a single family of weighted classes across all metric comparisons. Select common moment maximizers, pass to a diagonal and identify every limit before canceling weights.

## Lean correspondence

Draft `GrassmannianYangyang.proposition53` in `GrassmannianYangyang.Frozen.Paper.Proposition53`. Source specialization of the selection premise to negative Euler characteristic. Radial transport to any fixed reference realizes the varying-bundle convergence. All approximating metrics lie in the interior.

- Adapt the premise of `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.

## Open issues

- [note] The χ<0 convention is inherited from §5. The hsel premise in the existing reduction ranges over all surfaces. Use the nonnegative case separately.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
