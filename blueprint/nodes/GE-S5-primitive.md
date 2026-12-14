---
id: GE-S5-primitive
kind: step
status: statement-frozen
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:218-224"
package: special
statement_inputs: [GE-D1-sym, GE-D1-orbit, GE-D1-base, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-reverse, GE-D1-liouville]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.primitiveSymmetrization
lean_module: GrassmannianYangyang.Frozen.Paper.PrimitiveSymmetrization
lean_fingerprint: n1:00000000276f15fe
---

# GE-S5-primitive: Symmetrization and primitive representatives

## Statement

Time shifts, reversal and iterates preserve the symmetrized probability. Any fixed geometric image gives a singular law relative to Liouville. Passing to primitive representatives preserves the limit.

For any nonconstant unit periodic trajectory, its symmetrized orbit probability equals that of the underlying unoriented primitive geodesic.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. Split nT₀ into n equal periods, use periodicity to shift the initial time and exchange the two summands under reversal.

The source argument is located at paper/sections/05-selection.tex:218-224.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:70` at `2341bde`.
- Adapt `GrassmannianEquidistribution.integral_symmetrizedOrbit` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:75` at `836d63c`.

## Open issues

- [note] Independent of the sufficient Portmanteau argument for distinct traces.

## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
