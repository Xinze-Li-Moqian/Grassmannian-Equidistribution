---
id: GE-S5-periodic
kind: step
status: statement-specified
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:78-95"
package: geodesics
statement_inputs: [GE-D2-return, GE-D1-region, GE-D5-conformal, GE-D1-jacobi, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-Fermi, GE-L5.1]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.periodicNondegenerate
lean_module: GrassmannianYangyang.Frozen.Paper.PeriodicNondegenerate
---

# GE-S5-periodic: Periodic normal-field contradiction

## Statement

A degenerate iterate has a nonzero periodic normal Jacobi field. Cancellation also holds for antiperiodic scalar coefficients on a one-sided loop. The bumped periodic index is −ε∫χ‖J‖²<0, contradicting minimality.

In particular, no marked orbit at g∈O admits a fixed nonzero transverse vector. This is the alternative manuscript argument.

## Conventions

On [0,T] write J=yN in a parallel unit normal, with N(T)=σN(0), σ=±1. The fixed-vector condition for the actual marked return is (y(T),y′(T))=σ(y(0),y′(0)). Thus y(T)y′(T)=y(0)y′(0), even in the antiperiodic case. Use the holonomy sign of the marked traversal, including powers (paper/sections/05-selection.tex:78–95).

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

Alternative manuscript route for Lemma 5.2 only. The chosen proof uses the prime return argument.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Fixed data give a periodic normal Jacobi field with zero index by integration by parts. Both scalar boundary signs change together. The connection stays fixed after the bump and the curvature gain integrates strictly positively by ODE uniqueness. For small ε the metric remains in O, contradicting nonnegative second variation of a minimizer.

Use [GE-S5-Fermi](GE-S5-Fermi.md), [GE-L5.1](GE-L5.1.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:78-95.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [note] Alternative manuscript proof, not an additional dependency of the return-perturbation proof.

## Review log
