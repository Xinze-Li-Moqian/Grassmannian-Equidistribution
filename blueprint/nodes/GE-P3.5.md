---
id: GE-P3.5
kind: proposition
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · overleaf/sections/03-conjugate-points.tex:112-115 · paper/sections/03-conjugate-points.tex:203-206 · paper/sections/03-conjugate-points.tex:208-329"
package: density
statement_inputs: [GE-D1-region, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S3-mark, GE-S3-open, GE-S3-approx, GE-S3-descend, GE-S2-closed, GE-S3-model, GE-S3-select, GE-S3-hyper, GE-L2.12, GE-X-morseIndex]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.proposition35
lean_module: GrassmannianYangyang.Frozen.Paper.Proposition35
lean_fingerprint: n1:00000000be9e3482
---

# GE-P3.5: Proposition 3.5 · Density of rigidity

## Statement

The set $\{g\in\mathcal C:\mathcal P_g=\{\mathfrak{m}_{g}\}\}$
is dense in $\mathcal C$.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity.

See [GE-D1-region](GE-D1-region.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S3-mark](GE-S3-mark.md), [GE-S3-open](GE-S3-open.md), [GE-S3-approx](GE-S3-approx.md), [GE-S3-descend](GE-S3-descend.md), [GE-S2-closed](GE-S2-closed.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:208-329.

## Lean correspondence

Draft `GrassmannianYangyang.proposition35` in `GrassmannianYangyang.Frozen.Paper.Proposition35`. Source conclusion. The literature assumptions of the existing reduction must be discharged in its provider. Borel data on the model vector space can be installed locally.

- Import `GrassmannianEquidistribution.proposition35` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Proof.lean:34` at `836d63c`.
- Adapt `ExternalInputs.proposition35` from `formalization/ExternalInputs/DensityApplications.lean:38` at `836d63c`.

## Open issues

- [note] Use the smooth generic stage before analytic approximation. No genericity upstairs or preservation of genericity after approximation is available.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
