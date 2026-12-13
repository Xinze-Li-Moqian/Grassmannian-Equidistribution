---
id: GE-S5-Fermi
kind: step
status: statement-specified
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:62-76"
package: geodesics
statement_inputs: [GE-D1-region, GE-D5-conformal]
proof_inputs: [GE-S5-self]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S5-Fermi: Curvature bump along one embedded arc

## Statement

On an isolated arc choose f=−r²χ(s)/2 near the trace, extended by cutoffs. The metric exp(2εf)g preserves speed and connection along the curve and increases curvature by εχ there.

Here χ≥0 is smooth, nonzero and compactly supported inside the arc, Δ=div grad, and χ is zero on the rest of the trace. The formula holds for every sufficiently small ε>0.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

Alternative manuscript route for Lemma 5.2 only. The chosen proof uses the prime return argument.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-region](GE-D1-region.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Multiply by a normal cutoff equal to one near r=0. On the trace f=df=0 and Δf=−χ. Substitute into K_new=e^(−2εf)(K_g−εΔf) and the conformal connection formula.

Use [GE-S5-self](GE-S5-self.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:62-76.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [note] Alternative manuscript route only. Check the sign with Δ=div grad.

## Review log
