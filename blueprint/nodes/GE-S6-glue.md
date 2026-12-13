---
id: GE-S6-glue
kind: step
status: statement-frozen
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:36-41 · paper/sections/01-introduction.tex:138-139"
package: conclusion
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: source
ml: []
lean_target: GrassmannianYangyang.residualOfComplAndInterior
lean_module: GrassmannianYangyang.Frozen.Paper.ResidualOfComplAndInterior
lean_fingerprint: n1:0000000064f119ea
---

# GE-S6-glue: Glue two relative residual sets

## Statement

For any topological X, closed subset N and predicate P on X, if P holds residually on the complement and on the interior then it holds residually on X. The frontier is nowhere dense and either open piece may be empty.

The conclusion is comeagreness for general X. The dense Gδ refinement applies when X is Baire.

## Conventions

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

Use the residual filter in the ambient and both subtype topologies. No Baire hypothesis is required for the filter implication.

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:36–41).

~~~tex
Finally, $\mathcal C\cup\mathcal O=
\Met^\infty(M)\setminus\partial\mathcal N$ is open and dense.
A relatively meagre subset of either open set is meagre in the
ambient space. The two exceptional sets together with the nowhere
dense boundary $\partial\mathcal N$ are therefore meagre. Take
$\mathcal R$ to be a dense $G_\delta$ in their complement.
~~~

The source argument is located at paper/sections/01-introduction.tex:138-139.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.residual_of_compl_and_interior` from `formalization/GrassmannianEquidistribution/Paper/Section06/ResidualSets/Proof.lean:33` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
