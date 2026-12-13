---
id: GE-S5-primitive
kind: step
status: scaffold
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:218-224"
package: special
statement_inputs: [GE-D1-sym, GE-D1-orbit, GE-D1-base]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-primitive: Symmetrization and primitive representatives

## Statement

Time shifts, reversal and iterates preserve the symmetrized probability. Any fixed geometric image gives a singular law relative to Liouville. Passing to primitive representatives preserves the limit.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. The source argument is located at paper/sections/05-selection.tex:218-224. Expansion is pending.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:70` at `2341bde`.
- Adapt `GrassmannianEquidistribution.integral_symmetrizedOrbit` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:75` at `836d63c`.

## Open issues

- [note] Independent of the sufficient Portmanteau argument for distinct traces.

## Review log
