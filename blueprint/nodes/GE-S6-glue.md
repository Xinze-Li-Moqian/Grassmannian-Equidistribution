---
id: GE-S6-glue
kind: step
status: scaffold
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:36-41 · paper/sections/01-introduction.tex:138-139"
package: conclusion
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: source
ml: []
---

# GE-S6-glue: Glue two relative residual sets

## Statement

For any topological X, closed subset N and predicate P on X, if P holds residually on the complement and on the interior then it holds residually on X. The frontier is nowhere dense and either open piece may be empty.

## Conventions

Use the residual filter in the ambient and both subtype topologies. No Baire hypothesis is required for the filter implication.

## Proof

Outline. The source argument is located at paper/sections/01-introduction.tex:138-139. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.residual_of_compl_and_interior` from `formalization/GrassmannianEquidistribution/Paper/Section06/ResidualSets/Proof.lean:33` at `836d63c`.

## Open issues



## Review log
