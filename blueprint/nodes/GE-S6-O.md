---
id: GE-S6-O
kind: step
status: scaffold
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:25-34"
package: conclusion
statement_inputs: [GE-D1-region, GE-D1-projected, GE-D1-law, GE-D1-sym, GE-D1-metric]
proof_inputs: [GE-T1.4, GE-S6-sum, GE-S6-average]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S6-O: Residual line equidistribution on O

## Statement

For each individual sequence on the residual subset of O, apply the weighted limit to every projected continuous test and use invariance of the line map under reversal.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-region](GE-D1-region.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-law](GE-D1-law.md), [GE-D1-sym](GE-D1-sym.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-T1.4](GE-T1.4.md), [GE-S6-sum](GE-S6-sum.md), [GE-S6-average](GE-S6-average.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:25-34.

## Lean correspondence

Reduction. The remaining manuscript premises are open.

- Adapt `GrassmannianEquidistribution.projectedEquidistributed_of_individual` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Proof.lean:23` at `836d63c`.
- Adapt `GrassmannianEquidistribution.lengthEquidistributed_of_tendsto` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:50` at `836d63c`.

## Open issues



## Review log
