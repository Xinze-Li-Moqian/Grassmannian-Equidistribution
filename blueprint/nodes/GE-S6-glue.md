---
id: GE-S6-glue
kind: step
status: accepted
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
provider_target: GrassmannianYangyang.Provider.residualOfComplAndInterior
provider_module: GrassmannianYangyang.Provider.Paper.ResidualOfComplAndInterior
layer: paper
audited_by: 20261213T2340Z-9b63d6d6
---

# GE-S6-glue: Glue two relative residual sets

## Statement

For any topological X, closed subset N and predicate P on X, if P holds residually on the complement and on the interior then it holds residually on X. The frontier is nowhere dense and either open piece may be empty.

The conclusion is comeagreness for general X. The dense Gδ refinement applies when X is Baire.

## Conventions

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

Use the residual filter in the ambient and both subtype topologies. No Baire hypothesis is required for the filter implication.

## Proof

Outline. Work with meagre complements of residual events. Extend the two exceptional sets to the ambient space and include the nowhere dense frontier, as in paper/sections/06-conclusion.tex:36–41.

### Step 1: The region outside the two open pieces is nowhere dense

Justification: Let $N$ be closed in the topological space $X$. The complement of $N^\complement\cup\operatorname{int}N$ equals $N\setminus\operatorname{int}N=\partial N$, which is closed. If it contained a nonempty open set, that set would be included in $\operatorname{int}N$, contradicting its containment in $N\setminus\operatorname{int}N$. Thus its closure has empty interior.

### Step 2: Outside a meagre set, the predicate holds

Justification: On each of $N^\complement$ and $\operatorname{int}N$, the set of points where the predicate fails is meagre in the subtype. Its image in $X$ is meagre by the subtype meagreness theorem. Outside the union of these two images and $\partial N$, each point lies in one of the two subtypes and satisfies the predicate. A finite union of meagre sets is meagre. Therefore the predicate holds in the residual filter on $X$. The argument permits empty open pieces and needs no Baire hypothesis.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.residual_of_compl_and_interior` from `formalization/GrassmannianEquidistribution/Paper/Section06/ResidualSets/Proof.lean:33` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
- 2026-12-13 | reviewer: ctx_ddebb33b4bd6 | scope: acceptance | verdict: pass | campaign/reviews/conclusion-four-proofs-acceptance.md
